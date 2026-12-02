#!/usr/bin/env python3
"""
KINGMAN RENAME TOOL - V4 FINAL - STAGE 1
Saved in KINGMAN-TOOLS. Works for ANY folder.
Rule: No delete. Keep doubles with -2, -3. No spaces.
Usage:
  Dry:  python3 KINGMAN-RENAME-TOOL.py "/path/to/folder"
  Real: python3 KINGMAN-RENAME-TOOL.py "/path/to/folder" --real
  Upper (PROJECTS style): --upper
  Keep-case (BMS style): --keep-case (default)
  Recursive: --recursive
"""
import pathlib, re, sys, shutil

def clean_name(name, mode):
    if "." in name and not name.startswith("."):
        stem, ext = name.rsplit(".", 1)
        ext = "." + ext
    else:
        stem, ext = name, ""
    if ext.upper() in (".DOCX_", ".DOCX__", ".PDF_", ".XLSX_"):
        ext = ext.rstrip("_").lower()
    s = stem
    if mode == "upper":
        s = s.upper()
        s = s.replace("—", "-").replace("–", "-").replace("―", "-")
        s = s.replace("(", "-").replace(")", "-").replace("[", "-").replace("]", "-")
        s = s.replace("&", "-AND-")
    s = s.replace(" ", "-").replace("_", "-")
    if mode == "upper":
        s = re.sub(r'[^A-Z0-9\-]', '', s)
    s = re.sub(r'-+', '-', s).strip('-')
    if not s:
        s = "FILE"
    return f"{s}{ext}"

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 KINGMAN-RENAME-TOOL.py <folder> [--real] [--upper|--keep-case] [--recursive]")
        return
    folder = pathlib.Path(sys.argv[1])
    real = "--real" in sys.argv
    mode = "upper" if "--upper" in sys.argv else "keep-case"
    recursive = "--recursive" in sys.argv
    if not folder.exists():
        print(f"Folder not found: {folder}")
        return
    print(f"=== KINGMAN RENAME TOOL V4 ===")
    print(f"Folder: {folder} | Mode: {mode} | Real: {real} | Recursive: {recursive}")
    print(f"Rule: No delete, keep doubles")
    print("")
    files = list(folder.rglob("*")) if recursive else list(folder.glob("*"))
    files = [f for f in files if f.is_file() and f.name != "KINGMAN-RENAME-TOOL.py"]
    used_lower = set(f.name.lower() for f in files)
    log = []
    for f in sorted(files):
        new_name = clean_name(f.name, mode)
        if new_name.lower() != f.name.lower() and new_name.lower() in used_lower:
            if "." in new_name:
                stem, ext = new_name.rsplit(".", 1)
                ext = "." + ext
            else:
                stem, ext = new_name, ""
            counter = 2
            while f"{stem}-{counter}{ext}".lower() in used_lower:
                counter += 1
            new_name = f"{stem}-{counter}{ext}"
            print(f"RENAME DOUBLE KEPT: {f.name} -> {new_name}")
        elif new_name != f.name:
            print(f"RENAME: {f.name} -> {new_name}")
        else:
            print(f"OK: {f.name}")
            continue
        used_lower.discard(f.name.lower())
        used_lower.add(new_name.lower())
        log.append((f, new_name))
        if real:
            try:
                shutil.move(str(f), str(f.parent / new_name))
            except Exception as e:
                print(f"ERROR: {f.name} -> {e}")
    if real:
        print(f"\nDONE - Renamed {len(log)} files. No files deleted.")
        log_file = folder / "KINGMAN-RENAME-LOG.txt"
        with open(log_file, "w") as out:
            for old, new in log:
                out.write(f"{old.name} -> {new}\n")
        print(f"Log saved: {log_file}")
    else:
        print(f"\nDRY RUN ONLY - {len(log)} files would be renamed. Add --real to apply.")

if __name__ == "__main__":
    main()
