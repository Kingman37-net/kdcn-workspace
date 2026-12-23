# Data Classification and Handling

## 1. Objective

Minimize the information held in CyberLab and prevent secrets or sensitive operational data from being exposed through files, logs, screenshots, archives, or Git history.

## 2. Classification levels

| Level | Examples | Handling |
|---|---|---|
| `PUBLIC` | Public documentation, non-sensitive examples | May be shared after checking licensing and accuracy. |
| `INTERNAL` | Lab notes, internal diagrams, non-sensitive test results | Keep within approved workspace; review before sharing. |
| `CONFIDENTIAL` | Private system details, non-public reports, personal information | Avoid storing unless necessary and authorized; restrict access and redact before sharing. |
| `RESTRICTED` | Passwords, API tokens, private keys, session secrets, payment credentials | Do not store in the repository or ZIP. Use an approved secret manager or protected local environment when genuinely required. |

## 3. Default rules

- Use synthetic identities, sample records, and test credentials.
- Never commit real passwords, tokens, private keys, recovery codes, or production `.env` files.
- Do not place real customer, financial, health, or other sensitive personal data in routine lab experiments.
- Review logs and screenshots for secrets before retaining or sharing them.
- Keep necessary evidence minimal and access-controlled.
- Apply retention and secure disposal requirements to temporary data.

## 4. Repository handling

Use example files such as `.env.example` containing placeholders only. Keep local secret-bearing configuration out of Git using an appropriate `.gitignore`, and verify that it is not already tracked. Adding an ignore rule does not remove a file from Git history or untrack it.

If a secret is accidentally committed, treat it as exposed: arrange rotation/revocation with the relevant owner and address repository history through an approved cleanup process. Simply deleting the visible file is insufficient.
