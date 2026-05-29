# Sleekly Journal Microservice (`sleekly-journal-service`)

This is the Journal Microservice for the daily log and reflection diary (**Sleekly**). It manages personal logs, mood score aggregations, and wellness self-checks. Built with **Rust (Axum)** and **SQLx (PostgreSQL)**.

---

## ⚡ Features

* Daily log entry logs and markdown content persistence
* Wellness daily self-checks (e.g. hydration, sleep, exercise)
* Mood evaluation scoring (automatic mood index calculation)
* Authenticated database queries partitioned by `user_id`

---

## 🛠️ API Routes

All endpoints require JWT headers and are prefixed with `/api/journal`:

* `GET /api/journal/entries` - List journal entries history
* `GET /api/journal/:date` - Get log entry for a specific date (YYYY-MM-DD)
* `PUT /api/journal/:date` - Create or update log entry
* `GET /api/journal/stats/mood` - Aggregate mood statistics history
* `GET /api/journal/health` - Database connection and service health check

---

## 🚀 Running Locally

### Prerequisites
1. **Rust toolchain**
2. **PostgreSQL** database
3. **JWT_SECRET** shared with the Auth Microservice to verify user sessions

### Running manually
1. Set up a `.env` file at the root:
   ```env
   DATABASE_URL=postgresql://sleekly:sleekly@localhost:5432/sleekly
   JWT_SECRET=dev-jwt-secret-change-in-production
   FRONTEND_URL=http://localhost:3000
   PORT=8083
   RUST_LOG=sleekly_journal_service=debug,tower_http=info
   ```
2. Run database migrations:
   ```bash
   sqlx migrate run
   ```
3. Boot the application:
   ```bash
   cargo run
   ```
