# --- !Ups

-- ============================================================
-- Lumen seed data — idempotent inserts
-- Each page: INSERT ... WHERE NOT EXISTS
-- Links computed from wiki-link references in content
-- ============================================================

-- 1. Getting Started
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'getting-started', 'Getting Started',
'# Getting Started with Lumen

Welcome to the **Lumen** engineering knowledge base. This wiki collects our team''s technical documentation, design decisions, and operational runbooks in one searchable, interlinked space.

## What you''ll find here

Every page in Lumen is written in Markdown and supports `[[wiki-style links]]` that automatically create backlinks. When you reference another page with double brackets, that page will show an incoming link back to yours — a living web of interconnected documentation.

## How to use this wiki

1. **Browse** the [[Architecture Overview]] to understand the system at a high level.
2. **Dive into** the [[API Design Guidelines]] before writing your next endpoint.
3. **Review** the [[Code Review Process]] to understand how we collaborate.
4. **Follow** the [[Deployment Guide]] when you are ready to ship.

## Conventions

- Page titles use Title Case and become URL slugs via lowercasing and hyphenation.
- Wiki links `[[like this]]` create automatic backlinks.
- Markdown content is rendered as safe HTML — no raw script execution is allowed.
- Every page shows its incoming backlinks at the bottom, so you can discover related content organically.

If you are setting up a new service, start with [[Database Schema]] to understand our data model conventions, then check [[Error Handling Patterns]] for consistency across the codebase.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'getting-started');

-- 2. Architecture Overview
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'architecture-overview', 'Architecture Overview',
'# Architecture Overview

Lumen itself runs on the **Play Framework** with Scala, backed by an embedded H2 database (PostgreSQL in production). This document describes the system architecture for the services we build and operate.

## System Layers

### Presentation Layer

Our services expose RESTful APIs consumed by web and mobile clients. All endpoints follow the conventions in [[API Design Guidelines]]. Authentication uses the flow described in [[Security Guidelines]].

### Domain Layer

Business logic lives in pure Scala service classes, never in controllers. We enforce this separation strictly: controllers parse HTTP, services implement behavior, repositories manage persistence.

### Persistence Layer

We use relational databases with schemas documented in [[Database Schema]]. Migrations are managed through Play evolutions (or Flyway for larger services). Every migration is reversible and idempotent.

## Deployment Model

Services run as Docker containers orchestrated by Kubernetes. See [[Deployment Guide]] for the full pipeline — from CI through canary releases to production monitoring. Our [[Monitoring Setup]] page covers dashboards, alerts, and SLO definitions.

## Key Principles

- **Stateless services**: no sticky sessions, no local file system state.
- **Observability first**: every service emits structured logs, metrics, and traces before it ships.
- **Fail closed**: default-deny on errors — see [[Error Handling Patterns]] for the canonical approach.
- **Test at every level**: unit, integration, contract, and end-to-end — see [[Testing Strategy]].

For performance-sensitive paths, consult [[Performance Tuning]] before optimizing — measure first, then improve.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'architecture-overview');

-- 3. API Design Guidelines
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'api-design-guidelines', 'API Design Guidelines',
'# API Design Guidelines

Consistent APIs are the backbone of a maintainable system. These guidelines apply to every REST and gRPC endpoint we build.

## REST Conventions

### URL Structure

Use plural nouns for collections and nested resources sparingly (one level deep maximum):

```
GET    /api/v1/orders
GET    /api/v1/orders/{id}
POST   /api/v1/orders
PUT    /api/v1/orders/{id}
DELETE /api/v1/orders/{id}
GET    /api/v1/orders/{id}/items
```

### HTTP Status Codes

| Status | Meaning |
|--------|---------|
| 200 OK | Successful GET, PUT, or PATCH |
| 201 Created | Successful POST returning the created resource |
| 204 No Content | Successful DELETE |
| 400 Bad Request | Malformed input (validation errors) |
| 404 Not Found | Resource does not exist |
| 409 Conflict | Request conflicts with current state |
| 422 Unprocessable | Semantic validation failure |
| 500 Internal Server | Unexpected server error |

### Error Responses

All errors return a consistent JSON envelope. See [[Error Handling Patterns]] for the full specification, including error codes, messages, and field-level validation details.

## Versioning

We version APIs in the URL path (`/api/v1/...`). Breaking changes require a new major version. Additive changes (new fields, new endpoints) do not require a version bump but must be backwards-compatible.

