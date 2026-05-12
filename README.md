# DragonOS

DragonOS is a minimalist experimental operating system for learning how bootloaders, kernels, BIOS routines, windows, disk access, drivers, and package managers fit together.

The project currently has two tracks:

- `NoC`: the working 16-bit Assembly edition.
- `WithCPP`: an early C++ edition scaffold for future versioning.

## Current Features

- Custom 512-byte bootloader.
- 16-bit Assembly kernel loaded at `0800h:0000h`.
- VGA mode `13h` graphics.
- Basic desktop background.
- Minimal window drawing routine loaded from disk.
- Simple fields and buttons.
- Build automation for Linux via `make`.

## Planned Features

- `dragonpkg`, a package manager inspired by `apt`.
- Basic keyboard, mouse, disk, and network drivers.
- Offline package index before real network downloads.
- Future C++ kernel track.

See [docs/ROADMAP.md](docs/ROADMAP.md) for the implementation order.

## Requirements

- NASM 2.15 or newer.
- `make`.
- `g++` for validating the C++ scaffold.
- Optional: QEMU for running the generated image.

## Build

Build the Assembly binaries, generate the raw image, and validate the C++ scaffold:

```bash
make
```

Build only the Assembly edition:

```bash
make asm
```

Generate the raw boot image:

```bash
make image
```

The generated image is:

```text
NoC/img/dragonos.img
```

## Run

If QEMU is installed:

```bash
make run
```

The existing Windows batch file is still available at:

```text
NoC/constructor.bat
```

## Disk Layout

The generated raw image uses this simple sector layout:

```text
Sector 1: bootloader.bin
Sector 2: kernel.bin
Sector 3: kernel.bin continuation
Sector 4: kernel.bin continuation
Sector 5: kernel.bin continuation
Sector 6: window.bin
```

The bootloader currently reads four kernel sectors starting at sector 2. The kernel later loads the window routine from sector 6 at `0800h:1000h`.

## Status

DragonOS is not yet a complete general-purpose OS. The Assembly edition boots and draws the early graphical interface. The package manager, network driver, peripheral drivers, and C++ kernel are planned subsystems that need additional kernel infrastructure.
