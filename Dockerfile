# Stage 1: Recipe Planner
FROM rust:1.95-slim AS planner
WORKDIR /app
RUN cargo install cargo-chef --version 0.1.62
COPY . .
RUN cargo chef prepare --recipe-path recipe.json

# Stage 2: Cache compiler dependencies
FROM rust:1.95-slim AS cacher
WORKDIR /app
RUN cargo install cargo-chef --version 0.1.62
RUN apt-get update && apt-get install -y pkg-config libssl-dev && rm -rf /var/lib/apt/lists/*
COPY --from=planner /app/recipe.json recipe.json
RUN cargo chef cook --release --recipe-path recipe.json

# Stage 3: Builder
FROM rust:1.95-slim AS builder
WORKDIR /app
RUN apt-get update && apt-get install -y pkg-config libssl-dev && rm -rf /var/lib/apt/lists/*
COPY . .
COPY --from=cacher /app/target target
COPY --from=cacher /usr/local/cargo /usr/local/cargo
RUN cargo build --release --bin sleekly-journal-service

# Stage 4: Minimal Runtime
FROM debian:bookworm-slim AS runtime
WORKDIR /app
RUN apt-get update && apt-get install -y ca-certificates libssl3 && rm -rf /var/lib/apt/lists/*
COPY --from=builder /app/target/release/sleekly-journal-service /app/
COPY --from=builder /app/migrations /app/migrations
ENV PORT=8083
EXPOSE 8083
CMD ["./sleekly-journal-service"]
