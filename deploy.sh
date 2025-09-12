#!/bin/bash

# 🎲 Serverless Raffle Application Deployment Script
# This script helps deploy the raffle application to AWS

set -e

echo "🎲 Serverless Raffle Application Deployment"
echo "============================================"

# Check if terraform is installed
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform is not installed. Please install Terraform first."
    exit 1
fi

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI is not installed. Please install AWS CLI first."
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS credentials not configured. Please run 'aws configure' first."
    exit 1
fi

echo "✅ Prerequisites check passed"

# Check if terraform.tfvars exists
if [ ! -f "terraform.tfvars" ]; then
    echo "❌ terraform.tfvars not found. Please create this file with your configuration."
    echo "📝 See README.md for required variables."
    exit 1
fi

echo "✅ Configuration file found"

# Initialize Terraform
echo "🔧 Initializing Terraform..."
terraform init

# Plan deployment
echo "📋 Planning deployment..."
terraform plan -out=tfplan

# Ask for confirmation
echo ""
echo "🚀 Ready to deploy! This will create AWS resources that may incur costs."
read -p "Do you want to proceed? (y/N): " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Deploying infrastructure..."
    terraform apply tfplan
    
    echo ""
    echo "🎉 Deployment completed successfully!"
    echo ""
    echo "📊 Application URLs:"
    echo "   Apply Page: https://$(terraform output -raw domain_name 2>/dev/null || echo "yourdomain.com")"
    echo "   Draw Page:  https://$(terraform output -raw domain_name 2>/dev/null || echo "yourdomain.com")/draw.html"
    echo "   API:        https://api.$(terraform output -raw domain_name 2>/dev/null || echo "yourdomain.com")/raffle/"
    echo ""
    echo "🔍 To check deployment status:"
    echo "   terraform show"
    echo ""
    echo "🗑️  To destroy resources:"
    echo "   terraform destroy"
    echo ""
else
    echo "❌ Deployment cancelled."
    rm -f tfplan
    exit 0
fi

# Clean up
rm -f tfplan

echo "✅ Script completed successfully!"
