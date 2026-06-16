ARG ELIXIR_IMAGE=hexpm/elixir:1.20.1-erlang-29.0.2-debian-bookworm-20260610-slim
FROM ${ELIXIR_IMAGE}

ARG DEBIAN_FRONTEND=noninteractive

LABEL org.opencontainers.image.title="Elixir 1.20.1 OTP 29 Builder Base"
LABEL org.opencontainers.image.description="Generic Elixir/OTP builder image with Hex, Rebar, and common native build tools preinstalled."
LABEL org.opencontainers.image.source="https://github.com/YOUR_ORG/YOUR_REPO"

ENV LANG=C.UTF-8 \
    MIX_ENV=prod

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      build-essential \
      ca-certificates \
      curl \
      git \
      make \
      openssl \
    && update-ca-certificates \
    && mix local.hex --force \
    && mix local.rebar --force \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

CMD ["iex"]
