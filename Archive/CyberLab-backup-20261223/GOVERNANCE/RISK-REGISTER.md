# CyberLab Risk Register

## 01. Purpose

This register records identified risks affecting the CyberLab environment,
its governance, documentation, infrastructure, tools, data, and operations.

It provides a consistent record of risk ownership, assessment, acceptance,
and ongoing monitoring.

## 02. Risk Assessment

All seven identified risks currently carry the following assessment:

| Assessment Field | Current Value |
|---|---|
| Likelihood | High |
| Impact | High |
| Overall Risk Rating | High |
| Assignment | Assigned |
| Risk Owner | CyberLab Maintainer |
| Acceptance Decision | Accepted |
| Status | Open |

**Important:** Accepted means the residual risk has been acknowledged and
accepted. Open means the risk remains active and requires monitoring.
Acceptance does not mean the risk has been eliminated or resolved.

## 03. Risk Register

| ID | Identified Risk | Likelihood | Impact | Rating | Assignment | Risk Owner | Acceptance | Status |
|---|---|---|---|---|---|---|---|---|
| CL-R01 | Activity exceeds authorized testing scope. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R02 | Secrets or sensitive information are exposed through Git, archives, or backups. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R03 | Experiments or scripts modify files outside the intended lab environment. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R04 | Untrusted or compromised software introduces security issues. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R05 | An unvalidated tool or configuration is promoted into operational use. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R06 | Virtual machines, evidence, documentation, or research records are lost. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |
| CL-R07 | Android or Termux environments are mistaken for security isolation. | High | High | High | Assigned | CyberLab Maintainer | Accepted | Open |

## 04. Risk Treatment and Monitoring

### CL-R01 — Unauthorized Scope

Maintain written authorization, defined testing boundaries, documented
exclusions, and clear stop conditions before conducting experiments.

### CL-R02 — Secret Exposure

Keep credentials and sensitive information outside the repository.
Review Git tracking, commit history, archives, and backup contents.
Use placeholder configuration files for examples.

### CL-R03 — Unintended File Modification

Use controlled working directories, backups, isolated test data, and
verification procedures before modifying or removing files.

### CL-R04 — Untrusted Software

Obtain software from trusted sources. Review provenance, integrity,
permissions, dependencies, and execution requirements before use.

### CL-R05 — Premature Operational Promotion

Require technical review, validation evidence, documented approval,
and rollback planning before promoting tools or configurations.

### CL-R06 — Data and Environment Loss

Maintain recoverable backups of important documentation, virtual machines,
configuration records, and authorized research evidence.
Periodically verify backup integrity and restoration procedures.

### CL-R07 — Insufficient Isolation

Treat Android and Termux as working environments, not security boundaries.
Use appropriate isolation controls when an experiment requires them.

## 05. Risk Acceptance

The current acceptance decision for all seven registered risks is:

**Accepted**

This records the current project-level risk decision. Acceptance does not
remove the responsibility to maintain controls, monitor changes, or review
the risks when circumstances change.

A risk must be reassessed when:

- Its scope or likelihood changes.
- Its potential impact increases.
- A new vulnerability or security incident is discovered.
- Existing controls become ineffective.
- The lab architecture or operating environment changes.
- New evidence changes the original assessment.

## 06. Ownership and Review

**Assigned role:** CyberLab Maintainer

The assigned role is responsible for maintaining the register, monitoring
the risks, recording changes, and reviewing treatment controls.

A named individual may be recorded when individual accountability is
required.

**Review Date:** Not scheduled

**Next Review:** To be determined by the CyberLab Maintainer.

## 07. Risk Status Definitions

| Status | Meaning |
|---|---|
| Open | The risk remains active and requires monitoring. |
| In Progress | Treatment or mitigation activities are underway. |
| Closed | The risk has been resolved or formally retired. |

## 08. Risk Register Management

Every change to a risk assessment must be documented.

Changes to likelihood, impact, ownership, acceptance, or status must retain
an appropriate decision record.

Risk acceptance must not be interpreted as authorization to conduct
activities outside the approved CyberLab scope.

---

**Document:** CyberLab Risk Register  
**Classification:** Internal  
**Governance Area:** Risk Management  
**Register Status:** Active  
