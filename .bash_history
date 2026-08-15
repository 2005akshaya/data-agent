export CONTAINER_ARGS_STR="${CONTAINER_ARGS[*]}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
gcloud beta quotas info list   --project="$GOOGLE_CLOUD_PROJECT"   --filter="quotaId:MemAllocPerProjectRegion"
echo "$GOOGLE_CLOUD_PROJECT"
echo "$CLOUD_RUN_MEMORY_GB"
echo "$GOOGLE_CLOUD_PROJECT"
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
REGION="asia-south1"
gcloud config set run/region "$REGION"
echo "$REGION" > lab2rgn.txt
source env.sh
echo "$GOOGLE_CLOUD_REGION"
echo "$VPC_NETWORK"
echo "$VPC_SUBNET"
gcloud compute networks create "$VPC_NETWORK"     --subnet-mode=custom     --bgp-routing-mode=regional     --project "$GOOGLE_CLOUD_PROJECT"
gcloud compute networks subnets create "$VPC_SUBNET"     --network="$VPC_NETWORK"     --region="$GOOGLE_CLOUD_REGION"     --range="$SUBNET_RANGE"     --enable-private-ip-google-access     --project "$GOOGLE_CLOUD_PROJECT"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
REGION="asia-southeast1"
gcloud config set run/region "$REGION"
echo "$REGION" > lab2rgn.txt
source env.sh
echo "$GOOGLE_CLOUD_REGION"
echo "$VPC_NETWORK"
echo "$VPC_SUBNET"
gcloud compute networks create "$VPC_NETWORK"   --subnet-mode=custom   --bgp-routing-mode=regional   --project "$GOOGLE_CLOUD_PROJECT"
gcloud compute networks subnets create "$VPC_SUBNET"   --network="$VPC_NETWORK"   --region="$GOOGLE_CLOUD_REGION"   --range="$SUBNET_RANGE"   --enable-private-ip-google-access   --project "$GOOGLE_CLOUD_PROJECT"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud iam service-accounts list
echo "$SERVICE_ACCOUNT_EMAIL"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT"   --flatten="bindings[].members"   --filter="bindings.members:739080408004-compute@developer.gserviceaccount.com"   --format="table(bindings.role)"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT"   --format="table(bindings.role,bindings.members)" |   grep "739080408004-compute@developer.gserviceaccount.com"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT"   --format="table(bindings.role,bindings.members)" |   grep "vllm-service-sa@cosmic-inkwell-505509-n7.iam.gserviceaccount.com"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT"   --format="table(bindings.role,bindings.members)" |   grep "vllm-service-sa@cosmic-inkwell-505509-n7.iam.gserviceaccount.com"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT" --format="table(bindings.role,bindings.members)" | grep "739080408004-compute@developer.gserviceaccount.com"
gcloud projects get-iam-policy "$GOOGLE_CLOUD_PROJECT" --format="table(bindings.role,bindings.members)" | grep "vllm-service-sa@cosmic-inkwell-505509-n7.iam.gserviceaccount.com"
gcloud config get-value account
gcloud config get-value project
gcloud auth list
gcloud services list --enabled | grep run
gcloud projects describe "$GOOGLE_CLOUD_PROJECT"   --format="value(projectNumber)"
gcloud iam service-accounts list | grep cloudbuild
echo "from . import agent" > data_agent/__init__.py
echo -e "google-adk==2.4.*\nlitellm\nmcp==1.29.*" > data_agent/requirements.txt
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --with litellm,"mcp==1.29.*" --from "google-adk[mcp]==2.4.*" adk web --allow_origins="*" --port 8080 .
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud storage ls
gcloud storage ls gs://run-sources-cosmic-inkwell-505509-n7-asia-southeast1
gcloud storage ls gs://run-sources-cosmic-inkwell-505509-n7-asia-southeast1/services/gemma4-data-agent/
gcloud storage ls -L gs://run-sources-cosmic-inkwell-505509-n7-asia-southeast1/services/gemma4-data-agent/**
gcloud storage buckets get-iam-policy gs://run-sources-cosmic-inkwell-505509-n7-asia-southeast1
gcloud storage buckets get-iam-policy gs://run-sources-cosmic-inkwell-505509-n7-asia-southeast1 --format="json"
gcloud projects add-iam-policy-binding "$GOOGLE_CLOUD_PROJECT"   --member="serviceAccount:739080408004-compute@developer.gserviceaccount.com"   --role="roles/storage.objectViewer"
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud builds log   --region=asia-southeast1   fcb20a19-e801-4009-9ae0-e5fce2024a78
gcloud builds describe fcb20a19-e801-4009-9ae0-e5fce2024a78 --region=asia-southeast1
gcloud builds log --region=asia-southeast1 fcb20a19-e801-4009-9ae0-e5fce2024a78 --stream
gcloud run services list --region=asia-southeast1
gcloud beta builds log --stream --region=asia-southeast1 fcb20a19-e801-4009-9ae0-e5fce2024a78
uv tool run --from google-adk==2.4.0 adk deploy cloud_run --with_ui --project $GOOGLE_CLOUD_PROJECT --region $GOOGLE_CLOUD_REGION --service_name gemma4-data-agent --app_name data_agent data_agent -- --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp --allow-unauthenticated --max-instances 1 --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud config get-value project
echo "$GOOGLE_CLOUD_REGION"
echo "$SERVICE_NAME"
ls
source ~/env.sh
echo "$GOOGLE_CLOUD_REGION"
echo "$SERVICE_NAME"
echo "$MODEL_NAME"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format='value(status.url)' 2>/dev/null)
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run   --with_ui   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --service_name gemma4-data-agent   --app_name data_agent   data_agent   --   --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp   --allow-unauthenticated   --max-instances 1   --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud builds describe 432ee388-7680-4819-a36b-71f9b485fee5   --region=asia-southeast1
gcloud beta builds log --stream   --region=asia-southeast1   432ee388-7680-4819-a36b-71f9b485fee5
gcloud builds log 432ee388-7680-4819-a36b-71f9b485fee5 --region=asia-southeast1
ls data_agent/
cat data_agent/requirements.txt
gcloud builds log 432ee388-7680-4819-a36b-71f9b485fee5 --region=asia-southeast1
gcloud projects add-iam-policy-binding cosmic-inkwell-505509-n7   --member="serviceAccount:739080408004-compute@developer.gserviceaccount.com"   --role="roles/artifactregistry.writer"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
source ~/env.sh
echo "$GOOGLE_CLOUD_REGION"
echo "$SERVICE_NAME"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
SERVICE_URL=$(gcloud run services describe $SERVICE_NAME --project "${GOOGLE_CLOUD_PROJECT}" --region "${GOOGLE_CLOUD_REGION}" --format 'value(status.url)')
echo "Service URL: $SERVICE_URL"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
CONTAINER_ARGS=(     "vllm"     "serve"     "${GCS_MODEL_LOCATION}"     "--served-model-name" "${MODEL_NAME}"     "--enable-log-requests"     "--enable-chunked-prefill"     "--enable-prefix-caching"     "--generation-config" "auto"     "--enable-auto-tool-choice"     "--tool-call-parser" "gemma4"     "--reasoning-parser" "gemma4"     "--dtype" "bfloat16"     "--quantization" "${QUANTIZATION_TYPE}"     "--kv-cache-dtype" "${KV_CACHE_DTYPE}"     "--max-num-seqs" "${MAX_NUM_SEQS}"     "--gpu-memory-utilization" "${GPU_MEM_UTIL}"     "--tensor-parallel-size" "${TENSOR_PARALLEL_SIZE}"     "--load-format" "runai_streamer"     "--port" "8080"     "--host" "0.0.0.0" )
if [[ "${MAX_MODEL_LEN}" != "" ]]; then     CONTAINER_ARGS+=("--max-model-len" "${MAX_MODEL_LEN}"); fi
export CONTAINER_ARGS_STR="${CONTAINER_ARGS[*]}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
ls
data_agent
ls data_agent/
cat agent.py
/bin/python /home/akshuraj2005/data_agent/agent.py
source ~/env.sh
echo "$GOOGLE_CLOUD_REGION"
echo "$SERVICE_NAME"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
CONTAINER_ARGS=(     "vllm"     "serve"     "${GCS_MODEL_LOCATION}"     "--served-model-name" "${MODEL_NAME}"     "--enable-log-requests"     "--enable-chunked-prefill"     "--enable-prefix-caching"     "--generation-config" "auto"     "--enable-auto-tool-choice"     "--tool-call-parser" "gemma4"     "--reasoning-parser" "gemma4"     "--dtype" "bfloat16"     "--quantization" "${QUANTIZATION_TYPE}"     "--kv-cache-dtype" "${KV_CACHE_DTYPE}"     "--max-num-seqs" "${MAX_NUM_SEQS}"     "--gpu-memory-utilization" "${GPU_MEM_UTIL}"     "--tensor-parallel-size" "${TENSOR_PARALLEL_SIZE}"     "--load-format" "runai_streamer"     "--port" "8080"     "--host" "0.0.0.0" )
if [[ "${MAX_MODEL_LEN}" != "" ]]; then     CONTAINER_ARGS+=("--max-model-len" "${MAX_MODEL_LEN}"); fi
export CONTAINER_ARGS_STR="${CONTAINER_ARGS[*]}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
# vLLM variables
export MAX_MODEL_LEN="32767"    # 32767 to improve concurrency. Keep it empty to use model's maximim context length (256K)
export QUANTIZATION_TYPE="fp8"  # Model quantization for faster performance and lower memory usage.
export KV_CACHE_DTYPE="fp8"     # KV-cache quantization to save GPU memory.
export GPU_MEM_UTIL="0.95"      # Fraction of GPU memory to be used by the vLLM engine.
export TENSOR_PARALLEL_SIZE="1" # Partitioning model across GPUs (1 here as we have only 1 GPU).
export MAX_NUM_SEQS="16"         # Max concurrent requests vLLM processes in one batch.
# Cloud Run variables
export CLOUD_RUN_CPU_NUM=20
export CLOUD_RUN_MEMORY_GB=80
export CLOUD_RUN_MAX_INSTANCES=1
export CLOUD_RUN_CONCURRENCY=16
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
# vLLM variables
export MAX_MODEL_LEN="32767"    # 32767 to improve concurrency. Keep it empty to use model's maximim context length (256K)
export QUANTIZATION_TYPE="fp8"  # Model quantization for faster performance and lower memory usage.
export KV_CACHE_DTYPE="fp8"     # KV-cache quantization to save GPU memory.
export GPU_MEM_UTIL="0.95"      # Fraction of GPU memory to be used by the vLLM engine.
export TENSOR_PARALLEL_SIZE="1" # Partitioning model across GPUs (1 here as we have only 1 GPU).
export MAX_NUM_SEQS="16"         # Max concurrent requests vLLM processes in one batch.
# Cloud Run variables
export CLOUD_RUN_CPU_NUM=20
export CLOUD_RUN_MEMORY_GB=80
export CLOUD_RUN_MAX_INSTANCES=1
export CLOUD_RUN_CONCURRENCY=16
CONTAINER_ARGS=(     "vllm"     "serve"     "${GCS_MODEL_LOCATION}"     "--served-model-name" "${MODEL_NAME}"     "--enable-log-requests"     "--enable-chunked-prefill"     "--enable-prefix-caching"     "--generation-config" "auto"     "--enable-auto-tool-choice"     "--tool-call-parser" "gemma4"     "--reasoning-parser" "gemma4"     "--dtype" "bfloat16"     "--quantization" "${QUANTIZATION_TYPE}"     "--kv-cache-dtype" "${KV_CACHE_DTYPE}"     "--max-num-seqs" "${MAX_NUM_SEQS}"     "--gpu-memory-utilization" "${GPU_MEM_UTIL}"     "--tensor-parallel-size" "${TENSOR_PARALLEL_SIZE}"     "--load-format" "runai_streamer"     "--port" "8080"     "--host" "0.0.0.0" )
if [[ "${MAX_MODEL_LEN}" != "" ]]; then     CONTAINER_ARGS+=("--max-model-len" "${MAX_MODEL_LEN}"); fi
export CONTAINER_ARGS_STR="${CONTAINER_ARGS[*]}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
export CLOUD_RUN_MEMORY_GB=38
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
export CLOUD_RUN_CPU_NUM=8
export CLOUD_RUN_MEMORY_GB=32
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
# set the project
gcloud config set project data-agent-505512
# set Cloud Run region
REGION="us-central1"; gcloud config set run/region $REGION && echo $REGION > lab2rgn.txt
# set the project
gcloud config set project data-agent-505512
t
gcloud config set project data-agent-505512
# set Cloud Run region
REGION="us-central1"; gcloud config set run/region $REGION && echo $REGION > lab2rgn.txt
gcloud services enable --project "${GOOGLE_CLOUD_PROJECT}"     run.googleapis.com     cloudbuild.googleapis.com     artifactregistry.googleapis.com     iam.googleapis.com     compute.googleapis.com     vpcaccess.googleapis.com     storage.googleapis.com     bigquery.googleapis.com     aiplatform.googleapis.com
gcloud storage buckets create "gs://${MODEL_CACHE_BUCKET}"     --uniform-bucket-level-access --public-access-prevention     --project "${GOOGLE_CLOUD_PROJECT}" --location "${GOOGLE_CLOUD_REGION}"
echo $MODEL_CACHE_BUCKET
echo $GOOGLE_CLOUD_REGION
echo "PROJECT=$GOOGLE_CLOUD_PROJECT"
echo "REGION=$GOOGLE_CLOUD_REGION"
echo "BUCKET=$MODEL_CACHE_BUCKET"
export GOOGLE_CLOUD_REGION="us-central1"
echo "PROJECT=$GOOGLE_CLOUD_PROJECT"
echo "REGION=$GOOGLE_CLOUD_REGION"
echo "BUCKET=$MODEL_CACHE_BUCKET"
export MODEL_CACHE_BUCKET="${GOOGLE_CLOUD_PROJECT}-model-cache"
gcloud storage buckets create "gs://${MODEL_CACHE_BUCKET}"     --uniform-bucket-level-access     --public-access-prevention     --project "${GOOGLE_CLOUD_PROJECT}"     --location "${GOOGLE_CLOUD_REGION}"
gcloud storage buckets create "gs://${MODEL_CACHE_BUCKET}"     --uniform-bucket-level-access --public-access-prevention     --project "${GOOGLE_CLOUD_PROJECT}" --location "${GOOGLE_CLOUD_REGION}"
source env.sh
gcloud storage buckets create "gs://${MODEL_CACHE_BUCKET}"     --uniform-bucket-level-access --public-access-prevention     --project "${GOOGLE_CLOUD_PROJECT}" --location "${GOOGLE_CLOUD_REGION}"
gcloud builds submit --project="${GOOGLE_CLOUD_PROJECT}" --region="${GOOGLE_CLOUD_REGION}" --no-source     --substitutions="_MODEL_NAME=${MODEL_NAME},_GCS_MODEL_LOCATION=${GCS_MODEL_LOCATION}"     --config=/dev/stdin <<'EOF'
steps:
- name: 'gcr.io/google.com/cloudsdktool/google-cloud-cli:slim'
  entrypoint: 'bash'
  args:
  - '-c'
  - |
    if [[ "$_GCS_MODEL_LOCATION" == *"vertex-model-garden-public-us"* ]]; then
      echo "Using the public cache bucket."
      exit 0
    fi
    gcloud config set storage/parallel_composite_upload_enabled True
    gcloud config set storage/parallel_composite_upload_threshold 150M
    gcloud config set storage/sliced_object_download_threshold 150M
    MODEL_NAME="$_MODEL_NAME"
    SHORT_NAME="$${MODEL_NAME#*/}"
    gcloud storage cp -r -D "gs://vertex-model-garden-public-us/gemma4/$${SHORT_NAME}" "$_GCS_MODEL_LOCATION"
