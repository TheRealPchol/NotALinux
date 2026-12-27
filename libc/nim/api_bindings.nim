
{.warning[UnusedImport]: off.}
{.hint[XDeclaredButNotUsed]: off.}
from std / macros import hint, warning, newLit, getSize


when not declared(ownSizeOf):
  macro ownSizeof(x: typed): untyped =
    newLit(x.getSize)

type
  enum_FRESULT_570426678* {.size: sizeof(cuint).} = enum
    FR_OK = 0, FR_DISK_ERR = 1, FR_INT_ERR = 2, FR_NOT_READY = 3,
    FR_NO_FILE = 4, FR_NO_PATH = 5, FR_INVALID_NAME = 6, FR_DENIED = 7,
    FR_EXIST = 8, FR_INVALID_OBJECT = 9, FR_WRITE_PROTECTED = 10,
    FR_INVALID_DRIVE = 11, FR_NOT_ENABLED = 12, FR_NO_FILESYSTEM = 13,
    FR_MKFS_ABORTED = 14, FR_TIMEOUT = 15, FR_LOCKED = 16,
    FR_NOT_ENOUGH_CORE = 17, FR_TOO_MANY_OPEN_FILES = 18,
    FR_INVALID_PARAMETER = 19
type
  UINT_570426636 = cuint     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:50:22
  BYTE_570426638 = uint8     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:51:23
  WORD_570426640 = uint16    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:52:19
  DWORD_570426642 = uint32   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:53:19
  QWORD_570426644 = uint64   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:54:19
  WCHAR_570426646 = WORD_570426641 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:55:16
  FSIZE_t_570426648 = DWORD_570426643 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:83:15
  LBA_t_570426650 = DWORD_570426643 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:84:15
  TCHAR_570426652 = cschar   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:106:14
  struct_FATFS_570426654 {.pure, inheritable, bycopy.} = object
    fs_type*: BYTE_570426639 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:150:9
    pdrv*: BYTE_570426639
    ldrv*: BYTE_570426639
    n_fats*: BYTE_570426639
    wflag*: BYTE_570426639
    fsi_flag*: BYTE_570426639
    id*: WORD_570426641
    n_rootdir*: WORD_570426641
    csize*: WORD_570426641
    last_clst*: DWORD_570426643
    free_clst*: DWORD_570426643
    cdir*: DWORD_570426643
    n_fatent*: DWORD_570426643
    fsize*: DWORD_570426643
    winsect*: LBA_t_570426651
    volbase*: LBA_t_570426651
    fatbase*: LBA_t_570426651
    dirbase*: LBA_t_570426651
    database*: LBA_t_570426651
    win*: array[512'i64, BYTE_570426639]
  FATFS_570426656 = struct_FATFS_570426655 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:189:3
  struct_FFOBJID_570426658 {.pure, inheritable, bycopy.} = object
    fs*: ptr FATFS_570426657 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:195:9
    id*: WORD_570426641
    attr*: BYTE_570426639
    stat*: BYTE_570426639
    sclust*: DWORD_570426643
    objsize*: FSIZE_t_570426649
  FFOBJID_570426660 = struct_FFOBJID_570426659 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:212:3
  struct_FIL_570426662 {.pure, inheritable, bycopy.} = object
    obj*: FFOBJID_570426661  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:218:9
    flag*: BYTE_570426639
    err*: BYTE_570426639
    fptr*: FSIZE_t_570426649
    clust*: DWORD_570426643
    sect*: LBA_t_570426651
    dir_sect*: LBA_t_570426651
    dir_ptr*: ptr BYTE_570426639
    buf*: array[512'i64, BYTE_570426639]
  FIL_570426664 = struct_FIL_570426663 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:235:3
  struct_DIR_570426666 {.pure, inheritable, bycopy.} = object
    obj*: FFOBJID_570426661  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:241:9
    dptr*: DWORD_570426643
    clust*: DWORD_570426643
    sect*: LBA_t_570426651
    dir*: ptr BYTE_570426639
    fn*: array[12'i64, BYTE_570426639]
  DIR_570426668 = struct_DIR_570426667 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:254:3
  struct_FILINFO_570426670 {.pure, inheritable, bycopy.} = object
    fsize*: FSIZE_t_570426649 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:260:9
    fdate*: WORD_570426641
    ftime*: WORD_570426641
    fattrib*: BYTE_570426639
    fname*: array[13'i64, TCHAR_570426653]
  FILINFO_570426672 = struct_FILINFO_570426671 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:275:3
  struct_MKFS_PARM_570426674 {.pure, inheritable, bycopy.} = object
    fmt*: BYTE_570426639     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:281:9
    n_fat*: BYTE_570426639
    align*: UINT_570426637
    n_root*: UINT_570426637
    au_size*: DWORD_570426643
  MKFS_PARM_570426676 = struct_MKFS_PARM_570426675 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:287:3
  FRESULT_570426680 = enum_FRESULT_570426679 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:314:3
  struct_FILINFO_570426671 = (when declared(struct_FILINFO):
    when ownSizeof(struct_FILINFO) != ownSizeof(struct_FILINFO_570426670):
      static :
        warning("Declaration of " & "struct_FILINFO" &
            " exists but with different size")
    struct_FILINFO
  else:
    struct_FILINFO_570426670)
  WCHAR_570426647 = (when declared(WCHAR):
    when ownSizeof(WCHAR) != ownSizeof(WCHAR_570426646):
      static :
        warning("Declaration of " & "WCHAR" & " exists but with different size")
    WCHAR
  else:
    WCHAR_570426646)
  FSIZE_t_570426649 = (when declared(FSIZE_t):
    when ownSizeof(FSIZE_t) != ownSizeof(FSIZE_t_570426648):
      static :
        warning("Declaration of " & "FSIZE_t" &
            " exists but with different size")
    FSIZE_t
  else:
    FSIZE_t_570426648)
  FIL_570426665 = (when declared(FIL):
    when ownSizeof(FIL) != ownSizeof(FIL_570426664):
      static :
        warning("Declaration of " & "FIL" & " exists but with different size")
    FIL
  else:
    FIL_570426664)
  struct_MKFS_PARM_570426675 = (when declared(struct_MKFS_PARM):
    when ownSizeof(struct_MKFS_PARM) != ownSizeof(struct_MKFS_PARM_570426674):
      static :
        warning("Declaration of " & "struct_MKFS_PARM" &
            " exists but with different size")
    struct_MKFS_PARM
  else:
    struct_MKFS_PARM_570426674)
  BYTE_570426639 = (when declared(BYTE):
    when ownSizeof(BYTE) != ownSizeof(BYTE_570426638):
      static :
        warning("Declaration of " & "BYTE" & " exists but with different size")
    BYTE
  else:
    BYTE_570426638)
  DWORD_570426643 = (when declared(DWORD):
    when ownSizeof(DWORD) != ownSizeof(DWORD_570426642):
      static :
        warning("Declaration of " & "DWORD" & " exists but with different size")
    DWORD
  else:
    DWORD_570426642)
  FRESULT_570426681 = (when declared(FRESULT):
    when ownSizeof(FRESULT) != ownSizeof(FRESULT_570426680):
      static :
        warning("Declaration of " & "FRESULT" &
            " exists but with different size")
    FRESULT
  else:
    FRESULT_570426680)
  QWORD_570426645 = (when declared(QWORD):
    when ownSizeof(QWORD) != ownSizeof(QWORD_570426644):
      static :
        warning("Declaration of " & "QWORD" & " exists but with different size")
    QWORD
  else:
    QWORD_570426644)
  TCHAR_570426653 = (when declared(TCHAR):
    when ownSizeof(TCHAR) != ownSizeof(TCHAR_570426652):
      static :
        warning("Declaration of " & "TCHAR" & " exists but with different size")
    TCHAR
  else:
    TCHAR_570426652)
  struct_FFOBJID_570426659 = (when declared(struct_FFOBJID):
    when ownSizeof(struct_FFOBJID) != ownSizeof(struct_FFOBJID_570426658):
      static :
        warning("Declaration of " & "struct_FFOBJID" &
            " exists but with different size")
    struct_FFOBJID
  else:
    struct_FFOBJID_570426658)
  FATFS_570426657 = (when declared(FATFS):
    when ownSizeof(FATFS) != ownSizeof(FATFS_570426656):
      static :
        warning("Declaration of " & "FATFS" & " exists but with different size")
    FATFS
  else:
    FATFS_570426656)
  enum_FRESULT_570426679 = (when declared(enum_FRESULT):
    when ownSizeof(enum_FRESULT) != ownSizeof(enum_FRESULT_570426678):
      static :
        warning("Declaration of " & "enum_FRESULT" &
            " exists but with different size")
    enum_FRESULT
  else:
    enum_FRESULT_570426678)
  FFOBJID_570426661 = (when declared(FFOBJID):
    when ownSizeof(FFOBJID) != ownSizeof(FFOBJID_570426660):
      static :
        warning("Declaration of " & "FFOBJID" &
            " exists but with different size")
    FFOBJID
  else:
    FFOBJID_570426660)
  LBA_t_570426651 = (when declared(LBA_t):
    when ownSizeof(LBA_t) != ownSizeof(LBA_t_570426650):
      static :
        warning("Declaration of " & "LBA_t" & " exists but with different size")
    LBA_t
  else:
    LBA_t_570426650)
  struct_DIR_570426667 = (when declared(struct_DIR):
    when ownSizeof(struct_DIR) != ownSizeof(struct_DIR_570426666):
      static :
        warning("Declaration of " & "struct_DIR" &
            " exists but with different size")
    struct_DIR
  else:
    struct_DIR_570426666)
  MKFS_PARM_570426677 = (when declared(MKFS_PARM):
    when ownSizeof(MKFS_PARM) != ownSizeof(MKFS_PARM_570426676):
      static :
        warning("Declaration of " & "MKFS_PARM" &
            " exists but with different size")
    MKFS_PARM
  else:
    MKFS_PARM_570426676)
  struct_FATFS_570426655 = (when declared(struct_FATFS):
    when ownSizeof(struct_FATFS) != ownSizeof(struct_FATFS_570426654):
      static :
        warning("Declaration of " & "struct_FATFS" &
            " exists but with different size")
    struct_FATFS
  else:
    struct_FATFS_570426654)
  UINT_570426637 = (when declared(UINT):
    when ownSizeof(UINT) != ownSizeof(UINT_570426636):
      static :
        warning("Declaration of " & "UINT" & " exists but with different size")
    UINT
  else:
    UINT_570426636)
  FILINFO_570426673 = (when declared(FILINFO):
    when ownSizeof(FILINFO) != ownSizeof(FILINFO_570426672):
      static :
        warning("Declaration of " & "FILINFO" &
            " exists but with different size")
    FILINFO
  else:
    FILINFO_570426672)
  WORD_570426641 = (when declared(WORD):
    when ownSizeof(WORD) != ownSizeof(WORD_570426640):
      static :
        warning("Declaration of " & "WORD" & " exists but with different size")
    WORD
  else:
    WORD_570426640)
  DIR_570426669 = (when declared(DIR):
    when ownSizeof(DIR) != ownSizeof(DIR_570426668):
      static :
        warning("Declaration of " & "DIR" & " exists but with different size")
    DIR
  else:
    DIR_570426668)
  struct_FIL_570426663 = (when declared(struct_FIL):
    when ownSizeof(struct_FIL) != ownSizeof(struct_FIL_570426662):
      static :
        warning("Declaration of " & "struct_FIL" &
            " exists but with different size")
    struct_FIL
  else:
    struct_FIL_570426662)
when not declared(struct_FILINFO):
  type
    struct_FILINFO* = struct_FILINFO_570426670
else:
  static :
    hint("Declaration of " & "struct_FILINFO" &
        " already exists, not redeclaring")
when not declared(WCHAR):
  type
    WCHAR* = WCHAR_570426646
else:
  static :
    hint("Declaration of " & "WCHAR" & " already exists, not redeclaring")
when not declared(FSIZE_t):
  type
    FSIZE_t* = FSIZE_t_570426648
else:
  static :
    hint("Declaration of " & "FSIZE_t" & " already exists, not redeclaring")
when not declared(FIL):
  type
    FIL* = FIL_570426664
else:
  static :
    hint("Declaration of " & "FIL" & " already exists, not redeclaring")
when not declared(struct_MKFS_PARM):
  type
    struct_MKFS_PARM* = struct_MKFS_PARM_570426674
else:
  static :
    hint("Declaration of " & "struct_MKFS_PARM" &
        " already exists, not redeclaring")
when not declared(BYTE):
  type
    BYTE* = BYTE_570426638
else:
  static :
    hint("Declaration of " & "BYTE" & " already exists, not redeclaring")
when not declared(DWORD):
  type
    DWORD* = DWORD_570426642
else:
  static :
    hint("Declaration of " & "DWORD" & " already exists, not redeclaring")
when not declared(FRESULT):
  type
    FRESULT* = FRESULT_570426680
else:
  static :
    hint("Declaration of " & "FRESULT" & " already exists, not redeclaring")
when not declared(QWORD):
  type
    QWORD* = QWORD_570426644
else:
  static :
    hint("Declaration of " & "QWORD" & " already exists, not redeclaring")
when not declared(TCHAR):
  type
    TCHAR* = TCHAR_570426652
else:
  static :
    hint("Declaration of " & "TCHAR" & " already exists, not redeclaring")
when not declared(struct_FFOBJID):
  type
    struct_FFOBJID* = struct_FFOBJID_570426658
else:
  static :
    hint("Declaration of " & "struct_FFOBJID" &
        " already exists, not redeclaring")
when not declared(FATFS):
  type
    FATFS* = FATFS_570426656
else:
  static :
    hint("Declaration of " & "FATFS" & " already exists, not redeclaring")
when not declared(enum_FRESULT):
  type
    enum_FRESULT* = enum_FRESULT_570426678
else:
  static :
    hint("Declaration of " & "enum_FRESULT" & " already exists, not redeclaring")
when not declared(FFOBJID):
  type
    FFOBJID* = FFOBJID_570426660
else:
  static :
    hint("Declaration of " & "FFOBJID" & " already exists, not redeclaring")
when not declared(LBA_t):
  type
    LBA_t* = LBA_t_570426650
else:
  static :
    hint("Declaration of " & "LBA_t" & " already exists, not redeclaring")
when not declared(struct_DIR):
  type
    struct_DIR* = struct_DIR_570426666
else:
  static :
    hint("Declaration of " & "struct_DIR" & " already exists, not redeclaring")
when not declared(MKFS_PARM):
  type
    MKFS_PARM* = MKFS_PARM_570426676
else:
  static :
    hint("Declaration of " & "MKFS_PARM" & " already exists, not redeclaring")
when not declared(struct_FATFS):
  type
    struct_FATFS* = struct_FATFS_570426654
else:
  static :
    hint("Declaration of " & "struct_FATFS" & " already exists, not redeclaring")
when not declared(UINT):
  type
    UINT* = UINT_570426636
else:
  static :
    hint("Declaration of " & "UINT" & " already exists, not redeclaring")
when not declared(FILINFO):
  type
    FILINFO* = FILINFO_570426672
else:
  static :
    hint("Declaration of " & "FILINFO" & " already exists, not redeclaring")
when not declared(WORD):
  type
    WORD* = WORD_570426640
else:
  static :
    hint("Declaration of " & "WORD" & " already exists, not redeclaring")
when not declared(DIR):
  type
    DIR* = DIR_570426668
else:
  static :
    hint("Declaration of " & "DIR" & " already exists, not redeclaring")
when not declared(struct_FIL):
  type
    struct_FIL* = struct_FIL_570426662
else:
  static :
    hint("Declaration of " & "struct_FIL" & " already exists, not redeclaring")
when not declared(MAX_ITEMS):
  when 64 is static:
    const
      MAX_ITEMS* = 64        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/api.h:4:9
  else:
    let MAX_ITEMS* = 64      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/api.h:4:9
else:
  static :
    hint("Declaration of " & "MAX_ITEMS" & " already exists, not redeclaring")
when not declared(MAX_LINE_LEN):
  when 320 is static:
    const
      MAX_LINE_LEN* = 320    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/api.h:5:9
  else:
    let MAX_LINE_LEN* = 320  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/api.h:5:9
else:
  static :
    hint("Declaration of " & "MAX_LINE_LEN" & " already exists, not redeclaring")
when not declared(STRINGS_MAX_TOKENS):
  when 33 is static:
    const
      STRINGS_MAX_TOKENS* = 33 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/strings_lib.h:8:9
  else:
    let STRINGS_MAX_TOKENS* = 33 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/strings_lib.h:8:9
else:
  static :
    hint("Declaration of " & "STRINGS_MAX_TOKENS" &
        " already exists, not redeclaring")
when not declared(FF_DEFINED):
  when 80386 is static:
    const
      FF_DEFINED* = 80386    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:23:9
  else:
    let FF_DEFINED* = 80386  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:23:9
else:
  static :
    hint("Declaration of " & "FF_DEFINED" & " already exists, not redeclaring")
when not declared(FFCONF_DEF):
  when 80386 is static:
    const
      FFCONF_DEF* = 80386    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:5:9
  else:
    let FFCONF_DEF* = 80386  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:5:9
else:
  static :
    hint("Declaration of " & "FFCONF_DEF" & " already exists, not redeclaring")
when not declared(FF_FS_READONLY):
  when 0 is static:
    const
      FF_FS_READONLY* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:15:9
  else:
    let FF_FS_READONLY* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:15:9
else:
  static :
    hint("Declaration of " & "FF_FS_READONLY" &
        " already exists, not redeclaring")
when not declared(FF_FS_MINIMIZE):
  when 0 is static:
    const
      FF_FS_MINIMIZE* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:22:9
  else:
    let FF_FS_MINIMIZE* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:22:9
else:
  static :
    hint("Declaration of " & "FF_FS_MINIMIZE" &
        " already exists, not redeclaring")
when not declared(FF_USE_FIND):
  when 0 is static:
    const
      FF_USE_FIND* = 0       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:32:9
  else:
    let FF_USE_FIND* = 0     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:32:9
else:
  static :
    hint("Declaration of " & "FF_USE_FIND" & " already exists, not redeclaring")
when not declared(FF_USE_MKFS):
  when 0 is static:
    const
      FF_USE_MKFS* = 0       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:37:9
  else:
    let FF_USE_MKFS* = 0     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:37:9
else:
  static :
    hint("Declaration of " & "FF_USE_MKFS" & " already exists, not redeclaring")
when not declared(FF_USE_FASTSEEK):
  when 0 is static:
    const
      FF_USE_FASTSEEK* = 0   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:41:9
  else:
    let FF_USE_FASTSEEK* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:41:9
else:
  static :
    hint("Declaration of " & "FF_USE_FASTSEEK" &
        " already exists, not redeclaring")
when not declared(FF_USE_EXPAND):
  when 0 is static:
    const
      FF_USE_EXPAND* = 0     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:45:9
  else:
    let FF_USE_EXPAND* = 0   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:45:9
else:
  static :
    hint("Declaration of " & "FF_USE_EXPAND" &
        " already exists, not redeclaring")
when not declared(FF_USE_CHMOD):
  when 0 is static:
    const
      FF_USE_CHMOD* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:49:9
  else:
    let FF_USE_CHMOD* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:49:9
else:
  static :
    hint("Declaration of " & "FF_USE_CHMOD" & " already exists, not redeclaring")
when not declared(FF_USE_LABEL):
  when 0 is static:
    const
      FF_USE_LABEL* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:54:9
  else:
    let FF_USE_LABEL* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:54:9
else:
  static :
    hint("Declaration of " & "FF_USE_LABEL" & " already exists, not redeclaring")
when not declared(FF_USE_FORWARD):
  when 0 is static:
    const
      FF_USE_FORWARD* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:59:9
  else:
    let FF_USE_FORWARD* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:59:9
else:
  static :
    hint("Declaration of " & "FF_USE_FORWARD" &
        " already exists, not redeclaring")
when not declared(FF_USE_STRFUNC):
  when 0 is static:
    const
      FF_USE_STRFUNC* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:63:9
  else:
    let FF_USE_STRFUNC* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:63:9
else:
  static :
    hint("Declaration of " & "FF_USE_STRFUNC" &
        " already exists, not redeclaring")
when not declared(FF_PRINT_LLI):
  when 0 is static:
    const
      FF_PRINT_LLI* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:64:9
  else:
    let FF_PRINT_LLI* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:64:9
else:
  static :
    hint("Declaration of " & "FF_PRINT_LLI" & " already exists, not redeclaring")
when not declared(FF_PRINT_FLOAT):
  when 0 is static:
    const
      FF_PRINT_FLOAT* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:65:9
  else:
    let FF_PRINT_FLOAT* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:65:9
else:
  static :
    hint("Declaration of " & "FF_PRINT_FLOAT" &
        " already exists, not redeclaring")
when not declared(FF_STRF_ENCODE):
  when 0 is static:
    const
      FF_STRF_ENCODE* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:66:9
  else:
    let FF_STRF_ENCODE* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:66:9
else:
  static :
    hint("Declaration of " & "FF_STRF_ENCODE" &
        " already exists, not redeclaring")
when not declared(FF_CODE_PAGE):
  when 437 is static:
    const
      FF_CODE_PAGE* = 437    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:91:9
  else:
    let FF_CODE_PAGE* = 437  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:91:9
else:
  static :
    hint("Declaration of " & "FF_CODE_PAGE" & " already exists, not redeclaring")
when not declared(FF_USE_LFN):
  when 0 is static:
    const
      FF_USE_LFN* = 0        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:120:9
  else:
    let FF_USE_LFN* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:120:9
else:
  static :
    hint("Declaration of " & "FF_USE_LFN" & " already exists, not redeclaring")
when not declared(FF_MAX_LFN):
  when 255 is static:
    const
      FF_MAX_LFN* = 255      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:121:9
  else:
    let FF_MAX_LFN* = 255    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:121:9
else:
  static :
    hint("Declaration of " & "FF_MAX_LFN" & " already exists, not redeclaring")
when not declared(FF_LFN_UNICODE):
  when 0 is static:
    const
      FF_LFN_UNICODE* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:140:9
  else:
    let FF_LFN_UNICODE* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:140:9
else:
  static :
    hint("Declaration of " & "FF_LFN_UNICODE" &
        " already exists, not redeclaring")
when not declared(FF_LFN_BUF):
  when 255 is static:
    const
      FF_LFN_BUF* = 255      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:152:9
  else:
    let FF_LFN_BUF* = 255    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:152:9
else:
  static :
    hint("Declaration of " & "FF_LFN_BUF" & " already exists, not redeclaring")
when not declared(FF_SFN_BUF):
  when 12 is static:
    const
      FF_SFN_BUF* = 12       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:153:9
  else:
    let FF_SFN_BUF* = 12     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:153:9
else:
  static :
    hint("Declaration of " & "FF_SFN_BUF" & " already exists, not redeclaring")
when not declared(FF_FS_RPATH):
  when 2 is static:
    const
      FF_FS_RPATH* = 2       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:160:9
  else:
    let FF_FS_RPATH* = 2     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:160:9
else:
  static :
    hint("Declaration of " & "FF_FS_RPATH" & " already exists, not redeclaring")
when not declared(FF_PATH_DEPTH):
  when 10 is static:
    const
      FF_PATH_DEPTH* = 10    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:169:9
  else:
    let FF_PATH_DEPTH* = 10  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:169:9
else:
  static :
    hint("Declaration of " & "FF_PATH_DEPTH" &
        " already exists, not redeclaring")
when not declared(FF_VOLUMES):
  when 1 is static:
    const
      FF_VOLUMES* = 1        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:185:9
  else:
    let FF_VOLUMES* = 1      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:185:9
else:
  static :
    hint("Declaration of " & "FF_VOLUMES" & " already exists, not redeclaring")
when not declared(FF_STR_VOLUME_ID):
  when 0 is static:
    const
      FF_STR_VOLUME_ID* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:189:9
  else:
    let FF_STR_VOLUME_ID* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:189:9
else:
  static :
    hint("Declaration of " & "FF_STR_VOLUME_ID" &
        " already exists, not redeclaring")
when not declared(FF_VOLUME_STRS):
  when "RAM\",\"NAND\",\"CF\",\"SD\",\"SD2\",\"USB\",\"USB2\",\"USB3" is static:
    const
      FF_VOLUME_STRS* = "RAM\",\"NAND\",\"CF\",\"SD\",\"SD2\",\"USB\",\"USB2\",\"USB3" ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:190:9
  else:
    let FF_VOLUME_STRS* = "RAM\",\"NAND\",\"CF\",\"SD\",\"SD2\",\"USB\",\"USB2\",\"USB3" ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:190:9
else:
  static :
    hint("Declaration of " & "FF_VOLUME_STRS" &
        " already exists, not redeclaring")
when not declared(FF_MULTI_PARTITION):
  when 0 is static:
    const
      FF_MULTI_PARTITION* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:203:9
  else:
    let FF_MULTI_PARTITION* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:203:9
else:
  static :
    hint("Declaration of " & "FF_MULTI_PARTITION" &
        " already exists, not redeclaring")
when not declared(FF_MIN_SS):
  when 512 is static:
    const
      FF_MIN_SS* = 512       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:212:9
  else:
    let FF_MIN_SS* = 512     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:212:9
else:
  static :
    hint("Declaration of " & "FF_MIN_SS" & " already exists, not redeclaring")
when not declared(FF_MAX_SS):
  when 512 is static:
    const
      FF_MAX_SS* = 512       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:213:9
  else:
    let FF_MAX_SS* = 512     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:213:9
else:
  static :
    hint("Declaration of " & "FF_MAX_SS" & " already exists, not redeclaring")
when not declared(FF_LBA64):
  when 0 is static:
    const
      FF_LBA64* = 0          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:222:9
  else:
    let FF_LBA64* = 0        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:222:9
else:
  static :
    hint("Declaration of " & "FF_LBA64" & " already exists, not redeclaring")
when not declared(FF_MIN_GPT):
  when 268435456 is static:
    const
      FF_MIN_GPT* = 268435456 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:227:9
  else:
    let FF_MIN_GPT* = 268435456 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:227:9
else:
  static :
    hint("Declaration of " & "FF_MIN_GPT" & " already exists, not redeclaring")
when not declared(FF_USE_TRIM):
  when 0 is static:
    const
      FF_USE_TRIM* = 0       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:232:9
  else:
    let FF_USE_TRIM* = 0     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:232:9
else:
  static :
    hint("Declaration of " & "FF_USE_TRIM" & " already exists, not redeclaring")
when not declared(FF_FS_TINY):
  when 0 is static:
    const
      FF_FS_TINY* = 0        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:243:9
  else:
    let FF_FS_TINY* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:243:9
else:
  static :
    hint("Declaration of " & "FF_FS_TINY" & " already exists, not redeclaring")
when not declared(FF_FS_EXFAT):
  when 0 is static:
    const
      FF_FS_EXFAT* = 0       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:250:9
  else:
    let FF_FS_EXFAT* = 0     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:250:9
else:
  static :
    hint("Declaration of " & "FF_FS_EXFAT" & " already exists, not redeclaring")
when not declared(FF_FS_NORTC):
  when 1 is static:
    const
      FF_FS_NORTC* = 1       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:256:9
  else:
    let FF_FS_NORTC* = 1     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:256:9
else:
  static :
    hint("Declaration of " & "FF_FS_NORTC" & " already exists, not redeclaring")
when not declared(FF_NORTC_MON):
  when 1 is static:
    const
      FF_NORTC_MON* = 1      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:257:9
  else:
    let FF_NORTC_MON* = 1    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:257:9
else:
  static :
    hint("Declaration of " & "FF_NORTC_MON" & " already exists, not redeclaring")
when not declared(FF_NORTC_MDAY):
  when 1 is static:
    const
      FF_NORTC_MDAY* = 1     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:258:9
  else:
    let FF_NORTC_MDAY* = 1   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:258:9
else:
  static :
    hint("Declaration of " & "FF_NORTC_MDAY" &
        " already exists, not redeclaring")
when not declared(FF_NORTC_YEAR):
  when 2026 is static:
    const
      FF_NORTC_YEAR* = 2026  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:259:9
  else:
    let FF_NORTC_YEAR* = 2026 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:259:9
else:
  static :
    hint("Declaration of " & "FF_NORTC_YEAR" &
        " already exists, not redeclaring")
when not declared(FF_FS_CRTIME):
  when 0 is static:
    const
      FF_FS_CRTIME* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:270:9
  else:
    let FF_FS_CRTIME* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:270:9
else:
  static :
    hint("Declaration of " & "FF_FS_CRTIME" & " already exists, not redeclaring")
when not declared(FF_FS_NOFSINFO):
  when 0 is static:
    const
      FF_FS_NOFSINFO* = 0    ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:275:9
  else:
    let FF_FS_NOFSINFO* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:275:9
else:
  static :
    hint("Declaration of " & "FF_FS_NOFSINFO" &
        " already exists, not redeclaring")
when not declared(FF_FS_LOCK):
  when 0 is static:
    const
      FF_FS_LOCK* = 0        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:287:9
  else:
    let FF_FS_LOCK* = 0      ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:287:9
else:
  static :
    hint("Declaration of " & "FF_FS_LOCK" & " already exists, not redeclaring")
when not declared(FF_FS_REENTRANT):
  when 0 is static:
    const
      FF_FS_REENTRANT* = 0   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:299:9
  else:
    let FF_FS_REENTRANT* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:299:9
else:
  static :
    hint("Declaration of " & "FF_FS_REENTRANT" &
        " already exists, not redeclaring")
when not declared(FF_FS_TIMEOUT):
  when 1000 is static:
    const
      FF_FS_TIMEOUT* = 1000  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:300:9
  else:
    let FF_FS_TIMEOUT* = 1000 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ffconf.h:300:9
else:
  static :
    hint("Declaration of " & "FF_FS_TIMEOUT" &
        " already exists, not redeclaring")
when not declared(FF_INTDEF):
  when 2 is static:
    const
      FF_INTDEF* = 2         ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:48:9
  else:
    let FF_INTDEF* = 2       ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:48:9
else:
  static :
    hint("Declaration of " & "FF_INTDEF" & " already exists, not redeclaring")
when not declared(FA_READ):
  when 1 is static:
    const
      FA_READ* = 1           ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:412:9
  else:
    let FA_READ* = 1         ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:412:9
else:
  static :
    hint("Declaration of " & "FA_READ" & " already exists, not redeclaring")
when not declared(FA_WRITE):
  when 2 is static:
    const
      FA_WRITE* = 2          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:413:9
  else:
    let FA_WRITE* = 2        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:413:9
else:
  static :
    hint("Declaration of " & "FA_WRITE" & " already exists, not redeclaring")
when not declared(FA_OPEN_EXISTING):
  when 0 is static:
    const
      FA_OPEN_EXISTING* = 0  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:414:9
  else:
    let FA_OPEN_EXISTING* = 0 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:414:9
else:
  static :
    hint("Declaration of " & "FA_OPEN_EXISTING" &
        " already exists, not redeclaring")
when not declared(FA_CREATE_NEW):
  when 4 is static:
    const
      FA_CREATE_NEW* = 4     ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:415:9
  else:
    let FA_CREATE_NEW* = 4   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:415:9
else:
  static :
    hint("Declaration of " & "FA_CREATE_NEW" &
        " already exists, not redeclaring")
when not declared(FA_CREATE_ALWAYS):
  when 8 is static:
    const
      FA_CREATE_ALWAYS* = 8  ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:416:9
  else:
    let FA_CREATE_ALWAYS* = 8 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:416:9
else:
  static :
    hint("Declaration of " & "FA_CREATE_ALWAYS" &
        " already exists, not redeclaring")
when not declared(FA_OPEN_ALWAYS):
  when 16 is static:
    const
      FA_OPEN_ALWAYS* = 16   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:417:9
  else:
    let FA_OPEN_ALWAYS* = 16 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:417:9
else:
  static :
    hint("Declaration of " & "FA_OPEN_ALWAYS" &
        " already exists, not redeclaring")
when not declared(FA_OPEN_APPEND):
  when 48 is static:
    const
      FA_OPEN_APPEND* = 48   ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:418:9
  else:
    let FA_OPEN_APPEND* = 48 ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:418:9
else:
  static :
    hint("Declaration of " & "FA_OPEN_APPEND" &
        " already exists, not redeclaring")
when not declared(FM_FAT):
  when 1 is static:
    const
      FM_FAT* = 1            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:424:9
  else:
    let FM_FAT* = 1          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:424:9
else:
  static :
    hint("Declaration of " & "FM_FAT" & " already exists, not redeclaring")
when not declared(FM_FAT32):
  when 2 is static:
    const
      FM_FAT32* = 2          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:425:9
  else:
    let FM_FAT32* = 2        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:425:9
else:
  static :
    hint("Declaration of " & "FM_FAT32" & " already exists, not redeclaring")
when not declared(FM_EXFAT):
  when 4 is static:
    const
      FM_EXFAT* = 4          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:426:9
  else:
    let FM_EXFAT* = 4        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:426:9
else:
  static :
    hint("Declaration of " & "FM_EXFAT" & " already exists, not redeclaring")
when not declared(FM_ANY):
  when 7 is static:
    const
      FM_ANY* = 7            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:427:9
  else:
    let FM_ANY* = 7          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:427:9
else:
  static :
    hint("Declaration of " & "FM_ANY" & " already exists, not redeclaring")
when not declared(FM_SFD):
  when 8 is static:
    const
      FM_SFD* = 8            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:428:9
  else:
    let FM_SFD* = 8          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:428:9
else:
  static :
    hint("Declaration of " & "FM_SFD" & " already exists, not redeclaring")
when not declared(FS_FAT12):
  when 1 is static:
    const
      FS_FAT12* = 1          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:431:9
  else:
    let FS_FAT12* = 1        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:431:9
else:
  static :
    hint("Declaration of " & "FS_FAT12" & " already exists, not redeclaring")
when not declared(FS_FAT16):
  when 2 is static:
    const
      FS_FAT16* = 2          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:432:9
  else:
    let FS_FAT16* = 2        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:432:9
else:
  static :
    hint("Declaration of " & "FS_FAT16" & " already exists, not redeclaring")
when not declared(FS_FAT32):
  when 3 is static:
    const
      FS_FAT32* = 3          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:433:9
  else:
    let FS_FAT32* = 3        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:433:9
else:
  static :
    hint("Declaration of " & "FS_FAT32" & " already exists, not redeclaring")
when not declared(FS_EXFAT):
  when 4 is static:
    const
      FS_EXFAT* = 4          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:434:9
  else:
    let FS_EXFAT* = 4        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:434:9
else:
  static :
    hint("Declaration of " & "FS_EXFAT" & " already exists, not redeclaring")
when not declared(AM_RDO):
  when 1 is static:
    const
      AM_RDO* = 1            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:437:9
  else:
    let AM_RDO* = 1          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:437:9
else:
  static :
    hint("Declaration of " & "AM_RDO" & " already exists, not redeclaring")
when not declared(AM_HID):
  when 2 is static:
    const
      AM_HID* = 2            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:438:9
  else:
    let AM_HID* = 2          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:438:9
else:
  static :
    hint("Declaration of " & "AM_HID" & " already exists, not redeclaring")
when not declared(AM_SYS):
  when 4 is static:
    const
      AM_SYS* = 4            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:439:9
  else:
    let AM_SYS* = 4          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:439:9
else:
  static :
    hint("Declaration of " & "AM_SYS" & " already exists, not redeclaring")
when not declared(AM_DIR):
  when 16 is static:
    const
      AM_DIR* = 16           ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:440:9
  else:
    let AM_DIR* = 16         ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:440:9
else:
  static :
    hint("Declaration of " & "AM_DIR" & " already exists, not redeclaring")
when not declared(AM_ARC):
  when 32 is static:
    const
      AM_ARC* = 32           ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:441:9
  else:
    let AM_ARC* = 32         ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/fatfs/ff.h:441:9
else:
  static :
    hint("Declaration of " & "AM_ARC" & " already exists, not redeclaring")
when not declared(bool):
  when int is typedesc:
    type
      bool* = int            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:3:9
  else:
    when int is static:
      const
        bool* = int          ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:3:9
    else:
      let bool* = int        ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:3:9
else:
  static :
    hint("Declaration of " & "bool" & " already exists, not redeclaring")
when not declared(true):
  when 1 is static:
    const
      true* = 1              ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:4:9
  else:
    let true* = 1            ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:4:9
else:
  static :
    hint("Declaration of " & "true" & " already exists, not redeclaring")
when not declared(false):
  when 0 is static:
    const
      false* = 0             ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:5:9
  else:
    let false* = 0           ## Generated based on /home/therealpchol/projects/c/NotALinux/libc/stdbool.h:5:9
else:
  static :
    hint("Declaration of " & "false" & " already exists, not redeclaring")
when not declared(strings_trim_space):
  proc strings_trim_space*(str: cstring): cstring {.cdecl,
      importc: "strings_trim_space".}
else:
  static :
    hint("Declaration of " & "strings_trim_space" &
        " already exists, not redeclaring")
when not declared(strings_split):
  proc strings_split*(str: cstring; sep: cschar; out_count: ptr cint): ptr cstring {.
      cdecl, importc: "strings_split".}
else:
  static :
    hint("Declaration of " & "strings_split" &
        " already exists, not redeclaring")
when not declared(strings_has_prefix):
  proc strings_has_prefix*(str: cstring; prefix: cstring): cint {.cdecl,
      importc: "strings_has_prefix".}
else:
  static :
    hint("Declaration of " & "strings_has_prefix" &
        " already exists, not redeclaring")
when not declared(strings_has_suffix):
  proc strings_has_suffix*(str: cstring; suffix: cstring): cint {.cdecl,
      importc: "strings_has_suffix".}
else:
  static :
    hint("Declaration of " & "strings_has_suffix" &
        " already exists, not redeclaring")
when not declared(str_to_int):
  proc str_to_int*(str: cstring): cint {.cdecl, importc: "str_to_int".}
else:
  static :
    hint("Declaration of " & "str_to_int" & " already exists, not redeclaring")
when not declared(int_to_str):
  proc int_to_str*(num: cint; buf: cstring): void {.cdecl, importc: "int_to_str".}
else:
  static :
    hint("Declaration of " & "int_to_str" & " already exists, not redeclaring")
when not declared(execute_line):
  proc execute_line*(line: cstring): cint {.cdecl, importc: "execute_line".}
else:
  static :
    hint("Declaration of " & "execute_line" & " already exists, not redeclaring")
when not declared(randint):
  proc randint*(a: cuint; b: cuint): cuint {.cdecl, importc: "randint".}
else:
  static :
    hint("Declaration of " & "randint" & " already exists, not redeclaring")
when not declared(seed):
  proc seed*(s: ptr cuint): cuint {.cdecl, importc: "seed".}
else:
  static :
    hint("Declaration of " & "seed" & " already exists, not redeclaring")
when not declared(f_open):
  proc f_open*(fp: ptr FIL_570426665; path: cstring; mode: BYTE_570426639): FRESULT_570426681 {.
      cdecl, importc: "f_open".}
else:
  static :
    hint("Declaration of " & "f_open" & " already exists, not redeclaring")
when not declared(f_close):
  proc f_close*(fp: ptr FIL_570426665): FRESULT_570426681 {.cdecl,
      importc: "f_close".}
else:
  static :
    hint("Declaration of " & "f_close" & " already exists, not redeclaring")
when not declared(f_read):
  proc f_read*(fp: ptr FIL_570426665; buff: pointer; btr: UINT_570426637;
               br: ptr UINT_570426637): FRESULT_570426681 {.cdecl,
      importc: "f_read".}
else:
  static :
    hint("Declaration of " & "f_read" & " already exists, not redeclaring")
when not declared(f_write):
  proc f_write*(fp: ptr FIL_570426665; buff: pointer; btw: UINT_570426637;
                bw: ptr UINT_570426637): FRESULT_570426681 {.cdecl,
      importc: "f_write".}
else:
  static :
    hint("Declaration of " & "f_write" & " already exists, not redeclaring")
when not declared(f_lseek):
  proc f_lseek*(fp: ptr FIL_570426665; ofs: FSIZE_t_570426649): FRESULT_570426681 {.
      cdecl, importc: "f_lseek".}
else:
  static :
    hint("Declaration of " & "f_lseek" & " already exists, not redeclaring")
when not declared(f_truncate):
  proc f_truncate*(fp: ptr FIL_570426665): FRESULT_570426681 {.cdecl,
      importc: "f_truncate".}
else:
  static :
    hint("Declaration of " & "f_truncate" & " already exists, not redeclaring")
when not declared(f_sync):
  proc f_sync*(fp: ptr FIL_570426665): FRESULT_570426681 {.cdecl,
      importc: "f_sync".}
else:
  static :
    hint("Declaration of " & "f_sync" & " already exists, not redeclaring")
when not declared(f_opendir):
  proc f_opendir*(dp: ptr DIR_570426669; path: cstring): FRESULT_570426681 {.
      cdecl, importc: "f_opendir".}
else:
  static :
    hint("Declaration of " & "f_opendir" & " already exists, not redeclaring")
when not declared(f_closedir):
  proc f_closedir*(dp: ptr DIR_570426669): FRESULT_570426681 {.cdecl,
      importc: "f_closedir".}
else:
  static :
    hint("Declaration of " & "f_closedir" & " already exists, not redeclaring")
when not declared(f_readdir):
  proc f_readdir*(dp: ptr DIR_570426669; fno: ptr FILINFO_570426673): FRESULT_570426681 {.
      cdecl, importc: "f_readdir".}
else:
  static :
    hint("Declaration of " & "f_readdir" & " already exists, not redeclaring")
when not declared(f_findfirst):
  proc f_findfirst*(dp: ptr DIR_570426669; fno: ptr FILINFO_570426673;
                    path: cstring; pattern: cstring): FRESULT_570426681 {.cdecl,
      importc: "f_findfirst".}
else:
  static :
    hint("Declaration of " & "f_findfirst" & " already exists, not redeclaring")
when not declared(f_findnext):
  proc f_findnext*(dp: ptr DIR_570426669; fno: ptr FILINFO_570426673): FRESULT_570426681 {.
      cdecl, importc: "f_findnext".}
else:
  static :
    hint("Declaration of " & "f_findnext" & " already exists, not redeclaring")
when not declared(f_mkdir):
  proc f_mkdir*(path: cstring): FRESULT_570426681 {.cdecl, importc: "f_mkdir".}
else:
  static :
    hint("Declaration of " & "f_mkdir" & " already exists, not redeclaring")
when not declared(f_unlink):
  proc f_unlink*(path: cstring): FRESULT_570426681 {.cdecl, importc: "f_unlink".}
else:
  static :
    hint("Declaration of " & "f_unlink" & " already exists, not redeclaring")
when not declared(f_rename):
  proc f_rename*(path_old: cstring; path_new: cstring): FRESULT_570426681 {.
      cdecl, importc: "f_rename".}
else:
  static :
    hint("Declaration of " & "f_rename" & " already exists, not redeclaring")
when not declared(f_stat):
  proc f_stat*(path: cstring; fno: ptr FILINFO_570426673): FRESULT_570426681 {.
      cdecl, importc: "f_stat".}
else:
  static :
    hint("Declaration of " & "f_stat" & " already exists, not redeclaring")
when not declared(f_chmod):
  proc f_chmod*(path: cstring; attr: BYTE_570426639; mask: BYTE_570426639): FRESULT_570426681 {.
      cdecl, importc: "f_chmod".}
else:
  static :
    hint("Declaration of " & "f_chmod" & " already exists, not redeclaring")
when not declared(f_utime):
  proc f_utime*(path: cstring; fno: ptr FILINFO_570426673): FRESULT_570426681 {.
      cdecl, importc: "f_utime".}
else:
  static :
    hint("Declaration of " & "f_utime" & " already exists, not redeclaring")
when not declared(f_chdir):
  proc f_chdir*(path: cstring): FRESULT_570426681 {.cdecl, importc: "f_chdir".}
else:
  static :
    hint("Declaration of " & "f_chdir" & " already exists, not redeclaring")
when not declared(f_chdrive):
  proc f_chdrive*(path: cstring): FRESULT_570426681 {.cdecl,
      importc: "f_chdrive".}
else:
  static :
    hint("Declaration of " & "f_chdrive" & " already exists, not redeclaring")
when not declared(f_getcwd):
  proc f_getcwd*(buff: cstring; len: UINT_570426637): FRESULT_570426681 {.cdecl,
      importc: "f_getcwd".}
else:
  static :
    hint("Declaration of " & "f_getcwd" & " already exists, not redeclaring")
when not declared(f_getfree):
  proc f_getfree*(path: cstring; nclst: ptr DWORD_570426643;
                  fatfs: ptr ptr FATFS_570426657): FRESULT_570426681 {.cdecl,
      importc: "f_getfree".}
else:
  static :
    hint("Declaration of " & "f_getfree" & " already exists, not redeclaring")
when not declared(f_getlabel):
  proc f_getlabel*(path: cstring; label: cstring; vsn: ptr DWORD_570426643): FRESULT_570426681 {.
      cdecl, importc: "f_getlabel".}
else:
  static :
    hint("Declaration of " & "f_getlabel" & " already exists, not redeclaring")
when not declared(f_setlabel):
  proc f_setlabel*(label: cstring): FRESULT_570426681 {.cdecl,
      importc: "f_setlabel".}
else:
  static :
    hint("Declaration of " & "f_setlabel" & " already exists, not redeclaring")
when not declared(f_forward):
  proc f_forward*(fp: ptr FIL_570426665;
                  func_arg: proc (a0: ptr BYTE_570426639; a1: UINT_570426637): UINT_570426637 {.
      cdecl.}; btf: UINT_570426637; bf: ptr UINT_570426637): FRESULT_570426681 {.
      cdecl, importc: "f_forward".}
else:
  static :
    hint("Declaration of " & "f_forward" & " already exists, not redeclaring")
when not declared(f_expand):
  proc f_expand*(fp: ptr FIL_570426665; fsz: FSIZE_t_570426649; opt: BYTE_570426639): FRESULT_570426681 {.
      cdecl, importc: "f_expand".}
else:
  static :
    hint("Declaration of " & "f_expand" & " already exists, not redeclaring")
when not declared(f_mount):
  proc f_mount*(fs: ptr FATFS_570426657; path: cstring; opt: BYTE_570426639): FRESULT_570426681 {.
      cdecl, importc: "f_mount".}
else:
  static :
    hint("Declaration of " & "f_mount" & " already exists, not redeclaring")
when not declared(f_mkfs):
  proc f_mkfs*(path: cstring; opt: ptr MKFS_PARM_570426677; work: pointer;
               len: UINT_570426637): FRESULT_570426681 {.cdecl,
      importc: "f_mkfs".}
else:
  static :
    hint("Declaration of " & "f_mkfs" & " already exists, not redeclaring")
when not declared(f_fdisk):
  proc f_fdisk*(pdrv: BYTE_570426639; ptbl: ptr UncheckedArray[LBA_t_570426651];
                work: pointer): FRESULT_570426681 {.cdecl, importc: "f_fdisk".}
else:
  static :
    hint("Declaration of " & "f_fdisk" & " already exists, not redeclaring")
when not declared(f_setcp):
  proc f_setcp*(cp: WORD_570426641): FRESULT_570426681 {.cdecl,
      importc: "f_setcp".}
else:
  static :
    hint("Declaration of " & "f_setcp" & " already exists, not redeclaring")
when not declared(f_putc):
  proc f_putc*(c: TCHAR_570426653; fp: ptr FIL_570426665): cint {.cdecl,
      importc: "f_putc".}
else:
  static :
    hint("Declaration of " & "f_putc" & " already exists, not redeclaring")
when not declared(f_puts):
  proc f_puts*(str: cstring; cp: ptr FIL_570426665): cint {.cdecl,
      importc: "f_puts".}
else:
  static :
    hint("Declaration of " & "f_puts" & " already exists, not redeclaring")
when not declared(f_printf):
  proc f_printf*(fp: ptr FIL_570426665; str: cstring): cint {.cdecl, varargs,
      importc: "f_printf".}
else:
  static :
    hint("Declaration of " & "f_printf" & " already exists, not redeclaring")
when not declared(f_gets):
  proc f_gets*(buff: cstring; len: cint; fp: ptr FIL_570426665): cstring {.
      cdecl, importc: "f_gets".}
else:
  static :
    hint("Declaration of " & "f_gets" & " already exists, not redeclaring")
when not declared(list_directory):
  proc list_directory*(path: cstring; list: pointer): cint {.cdecl,
      importc: "list_directory".}
else:
  static :
    hint("Declaration of " & "list_directory" &
        " already exists, not redeclaring")
when not declared(mkdir):
  proc mkdir*(dir: cstring): cint {.cdecl, importc: "mkdir".}
else:
  static :
    hint("Declaration of " & "mkdir" & " already exists, not redeclaring")
when not declared(chdir):
  proc chdir*(dir: cstring): cint {.cdecl, importc: "chdir".}
else:
  static :
    hint("Declaration of " & "chdir" & " already exists, not redeclaring")
when not declared(file_exists):
  proc file_exists*(path: cstring): cint {.cdecl, importc: "file_exists".}
else:
  static :
    hint("Declaration of " & "file_exists" & " already exists, not redeclaring")
when not declared(create_file):
  proc create_file*(path: cstring): cint {.cdecl, importc: "create_file".}
else:
  static :
    hint("Declaration of " & "create_file" & " already exists, not redeclaring")
when not declared(read_file):
  proc read_file*(path: cstring; buf: cstring; bufsize: cuint;
                  out_len: ptr cuint): cint {.cdecl, importc: "read_file".}
else:
  static :
    hint("Declaration of " & "read_file" & " already exists, not redeclaring")
when not declared(write_file):
  proc write_file*(path: cstring; buf: cstring; len: cuint): cint {.cdecl,
      importc: "write_file".}
else:
  static :
    hint("Declaration of " & "write_file" & " already exists, not redeclaring")
when not declared(run):
  proc run*(path: cstring): cint {.cdecl, importc: "run".}
else:
  static :
    hint("Declaration of " & "run" & " already exists, not redeclaring")
when not declared(build_date):
  var build_date* {.importc: "build_date".}: ptr UncheckedArray[cschar]
else:
  static :
    hint("Declaration of " & "build_date" & " already exists, not redeclaring")
when not declared(build_time):
  var build_time* {.importc: "build_time".}: ptr UncheckedArray[cschar]
else:
  static :
    hint("Declaration of " & "build_time" & " already exists, not redeclaring")
when not declared(os_version):
  var os_version* {.importc: "os_version".}: ptr UncheckedArray[cschar]
else:
  static :
    hint("Declaration of " & "os_version" & " already exists, not redeclaring")
when not declared(root_fat):
  var root_fat* {.importc: "root_fat".}: FATFS_570426657
else:
  static :
    hint("Declaration of " & "root_fat" & " already exists, not redeclaring")
when not declared(print):
  proc print*(a0: cstring): void {.cdecl, importc: "print".}
else:
  static :
    hint("Declaration of " & "print" & " already exists, not redeclaring")
when not declared(clear_screen):
  proc clear_screen*(): void {.cdecl, importc: "clear_screen".}
else:
  static :
    hint("Declaration of " & "clear_screen" & " already exists, not redeclaring")
when not declared(kernel_panic):
  proc kernel_panic*(code: cstring; cause: cstring): void {.cdecl,
      importc: "kernel_panic".}
else:
  static :
    hint("Declaration of " & "kernel_panic" & " already exists, not redeclaring")
when not declared(input):
  proc input*(buffer: cstring; max_len: cuint): void {.cdecl, importc: "input".}
else:
  static :
    hint("Declaration of " & "input" & " already exists, not redeclaring")
when not declared(shutdown):
  proc shutdown*(): void {.cdecl, importc: "shutdown".}
else:
  static :
    hint("Declaration of " & "shutdown" & " already exists, not redeclaring")
when not declared(reboot):
  proc reboot*(): void {.cdecl, importc: "reboot".}
else:
  static :
    hint("Declaration of " & "reboot" & " already exists, not redeclaring")
when not declared(get_free_memory_kb):
  proc get_free_memory_kb*(): cuint {.cdecl, importc: "get_free_memory_kb".}
else:
  static :
    hint("Declaration of " & "get_free_memory_kb" &
        " already exists, not redeclaring")
when not declared(print_uint):
  proc print_uint*(num: cuint): void {.cdecl, importc: "print_uint".}
else:
  static :
    hint("Declaration of " & "print_uint" & " already exists, not redeclaring")
when not declared(getch):
  proc getch*(): cuint {.cdecl, importc: "getch".}
else:
  static :
    hint("Declaration of " & "getch" & " already exists, not redeclaring")
when not declared(getTick):
  proc getTick*(): cuint {.cdecl, importc: "getTick".}
else:
  static :
    hint("Declaration of " & "getTick" & " already exists, not redeclaring")
when not declared(sleep):
  proc sleep*(seconds: cfloat): void {.cdecl, importc: "sleep".}
else:
  static :
    hint("Declaration of " & "sleep" & " already exists, not redeclaring")
when not declared(mount_drive):
  proc mount_drive*(drive: cstring): cint {.cdecl, importc: "mount_drive".}
else:
  static :
    hint("Declaration of " & "mount_drive" & " already exists, not redeclaring")
when not declared(pass):
  proc pass*(): void {.cdecl, importc: "pass".}
else:
  static :
    hint("Declaration of " & "pass" & " already exists, not redeclaring")