## Authentication

All API endpoints require authentication. The [[Security Guidelines]] page describes token issuance, refresh, and validation in detail. Never accept unauthenticated requests on production endpoints.

## Pagination

Collection endpoints MUST support cursor-based pagination. Follow the profiling approach in [[Performance Tuning]] before adding caching layers.

## Related Pages

- [[Database Schema]] — persistence conventions
- [[Testing Strategy]] — contract testing for API endpoints
- [[Code Review Process]] — API changes are reviewed against these guidelines',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'api-design-guidelines');

-- 4. Database Schema
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'database-schema', 'Database Schema',
'# Database Schema

Our relational database conventions ensure consistency, performance, and maintainability across all services.

## Naming Conventions

- **Tables**: plural, snake_case (`users`, `order_items`)
- **Columns**: snake_case, descriptive (`created_at`, `shipping_address_id`)
- **Primary keys**: `id` (BIGINT, auto-increment or UUID)
- **Foreign keys**: `{referenced_table_singular}_id` (`user_id` references `users.id`)
- **Indexes**: `ix_{table}_{column(s)}`
- **Unique constraints**: `uq_{table}_{column(s)}`

## Column Types

| Logical Type | PostgreSQL | H2 / Dev |
|--------------|------------|----------|
| Auto ID | `BIGINT GENERATED ALWAYS AS IDENTITY` | `BIGINT AUTO_INCREMENT` |
| Text | `TEXT` | `CLOB` or `VARCHAR` |
| Timestamp | `TIMESTAMPTZ` | `TIMESTAMP` |
| Boolean | `BOOLEAN` | `BOOLEAN` |
| Money | `INTEGER` (cents) | `INTEGER` |
| Enum | `TEXT` + `CHECK` constraint | `VARCHAR` + `CHECK` |

## Constraints

Every table has a primary key. Business-unique columns carry `UNIQUE` constraints at the database level — never rely on application code alone for uniqueness. Foreign keys always specify `ON DELETE` behavior explicitly.

## Migrations

We use Play evolutions for schema management. Every migration is append-only: never edit an applied migration. Add a new one instead. See the [[Architecture Overview]] for how migrations fit into the deployment pipeline.

## Indexes

Index every foreign key, every column used in `WHERE` clauses, and every sort column. Composite indexes should put equality columns first, then range/sort columns. The [[Performance Tuning]] page covers query plan analysis and index optimization in depth.

## Related

- [[API Design Guidelines]] — how the API layer maps to schemas
- [[Deployment Guide]] — running migrations in production
- [[Error Handling Patterns]] — database error translation',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'database-schema');

-- 5. Deployment Guide
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'deployment-guide', 'Deployment Guide',
'# Deployment Guide

This guide covers the end-to-end deployment pipeline for our services — from pull request to production.

## Pipeline Overview

1. **Code Review**: All changes go through [[Code Review Process]] before merge.
2. **CI Build**: Automated tests run — see [[Testing Strategy]] for the test pyramid.
3. **Artifact Build**: Docker images are built and pushed to the registry.
4. **Staging Deploy**: Canary deployment to staging environment.
5. **Smoke Tests**: Automated health checks and critical-path tests.
6. **Production Deploy**: Rolling update across production nodes.
7. **Monitor**: Dashboards and alerts via [[Monitoring Setup]].

## Docker Conventions

Every service ships a `Dockerfile` at its repository root. Images are tagged with the git SHA and a semantic version. Base images are pinned to digest hashes for reproducibility.

## Kubernetes Configuration

Deployment manifests live alongside the service code in a `k8s/` directory. We use Kustomize for environment-specific overlays. Resource requests and limits are mandatory for every container.

## Rollback Procedure

If the [[Monitoring Setup]] detects an elevated error rate after deploy, the on-call engineer initiates a rollback by reverting the deployment to the previous image tag. The [[Incident Response]] page covers the full escalation process.

## Health Checks

Every service exposes `GET /health` (liveness) and `GET /health/ready` (readiness) endpoints. Kubernetes uses these for automated restarts and traffic routing. The health endpoints check database connectivity and upstream dependencies without exposing internals.

## Environment Configuration

Configuration is injected via environment variables (never hardcoded). Secrets are managed through a vault service and mounted as files. See [[Security Guidelines]] for secret management policies.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'deployment-guide');