EOF

gcloud compute networks create "$VPC_NETWORK"         --subnet-mode=custom         --bgp-routing-mode=regional         --project "$GOOGLE_CLOUD_PROJECT"
gcloud compute networks subnets create "$VPC_SUBNET"         --network="$VPC_NETWORK"         --region="$GOOGLE_CLOUD_REGION"         --range="$SUBNET_RANGE"         --enable-private-ip-google-access         --project "$GOOGLE_CLOUD_PROJECT"
gcloud storage buckets add-iam-policy-binding "gs://${MODEL_CACHE_BUCKET}"     --member "serviceAccount:${SERVICE_ACCOUNT_EMAIL}"     --role "roles/storage.admin"     --project "${GOOGLE_CLOUD_PROJECT}"
gcloud iam service-accounts create vllm-service-sa     --display-name="vLLM Service Account"     --project="data-agent-505512"
gcloud storage buckets add-iam-policy-binding "gs://${MODEL_CACHE_BUCKET}"     --member "serviceAccount:vllm-service-sa@data-agent-505512.iam.gserviceaccount.com"     --role "roles/storage.admin"     --project="data-agent-505512"
# vLLM variables
export MAX_MODEL_LEN="32767"    # 32767 to improve concurrency. Keep it empty to use model's maximim context length (256K)
export QUANTIZATION_TYPE="fp8"  # Model quantization for faster performance and lower memory usage.
export KV_CACHE_DTYPE="fp8"     # KV-cache quantization to save GPU memory.
export GPU_MEM_UTIL="0.95"      # Fraction of GPU memory to be used by the vLLM engine.
export TENSOR_PARALLEL_SIZE="1" # Partitioning model across GPUs (1 here as we have only 1 GPU).
export MAX_NUM_SEQS="16"         # Max concurrent requests vLLM processes in one batch.
# Cloud Run variables
export CLOUD_RUN_CPU_NUM=20
export CLOUD_RUN_MEMORY_GB=80
export CLOUD_RUN_MAX_INSTANCES=1
export CLOUD_RUN_CONCURRENCY=16
CONTAINER_ARGS=(     "vllm"     "serve"     "${GCS_MODEL_LOCATION}"     "--served-model-name" "${MODEL_NAME}"     "--enable-log-requests"     "--enable-chunked-prefill"     "--enable-prefix-caching"     "--generation-config" "auto"     "--enable-auto-tool-choice"     "--tool-call-parser" "gemma4"     "--reasoning-parser" "gemma4"     "--dtype" "bfloat16"     "--quantization" "${QUANTIZATION_TYPE}"     "--kv-cache-dtype" "${KV_CACHE_DTYPE}"     "--max-num-seqs" "${MAX_NUM_SEQS}"     "--gpu-memory-utilization" "${GPU_MEM_UTIL}"     "--tensor-parallel-size" "${TENSOR_PARALLEL_SIZE}"     "--load-format" "runai_streamer"     "--port" "8080"     "--host" "0.0.0.0" )
if [[ "${MAX_MODEL_LEN}" != "" ]]; then     CONTAINER_ARGS+=("--max-model-len" "${MAX_MODEL_LEN}"); fi
export CONTAINER_ARGS_STR="${CONTAINER_ARGS[*]}"
gcloud beta run deploy "${SERVICE_NAME}"     --image="us-docker.pkg.dev/vertex-ai/vertex-vision-model-garden-dockers/pytorch-vllm-serve:gemma4"     --project "${GOOGLE_CLOUD_PROJECT}"     --region "${GOOGLE_CLOUD_REGION}"     --service-account "${SERVICE_ACCOUNT_EMAIL}"     --execution-environment gen2     --no-allow-unauthenticated     --cpu="${CLOUD_RUN_CPU_NUM}"     --memory="${CLOUD_RUN_MEMORY_GB}Gi"     --gpu=1     --gpu-type=nvidia-rtx-pro-6000     --no-gpu-zonal-redundancy     --no-cpu-throttling     --max-instances ${CLOUD_RUN_MAX_INSTANCES}     --concurrency ${CLOUD_RUN_CONCURRENCY}     --network ${VPC_NETWORK}     --subnet ${VPC_SUBNET}     --vpc-egress all-traffic     --set-env-vars "MODEL_NAME=${MODEL_NAME}"     --set-env-vars "GOOGLE_CLOUD_PROJECT=${GOOGLE_CLOUD_PROJECT}"     --set-env-vars "GOOGLE_CLOUD_REGION=${GOOGLE_CLOUD_REGION}"     --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp     --port=8080     --timeout=3600     --cpu-boost     --startup-probe tcpSocket.port=8080,initialDelaySeconds=240,failureThreshold=40,timeoutSeconds=10,periodSeconds=15     --command "bash"     --args="^;^-c;${CONTAINER_ARGS_STR}"
mkdir data_agent
data_agent/
import os
import subprocess
from google.adk.agents import LlmAgent
from google.adk.models.lite_llm import LiteLlm
from google.adk.tools.mcp_tool.mcp_toolset import MCPToolset
from google.adk.tools.mcp_tool.mcp_session_manager import StreamableHTTPConnectionParams
import google.auth
from google.auth.transport.requests import Request
from google.oauth2 import id_token
# Fetch Application Default Credentials (ADC)
application_default_credentials, project_id = google.auth.default()
application_default_credentials.refresh(Request())
# Retrieve Google Cloud project to use.
project_id = os.getenv("GOOGLE_CLOUD_PROJECT", project_id)
if not project_id:;     raise ValueError("GOOGLE_CLOUD_PROJECT environment variable is not set.")
if os.getenv("GOOGLE_GENAI_USE_ENTERPRISE", "").lower() not in ["true", "1"]:
else:
# Initialize the MCP Toolset with the connection parameters
bigquery_toolset = MCPToolset(
)
# Configure the agent
system_instruction = f"""
You are a helpful assistant that can answer questions about data in BigQuery.
To answer the user's question, use data you have access to by using tools `list_table_ids` and `get_table_info`.
Your data is in `bigquery-public-data.new_york_citibike` dataset
   (Citi Bike trips and stations in the NYC area.
    It includes trip records starting from September 2013 and is updated daily.)

Plan of action:
0. ALWAYS start by analyzing dataset.
1. Analyze your data, investigate schema and dimensions by querying distrinct values of columns using `execute_sql_readonly`.
   Output information about tables, columns, their data types and sets of values (for dimensions).
   Note which columns can be joined or used in aggregations/filters, and what type conversion may be needed for joining or aggregating.
   DO NOT MAKE ASSUMPTIONS ABOUT DATA (structure, type, values, relationships) BASED ON YOUR PRIOR KNOWLEDGE. ALWAYS VERIFY YOUR ASSUMPTIONS.
2. Understand and interpret the user's question.
3. Formulate a plan to answer the user's question.
4. Write a SQL query to retrieve relevant data in necessary form.
   This is where you must pay extra attention to column types and dimensions' sets of values.
5. Retrieve data by generating BigQuery SQL and using `execute_sql_readonly`.
   Always use Dry Run to verify SQL correctness.
   Use `{project_id}` to run BigQuery queries (`project_id` parameter of `execute_sql_readonly`).

Do not use LaTeX in your responses. When giving a final answer, use Markdown.
"""
root_agent = LlmAgent(
)
echo "from . import agent" > data_agent/__init__.py
echo -e "google-adk==2.4.*\nlitellm\nmcp==1.29.*" > data_agent/requirements.txt
ls
ls -l
cd data_agent
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --with litellm,"mcp==1.29.*" --from "google-adk[mcp]==2.4.*" adk web --allow_origins="*" --port 8080 .
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
# 1. Set the environment variables
export GOOGLE_CLOUD_PROJECT="data-agent-505512"
export GOOGLE_CLOUD_REGION="us-central1"               # Adjust region if needed
export SERVICE_NAME="gemma4-vllm"                      # The name of your vLLM model service
export MODEL_NAME="google/gemma-2-9b-it"               # Adjust model name if needed
# 2. Verify you are in the correct directory (must contain the 'data_agent' folder)
ls -d data_agent
cd akshuraj2005
cd
cd ~
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --with litellm,"mcp==1.29.*" --from "google-adk[mcp]==2.4.*" adk web --allow_origins="*" --port 8080 .
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
export GOOGLE_CLOUD_PROJECT="data-agent-505512"
export GOOGLE_CLOUD_REGION="us-central1"               # Adjust if you are using a different region
export GOOGLE_GENAI_USE_ENTERPRISE=true                 # Force Gemini fallback
export API_BASE=""                                      # Keep empty since we aren't using Gemma 4
export MODEL_NAME="gemini-1.5-flash"                    # Set the fallback Gemini model
ls -d data_agent
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
adk deploy
gcloud run services
gcloud run services list --project=data-agent-505512
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud projects add-iam-policy-binding data-agent-505512     --member="serviceAccount:232592912907-compute@developer.gserviceaccount.com"     --role="roles/storage.objectViewer"
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud projects add-iam-policy-binding data-agent-505512     --member="serviceAccount:232592912907-compute@developer.gserviceaccount.com"     --role="roles/logging.logWriter"
gcloud projects add-iam-policy-binding data-agent-505512     --member="serviceAccount:232592912907-compute@developer.gserviceaccount.com"     --role="roles/artifactregistry.writer"
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud projects add-iam-policy-binding data-agent-505512     --member="serviceAccount:232592912907-compute@developer.gserviceaccount.com"     --role="roles/aiplatform.user"
ls -d data_agent
source env.sh
ls -d data_agent
source env.sh
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
gcloud run services update gemma4-data-agent     --region=us-central1     --project=data-agent-505512     --set-env-vars=GOOGLE_GENAI_USE_ENTERPRISE=true,MODEL_NAME=gemini-1.5-flash,API_BASE="",GOOGLE_CLOUD_PROJECT=data-agent-505512
sed -i 's/"gemini-3.5-flash-lite"/os.getenv("MODEL_NAME", "gemini-1.5-flash")/g' agents/data_agent/agent.py
cd data_agent
sed -i 's/"gemini-3.5-flash-lite"/os.getenv("MODEL_NAME", "gemini-1.5-flash")/g' agents/data_agent/agent.py
cd
sed -i 's/"gemini-3.5-flash-lite"/os.getenv("MODEL_NAME", "gemini-1.5-flash")/g' /home/akshuraj2005/data_agent/agent.py
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=${GOOGLE_GENAI_USE_ENTERPRISE},MODEL_NAME="${MODEL_NAME}",API_BASE="${API_BASE}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
response = litellm.completion(
)
response = litellm.completion(
)
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
export API_BASE="https://gemma4-data-agent-si4d3zmjgq-uc.a.run.app/dev-ui"
export MODEL_NAME="gemini-3.5-flash-lite"
python agent.py
cd ~
python agent.py
cd data_agent
python agent.py
pip install -r requirements.txt
puthon agent.py
python agent.py
sed -i '/context=/d' agent.py
python agent.py
sed -i 's/MCPToolset/McpToolset/g' agent.py
python agent.py
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
akshuraj2005@cloudshell:~/data_agent (data-agent-505512)$ 
echo "API_BASE=$API_BASE"
curl -s -o /dev/null -w "%{http_code}\n" "$API_BASE/models"   -H "Authorization: Bearer $(gcloud auth print-identity-token)"
echo "API_BASE=$API_BASE"
echo "MODEL_NAME=$MODEL_NAME"
echo "GOOGLE_GENAI_USE_ENTERPRISE=$GOOGLE_GENAI_USE_ENTERPRISE"
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
echo "API_BASE=$API_BASE"
gcloud run services list --project "${GOOGLE_CLOUD_PROJECT}" --region "${GOOGLE_CLOUD_REGION}"
curl -s -o /dev/null -w "HTTP %{http_code}\n"   "${API_BASE}/v1/chat/completions"   -H "Authorization: Bearer $(gcloud auth print-identity-token)"   -H "Content-Type: application/json"   -d "{\"model\": \"${MODEL_NAME}\", \"messages\": [{\"role\": \"user\", \"content\": \"hi\"}]}"
python3 -c "
import os
api_base = os.environ.get('API_BASE','').rstrip('/')
if not api_base.endswith('/v1'):
    api_base += '/v1'
