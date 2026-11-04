# Service Boundaries

## Frontends

Public, member, admin and client portals own presentation and
user interaction. They do not own authoritative business rules.

## API

The API owns authentication, authorization, validation,
business workflows and controlled database operations.

## Database

The database repository owns versioned schema definitions,
migrations, constraints, indexes and database documentation.

## Hook service

The hook service receives external provider events, validates
transport-level requirements and coordinates trusted processing
with the API.

## CDN

The CDN repository contains approved public static assets only.

## CDIF

CDIF owns system-wide governance and cross-repository contracts.
