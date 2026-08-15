# Data Agent — BigQuery AI Agent with ADK, Gemma 4 / Gemini, and MCP

An AI agent built with Google's [Agent Development Kit (ADK)](https://google.github.io/adk-docs/) that answers natural-language questions about the [NYC Citi Bike public dataset](https://console.cloud.google.com/marketplace/product/city-of-new-york/nyc-citi-bike) in BigQuery. The agent explores schema, writes and validates SQL, and returns data-grounded answers — all through the [BigQuery MCP server](https://docs.cloud.google.com/bigquery/docs/use-bigquery-mcp), with no assumptions about table structure baked in.

Deployed serverlessly on **Cloud Run**, with a pluggable LLM backend: it can run against a self-hosted **Gemma 4** model (via vLLM on a Cloud Run GPU instance) or fall back to **Gemini** on Vertex AI when no GPU deployment is available.

---

## Architecture

```
┌─────────────┐      ┌──────────────────────┐      ┌───────────────────┐
│   User /    │─────▶│   ADK Agent          │─────▶│  BigQuery MCP      │
│   ADK Web   │      │  (Cloud Run service) │      │  Server            │
└─────────────┘      └──────┬───────────────┘      └─────────┬─────────┘
                             │                                 │
                    ┌────────┴────────┐                        ▼
                    ▼                 ▼                 bigquery-public-data
          ┌──────────────┐   ┌───────────────┐          .new_york_citibike
          │  Gemma 4      │   │  Gemini 3.5   │
          │  (vLLM on     │   │  Flash-Lite   │
          │  Cloud Run    │   │  (Vertex AI)  │
          │  GPU)         │   │               │
          └──────────────┘   └───────────────┘
              optional            fallback
```

The agent code (`data_agent/agent.py`) checks the `GOOGLE_GENAI_USE_ENTERPRISE` environment variable at startup:

- **`false`** — routes model calls through [LiteLLM](https://www.litellm.ai/) to a self-hosted, OpenAI-compatible Gemma 4 endpoint served via vLLM on Cloud Run.
- **`true`** — uses Gemini directly through Vertex AI (no GPU infrastructure required).

---

## Repository structure

```
data_agent/
├── __init__.py        # exposes the agent module for ADK discovery
├── agent.py            # agent definition, model routing, MCP toolset config
└── requirements.txt     # google-adk, litellm, mcp
```

---

## Prerequisites

- A Google Cloud project with billing enabled
- `gcloud` CLI authenticated (`gcloud auth login`)
- APIs enabled: Cloud Run, Cloud Build, Artifact Registry, IAM, BigQuery, Vertex AI (`aiplatform.googleapis.com`)
- [`uv`](https://docs.astral.sh/uv/) (used to run ADK CLI commands without a manual virtualenv)

---

## Configuration

Environment variables used by `agent.py`:

| Variable | Required | Description |
|---|---|---|
| `GOOGLE_CLOUD_PROJECT` | Yes | Your GCP project ID |
| `GOOGLE_GENAI_USE_ENTERPRISE` | Yes | `true` → use Gemini via Vertex AI. `false`/unset → use self-hosted Gemma 4 via LiteLLM |
| `GOOGLE_GENAI_USE_VERTEXAI` | If using Gemini | Set to `TRUE` |
| `GOOGLE_CLOUD_LOCATION` | If using Gemini | Vertex AI location, e.g. `global` or a region where the model is enabled |
| `MODEL_NAME` | Yes | Model identifier — e.g. `gemini-3.5-flash-lite` (Gemini path) or the HF model name (Gemma path) |
| `API_BASE` | Gemma path only | Base URL of the deployed vLLM/Gemma Cloud Run service |

Copy the template below into `env.sh` (kept out of version control — see `.gitignore`) and adjust values:

```bash
export GOOGLE_CLOUD_PROJECT=$(gcloud config get project -q)
export GOOGLE_CLOUD_REGION=$(gcloud config get run/region -q)
export MODEL_NAME="gemini-3.5-flash-lite"
export GOOGLE_GENAI_USE_ENTERPRISE=true
export GOOGLE_GENAI_USE_VERTEXAI=TRUE
export GOOGLE_CLOUD_LOCATION="global"
```

---

## Running locally

```bash
source env.sh
uv tool run --with litellm,"mcp==1.29.*" --from "google-adk[mcp]==2.4.*" adk web --allow_origins="*" --port 8080 .
```

Open `http://localhost:8080` (or use Cloud Shell's Web Preview) and ask the agent something like:

```
What data do you have?
```

or

```
We have budget for 3 coffee trucks.
We want to find the best city bike stations to place our coffee trucks.
```

---

## Deploying to Cloud Run

```bash
source env.sh

uv tool run --from google-adk==2.4.0 \
  adk deploy cloud_run \
      --with_ui \
      --project "$GOOGLE_CLOUD_PROJECT" \
      --region "$GOOGLE_CLOUD_REGION" \
      --service_name gemma4-data-agent \
      --app_name data_agent \
      data_agent \
      -- \
      --allow-unauthenticated \
      --max-instances 1 \
      --set-env-vars "GOOGLE_GENAI_USE_ENTERPRISE=true,GOOGLE_GENAI_USE_VERTEXAI=TRUE,GOOGLE_CLOUD_LOCATION=global,MODEL_NAME=${MODEL_NAME},GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"
```

Retrieve the deployed service URL any time:

```bash
gcloud run services describe gemma4-data-agent \
  --project "$GOOGLE_CLOUD_PROJECT" \
  --region "$GOOGLE_CLOUD_REGION" \
  --format 'value(status.url)'
```

---

## How it works

1. **Discover schema** — the agent always starts by calling `list_table_ids` and `get_table_info` against the `bigquery-public-data.new_york_citibike` dataset rather than assuming structure.
2. **Investigate data** — it queries distinct values via `execute_sql_readonly` to understand column types, joinable keys, and value ranges.
3. **Plan** — it interprets the user's question and drafts a query plan.
4. **Query** — it writes SQL, dry-runs it for correctness, then executes it read-only.
5. **Answer** — results are synthesized into a Markdown response grounded in the retrieved data.

All BigQuery access is **read-only** (`execute_sql_readonly`), preventing accidental data modification.

---

## Tech stack

- [Agent Development Kit (ADK)](https://google.github.io/adk-docs/) — agent orchestration
- [LiteLLM](https://www.litellm.ai/) — OpenAI-compatible routing for self-hosted models
- [Model Context Protocol (MCP)](https://modelcontextprotocol.io/) — standardized tool access to BigQuery
- [vLLM](https://docs.vllm.ai/) — high-throughput inference serving for Gemma 4
- [Cloud Run](https://cloud.google.com/run) — serverless container hosting (CPU + GPU)
- [Vertex AI](https://cloud.google.com/vertex-ai) — Gemini model access

---

## Notes

- The Gemma 4 GPU path requires a Cloud Run GPU quota (RTX 6000 Pro) and is significantly more resource-intensive than the Gemini fallback; if GPU deployment isn't available or affordable, `GOOGLE_GENAI_USE_ENTERPRISE=true` gives a fully functional agent without it.
- `env.sh` is intentionally excluded from version control (see `.gitignore`) since it can hold project-specific and sensitive values.

## Acknowledgements

Based on Google's codelab: [*Build and Deploy AI Agents with Gemma 4 and BigQuery MCP server in Cloud Run*](https://codelabs.developers.google.com/codelabs/cloud-run/cloud-run-adk-bq-mcp).
