# CyberLab Security Policy

## 1. Scope

This policy covers CyberLab files, scripts, tools, dependencies, test data, logs, virtual-machine assets, and access to the host environment.

## 2. Baseline requirements

- Maintain a backup before material changes to important files, configurations, or VM images.
- Obtain software from identifiable, reputable sources and review its purpose, license, and integrity where practical.
- Do not run unknown scripts or binaries merely because they are labelled as security tools.
- Minimize privileges and use a dedicated lab account or isolated environment where available.
- Keep Android, Termux, packages, and tools reasonably maintained.
- Store secrets outside the repository; never put real production credentials in examples, logs, or archives.
- Review scripts before execution, especially those that modify files, install packages, change permissions, or communicate over a network.
- Keep experiments within their documented authorization and scope.
- Record significant configuration changes and the method for restoring the prior state.

## 3. Isolation statement

The `CyberLab` directory is organizational separation only. It does not prevent a process from accessing other permitted files, shared storage, networks, or services. Use a VM or another deliberately isolated environment when the experiment's risk requires it, and verify that isolation before use.

## 4. Security events

If a credential, private file, or sensitive record is exposed, stop the relevant activity, limit further sharing, notify the responsible owner, rotate/revoke exposed credentials as appropriate, preserve necessary audit information, and document the incident without copying the secret into the report.

## 5. Exceptions

Exceptions require a written reason, an identified approver, a defined duration, compensating controls, and a review date. Do not treat convenience as an exception approval.
