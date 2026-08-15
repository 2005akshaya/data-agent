# Model name (Fallback)
export MODEL_NAME="gemini-1.5-flash"

# Cloud Run Service name for your Agent
export SERVICE_NAME="gemma4-data-agent"

# Cloud Project and Region for Cloud Run
export GOOGLE_CLOUD_PROJECT=$(gcloud config get project -q)
export GOOGLE_CLOUD_REGION=$(cat lab2rgn.txt 2> /dev/null || gcloud config get run/region -q)

# Force Gemini Fallback directly
export API_BASE=""
export GOOGLE_GENAI_USE_ENTERPRISE=true

# Service account for Cloud Run service
export SERVICE_ACCOUNT="vllm-service-sa"
export SERVICE_ACCOUNT_EMAIL="${SERVICE_ACCOUNT}@${GOOGLE_CLOUD_PROJECT}.iam.gserviceaccount.com"

export OPENAI_API_KEY="your_api_key"
export PROJECT_ID="data-agent-505512"
export REGION="us-central1"
