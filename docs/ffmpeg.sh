#!/bin/bash
# Dựng FFmpeg gọn (LGPL, chỉ phần cần cho tiếng): ./ffmpeg.sh mac-arm64|mac-x86_64|win64 <tệp ra>
set -e
T=$1; OUT=$2; W=$(mktemp -d)
git clone -q --depth 1 -b n9.1 https://github.com/FFmpeg/FFmpeg "$W/src"; cd "$W/src"
F="--disable-autodetect --disable-doc --disable-debug --disable-network --disable-x86asm --enable-small --disable-ffplay --disable-ffprobe --disable-encoders --enable-encoder=pcm_s16le,pcm_s24le,pcm_f32le --disable-muxers --enable-muxer=wav,null,pcm_s16le --disable-hwaccels --disable-shared --enable-static"
case $T in
  mac-arm64)  F="$F --arch=arm64 --enable-cross-compile --target-os=darwin --cc=clang --extra-cflags=-arch\ arm64\ -mmacosx-version-min=11.0 --extra-ldflags=-arch\ arm64\ -mmacosx-version-min=11.0";;
  mac-x86_64) F="$F --arch=x86_64 --enable-cross-compile --target-os=darwin --cc=clang --extra-cflags=-arch\ x86_64\ -mmacosx-version-min=11.0 --extra-ldflags=-arch\ x86_64\ -mmacosx-version-min=11.0";;
  win64)      F="$F --arch=x86_64 --target-os=mingw32 --cross-prefix=x86_64-w64-mingw32- --extra-ldflags=-static";;
esac
eval ./configure $F > "$W/conf.log" || { tail -30 "$W/conf.log" ffbuild/config.log; exit 1; }
grep -i "^License" "$W/conf.log"
make -j"$(getconf _NPROCESSORS_ONLN)" > "$W/make.log" 2>&1 || { tail -40 "$W/make.log"; exit 1; }
mkdir -p "$OUT"; [ $T = win64 ] && cp ffmpeg.exe "$OUT/" || cp ffmpeg "$OUT/ffmpeg-${T#mac-}"
cp COPYING.LGPLv2.1 "$OUT/FFMPEG-LICENSE.txt"
