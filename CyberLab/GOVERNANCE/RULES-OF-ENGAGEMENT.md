# Rules of Engagement

These rules apply to all CyberLab experiments and demonstrations.

1. Confirm authorization and the exact scope before starting.
2. Prefer local virtual machines, intentionally vulnerable training applications, synthetic datasets, and other deliberately designated lab resources.
3. Do not test unrelated third-party systems, shared networks, public services, or other people's devices without explicit authorization.
4. Use the least intrusive method that can answer the documented research question.
5. Avoid actions that could degrade availability, alter data, bypass access controls, or affect other users.
6. Do not collect, store, or disclose credentials, personal information, or customer data unless specifically authorized and necessary; synthetic data is the default.
7. Keep a record of test conditions, timestamps, tool versions, observations, and any unexpected behavior.
8. Stop immediately when scope is uncertain, an unexpected impact occurs, or sensitive data is exposed.
9. Do not transfer experimental scripts, configurations, or findings into operational systems without separate review and approval.
10. Close the experiment with evidence handling, cleanup, documentation, and a status update.

## Pre-test gate

- [ ] Purpose and expected result documented.
- [ ] Asset ownership and authorization confirmed.
- [ ] Scope and exclusions recorded.
- [ ] Risks and possible side effects reviewed.
- [ ] Backup or recovery approach considered.
- [ ] Synthetic test data prepared.
- [ ] Stop conditions understood.

If any essential item is unresolved, do not begin the experiment.
