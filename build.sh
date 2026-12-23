#!/bin/sh
# Builds the three Stockfish programs exactly as they are shipped in the LocChess Android app.
# Usage: NDK=/path/to/android-ndk ./build.sh      (NDK 29.0.14206865; the output goes to out/arm64-v8a)
# SPDX-License-Identifier: GPL-3.0-or-later
set -eu
export LC_ALL=C
here=$(cd "$(dirname "$0")" && pwd)
: "${NDK:?Set NDK to the folder of the Android NDK}"
case "$(uname -s)" in Darwin) host=darwin-x86_64 ;; *) host=linux-x86_64 ;; esac
bin="$NDK/toolchains/llvm/prebuilt/$host/bin"
clang="$bin/aarch64-linux-android29-clang++"
out="$here/out/arm64-v8a"
mkdir -p "$out"

build() { # name, folder, flags...
    name=$1; src=$2; shift 2
    # src/universal is Stockfish's own multi-processor build and is not used here.
    set -- "$@" $(cd "$here" && find "$src" -name '*.cpp' ! -path '*/universal/*' | sort)
    (cd "$here" && "$clang" -O3 -DNDEBUG -DIS_64BIT -flto -fPIE -pie -static-libstdc++ -Wno-everything "$@" -o "$out/$name.so" -lm)
    "$bin/llvm-strip" "$out/$name.so"
    echo "built $out/$name.so"
}

neon="-std=c++17 -fno-exceptions -DUSE_POPCNT -DUSE_NEON=8 -DNNUE_EMBEDDING_OFF"
build libstockfish stockfish-11/src -std=c++11
build libstockfish19 stockfish-19/src $neon
build libstockfish19dotprod stockfish-19/src $neon -march=armv8.2-a+dotprod -DUSE_NEON_DOTPROD
