#!/usr/bin/env python3

from pathlib import Path
from datetime import datetime
import sys

BASE = Path(__file__).resolve().parent.parent

MODULES = [
    "01-ASSET-DISCOVERY",
    "02-EXTERNAL-EXPOSURE",
    "03-VULNERABILITY",
    "04-VALIDATION",
    "05-MONITORING",
    "06-ANALYSIS",
    "07-REMEDIATION",
]


def show_status():
    print("=" * 64)
    print("KDCN CYBER INTELLIGENCE PIPELINE")
    print("=" * 64)

    print(f"Project : {BASE}")
    print(f"Started : {datetime.now().isoformat(timespec='seconds')}")
    print()

    print("MODULE STATUS")
    print("-" * 64)

    for module in MODULES:
        path = BASE / module
        status = "READY" if path.is_dir() else "MISSING"
        print(f"[{status:^7}] {module}")

    print()
    print("Configuration")
    print("-" * 64)

    config = BASE / "config" / "config.env"

    if config.exists():
        print("[READY] config/config.env")
    else:
        print("[WARN ] config/config.env missing")

    targets = BASE / "data" / "targets.txt"

    if targets.exists():
        print("[READY] data/targets.txt")
    else:
        print("[WARN ] data/targets.txt missing")

    print()
    print("Pipeline initialized.")
    print()


def main():
    if len(sys.argv) == 1:
        show_status()
        return

    command = sys.argv[1].lower()

    if command in ("status", "check"):
        show_status()
    else:
        print(f"Unknown command: {command}")
        print()
        print("Usage:")
        print("  python scripts/kdcn.py")
        print("  python scripts/kdcn.py status")
        print("  python scripts/kdcn.py check")
        sys.exit(1)


if __name__ == "__main__":
    main()
