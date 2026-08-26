#!/bin/bash
cd ~/KDCN37K/CyberLab/Virtualization/QEMU

qemu-system-aarch64 \
  -m 512 \
  -cpu cortex-a72 \
  -M virt \
  -drive file=Images/alpine.img,format=qcow2 \
  -cdrom ISOs/alpine.iso \
  -netdev user,id=net0 \
  -device virtio-net,netdev=net0 \
  -nographic
