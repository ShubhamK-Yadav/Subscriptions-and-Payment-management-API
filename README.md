# Subscription and Payments API

A Ruby on Rails API that lets a business manage its customers, plans, subscriptions and payments.

> **Status:** early development. PostgreSQL is set up locally. The features below are planned and not yet built.

## Planned features

### Stage 1: Core
- [ ] User authentication (users can only access their own data)
- [ ] Plans (monthly and yearly billing)
- [ ] Customer management
- [ ] Subscription management (create, change status, cancel, track renewal dates)
- [ ] Tests and CI

### Stage 2: Payments
- [ ] Stripe payments (test mode)
- [ ] Signed webhooks with duplicate event handling
- [ ] Idempotency keys to prevent duplicate charges
- [ ] Invoices

### Stage 3: Renewals
- [ ] Scheduled subscription renewals
- [ ] Retries and handling of repeatedly failing jobs

## Tech stack

| Area | Technology |
|---|---|
| Backend | Ruby on Rails |
| Database | PostgreSQL |
| Background jobs (planned) | Sidekiq and Redis |
| Testing (planned) | RSpec |
| API docs (planned) | OpenAPI / Swagger |
| CI (planned) | GitHub Actions |
| Hosting (planned) | Render and Neon |

## Domain model

- **User:** a business using the API
- **Customer:** a subscriber belonging to a user
- **Plan:** price and billing interval
- **Subscription:** links a customer to a plan
- **Invoice:** an amount due for a subscription period
- **Payment:** an attempt to pay an invoice

## Design goals

- Store money as whole numbers in the smallest unit (pence)
- Control subscription status changes with a state machine
- Use database constraints to prevent duplicate charges
- Make background jobs safe to run more than once

## Getting started

### Prerequisites

- Ruby and Bundler
- PostgreSQL, running locally with the default configuration

No database username or password is set. Rails connects as your operating system user, so a matching PostgreSQL role with permission to create databases is needed.

### Setup

```bash
git clone <repository-url>
cd <project-folder>
bundle install
bin/rails db:create
bin/rails db:migrate
```

### Run the app

```bash
bin/rails server
```

The app runs at `http://localhost:3000`.

## API documentation

To be added. Endpoints will be versioned under `/api/v1/`.
