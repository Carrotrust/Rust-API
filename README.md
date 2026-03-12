# Rust Backend Learning Project

This is a small learning project for building a Rust backend with:

- `axum` for the HTTP API
- `sqlx` for talking to PostgreSQL
- `postgres` as the database
- `docker` and `docker compose` for running the app and database together

The API is a simple user management service with CRUD routes.

## What This Project Does

The backend exposes these routes:

- `GET /` returns a simple welcome message
- `GET /users` returns all users
- `GET /users/:id` returns one user
- `POST /users` creates a user
- `PUT /users/:id` updates a user
- `DELETE /users/:id` deletes a user

The app connects to PostgreSQL using `DATABASE_URL`, and the `users` table is created through a SQLx migration.

## Tech Stack

- Rust
- Axum
- Tokio
- SQLx
- PostgreSQL
- Docker
- Docker Compose

## Project Structure

```text
.
├── Cargo.toml
├── Dockerfile
├── compose.yml
├── migrations
│   └── 202603120001_create_users.sql
└── src
    └── main.rs
```

## How It Works

### `src/main.rs`

This file contains the API server.

- creates a PostgreSQL connection pool
- runs database migrations
- defines the API routes
- starts the Axum server on port `8000`

### `migrations/`

This folder contains SQL migration files.

The current migration creates the `users` table:

- `id`
- `name`
- `email`

### `compose.yml`

This file starts two services:

- `app`: the Rust backend
- `db`: PostgreSQL

The app connects to the database using:

```text
postgres://user:password@db:5432/simple_api
```

Inside Docker Compose, `db` is the hostname of the Postgres container.

### `Dockerfile`

This uses a multi-stage build:

1. build the Rust binary in a Rust image
2. copy the final binary into a smaller Debian image

This keeps the final container smaller than shipping the full Rust toolchain.

## Run The Project

Make sure Docker Desktop is running first.

Then start everything with:

```bash
docker compose up --build
```

The API will be available at:

```text
http://localhost:8000
```

PostgreSQL will be available at:

```text
localhost:5432
```

## Example Requests

Create a user:

```bash
curl -X POST http://localhost:8000/users \
  -H "Content-Type: application/json" \
  -d '{"name":"Ada","email":"ada@example.com"}'
```

Get all users:

```bash
curl http://localhost:8000/users
```

Get one user:

```bash
curl http://localhost:8000/users/1
```

Update a user:

```bash
curl -X PUT http://localhost:8000/users/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Ada Lovelace","email":"ada@newmail.com"}'
```

Delete a user:

```bash
curl -X DELETE http://localhost:8000/users/1
```

## Things I Learned Here

- how to define routes in Axum
- how to accept and return JSON in Rust
- how to connect Rust to PostgreSQL with SQLx
- how SQLx migrations work
- how Docker packages the app
- how Docker Compose runs multiple services together

## Notes

- this is a learning project, not a production-ready app
- the database credentials are hardcoded for local development
- the current app uses a simple `users` table and basic CRUD handlers

## Next Improvements

- add better error handling
- add request validation
- add logging
- add `.env` support
- add tests
- add a health check endpoint for the Rust API
