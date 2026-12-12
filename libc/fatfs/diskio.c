/*-----------------------------------------------------------------------*/
/* Low level disk I/O module for FatFs on NotALinux (BIOS INT 13h)       */
/*-----------------------------------------------------------------------*/
/* The system boots in 16-bit real mode from a 1.44 MB floppy image.     */
/* Sectors are moved through a bounce buffer in low conventional memory  */
/* so that buffers crossing a 64 KB physical/DMA boundary are safe.      */
/*-----------------------------------------------------------------------*/

#include "ff.h"			/* Basic definitions of FatFs */
#include "diskio.h"		/* Declarations FatFs MAI */
void print(const char*);

/* Logical drive 0 is bound to the physical drive the system booted from. */
#define DEV_RAM		0

#define BOUNCE_SEG	0x0800	/* Bounce buffer at physical 0x08000 */
#define SECTOR_SIZE	512

#define MAX_RETRIES	3

/* Filled by kernel_entry.asm with the value of DL passed by the bootloader. */
unsigned char nal_boot_drive;

static WORD g_spt;		/* Sectors per track */
static WORD g_heads;		/* Number of heads */
static WORD g_cyls;		/* Number of cylinders */
static BYTE g_initialized;	/* Geometry already queried */


/*-----------------------------------------------------------------------*/
/* BIOS helpers (inline INT 13h, no separate asm module)                 */
/*-----------------------------------------------------------------------*/

static unsigned char dap[16];

/* Boot drive is published by the kernel at physical address 0x0500 so that
   user programs, which carry their own copy of this layer, can read it. */
static unsigned char read_boot_drive(void)
{
	unsigned int tmp;
	asm volatile (
		"pushw %%es\n\t"
		"xorw %%ax, %%ax\n\t"
		"movw %%ax, %%es\n\t"
		"movb %%es:0x0500, %%al\n\t"
		"popw %%es"
		: "=a" (tmp)
		:
		: "memory"
	);
	return (unsigned char)tmp;
}

static unsigned int bios_reset(BYTE drive)
{
	unsigned int status;
	unsigned int drv = drive;
	asm volatile (
		"push %%ds\n\t"
		"push %%es\n\t"
		"movw %1, %%dx\n\t"
		"xor %%ah, %%ah\n\t"
		"int $0x13\n\t"
		"jc 1f\n\t"
		"xor %%ax, %%ax\n\t"
		"jmp 2f\n"
		"1:\n\t"
		"movb %%ah, %%al\n\t"
		"xor %%ah, %%ah\n"
		"2:\n\t"
		"pop %%es\n\t"
		"pop %%ds"
		: "=a" (status)
		: "r" (drv)
		: "dx", "memory"
	);
	return status;
}

static unsigned int bios_get_geometry(BYTE drive, WORD *spt, WORD *heads, WORD *cyls)
{
	unsigned int status = 0;
	unsigned short cxv = 0;
	unsigned short dxv = 0;
	unsigned int drv = drive;
	asm volatile (
		"push %%es\n\t"
		"movw %3, %%dx\n\t"
		"movb $0x08, %%ah\n\t"
		"int $0x13\n\t"
		"movw %%dx, %2\n\t"
		"jc 1f\n\t"
		"xor %%ax, %%ax\n\t"
		"jmp 2f\n"
		"1:\n\t"
		"movb %%ah, %%al\n\t"
		"xor %%ah, %%ah\n"
		"2:\n\t"
		"pop %%es"
		: "=a" (status), "=c" (cxv), "=m" (dxv)
		: "r" (drv)
		: "dx", "memory"
	);
	if (status == 0 && (cxv & 0x3F) != 0) {
		*spt = (WORD)(cxv & 0x3F);
		*heads = (WORD)(((dxv >> 8) & 0xFF) + 1);
		*cyls = (WORD)((((cxv >> 8) & 0xFF) | ((cxv & 0xC0) << 2)) + 1);
	} else {
		/* safe defaults for large LBA disks */
		*spt = 63;
		*heads = 255;
		*cyls = 1024;
		status = 0;
	}
	return status;
}

