#!/bin/bash

# Setup GitHub Repository and Deploy to Agentuity
# This script will initialize Git, create a GitHub repo, and deploy

set -e

echo "🚀 Setting up GitHub repository and deploying to Agentuity..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if we're in the right directory
if [ ! -f "main.py" ] || [ ! -f "agentuity.yaml" ]; then
    print_error "Please run this script from the agentuity-project directory"
    exit 1
fi

# Initialize Git repository
print_status "Initializing Git repository..."
git init

# Add all files
print_status "Adding files to Git..."
git add .

# Create initial commit
print_status "Creating initial commit..."
git commit -m "Initial commit: Gallery Project AI Agent Orchestrator

- Director agent for project coordination
- Frontend expert agent for UI development
- Multi-agent architecture with Agentuity
- Cloud deployment configuration
- Comprehensive documentation"

print_success "Git repository initialized successfully!"

# Check if GitHub CLI is available
if command -v gh &> /dev/null; then
    print_status "GitHub CLI detected. Creating repository..."
    
    # Get project name from agentuity.yaml
    PROJECT_NAME=$(grep "name:" agentuity.yaml | head -1 | awk '{print $2}' | tr -d '"')
    
    if [ -z "$PROJECT_NAME" ]; then
        PROJECT_NAME="gallery-project-ai-agents"
    fi
    
    print_status "Creating GitHub repository: $PROJECT_NAME"
    
    # Create GitHub repository
    gh repo create "$PROJECT_NAME" \
        --description "Gallery Project AI Agent Orchestrator - Multi-agent system for photo gallery development" \
        --public \
        --source=. \
        --remote=origin \
        --push
    
    print_success "GitHub repository created and code pushed!"
    
else
    print_warning "GitHub CLI not found. Please create repository manually:"
    echo ""
    echo "1. Go to https://github.com/new"
    echo "2. Create repository: gallery-project-ai-agents"
    echo "3. Run these commands:"
    echo "   git remote add origin https://github.com/YOUR_USERNAME/gallery-project-ai-agents.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
fi

# Install Python dependencies
print_status "Installing Python dependencies..."
if command -v pip3 &> /dev/null; then
    pip3 install -r requirements.txt
elif command -v pip &> /dev/null; then
    pip install -r requirements.txt
else
    print_error "pip not found. Please install Python and pip first."
    exit 1
fi

print_success "Dependencies installed!"

# Test the setup
print_status "Testing project setup..."
python3 test_setup.py

if [ $? -eq 0 ]; then
    print_success "Project setup test passed!"
else
    print_error "Project setup test failed. Please fix issues before deploying."
    exit 1
fi

# Check if agentuity CLI is available
if command -v agentuity &> /dev/null; then
    print_status "Agentuity CLI detected. Checking authentication..."
    
    # Check auth status
    if agentuity auth status &> /dev/null; then
        print_success "Authenticated with Agentuity!"
        
        # Deploy to cloud
        print_status "Deploying to Agentuity Cloud..."
        agentuity deploy
        
        print_success "Deployment completed!"
        echo ""
        echo "🌐 Your AI agents are now running in the cloud!"
        echo "📊 Monitor them at: https://app.agentuity.com"
        echo "🔗 GitHub repository: https://github.com/YOUR_USERNAME/gallery-project-ai-agents"
        
    else
        print_warning "Not authenticated with Agentuity. Please login:"
        echo "   agentuity login"
        echo ""
        echo "Then run: agentuity deploy"
    fi
    
else
    print_warning "Agentuity CLI not found. Please install it:"
    echo "   curl -fsS https://agentuity.sh | sh"
    echo ""
    echo "Then authenticate and deploy:"
    echo "   agentuity login"
    echo "   agentuity deploy"
fi

echo ""
print_success "Setup completed! Your project is ready for development and deployment."
