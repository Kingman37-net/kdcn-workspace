# CyberLab Operating Principles

**Classification:** Internal documentation  
**Applies to:** CyberLab directories, tools, experiments, records, and migration activities  
**Status:** Foundational policy

## 1. Identity

CyberLab is a controlled technical research, experimentation, and validation environment within KDCN37K. It converts researched knowledge into documented practical experience. It is not an ordinary file dump and it is not a production environment.

## 2. Separation of work

- **Notes / research:** understand a concept, document purpose, and identify risks.
- **CyberLab:** carry out a bounded, authorized experiment and record evidence.
- **Operational systems:** accept only separately reviewed and approved changes.

A directory boundary does not create process, network, or storage isolation. Isolation must be established by the actual environment and verified before testing.

## 3. Why the lab exists

- Provide a controlled place to learn and test.
- Compare observed behavior with documented expectations.
- Preserve reproducible records and evidence.
- Keep experimental changes separate from mature operational work.
- Identify limitations before a tool or procedure is considered for another environment.

## 4. Principal risks

Unauthorized testing, exposed credentials, untrusted software, destructive commands, accidental changes to shared storage, incomplete backups, and unvalidated tools can affect the operator and other systems. Each experiment must assess its relevant risks before execution.

## 5. Five operating rules

1. **Research first:** understand a tool, its source, dependencies, and expected behavior before testing.
2. **Authorize and scope:** use only owned or explicitly authorized assets, within written boundaries.
3. **Use synthetic data:** avoid real customer records, payment data, production secrets, and personal data.
4. **Document each significant tool:** record purpose, provenance, version, scope, risks, validation, and limitations.
5. **Close responsibly:** retain necessary evidence, remove temporary data safely, document lessons, and record outstanding issues.

## 6. Lifecycle states

| Status | Meaning |
|---|---|
| `RESEARCH` | Being investigated; not approved for execution. |
| `REVIEWED` | Purpose, source, requirements, and risks have been reviewed. |
| `APPROVED FOR LAB` | Authorized for a defined lab scope and conditions. |
| `TESTED` | A documented experiment has been performed. |
| `VALIDATED` | Results have been reviewed against defined acceptance criteria. |
| `RESTRICTED` | Known limitations require restricted use or further review. |
| `RETIRED` | No longer maintained or approved for use. |

Do not label a tool `VALIDATED` without recording the test conditions, results, and reviewer or review method. Lab validation does not confer production approval.

## 7. Promotion beyond CyberLab

Any transfer into an operational environment requires a separate change record, security review, compatibility assessment, backup/recovery plan, and approval from the relevant system owner. A lab result is evidence for a decision, not the decision itself.