static void fill_dap(LBA_t sector)
{
	dap[0] = 0x10;
	dap[1] = 0x00;
	dap[2] = 1;		/* count */
	dap[3] = 0;
	dap[4] = 0;		/* offset */
	dap[5] = 0;
	dap[6] = 0x00;		/* segment 0x0800 */
	dap[7] = 0x08;
	dap[8]  = (unsigned char)(sector & 0xFF);
	dap[9]  = (unsigned char)((sector >> 8) & 0xFF);
	dap[10] = (unsigned char)((sector >> 16) & 0xFF);
	dap[11] = (unsigned char)((sector >> 24) & 0xFF);
	dap[12] = 0;
	dap[13] = 0;
	dap[14] = 0;
	dap[15] = 0;
}

static unsigned int bios_read_lba(BYTE drive, LBA_t sector)
{
	unsigned int status;
	fill_dap(sector);
	asm volatile (
		"push %%ds\n\t"
		"push %%es\n\t"
		"movb $0x42, %%ah\n\t"
		"int $0x13\n\t"
		"jc 1f\n\t"
		"xor %%ax, %%ax\n\t"
		"jmp 2f\n"
		"1:\n\t"
		"movb %%ah, %%al\n\t"
		"xor %%ah, %%ah\n"
		"2:\n\t"
		"pop %%es\n\t"
		"pop %%ds"
		: "=a" (status)
		: "d" ((unsigned int)drive), "S" ((unsigned int)dap)
		: "memory"
	);
	return status;
}

static unsigned int bios_write_lba(BYTE drive, LBA_t sector)
{
	unsigned int status;
	fill_dap(sector);
	asm volatile (
		"push %%ds\n\t"
		"push %%es\n\t"
		"movb $0x43, %%ah\n\t"
		"xor %%al, %%al\n\t"
		"int $0x13\n\t"
		"jc 1f\n\t"
		"xor %%ax, %%ax\n\t"
		"jmp 2f\n"
		"1:\n\t"
		"movb %%ah, %%al\n\t"
		"xor %%ah, %%ah\n"
		"2:\n\t"
		"pop %%es\n\t"
		"pop %%ds"
		: "=a" (status)
		: "d" ((unsigned int)drive), "S" ((unsigned int)dap)
		: "memory"
	);
	return status;
}


/*-----------------------------------------------------------------------*/
/* Bounce buffer copy helpers                                            */
/*-----------------------------------------------------------------------*/

static void copy_to_bounce(const BYTE *src, UINT len)
{
	asm volatile (
		"pushfw\n\t"
		"cli\n\t"
		"pushw %%ds\n\t"
		"pushw %%es\n\t"
		"pushw %%si\n\t"
		"pushw %%di\n\t"
		"pushw %%cx\n\t"
		"pushw %%ax\n\t"
		"movw $0x0800, %%ax\n\t"
		"movw %%ax, %%es\n\t"
		"xorw %%di, %%di\n\t"
		"cld\n\t"
		"rep movsb\n\t"
		"popw %%ax\n\t"
		"popw %%cx\n\t"
		"popw %%di\n\t"
		"popw %%si\n\t"
		"popw %%es\n\t"
		"popw %%ds\n\t"
		"popfw\n\t"
		:
		: "S" (src), "c" (len)
		: "memory"
	);
}

static void copy_from_bounce(BYTE *dst, UINT len)
{
	asm volatile (
		"pushfw\n\t"
		"cli\n\t"
		"pushw %%ds\n\t"
		"pushw %%es\n\t"
		"pushw %%si\n\t"
		"pushw %%di\n\t"
		"pushw %%cx\n\t"
		"pushw %%ax\n\t"
		"movw %%ds, %%ax\n\t"
		"movw %%ax, %%es\n\t"
		"movw $0x0800, %%ax\n\t"
		"movw %%ax, %%ds\n\t"
		"xorw %%si, %%si\n\t"
		"cld\n\t"
		"rep movsb\n\t"
		"popw %%ax\n\t"
		"popw %%cx\n\t"
		"popw %%di\n\t"
		"popw %%si\n\t"
		"popw %%es\n\t"
		"popw %%ds\n\t"
		"popfw\n\t"
		:
		: "D" (dst), "c" (len)
		: "memory"
	);
}


/*-----------------------------------------------------------------------*/
/* Geometry / LBA conversion                                             */
/*-----------------------------------------------------------------------*/

static void ensure_ready(void)
{
	if (!g_initialized) {
		(void)disk_initialize(DEV_RAM);
	}
}


/*-----------------------------------------------------------------------*/
/* Get Drive Status                                                      */
/*-----------------------------------------------------------------------*/

