#!/usr/bin/env python3

import json
import subprocess
from datetime import datetime
from pathlib import Path
import xml.etree.ElementTree as ET

BASE = Path(__file__).resolve().parent.parent

TARGETS_FILE = BASE / "data/targets.txt"
XML_DIR = BASE / "04-VALIDATION/nmap"
JSON_OUTPUT = BASE / "06-ANALYSIS/json/nmap-results.json"


def load_targets():
    targets = []

    for line in TARGETS_FILE.read_text(encoding="utf-8").splitlines():
        line = line.strip()

        if not line or line.startswith("#"):
            continue

        targets.append(line)

    return targets


def run_nmap(target):
    XML_DIR.mkdir(parents=True, exist_ok=True)

    safe_name = target.replace(":", "_").replace("/", "_")
    xml_file = XML_DIR / f"{safe_name}.xml"

    command = [
        "nmap",
        "-sV",
        "-oX",
        str(xml_file),
        target
    ]

    print(f"\nScanning: {target}")

    result = subprocess.run(
        command,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        return {
            "target": target,
            "status": "error",
            "error": result.stderr.strip()
        }

    return {
        "target": target,
        "status": "completed",
        "xml_file": str(xml_file)
    }


def parse_nmap_xml(xml_file):
    root = ET.parse(xml_file).getroot()

    parsed = []

    for host in root.findall("host"):
        address_node = host.find("address")

        address = (
            address_node.get("addr")
            if address_node is not None
            else None
        )

        ports = []

        for port in host.findall("./ports/port"):
            state_node = port.find("state")
            service_node = port.find("service")

            service = {}

            if service_node is not None:
                service = {
                    "name": service_node.get("name"),
                    "product": service_node.get("product"),
                    "version": service_node.get("version"),
                    "extrainfo": service_node.get("extrainfo")
                }

            ports.append({
                "port": int(port.get("portid")),
                "protocol": port.get("protocol"),
                "state": (
                    state_node.get("state")
                    if state_node is not None
                    else None
                ),
                "service": service
            })

        parsed.append({
            "address": address,
            "ports": ports
        })

    return parsed


def main():
    targets = load_targets()

    XML_DIR.mkdir(parents=True, exist_ok=True)
    JSON_OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    results = []

    print("=" * 60)
    print("KDCN NMAP VALIDATION")
    print("=" * 60)

    for target in targets:
        scan_result = run_nmap(target)

        if scan_result["status"] == "completed":
            scan_result["findings"] = parse_nmap_xml(
                scan_result["xml_file"]
            )

        results.append(scan_result)

    report = {
        "module": "Nmap Validation",
        "timestamp": datetime.now().isoformat(timespec="seconds"),
        "target_count": len(targets),
        "results": results
    }

    JSON_OUTPUT.write_text(
        json.dumps(report, indent=2),
        encoding="utf-8"
    )

    print("\n" + "-" * 60)
    print(f"Targets : {len(targets)}")
    print(f"JSON    : {JSON_OUTPUT}")


if __name__ == "__main__":
    main()
