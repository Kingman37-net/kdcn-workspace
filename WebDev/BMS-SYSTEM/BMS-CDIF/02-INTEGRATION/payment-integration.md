# Payment Integration Standard

## Scope

This standard governs M-PESA Daraja and future payment providers.

## Requirements

- Keep provider credentials server-side.
- Create an internal payment intent before initiation.
- Correlate callbacks to internal references.
- Validate callback structure and required fields.
- Detect duplicate provider events.
- Verify payment status using appropriate provider mechanisms.
- Reconcile unmatched and disputed events.
- Maintain safe audit records.
- Prevent duplicate financial credits.

## Financial authority

Only the trusted API/database workflow may authorize a ledger posting.

A callback alone must never be treated as proof of settlement.
