cat > deploy.sh << 'EOF'
uv tool run --from google-adk==2.4.0 \
  adk deploy cloud_run \
      --with_ui \
      --project "$GOOGLE_CLOUD_PROJECT" \
      --region "$GOOGLE_CLOUD_REGION" \
      --service_name gemma4-data-agent \
      --app_name data_agent \
      data_agent \
      -- \
      --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp \
      --allow-unauthenticated \
      --max-instances 1 \
      --set-env-vars "GOOGLE_GENAI_USE_ENTERPRISE=true,GOOGLE_GENAI_USE_VERTEXAI=TRUE,GOOGLE_CLOUD_LOCATION=global,MODEL_NAME=${MODEL_NAME},GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"
EOF
bash deploy.sh