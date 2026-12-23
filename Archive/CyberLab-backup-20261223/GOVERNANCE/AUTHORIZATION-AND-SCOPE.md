# Authorization and Scope

## 1. Requirement

All testing must be limited to assets owned by the operator or explicitly authorized by the asset owner or an authorized representative. Authorization must exist before activity begins. Being connected to a network or being able to access a system does not imply permission to test it.

## 2. Scope record

Create a scope record for each experiment that could interact with a device, service, application, account, or network.

Record:

- Experiment ID and title.
- Requestor, operator, and authorizing owner/representative.
- Written authorization reference and date.
- Exact assets in scope (device names, lab hostnames, or other unambiguous identifiers).
- Explicit exclusions and third-party dependencies.
- Permitted activity at a high level.
- Start/end window and any rate or availability constraints.
- Data handling requirements.
- Contact and stop procedure.
- Approval status and reviewer.

## 3. Prohibited assumptions

- A home, school, workplace, public, or shared network is not automatically in scope.
- Owning a phone does not authorize testing the router, carrier infrastructure, or other connected devices.
- Publicly reachable services are not automatically authorized targets.
- A previous approval does not automatically cover a new asset, method, or time window.

## 4. Stop conditions

Stop and seek clarification when an asset is outside scope, ownership is unclear, unexpected impact occurs, service stability is affected, sensitive information is encountered, or authorization expires or is withdrawn.

## 5. Record retention

Keep the authorization reference with the experiment record. Do not publish private authorization documents or personal contact details in a public repository; record a controlled reference instead.
