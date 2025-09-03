#!/bin/bash
make ARCH=arm64 CROSS_COMPILE=aarch64-none-linux-gnu- LLVM=1 CC=clang menuconfig

