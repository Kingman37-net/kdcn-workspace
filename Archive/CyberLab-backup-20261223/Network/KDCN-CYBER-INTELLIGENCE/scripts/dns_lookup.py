#!/usr/bin/env python3

import socket
import json
from datetime import datetime
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
TARGETS_FILE = BASE / "data/targets.txt"
OUTPUT = BASE / "06-ANALYSIS/json/dns-results.json"


def load_targets():
    if not TARGETS_FILE.exists():
        raise FileNotFoundError(f"Target file not found: {TARGETS_FILE}")

    targets = []

    for line in TARGETS_FILE.read_text(encoding="utf-8").splitlines():
        line = line.strip()

        if not line or line.startswith("#"):
            continue

        targets.append(line)

    return targets


def resolve_target(target):
    addresses = set()

    try:
        results = socket.getaddrinfo(target, None)

        for result in results:
            addresses.add(result[4][0])

        return {
            "target": target,
            "status": "resolved",
            "addresses": sorted(addresses)
        }

    except socket.gaierror as error:
        return {
            "target": target,
            "status": "error",
            "addresses": [],
            "error": str(error)
        }


def main():
    targets = load_targets()

    results = []

    print("=" * 60)
    print("KDCN DNS ASSET DISCOVERY")
    print("=" * 60)

    for target in targets:
        result = resolve_target(target)
        results.append(result)

        print(f"\nTarget  : {target}")
        print(f"Status  : {result['status']}")

        for address in result["addresses"]:
            print(f"Address : {address}")

    report = {
        "module": "DNS Asset Discovery",
        "timestamp": datetime.now().isoformat(timespec="seconds"),
        "target_count": len(targets),
        "results": results
    }

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    OUTPUT.write_text(
        json.dumps(report, indent=2),
        encoding="utf-8"
    )

    print("\n" + "-" * 60)
    print(f"Targets : {len(targets)}")
    print(f"JSON    : {OUTPUT}")


if __name__ == "__main__":
    main()
