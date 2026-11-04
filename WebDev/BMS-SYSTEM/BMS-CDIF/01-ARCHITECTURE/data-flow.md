# System Data Flow

## Standard request

1. User interacts with an authorized portal.
2. Portal sends an HTTPS request to the API.
3. API authenticates the identity.
4. API checks permissions and resource ownership.
5. API validates the request and business rules.
6. API performs a controlled database operation.
7. API returns an appropriate response.
8. Sensitive operations produce audit records.

## Payment event

1. API creates a pending payment intent.
2. Provider request is initiated server-side.
3. Provider sends a callback to the hook service.
4. Hook validates and records the incoming event.
5. API verifies correlation and payment status.
6. Database records the result using an idempotent workflow.
7. Financial ledger changes only after required verification.

## Data classification

Public information, member information, confidential financial
information and restricted administrative information must have
defined access policies.
