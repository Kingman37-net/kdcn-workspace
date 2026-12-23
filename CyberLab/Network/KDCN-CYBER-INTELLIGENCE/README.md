# KDCN Cyber Intelligence

## Purpose
A structured defensive workflow for authorized asset discovery, exposure review, vulnerability intelligence, controlled validation, monitoring, analysis, and remediation.

## Pipeline
1. Asset discovery
2. External exposure inventory
3. Vulnerability intelligence
4. Authorized validation
5. Monitoring
6. Analysis
7. Remediation and retest

## Safety Boundary
The default target list contains loopback (`127.0.0.1`) only. Do not add external targets unless they are owned by the operator or covered by explicit written authorization. A target list is not proof of authorization. Do not broaden scope based on search results or tool output.

## Scripts
- `scripts/kdcn.py` — checks the local project structure.
- `scripts/dns_lookup.py` — resolves configured target names.
- `scripts/http_inspect.py` — inspects the local demonstration endpoint.
- `scripts/nmap_scan.py` — invokes Nmap for targets in the authorized target file.

Review scripts and confirm target scope before running them. Generated files belong in the designated analysis and validation folders.

## Configuration
Use `config/config.env.example` and `config/scan.env.example` as references. Create local private configuration files on the device. Never commit API keys or credentials.

## Output
Generated results should include timestamp, target count, source, and limitations. Sanitize before sharing.
