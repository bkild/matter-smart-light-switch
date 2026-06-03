# Matter Smart Light Switch

Docker-based development environment for a Matter smart light switch.

## Environment

The project uses the official ESP-Matter image pinned to Matter 1.5 and
ESP-IDF 5.4.1:

```text
espressif/esp-matter:release-v1.5_idf_v5.4.1
```

The `firmware/` directory contains the ESP-Matter `light` example and is
mounted at `/project` in the container. The example drives the development
board LED so that Matter On/Off behavior can be tested before actuator
hardware is selected. Build output and compiler cache files are created on the
host and excluded from Git.

```text
matter-smart-light-switch/
├── compose.yaml
├── firmware/
├── hardware/       # Add when needed
└── docs/           # Add when needed
```

## Setup

Create your local Docker settings:

```bash
cp .env.example .env
```

The defaults assume host UID/GID `1000`, a serial port at `/dev/ttyACM0`, and
device group ID `20`. Check the values on your Linux host when needed:

```bash
id -u
id -g
stat -c '%g' /dev/ttyACM0
```

Update `.env` if your values differ. Direct USB passthrough is configured for
Linux hosts.

## Usage

Open an interactive ESP-Matter shell:

```bash
docker compose run --rm idf bash
```

The default target chip is ESP32-C6. To switch to a board with another chip,
run `set-target` with the appropriate target. For example:

```bash
docker compose run --rm idf idf.py set-target esp32c3
```

Build the firmware:

```bash
docker compose run --rm idf idf.py build
```

Flash and monitor a connected board:

```bash
docker compose run --rm idf-usb bash -c 'idf.py -p "$ESP_PORT" flash monitor'
```
