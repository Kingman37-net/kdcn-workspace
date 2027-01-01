# Contributing to KDCN37K

**Workspace:** KDCN37K - KINGMAN DIGITAL CYBER NETWORK
**Maintainer:** KINGMAN KE - KENNEDY KITHIYA KITANGA

Thank you for wanting to contribute. KDCN37K is a proprietary workspace, so contributions work differently from open source. Read this file fully before you contribute.

---

## Who Can Contribute

- The maintainer, KINGMAN KE, is the primary contributor.
- External contributors may contribute only after written approval from the maintainer.
- No contribution is accepted without approval and without following this guide.

## What You Can Contribute

- Documentation fixes: typos, clarity, missing README sections
- Scripts: bug fixes, improvements, with tests
- Tools: Lab documentation for tools you tested in Lab
- Reports: Templates, checklists, validation evidence
- Security: Private reports following SECURITY.md, not public pull requests

## What You Cannot Contribute

- Secrets: No passwords, tokens, keys, credentials, client data
- Unauthorized tools: No tools for illegal access, exploitation without permission, or disruption
- Active client work: No client data, client systems, or client credentials
- Untested code: No code that has not been tested in Lab

## How To Contribute - Steps

1. Ask first. Contact maintainer with what you want to contribute and why.
2. Wait for approval. Do not start large work without approval.
3. Work in correct folder. Lab work in CyberLab/, Web work in WebDev/, scripts in Scripts/, docs in Docs/.
4. Test in Lab. Run the script or tool in controlled environment. Record evidence.
5. Check diff. Run git diff and review every line. Remove test files, secrets, and junk.
6. Commit clear. Example: Fix backup script to exclude SSH socket, tested in Lab
7. Document. Update README or CHANGELOG if your change affects behavior.
8. Submit. Follow maintainer instructions for submission. Do not push directly to main without approval.

## Code Style

- Bash: Use set -e where safe, quote variables, clear echo messages, no cd trap. Use git -C path instead of cd.
- Python: Clear names, comments for logic, no hardcoded secrets.
- Docs: Clear headings, no empty sections, link to parent README where needed.
- Files: No test files in workspace root. Test files live in Projects/ or Tests/.

## Security Rules For Contributors

- Follow SECURITY.md at all times.
- Defensive security only. Lab is for learning and defense.
- No testing on systems you do not own or do not have written permission to test.
- If you find a secret or vulnerability, report privately. Do not publish.

## Code of Conduct

All contributors must follow CONDUCT.md. Be respectful, professional, and responsible.

## Questions

Contact: kingmandigitalcybernetwork@gmail.com
Subject: KDCN37K Contribution - [Your Topic]