-- 6. Testing Strategy
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'testing-strategy', 'Testing Strategy',
'# Testing Strategy

Our testing approach ensures confidence at every level of the stack — from individual functions to full system behavior.

## Test Pyramid

```
        /\
       /E2E\          Few: critical user journeys
      /------\
     /Integration\    Some: API contracts, DB queries
    /--------------\
   /   Unit Tests   \  Many: pure logic, edge cases
  /------------------\
```

## Unit Tests

Unit tests cover pure business logic, validation, and transformation functions. They run in milliseconds and have zero external dependencies. Mock at the function boundary, not at the network.

## Integration Tests

Integration tests verify database queries, API contracts, and message queues. Each test manages its own transaction and rolls back afterward. The [[Database Schema]] page documents our test database setup.

## Contract Tests

Contract tests ensure API providers and consumers stay compatible. Provider tests verify the API matches the published contract. Consumer tests verify the client can parse real responses. These run in CI on every pull request.

## End-to-End Tests

E2E tests exercise critical user journeys in a staging environment. They cover: user registration, core CRUD flows, and payment processing. E2E tests are run before every production deployment — see [[Deployment Guide]].

## Test Data

Tests use factories with realistic data, not hand-crafted edge cases hidden in helper functions. The [[Code Review Process]] includes a test-quality checklist reviewers must verify.

## Performance Tests

Load tests run weekly against the staging environment. The [[Performance Tuning]] page covers profiling methodology and optimization patterns. Performance regressions block deploys.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'testing-strategy');

-- 7. Error Handling Patterns
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'error-handling-patterns', 'Error Handling Patterns',
'# Error Handling Patterns

Consistent error handling makes systems debuggable, secure, and user-friendly. These patterns apply to every service we build.

## Core Principle: Fail Closed

On any unexpected error, the system must deny further progress — never proceed in an unknown state. This means returning an error response rather than silently succeeding with partial or incorrect data.

## Error Classification

| Category | HTTP Status | Example |
|----------|-------------|---------|
| Validation | 400 or 422 | Missing required field, malformed input |
| Not Found | 404 | Resource does not exist |
| Conflict | 409 | Duplicate unique key, stale version |
| Authorization | 403 | Valid credentials but insufficient permissions |
| Authentication | 401 | Missing or expired token |
| Upstream Failure | 502 | Database timeout, dependent service error |
| Internal | 500 | Unexpected null, unhandled exception |

## Error Response Format

