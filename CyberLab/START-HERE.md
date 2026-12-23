# CyberLab — Start Here

## Project Purpose

CyberLab is the KDCN37K controlled environment for cybersecurity learning, defensive engineering, authorized experimentation, system administration, and technical documentation.

It is a working repository, not a blanket authorization to test external systems and not a production environment.

## Project Map

| Domain | Responsibility |
|---|---|
| `GOVERNANCE/` | Authorization, policies, risk, data handling, and change control |
| `MOBILE-TOOLKIT-MANUAL/` | Android and Termux operating environment reference |
| `Application-Security/` | Secure application design and authorized validation |
| `Cloud-Security/` | Cloud identity, configuration, deployment, and storage controls |
| `Digital-Forensics/` | Lawful evidence handling and case documentation |
| `Documentation/` | Architecture decisions, glossary, standards, and references |
| `Monitoring-Incident-Response/` | Defensive monitoring, triage, and incident response |
| `Network/` | Authorized asset intelligence and local validation |
| `OPERATIONS/` | Inventory, access, architecture, maintenance, and recovery |
| `Reports/` | Assessments, audits, findings, and remediation |
| `Systems/` | Defensive administration and hardening |
| `Terminal/` | Command-line reference |
| `Tools/` | Tool documentation and helper scripts |
| `Tor/` | Privacy-tool reference and verification notes |
| `Virtualization/` | QEMU and controlled guest environments |

## How to Start Work

1. Read `README.md` and the policies in `GOVERNANCE/`.
2. Identify the domain and its local `README.md`.
3. Create an experiment or change record in `OPERATIONS/TEMPLATES/`.
4. Confirm written authorization and exact scope before testing.
5. Use synthetic data and an appropriate lab environment.
6. Preserve evidence references and record results.
7. Review, clean up, and document lessons learned.

## Status and Maturity

A directory containing documentation is not proof that every control or procedure has been implemented. Mark procedures as proposed, reviewed, tested, or approved only when supported by evidence. Do not describe a tool or environment as isolated until the isolation has been verified.

## Archive Safety

Local environment overrides and unclassified key material are intentionally not distributed in the shared project archive. Use the `.example` configuration files as references and create private local configuration files on the device. Never replace placeholders with real credentials in a repository copy.
