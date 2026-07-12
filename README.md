# archiver7

Seed7-based archiver tool — compress and decompress data using various algorithms.

## Prerequisites — Seed7

`archiver7` is written in [Seed7](https://github.com/ThomasMertes/seed7) — the `s7c` compiler
must be installed and on `PATH`. To build and install Seed7 from source, run:

```sh
./Build_Seed7.sh
```

This clones [the upstream seed7 repo](https://github.com/ThomasMertes/seed7), builds the
interpreter (`s7`), the compiler (`s7c`), the utility suite (`tar7`, `diff7`, etc.), runs
the test suite, and installs everything to `/usr/local/bin/`.

## Build

All build commands run from `src/`.

```sh
cd src
./s7c.sh          # release build → ../bin/archiver7
./dbg.sh          # debug build   → ../bin/archiver7
```

Both scripts compile `main.sd7` via `s7c`. Flags used:

| Build | Flags |
|---|---|
| Release | `-O3 -flto -oc3 -w2` |
| Debug   | `-O3 -flto -oc3 -w2 -e -g-debug_c -p -tefs` |

Same as release but with `-e -g-debug_c -p -tefs` added for runtime checks, debug symbols, profiling, and trace execution.

## Usage

```
archiver7 -h
archiver7 -c <algorithm> <file>
archiver7 -d <algorithm> <file>
```

Option1:
- `-h` — Write archiver7 usage.
- `-c` — Compress data.
- `-d` — Decompress data.

**Compression algorithms** (`-c`):
`--gzip`, `--deflate`, `--packbits`, `--packbits-pdf`

**Decompression algorithms** (`-d`):
`--zlib`, `--gzip`, `--inflate`, `--lzma`, `--xz`, `--zstd`, `--bzip2`,
`--packbits`, `--packbits-pdf`

## Parsing status

After argument validation the program prints a status code:

| Code | Meaning |
|---|---|
| `0`   | OK — arguments valid |
| `100` | Error — unexpected argument count |
| `111` | Error — 1 argument given, value not `-h` |
| `131` | Error — 3 arguments given, arg[1] not `-c` or `-d` |
| `132` | Error — 3 arguments given, arg[2] not a known algorithm |
| `133` | Error — 3 arguments given, arg[3] file does not exist |

If the status is non-zero, `writeHelp` is also called (equivalent to `-h`).

## License

Copyright (C) 2026 barankegnu.

- Program (`src/main.sd7`): **GPL v3** (see `src/COPYING`)
- Library/includes (`*.s7i` under `src/` and `src/parse_argv/`): **LGPL v3** (see `src/LGPL`)
