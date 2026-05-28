if [ -z "$PROJECT_ID" ]; then
    PROJECT_ID=$(gcloud config list project --format "value(core.project)" 2>/dev/null)
fi

if [ -z "$PROJECT_ID" ]; then
    echo "Error: PROJECT_ID is not set. Please set the PROJECT_ID environment variable or configure gcloud."
    exit 1
fi

export IMAGE_REPO_NAME=${IMAGE_REPO_NAME:-hotel_recommender_pipeline_container}
export IMAGE_TAG=${IMAGE_TAG:-python3}

# Support modern Artifact Registry (pkg.dev) or legacy Container Registry (gcr.io)
if [ -n "$GAR_REGION" ] && [ -n "$GAR_REPOSITORY" ]; then
    export IMAGE_URI="${GAR_REGION}-docker.pkg.dev/${PROJECT_ID}/${GAR_REPOSITORY}/${IMAGE_REPO_NAME}:${IMAGE_TAG}"
else
    export IMAGE_URI="gcr.io/${PROJECT_ID}/${IMAGE_REPO_NAME}:${IMAGE_TAG}"
fi

echo "Building Docker image: $IMAGE_URI"
docker build --no-cache -f Dockerfile -t "$IMAGE_URI" ./

echo "Pushing Docker image: $IMAGE_URI"
docker push "$IMAGE_URI"