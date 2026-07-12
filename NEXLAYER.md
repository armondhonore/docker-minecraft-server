# Nexlayer — docker-minecraft-server

<!-- nexlayer:meta version=1 analyzed=2026-07-12T19:13:28Z repo=https://github.com/armondhonore/docker-minecraft-server branch=master -->

> **For AI agents (Claude Code, Cursor, Gemini CLI, Copilot):**
> This file is the **project context** for this Nexlayer deployment — tech stack, env vars, secrets, live URL.
> For full platform detail (nexlayer.yaml schema, Dockerfile rules, CI/CD, task recipes) read **`nexlayer.skills`** in this repo.
>
> **Critical rules (full detail in `nexlayer.skills`):**
> - Inter-pod refs: `${podName:port}` only — never `localhost` or bare hostnames
> - Docker Hub images: prefix with `mirror.gcr.io/library/` — bare tags fail on the cluster
> - Secrets: set in the Nexlayer dashboard — never commit to `nexlayer.yaml` or Dockerfile
>
> **This file:** `agent-managed` sections update automatically. `user-editable` sections (Local Development Setup, Nexlayer Deployment Plan, Build Notes) are yours — preserved across re-analysis.

## Project Summary
<!-- nexlayer:section agent-managed=project_summary -->
A highly configurable Minecraft game server deployment utilizing a custom image built upon Eclipse Temurin JRE. It provides automation for server properties, mod/plugin management, and RCON access.
<!-- nexlayer:end -->

## Technology Stack
<!-- nexlayer:section agent-managed=tech_stack -->
| Name | Kind | Version | Detected From |
|------|------|---------|---------------|
| Java | language | 25 | Dockerfile |
| Eclipse Temurin | build | 25-jre | Dockerfile |
| Docker | infra | latest | docker-compose.yml |
<!-- nexlayer:end -->

## Repository Structure
<!-- nexlayer:section agent-managed=structure_map -->
- build/ — Build scripts and installation logic
- docs/ — Comprehensive documentation for server configuration
- files/ — Configuration files and templates
- scripts/ — Helper scripts for server management
<!-- nexlayer:end -->

## External Services Required
<!-- nexlayer:section agent-managed=external_deps -->
Services that must be configured separately (not deployed by Nexlayer):

- Minecraft Server Jar (downloaded at runtime)
- GitHub Releases (for easy-add, restify, rcon-cli)
<!-- nexlayer:end -->

## Local Development Setup
<!-- nexlayer:section user-editable=local_setup -->
### Prerequisites

- Docker >= 20.10
- Docker Compose >= 2.0

### Environment variables

Copy `.env.example` to `.env.local` and fill in:

```
EULA=true
```

### Steps

1. `docker-compose up -d` — Start the Minecraft server in detached mode
2. `docker logs -f mc` — Follow server logs to monitor startup

<!-- nexlayer:end -->

## Nexlayer Setup
<!-- nexlayer:section agent-managed=nexlayer_setup -->
### nexlayer.yaml

```yaml
application:
  name: minecraft-server
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kece1xyh817dwff7wnarhkxd/docker-minecraft-server:9f57bf6-fix3"
      path: /
      servicePorts:
        - 25565
      vars: {}
```

<!-- nexlayer:end -->

## Nexlayer Deployment Plan
<!-- nexlayer:section user-editable=deployment_plan -->
### Pod Topology

| Pod | Image | Port | Role |
|-----|-------|------|------|
| minecraft-server | mirror.gcr.io/library/eclipse-temurin:25-jre | 25565 | worker |

### Deployment notes

- The image is converted from itzg/minecraft-server to a mirror.gcr.io base to comply with Nexlayer platform rules.
- Persistent data is stored in the /data volume.
- Server is accessed via minecraft-server.pod:25565 for internal cluster communication.

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-07-12T19:20:44Z  
**Live URL:** https://relaxed-weasel-minecraft-server.cloud.nexlayer.ai  
**Runtime:** generic · **Port:** 25565  
**Deploy branch:** master  

```yaml
application:
  name: minecraft-server
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kece1xyh817dwff7wnarhkxd/docker-minecraft-server:9f57bf6-fix3"
      path: /
      servicePorts:
        - 25565
      vars: {}
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-07-12T19:13:28Z | analyzed | initial repo analysis |
| 2026-07-12T19:20:44Z | success | deployed https://relaxed-weasel-minecraft-server.cloud.nexlayer.ai |
<!-- nexlayer:end -->
