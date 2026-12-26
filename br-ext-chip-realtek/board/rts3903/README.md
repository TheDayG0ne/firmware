# Realtek RTS3903 (WIP)

Target: PS-Link PST-G90B / P03RT2H1N-V1.1 (RTS3903, RLX4181/Taroko MIPS32r1, 8MB SPI NOR, 64MB RAM, SC1245).

## Status

WIP skeleton only. Not buildable as-is.

## Known facts

- Stock kernel: Linux 3.10.27 (Realtek RSDK-4.8.5p1, uClibc 0.9.33), console `ttyS1,115200`.
- Boot: `sf probe; sf read 0x80xxxxxx 0x050000 0x1B0000; bootm`; root `/dev/mtdblock4 ro squashfs`.
- Flash layout: `256k(boot),64k(conf),1728k(kernel),1M(rom),2M(rootfs),3008k(ipc),64k(conf.bak)`.
- Toolchain/SDK: https://github.com/TheDayG0ne/rts3903-sdk (RSDK 4.8.5, mips-linux-uclibc, MIPS32r1).
- QEMU bring-up notes: https://github.com/OpenIPC/qemu-bench/pull/560

## Blocking

- No public RTS3903 Linux kernel source in OpenIPC/linux (vendor 3.10.27 RLX kernel needed).
- U-Boot/flash driver details and sensor driver (SC1245) integration needed.
- OpenIPC userspace should be buildable with RSDK 4.8.5 while kernel source is unavailable (vendor-kernel boot path).
