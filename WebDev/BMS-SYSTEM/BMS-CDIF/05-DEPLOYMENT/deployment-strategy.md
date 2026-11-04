# Deployment Strategy

## Frontends

Netlify may host the public, member, admin and client frontends.

## API and hook services

Use suitable server-side hosting for persistent backend services.
Static hosting alone is not sufficient for these services.

## Database

Use managed PostgreSQL or another approved PostgreSQL environment.
Apply reviewed, versioned migrations.

## CDN

Cloudflare may provide DNS, edge delivery and caching for approved
public assets.

Private member and financial documents require protected storage.

## Release requirements

Test, review, deploy to staging, verify and approve production release.
