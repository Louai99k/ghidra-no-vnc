# Ghidra noVNC Container

Run Ghidra inside Docker, access GUI from browser through noVNC.

This repo builds Ubuntu-based container with:

- Ghidra `12.0.4_PUBLIC`
- OpenJDK 21
- `Xvfb` virtual display
- `x11vnc`
- `noVNC` + `websockify`
- `openbox`

Project data persists through mounted `ghidra-projects/` directory.

## Repo Layout

- `Dockerfile` builds image and copies Ghidra from `ghidra/ghidra:12.0.4_PUBLIC`
- `docker-compose.yaml` exposes browser access on port `6080`
- `start.sh` starts virtual X server, window manager, VNC server, and noVNC bridge
- `run_ghidra.sh` launches Ghidra inside display session
- `ghidra-projects/` stores user projects outside container

## What Repo Does

Container does not auto-start desktop stack or Ghidra. Default container command is idle `tail -f /dev/null`, so workflow is:

1. Build and start container
2. Start X/VNC/noVNC services
3. Launch Ghidra
4. Open browser at `http://localhost:6080`

This makes container easy to inspect/debug, but startup is manual.

## Requirements

- Docker
- Docker Compose
- Local port `6080` free

## Usage

Start container:

```bash
docker compose up -d --build
```

Start display and noVNC services:

```bash
docker compose exec ghidra-novnc bash /start.sh
```

In another terminal, launch Ghidra:

```bash
docker compose exec ghidra-novnc bash /run_ghidra.sh
```

Open browser:

```text
http://localhost:6080
```

## Volumes

- `./ghidra-projects:/home/ghidra/projects`
- `./start.sh:/start.sh`
- `./run_ghidra.sh:/run_ghidra.sh`

## Notes

- Ghidra home set to `/home/ghidra`
- Java forced to OpenJDK 21 in `run_ghidra.sh`
- Ghidra output redirected to `/tmp/ghidra.log`
- VNC started with `-nopw`, so setup intended for local/dev use, not exposed public internet

## Stop

```bash
docker compose down
```
