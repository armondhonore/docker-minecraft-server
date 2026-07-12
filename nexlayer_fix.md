# Nexlayer working build fix

This file is the authoritative, pinned build solution for this repo. Nexlayer uses it verbatim on every run and will not override it. If a future build with this fix fails, Nexlayer appends/updates it rather than regenerating.

## Fixed Dockerfile

```dockerfile
FROM mirror.gcr.io/library/alpine:3.19 AS fetch
RUN apk add --no-cache wget ca-certificates

ARG TARGETOS=linux
ARG TARGETARCH=amd64

# Fetch binaries using multi-stage pattern to avoid live-fetch in final image
RUN wget https://github.com/itzg/easy-add/releases/download/0.8.14/easy-add_${TARGETOS}_${TARGETARCH} -O /tmp/easy-add && chmod +x /tmp/easy-add

RUN wget https://github.com/itzg/restify/releases/download/1.7.16/restify_1.7.16_${TARGETOS}_${TARGETARCH}.tar.gz -O /tmp/restify.tar.gz && \
    tar -xzf /tmp/restify.tar.gz -C /tmp/ && \
    mv /tmp/restify /tmp/restify_bin

RUN wget https://github.com/itzg/rcon-cli/releases/download/1.7.6/rcon-cli_1.7.6_${TARGETOS}_${TARGETARCH}.tar.gz -O /tmp/rcon-cli.tar.gz && \
    tar -xzf /tmp/rcon-cli.tar.gz -C /tmp/ && \
    mv /tmp/rcon-cli /tmp/rcon-cli_bin

RUN wget https://github.com/itzg/mc-monitor/releases/download/0.16.10/mc-monitor_0.16.10_${TARGETOS}_${TARGETARCH}.tar.gz -O /tmp/mc-monitor.tar.gz && \
    tar -xzf /tmp/mc-monitor.tar.gz -C /tmp/ && \
    mv /tmp/mc-monitor /tmp/mc-monitor_bin

RUN wget https://github.com/itzg/mc-server-runner/releases/download/1.15.0/mc-server-runner_1.15.0_${TARGETOS}_${TARGETARCH}.tar.gz -O /tmp/mc-server-runner.tar.gz && \
    tar -xzf /tmp/mc-server-runner.tar.gz -C /tmp/ && \
    mv /tmp/mc-server-runner /tmp/mc-server-runner_bin

FROM mirror.gcr.io/library/eclipse-temurin:25-jre

# Install basic dependencies
RUN apt-get update && apt-get install -y curl wget ca-certificates && rm -rf /var/lib/apt/lists/*

# Required ARGs to prevent 'unbound variable' errors in build scripts (set -u)
ARG EXTRA_DEB_PACKAGES=""
ARG EXTRA_DNF_PACKAGES=""
ARG EXTRA_ALPINE_PACKAGES=""
ARG FORCE_INSTALL_PACKAGES=1

# Copy binaries from fetch stage
COPY --from=fetch /tmp/easy-add /usr/bin/easy-add
COPY --from=fetch /tmp/restify_bin /usr/bin/restify
COPY --from=fetch /tmp/rcon-cli_bin /usr/bin/rcon-cli
COPY --from=fetch /tmp/mc-monitor_bin /usr/bin/mc-monitor
COPY --from=fetch /tmp/mc-server-runner_bin /usr/local/bin/mc-server-runner

# Copy build scripts and setup
COPY build /build

# Execute build scripts. We pass TARGET explicitly to satisfy the 'unbound variable' error in install-packages.sh
RUN TARGET=amd64 EXTRA_DEB_PACKAGES="${EXTRA_DEB_PACKAGES}" EXTRA_DNF_PACKAGES="${EXTRA_DNF_PACKAGES}" EXTRA_ALPINE_PACKAGES="${EXTRA_ALPINE_PACKAGES}" FORCE_INSTALL_PACKAGES="${FORCE_INSTALL_PACKAGES}" /build/run.sh install-packages && \
    /build/run.sh setup-user

# Ensure the data directory exists
RUN mkdir -p /data && chown -R 1000:1000 /data

ENV EULA=true
ENV TYPE=VANILLA

EXPOSE 25565

CMD ["/usr/local/bin/mc-server-runner"]
```

## Fixed nexlayer.yaml

```yaml
application:
  name: minecraft-server
  pods:
    - name: minecraft-server
      port: 25565
      env:
        EULA: "true"
        TYPE: "VANILLA"
      volumes:
        - name: mc-data
          path: /data
```
