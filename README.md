# LocChess: open-source components

The Android app LocChess uses the work of others. This repository holds the components whose licenses ask for their source or
their notices to be passed on: complete, unchanged, and with the script that builds them as they are shipped in the app.

The LocChess app itself (its own code, lessons, design, wooden pieces and boards) is a separate work, is not part of this
repository, and is not licensed by it.

| Folder | Component | Version | License | Changes |
|--------|-----------|---------|---------|---------|
| `stockfish-11/` | [Stockfish](https://github.com/official-stockfish/Stockfish) chess engine | tag `sf_11` | GPL-3.0-or-later (`Copying.txt`) | none |
| `stockfish-19/` | Stockfish, for the optional deep analysis | tag `sf_19` | GPL-3.0-or-later (`Copying.txt`) | none |
| `maia/` | [Maia](https://github.com/CSSLab/maia-chess) networks 1100 to 1900 | Maia-1 | GPL-3.0 (`LICENSE.txt`) | none |
| `pieces-cburnett/` | Flat chess pieces by Colin M.L. Burnett | 2006 | BSD, chosen from the licenses offered (`LICENSE.txt`) | converted to Android vector drawables in the app |

Other components are listed in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## How the app uses them

- **Stockfish** is built as stand-alone programs. The app starts them as separate processes and talks to them with the standard
  UCI text protocol over standard input and output.
- **Stockfish 19** is built without its neural network. The app can load a network file that the user downloads.
- **Maia** networks are data files that the app reads.

## Build

    NDK=/path/to/android-ndk ./build.sh

With NDK 29.0.14206865 the result is identical, byte for byte, to the files in the app (`lib/arm64-v8a/`). SHA-256:

    e6abae19a5fe80e9fb21a0fc0d052c816faecf1fc09c47787004ce728df6ac60  libstockfish.so
    3fe5511165d02d4c858b420227feef7efc0c73c714eae4e2729999e1f12cefc9  libstockfish19.so
    623d02da15a24de5bca254cadece2b03c6b64fcd5a837259017489014671bb65  libstockfish19dotprod.so

`build.sh` is licensed under GPL-3.0-or-later.

## Thanks

To the Stockfish developers, the CSSLab, Colin M.L. Burnett, and Lichess and its players.
