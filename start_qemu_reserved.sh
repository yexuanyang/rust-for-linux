#!/bin/bash
qemu-system-aarch64 \
    -M virt \
    -cpu cortex-a57 \
    -m 1536 \
    -smp 1 \
    -kernel arch/arm64/boot/Image \
    -append "root=/dev/vda2 rw console=ttyAMA0 crashkernel=256M nokaslr" \
    -drive file="/extend/qemu-rootfs/arm64/disk.qcow2",format=qcow2,index=0,media=disk \
    -netdev user,id=net0,hostfwd=tcp::2222-:22 \
    -device virtio-net-pci,netdev=net0 \
    -dtb ./base_reserved.dtb \
    -nographic
