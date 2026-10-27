# UptimeRobot Guide
## KDCN Website Availability Monitoring

### Official Resources
Website: https://uptimerobot.com/
Monitor dashboard: https://dashboard.uptimerobot.com/monitors

### 1. Purpose
UptimeRobot monitors website availability and can notify the operator
when configured checks detect a problem.

It helps KDCN identify outages affecting public websites and services.

### 2. Suggested Monitoring Targets
Evaluate these existing KDCN websites:
- https://kingmandigital.co.ke/
- https://kdcn-store.netlify.app/
- https://kdcn-digital-platform.netlify.app/
- https://cto-website.netlify.app/

Add only websites that are still active and relevant.

### 3. Initial Setup
1. Sign in through the official website.
2. Open the monitor dashboard.
3. Add a monitor for an authorized website.
4. Choose an appropriate monitoring method.
5. Configure notification contacts.
6. Confirm that the monitor reports the expected status.
7. Investigate alerts rather than assuming every alert is a confirmed outage.

Available monitoring methods and plan limits can change. Check the
current dashboard for supported options and pricing.

### 4. Incident Response
When an alert arrives:
1. Open the affected website.
2. Test from another connection when practical.
3. Review the hosting provider's status information.
4. Inspect deployment history and application logs.
5. Record the cause and resolution.
6. Confirm recovery.

### 5. Important Limitation
A successful website availability check does not prove that every
application feature, database query, or backend operation works correctly.

Use application-level checks and logs for deeper diagnosis.

### 6. KDCN Monitoring Record
For each monitor, record:
- Website or service.
- Monitor type.
- Notification destination.
- Date configured.
- Last verification date.
- Known limitations.

Never publish private notification details or access credentials.

### Official Sources
https://uptimerobot.com/
https://dashboard.uptimerobot.com/monitors
