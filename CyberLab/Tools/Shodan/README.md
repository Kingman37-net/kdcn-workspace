# KDCN Shodan Intelligence Lab

## Project Description

A defensive cybersecurity workspace for using Shodan to research
internet-exposed services, review authorized infrastructure, document
attack-surface observations, and support security assessments across
KDCN-managed systems.

## Objectives

- Learn Shodan CLI operations.
- Research publicly indexed internet services.
- Review authorized KDCN infrastructure.
- Document service exposure and security observations.
- Maintain structured reports and investigation notes.

## Directory Structure

- `scripts/` — Reusable Shodan helper scripts.
- `reports/` — Authorized assessment reports.
- `notes/` — Commands, findings, and investigation notes.

## Requirements

- Python
- Shodan CLI
- A Shodan account and API key for API-dependent operations.

## Security Rules

- Investigate only systems owned by KDCN or explicitly authorized
  for assessment.
- Never commit API keys, passwords, or other secrets.
- Verify findings before reporting vulnerabilities.
- Exclude sensitive information from public reports.

## Initial Environment

- Operating environment: Termux on Android
- Python: 3.14
- Shodan CLI: 1.31.0
- Authentication: Initialized
- Reported query credits: 0
- Reported scan credits: 0
