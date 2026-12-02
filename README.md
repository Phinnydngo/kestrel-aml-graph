# Kestrel: Real-Time AML/CFT & ERP Financial Crime Graph

Cloud-agnostic streaming intelligence platform for detecting ERP vendor collusion, structuring (smurfing), split purchase orders, and circular financial flows in real time.

## Architecture Overview

* **Event Ingestion:** Redpanda (Kafka-compatible streaming broker)
* **Stream Processing:** Python + Bytewax stateful sliding-window detection
* **Entity Graph:** Neo4j Community (multi-hop ring and shared-attribute resolution)
* **Case Management & Audit:** PostgreSQL + FastAPI
* **Analyst Workbench:** Next.js, TypeScript, Sigma.js (WebGL), Apache ECharts

## Quick Start (Local)

```bash
cp .env.example .env
docker compose --env-file .env -f infra/docker-compose.yml up -d
```