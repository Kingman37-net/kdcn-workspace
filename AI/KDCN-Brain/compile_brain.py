#!/usr/bin/env python3
"""
KDCN Brain Compiler
Merges all source .txt files into one optimized brain file
with clear section markers for the AI to reference.
"""

import os
from datetime import datetime

SOURCE_DIR = "Source"
OUTPUT_FILE = "Compiled/kdcn_brain_v1.txt"

# Sections in priority order (most important first)
SECTIONS = [
    ("master_knowledge.txt",   "MASTER KNOWLEDGE MANUAL",       "Complete KDCN institutional knowledge"),
    ("faq.txt",                "FAQ DATABASE",                  "Direct Q&A — most common questions"),
    ("pricing.txt",            "PRICING & PACKAGES",            "Official 2026 pricing"),
    ("services_cyber.txt",     "SERVICES — CYBERSECURITY",      "Cyber services overview"),
    ("services_digital.txt",   "SERVICES — DIGITAL",            "Digital services overview"),
    ("services_ngo.txt",       "SERVICES — NGO & NON-PROFIT",   "NGO-specific services"),
    ("sales.txt",              "SALES PLAYBOOK",                "How to sell KDCN services"),
    ("whatsapp.txt",           "WHATSAPP AI PLAYBOOK",          "WhatsApp engagement strategy"),
    ("marketing.txt",          "MARKETING & BRAND",             "Brand voice + comms"),
    ("ekd.txt",                "ENTERPRISE KNOWLEDGE DB",       "Deep operational knowledge"),
    ("sop.txt",                "SOP MANUAL",                    "Standard procedures"),
    ("ai_ops.txt",             "AI OPERATIONS MANUAL",          "AI behavior rules"),
    ("ai_handbook.txt",        "AI KNOWLEDGE HANDBOOK",         "AI reference guide"),
    ("constitution.txt",       "BUSINESS CONSTITUTION",         "Company structure"),
    ("portfolio.txt",          "PORTFOLIO & CASE STUDIES",      "Social proof"),
]

def read_file(path):
    try:
        with open(path, 'r', encoding='utf-8', errors='ignore') as f:
            return f.read().strip()
    except FileNotFoundError:
        return None

def main():
    print("🧠 KDCN Brain Compiler")
    print("=" * 60)

    output = []
    output.append("=" * 80)
    output.append("KDCN MASTER BRAIN — v1.0")
    output.append("=" * 80)
    output.append(f"Source: Kingman Digital Cyber Network (KDCN)")
    output.append(f"Compiled: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    output.append(f"Purpose: System prompt for KDCN AI Agent (Web + WhatsApp)")
    output.append("=" * 80)
    output.append("")

    total_words = 0
    total_sections = 0

    for filename, section_title, description in SECTIONS:
        path = os.path.join(SOURCE_DIR, filename)
        content = read_file(path)

        if content is None:
            print(f"⚠️  Missing: {filename}")
            continue

        words = len(content.split())
        total_words += words
        total_sections += 1

        output.append("")
        output.append("=" * 80)
        output.append(f"SECTION {total_sections:02d}: {section_title}")
        output.append(f"Purpose: {description}")
        output.append("=" * 80)
        output.append("")
        output.append(content)
        output.append("")
        output.append("")

        print(f"✅ {section_title:<40} ({words:>5} words)")

    output.append("=" * 80)
    output.append("END OF KDCN MASTER BRAIN")
    output.append("=" * 80)

    final = "\n".join(output)

    with open(OUTPUT_FILE, 'w', encoding='utf-8') as f:
        f.write(final)

    print("=" * 60)
    print(f"🎯 Compiled: {total_sections} sections, {total_words:,} words")
    print(f"📁 Output:   {OUTPUT_FILE}")
    print(f"📊 Size:     {len(final):,} characters")
    print(f"🎯 Tokens:   ~{int(len(final) / 4):,} (estimated)")
    print("=" * 60)

if __name__ == "__main__":
    main()
