> **About this fork.** This is my work on a Product Engineer case study. The original code is by [rakamindev](https://github.com/rakamindev/ai-interview-platform), and `main` is kept as I received it.
>
> My changes are on [`feat/candidate-assessment-revamp`](https://github.com/SultanZhalifa/ai-interview-platform/tree/feat/candidate-assessment-revamp): tenant scoping on the portfolio endpoints, credentials and candidate data filtered from the logs, fit/gap reports that generate one at a time and mark unmeasured skills as not assessed, plus RSpec and Vitest suites with CI. The write-up is in [`assessment/`](https://github.com/SultanZhalifa/ai-interview-platform/tree/feat/candidate-assessment-revamp/assessment).

# The Product
Please refer to https://github.com/rakamindev/ai-interview-platform/wiki for initial product specification

# The Platform

A two-service application used for the Product Engineer case study. It is provided as a single repository so the whole thing clones, runs, and releases as one unit.

```
.
├── api/    # Backend service (Ruby on Rails, PostgreSQL, Redis/Sidekiq)
└── web/    # Frontend web app (React 18 + TypeScript, Vite, Tailwind)
```

The two services run together: the web app talks to the API over REST and WebSocket.

## Running it locally

Each service has its own setup guide. Run the API first, then the web app pointed at it.

1. **API** — see [`api/README.md`](api/README.md). Rails app; needs Ruby (see `api/.ruby-version`), PostgreSQL, and Redis. It serves on `http://localhost:3001`.
2. **Web** — see [`web/README.md`](web/README.md). Vite app; `npm install`, copy `.env.example` to `.env`, point `VITE_API_BASE_URL` at the API, then `npm run dev`. It serves on `http://localhost:5173`.

## Notes for the case study

- This is the codebase you assess, harden, and release. Treat it as a version about to ship to a client.
- Work in the `/assessment` folder at the repo root for your written deliverables; code changes go in `api/` or `web/`.
- See the case-study brief you were given for what to produce and how it is evaluated.
