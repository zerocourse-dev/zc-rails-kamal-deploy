# Rails + Kamal Deploy

A ZeroCourse project for the **Ruby on Rails Mastery** path, Module 9: Deployment, Infrastructure & Production Operations.

A Rails 8 API app pre-configured for Kamal-based deployment. The skeleton gives you a working Rails app with Dockerfile, Kamal config templates, GitHub Actions CI, an application-level health check, and observability scaffolding. You fill in the deployment glue and ship it to a real server.

## What's in the skeleton

```
.github/workflows/
├── ci.yml                    (Rails 8 default — Brakeman, Rubocop)
├── tests.yml                 (RSpec — runs the project's specs)
└── deploy.yml.example        (Kamal deploy on push to main — copy to deploy.yml)

config/
├── deploy.yml.example        (Kamal config — copy to deploy.yml and fill in)
└── initializers/
    └── observability.rb      (Stubs for OpenTelemetry, Prometheus, lograge)

app/
└── controllers/
    └── health_controller.rb  (Skeleton — /healthz with dependency checks)

Dockerfile                    (Rails 8 default — multi-stage Ruby production image)
```

## What you'll build / configure

1. **Implement `HealthController#show`** — return JSON of dependency states (database, cache, etc.). Powers your `/healthz` endpoint that Kamal's proxy and external uptime monitors use.

2. **Copy `config/deploy.yml.example` → `config/deploy.yml`** and fill in:
   - Your server IP
   - Your Docker Hub username
   - Your domain
   - Whatever accessories you need (Postgres, Redis)

3. **Copy `.github/workflows/deploy.yml.example` → `.github/workflows/deploy.yml`** and add the GitHub secrets for:
   - `KAMAL_REGISTRY_PASSWORD` (Docker Hub token)
   - `RAILS_MASTER_KEY` (contents of `config/master.key`)
   - `SSH_PRIVATE_KEY` (key for the deploy user)

4. **Wire up real observability** in `config/initializers/observability.rb`. Pick what your team needs — OpenTelemetry traces, Prometheus metrics, lograge for structured logs. The stub shows the patterns; uncomment what you want.

5. **Deploy.** `bundle exec kamal setup` once, then `bundle exec kamal deploy` for every release. CI does this automatically once `deploy.yml` is wired.

## Getting Started

1. `bundle install`
2. `bundle exec rails db:create db:migrate`
3. `bundle exec rspec` — 3 tests fail initially (HealthController + deploy.yml)
4. Implement HealthController, copy deploy.yml.example → deploy.yml, copy deploy workflow
5. All tests pass
6. Then go deploy it to a real server.

## What the tests check

The 9 specs cover the **scaffolding correctness**, not the full deployment:
- Dockerfile exists and is FROM Ruby
- `config/deploy.yml.example` exists with proxy and registry sections
- CI workflow exists
- Deploy workflow exists (you copy from .example)
- Rails `/up` endpoint works (built-in)
- Custom `/healthz` returns JSON with status + checks

CI cannot fully test "actually deployed to a real server" — that part is verified manually when you run `kamal deploy`.

## Tips

- **The Rails 8 Dockerfile is production-ready out of the box.** Don't rewrite it unless you have a specific reason. It's multi-stage, copies only what's needed, runs as a non-root user, and sets up the right env.
- **Kamal's proxy handles SSL via Let's Encrypt automatically.** Set `proxy.ssl: true` and `host: your-domain.com` and you're done. No nginx/Caddy/Traefik config required.
- **Kamal accessories cover most sidecars.** You usually don't need Kubernetes for a single-app deployment with Postgres + Redis. Kamal accessories are the right size for that.
- **Zero-downtime rolling deploys are automatic.** Kamal starts a new container, waits for it to be healthy, swaps traffic, then stops the old one. Your `/healthz` endpoint is what makes "healthy" meaningful.
- **`bin/kamal` is your friend** — `kamal logs`, `kamal app exec rails console`, `kamal accessory boot db`. Read the help.
- **The observability stub is opinionated about what NOT to do.** Don't paste 200 lines of OpenTelemetry config because some blog said so. Wire up what you need; remove the rest.

## Stretch goals (build on top of the skeleton)

- **Real deploy.** Get a Hetzner/DigitalOcean/Vultr server, point a domain at it, run `kamal setup` + `kamal deploy`. Document the steps in `DEPLOYMENT.md`.
- **Postgres accessory.** Add it to deploy.yml; switch from sqlite to postgres in production.
- **Real observability.** Add OpenTelemetry + an exporter to a free tier (Honeycomb, Grafana Cloud).
- **Database backups.** Add a Kamal hook or cron job that snapshots Postgres to S3.
- **Secrets rotation runbook.** Write what to do when the master key leaks.

## Running Tests

```bash
bundle exec rspec                                       # All tests
bundle exec rspec spec/config/                          # Scaffolding presence
bundle exec rspec spec/requests/health_spec.rb          # Health endpoints
```

## Submission

Push to your fork. CI runs the suite. When the 9 specs pass AND you've deployed to a real server (with screenshots or curl output as proof), you're done. The point isn't passing tests — it's having a real Rails app running in production with you knowing exactly how it got there.
