#!/bin/bash

set -e

STACK_NAME="my-app-dev"
S3_BUCKET="myapp-iac-templates"
ACTION="${1:?Usage: $0 <deploy|changeset>}"

aws cloudformation package \
  --template-file main.yml \
  --s3-bucket "$S3_BUCKET" \
  --output-template-file packaged-template.yml

if [ "$ACTION" = "changeset" ]; then
  CHANGE_SET_NAME="${STACK_NAME}-change-set-$(date +%Y%m%d%H%M%S)"
  aws cloudformation create-change-set \
    --stack-name "$STACK_NAME" \
    --change-set-name "$CHANGE_SET_NAME" \
    --template-body file://packaged-template.yml \
    --parameters file://params.json \
    --capabilities CAPABILITY_AUTO_EXPAND CAPABILITY_NAMED_IAM CAPABILITY_IAM \
    --include-nested-stacks
  echo "Change set '$CHANGE_SET_NAME' created."

elif [ "$ACTION" = "deploy" ]; then
  aws cloudformation deploy \
    --template-file packaged-template.yml \
    --stack-name "$STACK_NAME" \
    --capabilities CAPABILITY_AUTO_EXPAND CAPABILITY_NAMED_IAM CAPABILITY_IAM \
    --parameter-overrides file://params.json
else
  echo "Error: unknown action '$ACTION'. Use deploy or changeset." && exit 1
fi