DSTATUS disk_status (
	BYTE pdrv		/* Physical drive nmuber to identify the drive */
)
{
	if (pdrv != DEV_RAM) {
		return STA_NOINIT;
	}
	return 0;
}


/*-----------------------------------------------------------------------*/
/* Inidialize a Drive                                                    */
/*-----------------------------------------------------------------------*/

DSTATUS disk_initialize (
	BYTE pdrv				/* Physical drive nmuber to identify the drive */
)
{
	WORD spt, heads, cyls;

	if (pdrv != DEV_RAM) {
		return STA_NOINIT;
	}

	nal_boot_drive = read_boot_drive();

	g_initialized = 0;
(void)bios_reset(nal_boot_drive);

	if (bios_get_geometry(nal_boot_drive, &spt, &heads, &cyls) == 0 &&
	    spt != 0 && heads != 0) {
		g_spt = spt;
		g_heads = heads;
		g_cyls = (WORD)(cyls + 1);
	} else {
		/* 1.44 MB floppy fallback geometry. */
		g_spt = 18;
		g_heads = 2;
		g_cyls = 80;
	}

	g_initialized = 1;
	return 0;
}


/*-----------------------------------------------------------------------*/
/* Read Sector(s)                                                        */
/*-----------------------------------------------------------------------*/

DRESULT disk_read (
	BYTE pdrv,		/* Physical drive nmuber to identify the drive */
	BYTE *buff,		/* Data buffer to store read data */
	LBA_t sector,	/* Start sector in LBA */
	UINT count		/* Number of sectors to read */
)
{
	UINT i;
	unsigned int status;
	BYTE retries;

	if (pdrv != DEV_RAM) {
		return RES_PARERR;
	}
	if (count == 0) {
		return RES_OK;
	}

	ensure_ready();

	for (i = 0; i < count; i++, sector++, buff += SECTOR_SIZE) {
		for (retries = MAX_RETRIES; retries != 0; retries--) {
			status = bios_read_lba(nal_boot_drive, sector);
			if (status == 0) {
				break;
			}
			(void)bios_reset(nal_boot_drive);
		}
		if (status != 0) {
			return RES_ERROR;
		}
		copy_from_bounce(buff, SECTOR_SIZE);
	}

	return RES_OK;
}


/*-----------------------------------------------------------------------*/
/* Write Sector(s)                                                       */
/*-----------------------------------------------------------------------*/

#if FF_FS_READONLY == 0

DRESULT disk_write (
	BYTE pdrv,			/* Physical drive nmuber to identify the drive */
	const BYTE *buff,	/* Data to be written */
	LBA_t sector,		/* Start sector in LBA */
	UINT count			/* Number of sectors to write */
)
{
	UINT i;
	unsigned int status;
	BYTE retries;

	if (pdrv != DEV_RAM) {
		return RES_PARERR;
	}
	if (count == 0) {
		return RES_OK;
	}

	ensure_ready();

	for (i = 0; i < count; i++, sector++, buff += SECTOR_SIZE) {
		for (retries = MAX_RETRIES; retries != 0; retries--) {
			copy_to_bounce(buff, SECTOR_SIZE);
			status = bios_write_lba(nal_boot_drive, sector);
			if (status == 0) {
				break;
			}
			(void)bios_reset(nal_boot_drive);
		}
		if (status != 0) {
			return RES_ERROR;
		}
	}

	return RES_OK;
}

#endif


/*-----------------------------------------------------------------------*/
/* Miscellaneous Functions                                               */
/*-----------------------------------------------------------------------*/

DRESULT disk_ioctl (
	BYTE pdrv,		/* Physical drive nmuber (0..) */
	BYTE cmd,		/* Control code */
	void *buff		/* Buffer to send/receive control data */
)
{
	if (pdrv != DEV_RAM) {
		return RES_PARERR;
	}

	ensure_ready();

	switch (cmd) {
	case CTRL_SYNC:
		return RES_OK;

	case GET_SECTOR_COUNT:
		*(LBA_t *)buff = (LBA_t)g_cyls * g_heads * g_spt;
		return RES_OK;

	case GET_SECTOR_SIZE:
		*(WORD *)buff = SECTOR_SIZE;
		return RES_OK;

	case GET_BLOCK_SIZE:
		*(DWORD *)buff = 1;
		return RES_OK;

	default:
		return RES_PARERR;
	}
}
