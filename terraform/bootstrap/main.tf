name: build-and-deploy

on:
  push:
    branches: [main]
  pull_request:

permissions:
  id-token: write
  contents: read

concurrency:
  group: terraform-dev
  cancel-in-progress: false

env:
  AWS_REGION: ap-south-1
  TF_DIR: terraform/environments/dev
  ECR_REPO_NAME: aws-ops-sentinel-app
  IMAGE_TAG: ${{ github.sha }}

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::662252246018:role/aws-ops-sentinel-github-actions
          aws-region: ${{ env.AWS_REGION }}

      - uses: aws-actions/amazon-ecr-login@v2

      - name: Build and push image (skip if tag exists)
        if: github.event_name == 'push'
        run: |
          if aws ecr describe-images \
              --repository-name "$ECR_REPO_NAME" \
              --image-ids imageTag="$IMAGE_TAG" >/dev/null 2>&1; then
            echo "Image tag $IMAGE_TAG already exists in ECR, skipping build and push"
          else
            docker build -t ${{ vars.ECR_REPO_URL }}:$IMAGE_TAG app
            docker push ${{ vars.ECR_REPO_URL }}:$IMAGE_TAG
          fi

      - uses: hashicorp/setup-terraform@v3

      - name: Terraform fmt / init / validate
        working-directory: ${{ env.TF_DIR }}
        run: |
          terraform fmt -check -recursive
          terraform init -input=false
          terraform validate

      - name: Terraform plan
        working-directory: ${{ env.TF_DIR }}
        run: >
          terraform plan -input=false -out=tfplan
          -var="container_image=${{ vars.ECR_REPO_URL }}:${{ github.sha }}"

      - name: Terraform apply
        if: github.event_name == 'push'
        working-directory: ${{ env.TF_DIR }}
        run: terraform apply -input=false tfplan

      - name: Smoke test /health
        if: github.event_name == 'push'
        working-directory: ${{ env.TF_DIR }}
        run: |
          URL=$(terraform output -raw alb_dns_name)
          for i in {1..20}; do
            curl -fs "http://$URL/health" && exit 0
            sleep 15
          done
          echo "Health check failed"; exit 1