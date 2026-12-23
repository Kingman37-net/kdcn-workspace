# 01 Asset Discovery

## Purpose

Collect ownership-aware asset metadata for explicitly authorized domains and laboratory systems. Record the source and time of every observation; discovery is not authorization.

## Required Context

Every record must identify the source, observation date and timezone, authorized asset or lab alias, and the relevant experiment or assessment ID. State whether the information is observed, inferred, or independently verified.

## Collection and Handling

- Confirm ownership or written authorization before collection or validation.
- Keep activity within the exact approved scope and time window.
- Use least privilege and avoid unnecessary collection.
- Sanitize outputs before sharing; remove credentials, tokens, personal data, and unrelated third-party information.
- Preserve original evidence where required and record integrity references.
- Document errors, incomplete results, and confidence limitations.

## Record Fields

Asset alias; source; date/time; method summary; result; evidence reference; confidence; limitation; owner; review status.

## Related Controls

See the project-root `GOVERNANCE/` directory for authorization, data classification, rules of engagement, and security policy.
