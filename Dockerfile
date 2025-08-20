# syntax=docker/dockerfile:1.9

# ---------- Stage 1: build reusable venv at /uv-venv (Alpine) ----------
FROM alpine:3.22 AS venv

# TLS certs for downloads
# build tools for psutils
RUN apk add --no-cache ca-certificates build-base linux-headers python3-dev musl-dev python3~=3.12

# Install uv by copying from the official Astral image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /usr/local/bin/

# Put the project environment at /uv-venv
ENV UV_PROJECT_ENVIRONMENT=/uv-venv \
    UV_LINK_MODE=copy \
    UV_PYTHON_VERSION=3.12 \  
    UV_COMPILE_BYTECODE=1
# (intentionally NOT setting UV_PYTHON_DOWNLOADS=never)

WORKDIR /tmp/app
# Copy only dependency metadata for layer caching
COPY pyproject.toml ./
# COPY uv.lock ./   # <- uncomment if you have one

# Create the venv + install ONLY dependencies (not your source)
# Add `--locked` if uv.lock is copied.
# RUN uv sync --no-dev --no-install-project
RUN uv sync --no-install-project

# ---------- Stage 2: slim runtime (no uv here, non-root user) ----------
FROM alpine:3.22 AS app

# Allow overriding user/group IDs to match the host (handy for bind mounts)
ARG USER=app
ARG UID=1000
ARG GID=1000

RUN apk add --no-cache \
  ca-certificates \
  python3~=3.12 \
  pandoc \
  texlive-full \
  ghostscript \
  font-noto font-noto-cjk \
 && addgroup -g ${GID} -S ${USER} \
 && adduser  -S -D -u ${UID} -G ${USER} ${USER}

# Copy venv from builder and give ownership to the non-root user
COPY --from=venv --chown=${UID}:${GID} /uv-venv /uv-venv
ENV PATH="/uv-venv/bin:${PATH}" \
    HOME="/home/${USER}"

# Workdir for your project; ensure the user owns it
WORKDIR /workdir
RUN chown ${UID}:${GID} /workdir

# Drop privileges
USER ${USER}

EXPOSE 8888

# No CMD — use the run.sh script to start JupyterLab
