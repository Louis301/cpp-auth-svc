# --- Build stage ---
FROM gcc:13-bookworm AS builder
RUN apt-get update && apt-get install -y cmake git make && rm -rf /var/lib/apt/lists/*
WORKDIR /build
COPY src/ .
RUN cmake -DCMAKE_BUILD_TYPE=Release -B build . && cmake --build build -j$(nproc)

# --- Runtime stage ---
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends libstdc++6 ca-certificates \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=builder /build/build/cpp-auth-svc .
EXPOSE 8080
CMD ["./cpp-auth-svc"]