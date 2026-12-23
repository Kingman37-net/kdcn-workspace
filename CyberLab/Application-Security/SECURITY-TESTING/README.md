# Security Testing

## 01. Purpose

Plan and record controlled validation of applications against documented security requirements.

## 02. Scope and Operating Boundary

Testing requires written authorization and exact scope. Use local or designated training targets; stop if the target or impact is uncertain.

## 03. Required Records and Controls

Objective; owner; authorization reference; target and exclusions; test window; method summary; expected impact; evidence; findings; cleanup and sign-off.

## 04. Standard Workflow

1. Define the objective and identify the asset, project, or environment.
2. Confirm ownership, authorization, exclusions, and data classification.
3. Prepare a suitable working environment and a recoverable backup.
4. Use documented, reviewed procedures and least-privilege access.
5. Record factual observations, evidence references, and limitations.
6. Validate the result and obtain review where required.
7. Record remediation, cleanup, retention, or closure decisions.

## 05. Documentation Quality

Each record should have a unique identifier where practical, an owner or responsible role, a date, a clear status, and links to supporting evidence. Distinguish verified facts from assumptions and recommendations. Record the version of tools and platforms when it affects reproducibility.

## 06. Security and Data Handling

Do not commit passwords, access tokens, private keys, recovery codes, production data, or unredacted personal information. Use synthetic examples. Treat logs, screenshots, exports, and VM images as potentially sensitive. Follow the CyberLab governance policies and the applicable authorization and scope record.

## 07. Related Governance

- `../../GOVERNANCE/AUTHORIZATION-AND-SCOPE.md` — authorization and scope.
- `../../GOVERNANCE/RULES-OF-ENGAGEMENT.md` — operational boundaries.
- `../../GOVERNANCE/DATA-CLASSIFICATION.md` — information handling.
- `../../GOVERNANCE/SECURITY-POLICY.md` — security baseline.
- `../../GOVERNANCE/CHANGE-MANAGEMENT.md` — controlled changes.