print(repr(api_base))
"
curl -s "${API_BASE}/v1/models"   -H "Authorization: Bearer $(gcloud auth print-identity-token)" | jq
unset OPENAI_API_KEY
export GOOGLE_GENAI_USE_VERTEXAI=TRUE
export GOOGLE_CLOUD_PROJECT="data-agent-505512"
export GOOGLE_CLOUD_LOCATION="us-central1"
source env.sh
python3 -c "
from google import genai
client = genai.Client(vertexai=True, project='$GOOGLE_CLOUD_PROJECT', location='$GOOGLE_CLOUD_LOCATION')
resp = client.models.generate_content(model='gemini-3.5-flash-lite', contents='hi')
print(resp.text)
"
python3 -c "
from google import genai
client = genai.Client(vertexai=True, project='data-agent-505512', location='global')
resp = client.models.generate_content(model='gemini-3.5-flash-lite', contents='hi')
print(resp.text)
"
export GOOGLE_CLOUD_LOCATION="global"
export GOOGLE_GENAI_USE_VERTEXAI=TRUE
export GOOGLE_CLOUD_PROJECT="data-agent-505512"
export GOOGLE_CLOUD_LOCATION="global"
export GOOGLE_GENAI_USE_ENTERPRISE=true
la
gcloud run services describe gemma4-data-agent   --project $GOOGLE_CLOUD_PROJECT   --region $GOOGLE_CLOUD_REGION   --format 'value(status.url)'
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)')
# If Gemma 4 deployment failed, use Gemini fallback
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
gcloud config set project data-agent-505512
REGION="us-central1"; gcloud config set run/region $REGION && echo $REGION > lab2rgn.txt
gcloud services enable --project "${GOOGLE_CLOUD_PROJECT}"     run.googleapis.com     cloudbuild.googleapis.com     artifactregistry.googleapis.com     iam.googleapis.com     bigquery.googleapis.com     aiplatform.googleapis.com
mkdir -p data_agent
# paste/keep your existing agent.py here — no changes needed, it already reads GOOGLE_GENAI_USE_ENTERPRISE
echo "from . import agent" > data_agent/__init__.py
echo -e "google-adk==2.4.*\nlitellm\nmcp==1.29.*" > data_agent/requirements.txt
ls data_agent
export API_BASE=$(gcloud run services describe $SERVICE_NAME \
  --project $GOOGLE_CLOUD_PROJECT \
  --region $GOOGLE_CLOUD_REGION \
  --format 'value(status.url)' 2>/dev/null)
