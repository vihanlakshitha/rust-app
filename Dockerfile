# Stage 1: Build
FROM rust:1.79 AS build
WORKDIR /app
COPY Cargo.toml Cargo.lock ./
RUN mkdir src && echo "fn main() {}" > src/main.rs
RUN cargo build --release
COPY . .
RUN touch src/main.rs
RUN cargo build --release

# Stage 2: Server
FROM debian:bookworm-slim
WORKDIR /app
COPY --from=build /app/target/release/rust-app .
ENV PORT=8080
EXPOSE 8080
CMD ["./rust-app"]