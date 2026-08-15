import os
import subprocess

from google.adk.agents import LlmAgent
from google.adk.models.lite_llm import LiteLlm
from google.adk.tools.mcp_tool.mcp_toolset import MCPToolset
from google.adk.tools.mcp_tool.mcp_session_manager import StreamableHTTPConnectionParams

import google.auth
from google.auth.transport.requests import Request
from google.oauth2 import id_token


from google.adk.tools.mcp_tool.mcp_toolset import McpToolset  # ✅ use McpToolset

# Initialize the MCP Toolset with the connection parameters
bigquery_toolset = McpToolset(
    connection_params=StreamableHTTPConnectionParams(
        url="https://bigquery.googleapis.com/mcp",
        headers={
            "Authorization": f"Bearer {application_default_credentials.token}",
            "x-goog-user-project": project_id,
        },
        tool_filter=[
            "get_dataset_info",
            "list_table_ids",
            "get_table_info",
            "execute_sql_readonly",
        ]
    )
)

# Configure the agent
root_agent = LlmAgent(
    model=model,
    name="data_agent",
    instruction=system_instruction,
    description="A helpful assistant that can answer questions using NYC Citibike data.",
    tools=[bigquery_toolset]
)

# ✅ Keep Edge tab metadata separate
edge_all_open_tabs = [
    {
        "pageTitle": "Dashboard – data-agent – Google Cloud console",
        "pageUrl": "https://console.cloud.google.com/home/dashboard?project=data-agent-505512&cloudshell=true&chat=",
        "tabId": 1096776894,
        "isCurrent": True
    }
]

# --- Edge browser tabs metadata ---
# User's Edge browser tabs metadata. The tab with `isCurrent=True` is user's currently active/viewing tab,
# while tabs with `isCurrent=False` are other open tabs in the background.
edge_all_open_tabs = [
    {
        "pageTitle": "Dashboard – data-agent – Google Cloud console",
        "pageUrl": "https://console.cloud.google.com/home/dashboard?project=data-agent-505512&cloudshell=true&chat=",
        "tabId": 1096776894,
        "isCurrent": True
    }
]

# --- Google Cloud authentication ---
application_default_credentials, project_id = google.auth.default()
application_default_credentials.refresh(Request())

project_id = os.getenv("GOOGLE_CLOUD_PROJECT", project_id)
if not project_id:
    raise ValueError("GOOGLE_CLOUD_PROJECT environment variable is not set.")

# --- Model setup ---
if os.getenv("GOOGLE_GENAI_USE_ENTERPRISE", "").lower() not in ["true", "1"]:
    api_base = os.getenv("API_BASE", os.environ.get("OPENAI_API_BASE", "")).rstrip("/")
    if not api_base:
        raise ValueError("API_BASE environment variable is not set")
    if not api_base.endswith("/v1"):
        api_base += "/v1"

    model_name = os.getenv("MODEL_NAME")
    if not model_name:
        raise ValueError("MODEL_NAME environment variable is not set")
    model_name = f"openai/{model_name}"

    try:
        model_service_token_string = id_token.fetch_id_token(Request(), api_base)
    except Exception:
        model_service_token_string = subprocess.check_output(
            "gcloud auth print-identity-token -q",
            shell=True
        ).decode().strip()

    extra_body = {
        "chat_template_kwargs": {"enable_thinking": True},
        "skip_special_tokens": False
    }

    custom_model = LiteLlm(
        model=model_name,
        base_url=api_base,
        api_key=model_service_token_string,
        extra_body=extra_body
    )
    model = custom_model
else:
    model = os.getenv("MODEL_NAME", "gemini-1.5-flash")

# --- BigQuery toolset ---
bigquery_toolset = MCPToolset(
    connection_params=StreamableHTTPConnectionParams(
        url="https://bigquery.googleapis.com/mcp",
        headers={
            "Authorization": f"Bearer {application_default_credentials.token}",
            "x-goog-user-project": project_id,
        },
        tool_filter=[
            "get_dataset_info",
            "list_table_ids",
            "get_table_info",
            "execute_sql_readonly",
        ]
    )
)

# --- Agent instructions ---
system_instruction = f"""
You are a helpful assistant that can answer questions about data in BigQuery.
To answer the user's question, use data you have access to by using tools `list_table_ids` and `get_table_info`.
Your data is in `bigquery-public-data.new_york_citibike` dataset.

Plan of action:
0. ALWAYS start by analyzing dataset.
1. Investigate schema and dimensions using `execute_sql_readonly`.
2. Interpret the user's question.
3. Formulate a plan to answer.
4. Write SQL query carefully.
5. Retrieve data using `execute_sql_readonly` with project_id={project_id}.
"""

# --- Root agent ---
root_agent = LlmAgent(
    model=model,
    name="data_agent",
    instruction=system_instruction,
    description="A helpful assistant that can answer questions using NYC Citibike data.",
    tools=[bigquery_toolset],
)

response = root_agent.run(
    "What’s on my dashboard?",
    context={"edge_tabs": edge_all_open_tabs}
)
print(response)
