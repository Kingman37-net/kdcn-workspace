#!/usr/bin/env python3

import json
import urllib.request
import urllib.error
from datetime import datetime
from pathlib import Path

BASE = Path(__file__).resolve().parent.parent
OUTPUT = BASE / "06-ANALYSIS/json/http-results.json"

TARGET = "http://127.0.0.1:8080/"


def inspect_http(url):
    result = {
        "url": url,
        "status": None,
        "headers": {},
        "body": None,
        "error": None
    }

    try:
        request = urllib.request.Request(
            url,
            method="GET",
            headers={
                "User-Agent": "KDCN-CyberLab/1.0"
            }
        )

        with urllib.request.urlopen(request, timeout=5) as response:
            result["status"] = response.status

            for key, value in response.headers.items():
                result["headers"][key] = value

            body = response.read(4096)

            result["body"] = body.decode(
                "utf-8",
                errors="replace"
            )

    except urllib.error.HTTPError as error:
        result["status"] = error.code
        result["error"] = str(error)

    except urllib.error.URLError as error:
        result["error"] = str(error)

    except Exception as error:
        result["error"] = str(error)

    return result


def main():
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    print("=" * 60)
    print("KDCN HTTP INSPECTION")
    print("=" * 60)
    print(f"Target : {TARGET}")

    inspection = inspect_http(TARGET)

    report = {
        "module": "HTTP Inspection",
        "timestamp": datetime.now().isoformat(timespec="seconds"),
        "result": inspection
    }

    OUTPUT.write_text(
        json.dumps(report, indent=2),
        encoding="utf-8"
    )

    print(f"Status : {inspection['status']}")

    if inspection["headers"]:
        print("\nHeaders:")

        for key, value in inspection["headers"].items():
            print(f"  {key}: {value}")

    if inspection["body"] is not None:
        print("\nBody:")
        print(inspection["body"])

    if inspection["error"]:
        print(f"\nError: {inspection['error']}")

    print(f"\nJSON   : {OUTPUT}")


if __name__ == "__main__":
    main()
