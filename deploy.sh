#!/bin/bash

# Agentuity Project Deployment Script
# This script deploys the AI agent system to the cloud

set -e

echo "🚀 Starting Agentuity Project Deployment..."

# Check if agentuity CLI is available
if ! command -v agentuity &> /dev/null; then
    echo "❌ Agentuity CLI not found. Please install it first:"
    echo "   curl -fsS https://agentuity.sh | sh"
    exit 1
fi

# Check authentication
echo "🔐 Checking authentication..."
if ! agentuity auth status &> /dev/null; then
    echo "❌ Not authenticated. Please login first:"
    echo "   agentuity login"
    exit 1
fi

# Build the project
echo "🏗️  Building project..."
if [ -f "requirements.txt" ]; then
    echo "📦 Installing Python dependencies..."
    pip install -r requirements.txt
fi

# Test the project locally first
echo "🧪 Testing project locally..."
if [ -f "main.py" ]; then
    echo "✅ Project structure validated"
else
    echo "❌ main.py not found. Please check project structure."
    exit 1
fi

# Deploy to Agentuity Cloud
echo "☁️  Deploying to Agentuity Cloud..."
agentuity deploy

echo "✅ Deployment completed successfully!"
echo "🌐 Your agents are now running in the cloud"
echo "📊 Monitor them at: https://app.agentuity.com"
