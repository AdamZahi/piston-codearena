# Code Arena — Piston Setup

Self-hosted code execution engine for the Code Arena Battle Module.

## Requirements
- Docker + Docker Compose installed
- Linux (Ubuntu 22.04 recommended) or WSL2 on Windows

## Setup (one time)

1. Clone this repo
   git clone https://github.com/your-org/piston-codearena
   cd piston-codearena

2. Start Piston
   docker compose up -d

3. Install language runtimes (~5–10 min depending on internet speed)
   bash install_languages.sh

4. Verify
   curl http://localhost:2000/api/v2/runtimes

Piston will be available at: http://localhost:2000

## Installed Languages
- Python 3.12.0
- Node.js 20.11.1
- Java 15.0.2
- Go 1.16.2
- C / C++ (GCC 10.2.0)
- Rust 1.50.0
- TypeScript 5.0.3
- PHP 8.2.3
- Ruby 3.0.1
- Kotlin 1.8.20

## Point your app at Piston
In application.properties:
  battle.piston-url=http://localhost:2000
