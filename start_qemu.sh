#!/bin/bash
qemu-system-aarch64 \
    -M virt \
    -cpu cortex-a57 \
    -m 1024 \
    -smp 1 \
    -kernel arch/arm64/boot/Image \
    -append "root=/dev/vda2 rw console=ttyAMA0 nokaslr kho=on kho_scratch=16M,64M,32M" \
    -drive file="/extend/qemu-rootfs/arm64/disk.qcow2",format=qcow2,index=0,media=disk \
    -netdev user,id=net0,hostfwd=tcp::2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -nographic -s -S
