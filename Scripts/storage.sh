#!/data/data/com.termux/files/usr/bin/bash

clear

echo "========== KDCN37K STORAGE =========="
echo

echo "[HOME]"
du -sh ~

echo
echo "[KDCN]"
du -sh ~/KDCN

echo
echo "[KDCN37K]"
du -sh ~/KDCN37K

echo
echo "[KDCN47K]"
du -sh ~/KDCN47K

echo
echo "[kingman-site]"
du -sh ~/kingman-site

echo
echo "[KDCN-DIGITAL-SYSTEM]"
du -sh ~/KDCN-DIGITAL-SYSTEM

echo
echo "[USR]"
du -sh $PREFIX

echo
echo "[Filesystem]"
df -h
