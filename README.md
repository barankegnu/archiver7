# archiver7

A command-line archive/compression tool written in [Seed7](https://seed7.sourceforge.net/).

**Status:** Early development — argument parsing is implemented; compression/decompression logic is not yet written.

## Prerequisites

- [Seed7 compiler (`s7c`)](https://github.com/ThomasMertes/seed7) on `PATH`.
- If `s7c` is missing, run `Build_Seed7.sh` to clone, build, and install upstream Seed7:

```sh
./Build_Seed7.sh
```

## Build

### Release

```sh
cd src && ./s7c.sh
```

Produces `bin/archiver7` with full optimization (`-O3 -oc3 -w0`).

### Debug

```sh
cd src && ./dbg.sh
```

Same binary with runtime checks and debug symbols (`-O1 -oc0 -w2 -e -g-debug_c`).

## Usage

```
archiver7 [-h|-c|-d] [--gzip|--zlib|...] path_to_file
```

| Flag | Description |
|------|-------------|
| `-h` | Print help and exit |
| `-c` | Compress a file (see algorithms below) |
| `-d` | Decompress a file (see algorithms below) |

### Compress algorithms (`-c`)

- `--gzip`
- `--deflate`
- `--packbits`
- `--packbits-pdf`

### Decompress algorithms (`-d`)

- `--zlib`
- `--gzip`
- `--inflate`
- `--lzma`
- `--xz`
- `--zstd`
- `--bzip2`
- `--packbits`
- `--packbits-pdf`

## Exit status

| Code | Meaning |
|------|---------|
| 0   | Success |
| 1   | Wrong number of arguments |
| 11  | Single argument is not `-h` |
| 31  | First argument is not `-c` or `-d` |
| 32  | Second argument is not a recognized algorithm |
| 33  | File path does not exist or has an unknown type |

## License

Copyright (C) 2026 barankegnu.

- `src/main.sd7` — GPLv3 (or later). See `src/COPYING`.
- All other source files — LGPLv3 (or later). See `src/LGPL`.
- Build scripts — unlicensed (public-domain equivalent).
