# Elixir 1.20.1 / OTP 29 Builder Base

Generic Docker builder image for Elixir `1.20.1` on Erlang/OTP `29.0.2`.

It starts from:

```text
hexpm/elixir:1.20.1-erlang-29.0.2-debian-bookworm-20260610-slim
```

The image preinstalls common build tools, Hex, and Rebar so downstream builds do not need to bootstrap those pieces.

## Build

```sh
docker build -t your-dockerhub-user/elixir-otp:1.20.1-otp-29-bookworm .
```

## Verify

```sh
docker run --rm your-dockerhub-user/elixir-otp:1.20.1-otp-29-bookworm elixir --version
docker run --rm your-dockerhub-user/elixir-otp:1.20.1-otp-29-bookworm mix hex.info
```

## Publish

```sh
docker login
docker push your-dockerhub-user/elixir-otp:1.20.1-otp-29-bookworm
```

## Downstream Use

```dockerfile
FROM your-dockerhub-user/elixir-otp:1.20.1-otp-29-bookworm AS builder

WORKDIR /app

ENV MIX_ENV=prod

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
```