if [[ "${API_BASE}" == "" ]]; then   export GOOGLE_GENAI_USE_ENTERPRISE=true; else   export GOOGLE_GENAI_USE_ENTERPRISE=false; fi
uv tool run --with litellm,"mcp==1.29.*" --from "google-adk[mcp]==2.4.*" adk web --allow_origins="*" --port 8080 .
uv tool run --from google-adk==2.4.0   adk deploy cloud_run       --with_ui       --project $GOOGLE_CLOUD_PROJECT       --region $GOOGLE_CLOUD_REGION       --service_name gemma4-data-agent       --app_name data_agent       data_agent       --       --labels dev-tutorial=codelab-cloud-run-adk-bq-mcp       --allow-unauthenticated       --max-instances 1       --set-env-vars GOOGLE_GENAI_USE_ENTERPRISE=true,GOOGLE_GENAI_USE_VERTEXAI=TRUE,GOOGLE_CLOUD_LOCATION=global,MODEL_NAME="${MODEL_NAME}",GOOGLE_CLOUD_PROJECT="${GOOGLE_CLOUD_PROJECT}"
bash deploy.sh
pwd
ls data_agent
source env.sh
echo "$GOOGLE_CLOUD_PROJECT / $GOOGLE_CLOUD_REGION / $MODEL_NAME"
bash deploy.sh
gcloud builds list --project "${GOOGLE_CLOUD_PROJECT}" --ongoing
gcloud builds list --project "${GOOGLE_CLOUD_PROJECT}" --limit=5
gcloud builds cancel BUILD_ID --project "${GOOGLE_CLOUD_PROJECT}"
gcloud alpha services quota list   --service=aiplatform.googleapis.com   --project="${GOOGLE_CLOUD_PROJECT}"   --consumer="projects/${GOOGLE_CLOUD_PROJECT}" 2>/dev/null | grep -i generate
sleep 60
bash deploy.sh
sleep 60
bash deploy.sh
gcloud run services logs read gemma4-data-agent   --project "${GOOGLE_CLOUD_PROJECT}"   --region "${GOOGLE_CLOUD_REGION}"   --limit=50
sleep 120
curl -s -o /dev/null -w "%{http_code}\n" https://gemma4-data-agent-232592912907.us-central1.run.app
git remote add origin https://github.com/2005akshaya/data-agent.git
git branch -M main
git push -u origin main
akshuraj2005@cloudshell:~ (data-agent-505512)$ git remote add origin https://github.com/2005akshaya/data-agent.git
git branch -M main
git push -u origin main
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
akshuraj2005@cloudshell:~ (data-agent-505512)$ 
pwd
git init
cat > .gitignore << 'EOF'
env.sh
__pycache__/
*.pyc
.venv/
EOF

