#!/bin/bash
set -e 
APP_NAME="my-flask-app"             
REGION="us-west-1"                 
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
ECR_REPO="$ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com/$APP_NAME:latest"

echo "Building Docker image..."
if ! aws ecr describe-repositories --repository-names "$APP_NAME" --region $REGION >/dev/null 2>&1; then
    echo "Creating ECR repository..."
    aws ecr create-repository --repository-name $APP_NAME --region $REGION
else
    echo "ECR repository already exists."
fi

echo "Logging in to ECR..."
aws ecr get-login-password --region $REGION | docker login --username AWS --password-stdin $ACCOUNT_ID.dkr.ecr.$REGION.amazonaws.com
echo "Building and pushing Docker image to ECR..."
cd ../app
docker build -t $APP_NAME:latest .
docker tag $APP_NAME:latest $ECR_REPO
docker push $ECR_REPO
echo "Initializing Terraform..."
cd ../terraform || exit
terraform init

echo "Deploying stack..."
terraform apply -auto-approve

echo "Deployment complete!"

