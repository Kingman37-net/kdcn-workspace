# KDCN37K — KINGMAN DIGITAL CYBER NETWORK

> **A structured technical workspace for cybersecurity research, IT operations, cloud management, and software development — running on Android through Termux.**

[![Platform](https://img.shields.io/badge/Platform-Termux%20%7C%20Android-2f6f9f)](.)
[![Workspace](https://img.shields.io/badge/Workspace-KDCN37K-243b53)](.)
[![Version](https://img.shields.io/badge/Version-v2.0.0-52796f)](.)
[![Focus](https://img.shields.io/badge/Current%20Focus-Documentation-6c63a8)](.)

---

## 1. Overview

**KDCN37K (KINGMAN DIGITAL CYBER NETWORK)** is the original technical workspace and controlled laboratory environment within the KDCN ecosystem. It provides an organised place for research, learning, experimentation, cybersecurity work, IT operations, automation, and software development.

KDCN37K is a **non-production environment**. It is where tools and technical ideas are studied and tested before they are considered for wider use. A successful experiment does not, by itself, constitute approval for production deployment.

> **Core principle:** Learn in the lab. Validate through advanced review. Promote only approved outcomes into the trusted KDCN environment.

### Identity and legacy

- **KDCN:** KINGMAN DIGITAL CYBER NETWORK; established on **03 January 2021**.
- **37K:** The personal technical identity code. The number 3 represents the three Ks associated with the maintainer’s name; 7 represents the alphabetic coding system used to derive the identifier.
- **Legacy position:** KDCN37K remains preserved as the original foundation of the ecosystem. The move toward KDCN47K does not erase its history or replace its role as the initial learning and experimentation environment.

---

## 2. Position in the KDCN Workflow

KDCN37K is the first stage in the controlled technical workflow.

| Stage | Environment | Responsibility |
| --- | --- | --- |
| 1 | **KDCN37K** | Research, learn, experiment, and document findings. |
| 2 | **KDCN47K** | Perform advanced validation and review. |
| 3 | **KDCN Master** | Integrate outcomes approved for trusted use. |

### KDCN37K — Lab and Learn

1. Research the tool, technology, or component.
2. Understand its purpose, dependencies, permissions, and risks.
3. Test it within a controlled environment.
4. Record findings, limitations, and supporting evidence.
5. Keep experimental work separate from production resources.

A tool or component that passes the initial laboratory stage may proceed to **KDCN47K for advanced validation**. Only after that review may it be considered for trusted integration into **KDCN Master**.

**KDCN37K → KDCN47K → KDCN Master** is the required progression. Experimental work must not bypass the validation gate.

---

## 3. Workspace Architecture

KDCN37K uses a domain-oriented directory structure. Each top-level directory has a defined area of responsibility.

| Directory | Primary responsibility / contents |
| --- | --- |
| `AI/` | Agents, configurations, KDCN-Brain, prompts, and workflows. |
| `API/` | API clients and definitions. |
| `Apps/` | Application work, including KINGMAN-MEDIA, KING_MEDIA_HUB, and NEW_APP. |
| `Archive/` | Archived work that is no longer part of active development. |
| `Assets/` | APKs, images, and related assets. |
| `Backups/` | Keyboard, shell, Termux, and rclone backups. |
| `Clients/` | Client projects, separated by client. |
| `Cloud/` | Cloud integration work. |
| `Configs/` | Shared configuration, aliases, and `kdcn_common` settings. |
| `Core/` | KDCN command engine and control center. |
| `CyberLab/` | Cybersecurity research areas, including MOBILE-TOOLKIT-MANUAL, Network, Terminal, Tools, Tor, and Virtualization. |
| `DarkFly-Tool/` | DarkFly tool area. |
| `Database/` | Database work and definitions. |
| `Docs/` | Contracts, converters, and general documentation. |
| `Downloads/` | Temporary downloads; excluded from Git. |
| `Graphics/` | BODMAS-CHAMAA graphics. |
| `Keyboard/` | Custom keyboard layouts. |
| `Logs/` | Runtime logs; excluded from version control. |
| `Media/` | Media assets. |
| `Notes/` | Personal notes and learning materials. |
| `Projects/` | Project work, including node-test, python-test, and test-repository. |
| `Recovery/` | Recovery procedures. |
| `Reports/` | Reports, including MrCrawley-related reports. |
| `Scripts/` | Termux-cleaner, kdcn-backup, and workspace scripts. |
| `Templates/` | Reusable templates. |
| `Tests/` | Workspace tests. |
| `Theme/` | Hacker-kdcn theme, configuration, and logo. |
| `Tools/` | AI-TOOLKIT, OSINT, nikto, sqlmap, exiftool, yt-dlp, GoWorkspace, Termux, and Termux-x11 resources. |
| `WebDev/` | BMS-CHAMA-SYSTEM, BMS-SYSTEM, Project-Napowa, Source_Code, and scripts-system. |

> **Structure note:** This table documents the workspace layout supplied for this README. Directory contents may evolve as the environment is maintained.

---

## 4. Development Roadmap

KDCN37K follows a 15-phase roadmap. The detailed phase plan is maintained in `ROADMAP.md`.

| Phase | Area | Scope / status recorded in this README |
| --- | --- | --- |
| 1 | Foundation | **Complete.** Folder structure, Git, GitHub, Google Drive backup, Termux configuration, themes, and dashboard. |
| 2 | Documentation | **Current focus.** Root README, roadmap, changelog, license, directory READMEs, security, and contribution guidance. |
| 3 | Automation | Improve backup, update, health-monitor, and cleanup workflows; plan git-sync, daily-backup, and weekly-report. |
| 4 | Control Center | Terminal dashboard with nine or more modules. |
| 5 | CyberLab | Organise OSINT, networking, password-related study, forensics, and CTF resources. |
| 6 | Web Development | HTML, CSS, JavaScript, PHP, APIs, and portfolio work. |
| 7 | Python Development | Utilities, automation, AI scripts, and command-line tools. |
| 8 | AI Ecosystem | groq-bot, local knowledge base, RAG, voice, and automation. |
| 9 | Business Platform | KDCN Digital Platform, store, client portal, dashboard, and payments. |
| 10 | Knowledge Base | Documentation library covering the technical domains. |
| 11 | Templates | Professional, reusable templates. |
| 12 | Reports | Daily, weekly, monthly, and annual reports. |
| 13 | Version Management | Semantic versioning, from v1.0 through v2.0. |
| 14 | Testing | Bug fixes, documentation review, and release testing. |
| 15 | Deployment | GitHub, Google Drive, KDCN website, and releases. |

**Planning principle:** Do not skip foundational work or build later-stage capabilities without the required groundwork.

---

## 5. Engineering and Security Principles

The workspace is maintained according to the following principles:

1. **Security by design** — consider security from the beginning of each change.
2. **Least privilege** — give tools and processes only the permissions they require.
3. **Environment separation** — keep experimentation, validation, and trusted operations distinct.
4. **Explicit approval** — do not assume that an experimental result is approved for integration.
5. **Traceability** — maintain records of changes, versions, tests, and decisions.
6. **Backup and recovery** — maintain backups and verify that important resources can be restored.
7. **No secrets in Git** — never commit passwords, tokens, private keys, credentials, or sensitive client data.
8. **Controlled change** — review and validate changes before committing or deploying them.

---

## 6. Development and Change Workflow

Use the following workflow when making changes to the environment:

1. Identify the responsible area, such as CyberLab, WebDev, Tools, Projects, or AI.
2. Review the applicable architecture and security requirements.
3. Make changes within the correct directory and project boundary.
4. Run relevant tests and validation checks.
5. Inspect the complete Git diff before committing.
6. Create a clear, descriptive commit.
7. Push to the approved remote branch.
8. Update documentation and version records when required.

---

## 7. Current Workspace Record

The following values reflect the project status recorded in this document. Update them when the authoritative project records change.

| Field | Recorded value |
| --- | --- |
| Workspace | KDCN37K |
| Release channel | Professional |
| Version | `v2.0.0` |
| Platform | Termux (Android aarch64) |
| Primary branch | `main` |
| Phase 1 | Complete |
| Current focus | Phase 2 — Documentation |

`CHANGELOG.md` is the authoritative record of completed changes. `ROADMAP.md` is the authoritative record of planned work.

---

## 8. Repository Documentation

The following files are identified as part of the repository documentation set:

| File | Purpose |
| --- | --- |
| `README.md` | Project identity, overview, and workspace guidance. |
| `ROADMAP.md` | The 15-phase development roadmap. |
| `ROADMAP-old.md` | Archived roadmap retained for historical reference. |
| `CHANGELOG.md` | Version history, recorded from v1.0.0 to v2.0.0. |
| `VERSION` | Current version string. |
| `LICENSE` | Proprietary license for KINGMAN DIGITAL CYBER NETWORK. |
| `CONTRIBUTING.md` | Contribution guidance. |
| `CONDUCT.md` | Conduct expectations. |
| `SECURITY.md` | Security policy. |
| `.gitignore` | Exclusions for logs, backups, secrets, and temporary files. |

---

## 9. Maintainer

**KINGMAN KE — KENNEDY KITHIYA KITANGA**  
**KINGMAN DIGITAL CYBER NETWORK (KDCN)**  
Established: **03 January 2021**

---

<div align="center">

**KDCN37K — KINGMAN DIGITAL CYBER NETWORK**  
*Learn deliberately. Validate rigorously. Integrate responsibly.*

</div>
