#!/bin/bash
source config.sh

qemu-system-i386 -drive file="$OUT_IMG",format=raw,if=ide