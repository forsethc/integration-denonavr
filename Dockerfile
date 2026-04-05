# Denon/Marantz integration driver for Unfolded Circle Remote Two/3
# Build: docker build -t integration-denonavr .
# Run:   docker run --rm -p 8092:8092 -v denonavr-config:/config integration-denonavr

FROM python:3.11-slim-bookworm

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    UC_CONFIG_HOME=/config

# git: VCS install for denonavr in requirements.txt
# build-essential: fallback if any dependency lacks a wheel for your platform
RUN apt-get update \
    && apt-get install -y --no-install-recommends git build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /config && chown 10000:10000 /config

WORKDIR /app

COPY requirements.txt ./
RUN pip install --upgrade pip \
    && pip install -r requirements.txt

COPY driver.json ./
COPY intg-denonavr ./intg-denonavr

USER 10000:10000

EXPOSE 8092

VOLUME ["/config"]

# Override with UC_DRIVER_JSON=driver.external-dev.json for a second driver id/port.
# Override listen port with UC_INTEGRATION_HTTP_PORT (must match published port / driver.json).
CMD ["python", "intg-denonavr/driver.py"]
