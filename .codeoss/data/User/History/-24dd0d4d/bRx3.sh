cat > env.sh << 'EOF'
export MODEL_NAME="gemini-3.5-flash-lite"
export SERVICE_NAME="gemma4-rtx-vllm-codelab"   # kept only so describe-check returns empty safely
export GOOGLE_CLOUD_PROJECT=$(gcloud config get project -q)
export GOOGLE_CLOUD_REGION=$(cat lab2rgn.txt 2> /dev/null || gcloud config get run/region -q)
export GOOGLE_GENAI_USE_ENTERPRISE=true
export GOOGLE_GENAI_USE_VERTEXAI=TRUE
export GOOGLE_CLOUD_LOCATION="global"
EOF
source env.sh