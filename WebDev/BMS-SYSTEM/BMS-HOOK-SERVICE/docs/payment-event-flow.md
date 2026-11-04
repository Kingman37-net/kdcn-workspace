# Payment Event Flow

1. An authenticated member or authorised operator starts a payment through the BMS API.
2. The API creates a pending payment-intent record with a unique internal reference.
3. The server-side integration initiates the applicable Daraja request.
4. Safaricom sends the configured callback to the hook endpoint.
5. The hook validates the callback shape, records a safe event trace and forwards it to a protected API endpoint.
6. The API correlates the callback with the pending intent, checks required fields and duplicate/idempotency conditions, and performs provider-side verification or reconciliation as required by the integration.
7. Only the trusted API/database workflow changes the payment and member ledger state.

## Critical controls

- A callback is an external claim, not independent proof that money settled.
- Use an internal transaction/reference ID and provider checkout/request identifiers for correlation.
- Make callback processing idempotent so duplicate events cannot create duplicate credits.
- Never accept an amount, phone number, receipt number or member identity solely because it was supplied by the browser.
- Keep provider secrets and the hook-to-API secret server-side.
- Do not log PINs, access tokens or unnecessary personal information.
- Define retry, timeout, dead-letter/manual-review and reconciliation procedures before production.

This document is an integration design baseline, not confirmation that a live
Daraja integration has been configured or certified.
