# DragonOS Roadmap

DragonOS is split into two tracks:

- `NoC`: the current 16-bit Assembly edition. This is the bootable learning OS that runs with BIOS services.
- `WithCPP`: the future C++ edition. This track needs a proper low-level ABI before it can replace or extend the Assembly kernel.

## Current milestone

- Boot from a raw disk image.
- Load the Assembly kernel at `0800h:0000h`.
- Enter VGA mode `13h`.
- Draw a basic desktop background.
- Load the window routine from disk.
- Draw simple windows, fields, and buttons.
- Show an early `dragonpkg` local repository status panel.
- Show basic driver status for keyboard, disk, mouse, and network planning.

## Package manager goal

The planned package tool is `dragonpkg`. In the 16-bit edition it should begin as an offline package index loaded from disk.

First useful commands:

- `dragonpkg list`: show packages present in the local index.
- `dragonpkg info <name>`: show package metadata.
- `dragonpkg install <name>`: copy package sectors into an installed table.
- `dragonpkg remove <name>`: mark a package as removed.

The Assembly edition now includes the first static local package index in `Hardware/package.lib`. The next step is turning that static index into data loaded from disk.

Real network downloads should wait until DragonOS has a filesystem, memory allocator, network driver, and a stable userspace/program format.

## Driver goal

The realistic order is:

1. Keyboard driver using BIOS first, then direct PS/2 controller reads.
2. Mouse driver using BIOS/PS/2.
3. Disk routines with error handling and retry support.
4. PCI device enumeration.
5. Network support for one emulated card first, such as NE2000 or RTL8139.
6. TCP/IP stack, then package downloads.

## C++ edition goal

The C++ edition should avoid the hosted C++ runtime. It needs:

- A linker script.
- A freestanding entry point.
- No exceptions and no RTTI.
- Minimal memory/string routines.
- A calling convention between Assembly boot code and C++ kernel code.
