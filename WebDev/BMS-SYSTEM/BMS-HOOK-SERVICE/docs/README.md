# Hook service implementation

Implement the HTTP server, health endpoint, Daraja callback route, safe event
logging, authenticated forwarding to the BMS API, idempotency and tests here.
Do not deploy a callback endpoint as production-ready until the end-to-end
transaction and reconciliation tests have passed.
