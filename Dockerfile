# Stage 1
FROM rust:1.91 as builder
WORKDIR /app
COPY  . .
RUN cargo build --release

# Stage 2
FROM debian:bookworm-slim
WORKDIR /app
COPY --from=builder /app/target/release/docker .
EXPOSE 8000
CMD [ "./docker" ]