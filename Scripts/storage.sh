#!/data/data/com.termux/files/usr/bin/bash

clear

echo "========== KDCN37K STORAGE =========="
echo

echo "[HOME]"
du -sh ~

echo
echo "[KDCN37K]"
du -sh ~/KDCN37K

echo
echo "[USR]"
du -sh $PREFIX

echo
echo "[Largest folders in KDCN37K]"
du -sh ~/KDCN37K/* | sort -hr

echo
echo "[Largest folders in HOME]"
du -sh ~/.??* | sort -hr

echo
echo "[Largest folders in USR]"
du -sh $PREFIX/* | sort -hr

echo
echo "[Filesystem]"
df -h