All errors return a consistent JSON envelope:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "One or more fields are invalid.",
    "fields": [
      {"field": "email", "message": "Must be a valid email address"}
    ]
  }
}
```

## Logging

Every error is logged with full context — stack trace, request ID, user ID, and relevant parameters. Logs never contain secrets or personally identifiable information. The [[Monitoring Setup]] page covers log aggregation and alerting.

## Client-Facing Messages

Error messages returned to clients are generic and safe. Internal details (stack traces, SQL, file paths) stay in server logs. This prevents information disclosure while keeping the system debuggable.

## Database Errors

Database constraint violations are translated to domain errors in the repository layer. The [[Database Schema]] page documents constraint naming so error translation is consistent. Connection errors trigger circuit breakers — see [[Performance Tuning]] for resilience patterns.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'error-handling-patterns');

-- 8. Code Review Process
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'code-review-process', 'Code Review Process',
'# Code Review Process

Code review is our primary quality gate. Every change is reviewed by at least one other engineer before merge.

## Review Checklist

### Correctness
- Does the code do what the ticket or PR description claims?
- Are edge cases handled (null, empty, boundary values)?
- Are error paths tested and safe? See [[Error Handling Patterns]].

### Design
- Does the change follow existing patterns in the codebase?
- Are new abstractions justified and well-named?
- Does it introduce coupling that could be avoided?

### Testing
- Are there tests for the happy path and key error paths?
- Do integration tests exercise real database queries and API calls?
- See [[Testing Strategy]] for our full test expectations.

### Security
- Is user input validated and sanitized?
- Are authorization checks in place (not just authentication)?
- See [[Security Guidelines]] for the complete security checklist.

### Performance
- Are there N+1 queries or unnecessary database calls?
- Is pagination applied to collection endpoints?
- See [[Performance Tuning]] for profiling guidance.

## Process

1. Author opens a PR with a description, screenshots (if UI), and a self-review.
2. CI must pass all tests and linting before human review begins.
3. At least one approving review is required.
4. Author merges after approval — reviewers do not merge unless asked.
5. The [[Deployment Guide]] covers what happens after merge.

## Culture

Reviews are about the code, not the person. Assume good intent. Ask questions rather than making demands. A reviewer who catches a bug is a teammate, not an adversary.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'code-review-process');

-- 9. Performance Tuning
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'performance-tuning', 'Performance Tuning',
'# Performance Tuning

Performance work follows a strict discipline: measure, profile, optimize, measure again. Never optimize without data.

## Measurement

Before making any change, establish baseline metrics:
- **Response time**: p50, p95, p99 latency from the load balancer.
- **Throughput**: requests per second at each tier.
- **Error rate**: percentage of non-2xx responses.
- **Resource usage**: CPU, memory, database connections.

The [[Monitoring Setup]] page covers our metrics infrastructure and dashboards.

## Profiling

Use the following tools in order of preference:
1. Database query plans (`EXPLAIN ANALYZE`) for slow endpoints.
2. Application profiler for CPU-bound code paths.
3. Allocation profiling for memory pressure.

## Common Optimizations

### Database
- Add missing indexes — see [[Database Schema]] for indexing conventions.
- Batch related queries into a single round-trip.
- Use connection pooling with appropriate sizing.
- Denormalize only when query patterns prove it necessary.

### Application
- Cache expensive computations with TTL-based invalidation.
- Use asynchronous processing for non-critical side effects.
- Paginate all collection endpoints — see [[API Design Guidelines]].

### Infrastructure
- Right-size container resource limits based on profiling data.
- Enable HTTP/2 for multiplexed connections.
- Use CDN for static assets (but never for authenticated data).

## Anti-Patterns

- Adding a cache before measuring the actual bottleneck.
- Optimizing code that contributes less than 5% of total latency.
- Introducing complexity (distributed cache, message queue) for problems solvable with better SQL.

## Related

- [[Database Schema]] — index design
- [[Error Handling Patterns]] — circuit breakers and timeouts
- [[Deployment Guide]] — performance regression gates',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'performance-tuning');

-- 10. Monitoring Setup
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'monitoring-setup', 'Monitoring Setup',
'# Monitoring Setup

Observability is non-negotiable. Every service ships with metrics, logs, and alerts before its first production deploy.

## Metrics

All services expose a `GET /metrics` endpoint in Prometheus format. Standard metrics include:
- **Request duration**: histogram by endpoint and status code.
- **Request rate**: counter by endpoint.
- **Error rate**: counter by endpoint and error type.
- **Database query duration**: histogram by query name.
- **Connection pool**: gauge for active and idle connections.

## Dashboards

Every service has a standard Grafana dashboard with four rows:
1. **Golden signals**: latency, traffic, errors, saturation.
2. **Application**: endpoint-level breakdown.
3. **Database**: query performance and pool status.
4. **Infrastructure**: CPU, memory, network.

## Alerts

Alerts follow the [[Incident Response]] runbook. We alert on:
- Error rate exceeding 1% for 5 minutes.
- p95 latency exceeding 500ms for 5 minutes.
- Health check failures for 2 minutes.
- Database connection pool exhaustion.

Every alert must have a documented runbook link. No alert fires without a clear action for the on-call engineer.

## Logging

Structured JSON logs are shipped to a centralized aggregation system. Every log line includes: timestamp, level, service name, request ID, and message. The [[Error Handling Patterns]] page covers log content and redaction rules.

## SLOs

Service Level Objectives are defined in consultation with product teams. Typical targets:
- **Availability**: 99.9% uptime per rolling 30-day window.
- **Latency**: p95 under 500ms for read endpoints.
- **Freshness**: data visible within 5 seconds of write.

Error budgets are tracked monthly. Exhausting the error budget freezes feature deploys until reliability is restored.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'monitoring-setup');

-- 11. Security Guidelines
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'security-guidelines', 'Security Guidelines',
'# Security Guidelines

Security is every engineer''s responsibility. These guidelines apply to all code we ship.

## Authentication and Authorization

All endpoints require authentication unless explicitly marked public. Authorization checks happen at the service layer — never trust the client to self-identify roles. See [[API Design Guidelines]] for endpoint-level enforcement.

## Input Validation

Validate all input at the system boundary. Reject invalid data before it reaches business logic. Use allowlists, not blocklists. The [[Error Handling Patterns]] page covers validation error formatting.

## Output Encoding

Untrusted data is encoded for its output context — HTML, JavaScript, URLs, and SQL each require different encoding strategies. Never inject raw user content into the DOM or a SQL query. The [[Database Schema]] page covers parameterized queries.

## Secrets Management

Secrets never appear in source code, configuration files, or logs. Use a secrets manager with access audit trails. Rotate credentials on a regular schedule and immediately on suspected exposure. See [[Deployment Guide]] for how secrets reach production.

## Dependency Management

Pin all dependencies to exact versions with committed lockfiles. Audit dependencies for known vulnerabilities in CI. Remove unused dependencies to reduce attack surface.

## Data Protection

Encrypt sensitive data at rest and in transit. Apply the principle of least privilege to database access — services read only the columns they need. Mask PII in non-production environments.

## Related

- [[Code Review Process]] — security checklist for reviewers
- [[Architecture Overview]] — security in the system design
- [[Incident Response]] — security incident procedure',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'security-guidelines');

-- 12. Incident Response
INSERT INTO pages (slug, title, content, created_at, updated_at)
SELECT 'incident-response', 'Incident Response',
'# Incident Response

When something breaks, we follow a clear process to restore service and learn from the failure.

## Severity Levels

| Level | Definition | Response Time |
|-------|-----------|---------------|
| SEV1 | Complete outage or data loss | Immediate (any hour) |
| SEV2 | Major feature broken, no workaround | 30 minutes |
| SEV3 | Minor feature degraded, workaround exists | 4 hours |
| SEV4 | Cosmetic issue, no user impact | Next business day |

## Response Process

1. **Detect**: Alerts fire from [[Monitoring Setup]] dashboards or user reports.
2. **Acknowledge**: On-call engineer acknowledges within 5 minutes.
3. **Triage**: Determine severity and scope. Is this a known issue?
4. **Mitigate**: Restore service by any safe means — rollback, feature flag, or hotfix. See [[Deployment Guide]] for rollback procedures.
5. **Resolve**: Confirm the fix and verify metrics return to baseline.
6. **Postmortem**: Document what happened, why, and how we will prevent recurrence.

## Communication

During SEV1 and SEV2 incidents, the on-call engineer posts status updates every 30 minutes to the incident channel. Stakeholders are notified based on severity. Never speculate about root cause — report what you know and what you are doing.

## Postmortem Template

Every SEV1 and SEV2 incident produces a blameless postmortem within 3 business days:
- **Timeline**: minute-by-minute log of detection, response, and resolution.
- **Root Cause**: what specific change or condition triggered the incident.
- **Impact**: users affected, duration, data loss (if any).
- **Remediation**: immediate fixes applied.
- **Prevention**: long-term changes to prevent recurrence.

Postmortems are shared with the entire engineering team. Action items are tracked as tickets with owners and deadlines.',
CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
WHERE NOT EXISTS (SELECT 1 FROM pages WHERE slug = 'incident-response');

-- ============================================================
-- Backlinks — idempotent inserts mirroring wiki-link references
-- ============================================================

-- Getting Started links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'architecture-overview' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'architecture-overview');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'api-design-guidelines' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'api-design-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'code-review-process' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'code-review-process');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'getting-started'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'getting-started') AND l.target_slug = 'error-handling-patterns');

-- Architecture Overview links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'api-design-guidelines' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'api-design-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'security-guidelines' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'security-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'monitoring-setup' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'monitoring-setup');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'testing-strategy' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'testing-strategy');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'architecture-overview'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'architecture-overview') AND l.target_slug = 'performance-tuning');

-- API Design Guidelines links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'security-guidelines' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'security-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'performance-tuning');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'testing-strategy' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'testing-strategy');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'code-review-process' FROM pages p WHERE p.slug = 'api-design-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'api-design-guidelines') AND l.target_slug = 'code-review-process');

-- Database Schema links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'architecture-overview' FROM pages p WHERE p.slug = 'database-schema'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'database-schema') AND l.target_slug = 'architecture-overview');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'api-design-guidelines' FROM pages p WHERE p.slug = 'database-schema'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'database-schema') AND l.target_slug = 'api-design-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'database-schema'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'database-schema') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'database-schema'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'database-schema') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'database-schema'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'database-schema') AND l.target_slug = 'performance-tuning');

-- Deployment Guide links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'code-review-process' FROM pages p WHERE p.slug = 'deployment-guide'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'deployment-guide') AND l.target_slug = 'code-review-process');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'testing-strategy' FROM pages p WHERE p.slug = 'deployment-guide'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'deployment-guide') AND l.target_slug = 'testing-strategy');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'monitoring-setup' FROM pages p WHERE p.slug = 'deployment-guide'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'deployment-guide') AND l.target_slug = 'monitoring-setup');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'incident-response' FROM pages p WHERE p.slug = 'deployment-guide'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'deployment-guide') AND l.target_slug = 'incident-response');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'security-guidelines' FROM pages p WHERE p.slug = 'deployment-guide'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'deployment-guide') AND l.target_slug = 'security-guidelines');

-- Testing Strategy links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'testing-strategy'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'testing-strategy') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'testing-strategy'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'testing-strategy') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'code-review-process' FROM pages p WHERE p.slug = 'testing-strategy'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'testing-strategy') AND l.target_slug = 'code-review-process');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'testing-strategy'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'testing-strategy') AND l.target_slug = 'performance-tuning');

-- Error Handling Patterns links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'monitoring-setup' FROM pages p WHERE p.slug = 'error-handling-patterns'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'error-handling-patterns') AND l.target_slug = 'monitoring-setup');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'error-handling-patterns'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'error-handling-patterns') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'error-handling-patterns'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'error-handling-patterns') AND l.target_slug = 'performance-tuning');

-- Code Review Process links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'code-review-process'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'code-review-process') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'testing-strategy' FROM pages p WHERE p.slug = 'code-review-process'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'code-review-process') AND l.target_slug = 'testing-strategy');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'security-guidelines' FROM pages p WHERE p.slug = 'code-review-process'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'code-review-process') AND l.target_slug = 'security-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'code-review-process'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'code-review-process') AND l.target_slug = 'performance-tuning');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'code-review-process'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'code-review-process') AND l.target_slug = 'deployment-guide');

-- Performance Tuning links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'monitoring-setup' FROM pages p WHERE p.slug = 'performance-tuning'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'performance-tuning') AND l.target_slug = 'monitoring-setup');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'performance-tuning'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'performance-tuning') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'api-design-guidelines' FROM pages p WHERE p.slug = 'performance-tuning'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'performance-tuning') AND l.target_slug = 'api-design-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'performance-tuning'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'performance-tuning') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'performance-tuning'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'performance-tuning') AND l.target_slug = 'deployment-guide');

-- Monitoring Setup links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'incident-response' FROM pages p WHERE p.slug = 'monitoring-setup'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'monitoring-setup') AND l.target_slug = 'incident-response');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'architecture-overview' FROM pages p WHERE p.slug = 'monitoring-setup'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'monitoring-setup') AND l.target_slug = 'architecture-overview');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'monitoring-setup'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'monitoring-setup') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'performance-tuning' FROM pages p WHERE p.slug = 'monitoring-setup'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'monitoring-setup') AND l.target_slug = 'performance-tuning');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'monitoring-setup'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'monitoring-setup') AND l.target_slug = 'error-handling-patterns');

-- Security Guidelines links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'api-design-guidelines' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'api-design-guidelines');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'error-handling-patterns' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'error-handling-patterns');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'database-schema' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'database-schema');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'code-review-process' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'code-review-process');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'architecture-overview' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'architecture-overview');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'incident-response' FROM pages p WHERE p.slug = 'security-guidelines'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'security-guidelines') AND l.target_slug = 'incident-response');

-- Incident Response links
INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'monitoring-setup' FROM pages p WHERE p.slug = 'incident-response'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'incident-response') AND l.target_slug = 'monitoring-setup');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'deployment-guide' FROM pages p WHERE p.slug = 'incident-response'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'incident-response') AND l.target_slug = 'deployment-guide');

INSERT INTO links (source_page_id, target_slug)
SELECT p.id, 'architecture-overview' FROM pages p WHERE p.slug = 'incident-response'
AND NOT EXISTS (SELECT 1 FROM links l WHERE l.source_page_id = (SELECT id FROM pages WHERE slug = 'incident-response') AND l.target_slug = 'architecture-overview');

# --- !Downs

DELETE FROM links;
DELETE FROM pages;
