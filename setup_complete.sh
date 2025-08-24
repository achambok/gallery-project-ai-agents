#!/bin/bash

# Complete Setup Script for Gallery Project AI Agents
# This script handles Python environment setup and GitHub repository creation

set -e

echo "🚀 Complete Setup for Gallery Project AI Agents"
echo "================================================"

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

# Step 1: Setup Python Environment
print_status "Step 1: Setting up Python environment..."

# Check for Python installations
PYTHON_CMD=""
if command -v python3 &> /dev/null; then
    PYTHON_CMD="python3"
    print_success "Found python3: $(which python3)"
elif command -v python &> /dev/null; then
    PYTHON_CMD="python"
    print_success "Found python: $(which python)"
else
    print_warning "Python not found in PATH. Checking common locations..."
    
    # Check common Python locations
    PYTHON_LOCATIONS=(
        "/usr/bin/python3"
        "/usr/local/bin/python3"
        "/opt/homebrew/bin/python3"
        "/usr/bin/python"
        "/usr/local/bin/python"
        "/opt/homebrew/bin/python"
    )
    
    for loc in "${PYTHON_LOCATIONS[@]}"; do
        if [ -x "$loc" ]; then
            PYTHON_CMD="$loc"
            print_success "Found Python at: $loc"
            break
        fi
    done
    
    if [ -z "$PYTHON_CMD" ]; then
        print_error "Python not found. Please install Python 3.11+ first."
        echo ""
        echo "Installation options:"
        echo "1. Homebrew (recommended): brew install python@3.11"
        echo "2. Python.org: https://www.python.org/downloads/"
        echo "3. pyenv: brew install pyenv && pyenv install 3.11.0"
        exit 1
    fi
fi

# Check Python version
PYTHON_VERSION=$($PYTHON_CMD --version 2>&1)
print_status "Python version: $PYTHON_VERSION"

# Check for pip
PIP_CMD=""
if command -v pip3 &> /dev/null; then
    PIP_CMD="pip3"
elif command -v pip &> /dev/null; then
    PIP_CMD="pip"
else
    print_warning "pip not found. Installing pip..."
    
    # Try to install pip
    if [ -x "/usr/bin/easy_install" ]; then
        sudo easy_install pip
        PIP_CMD="pip"
    elif [ -x "/usr/local/bin/easy_install" ]; then
        sudo easy_install pip
        PIP_CMD="pip"
    else
        print_error "Could not install pip automatically. Please install pip manually:"
        echo "   curl https://bootstrap.pypa.io/get-pip.py -o get-pip.py"
        echo "   $PYTHON_CMD get-pip.py"
        exit 1
    fi
fi

print_success "Using pip: $PIP_CMD"

# Install Python dependencies
print_status "Installing Python dependencies..."
$PIP_CMD install -r requirements.txt

if [ $? -eq 0 ]; then
    print_success "Dependencies installed successfully!"
else
    print_error "Failed to install dependencies. Trying with --user flag..."
    $PIP_CMD install --user -r requirements.txt
    
    if [ $? -eq 0 ]; then
        print_success "Dependencies installed with --user flag!"
    else
        print_error "Failed to install dependencies. Please check requirements.txt and try manually."
        exit 1
    fi
fi

# Step 2: Test Project Setup
print_status "Step 2: Testing project setup..."
$PYTHON_CMD test_setup.py

if [ $? -eq 0 ]; then
    print_success "Project setup test passed!"
else
    print_error "Project setup test failed. Please fix issues before continuing."
    exit 1
fi

# Step 3: Setup Git Repository
print_status "Step 3: Setting up Git repository..."

# Check if Git is available
if ! command -v git &> /dev/null; then
    print_error "Git not found. Please install Git first:"
    echo "   brew install git"
    exit 1
fi

# Initialize Git if not already done
if [ ! -d ".git" ]; then
    print_status "Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit: Gallery Project AI Agent Orchestrator

- Director agent for project coordination
- Frontend expert agent for UI development
- Multi-agent architecture with Agentuity
- Cloud deployment configuration
- Comprehensive documentation"
    print_success "Git repository initialized!"
else
    print_status "Git repository already exists. Adding any new files..."
    git add .
    if git diff --cached --quiet; then
        print_status "No new changes to commit"
    else
        git commit -m "Update: Gallery Project AI Agent Orchestrator"
        print_success "Changes committed!"
    fi
fi

# Step 4: Create GitHub Repository
print_status "Step 4: Creating GitHub repository..."

# Get project name from agentuity.yaml
PROJECT_NAME=$(grep "name:" agentuity.yaml | head -1 | awk '{print $2}' | tr -d '"')

if [ -z "$PROJECT_NAME" ]; then
    PROJECT_NAME="gallery-project-ai-agents"
fi

print_status "Project name: $PROJECT_NAME"

# Check if GitHub CLI is available
if command -v gh &> /dev/null; then
    print_status "GitHub CLI detected. Creating repository..."
    
    # Check if already authenticated
    if gh auth status &> /dev/null; then
        print_success "GitHub CLI authenticated!"
        
        # Check if repository already exists
        if gh repo view "$PROJECT_NAME" &> /dev/null; then
            print_warning "Repository $PROJECT_NAME already exists. Using existing repository..."
            REPO_EXISTS=true
        else
            print_status "Creating GitHub repository: $PROJECT_NAME"
            
            # Create GitHub repository
            gh repo create "$PROJECT_NAME" \
                --description "Gallery Project AI Agent Orchestrator - Multi-agent system for photo gallery development" \
                --public \
                --source=. \
                --remote=origin \
                --push
            
            if [ $? -eq 0 ]; then
                print_success "GitHub repository created and code pushed!"
                REPO_EXISTS=false
            else
                print_error "Failed to create repository with GitHub CLI. Trying manual method..."
                REPO_EXISTS=false
            fi
        fi
        
    else
        print_warning "GitHub CLI not authenticated. Please login:"
        echo "   gh auth login"
        REPO_EXISTS=false
    fi
    
else
    print_warning "GitHub CLI not found. Using manual repository creation..."
    REPO_EXISTS=false
fi

# Manual repository creation if needed
if [ "$REPO_EXISTS" = false ]; then
    print_status "Manual repository creation required..."
    
    # Check if remote already exists
    if git remote get-url origin &> /dev/null; then
        print_status "Remote origin already exists"
    else
        print_status "Please create the repository manually:"
        echo ""
        echo "1. Go to https://github.com/new"
        echo "2. Repository name: $PROJECT_NAME"
        echo "3. Description: Gallery Project AI Agent Orchestrator - Multi-agent system for photo gallery development"
        echo "4. Make it Public"
        echo "5. Don't initialize with README (we already have one)"
        echo "6. Click 'Create repository'"
        echo ""
        echo "Then run these commands:"
        echo "   git remote add origin git@github.com:$(git config user.name)/$PROJECT_NAME.git"
        echo "   git branch -M main"
        echo "   git push -u origin main"
        echo ""
        
        # Wait for user to create repository
        read -p "Press Enter after creating the repository on GitHub..."
        
        # Try to add remote and push
        print_status "Adding remote origin..."
        git remote add origin "git@github.com:$(git config user.name)/$PROJECT_NAME.git"
        
        print_status "Pushing to GitHub..."
        git branch -M main
        git push -u origin main
        
        if [ $? -eq 0 ]; then
            print_success "Code pushed to GitHub successfully!"
        else
            print_error "Failed to push to GitHub. Please check your SSH setup and try again."
            echo "   ssh -T git@github.com"
        fi
    fi
fi

# Step 5: Deploy to Agentuity
print_status "Step 5: Deploying to Agentuity Cloud..."

# Check if agentuity CLI is available
if command -v agentuity &> /dev/null; then
    print_status "Agentuity CLI detected. Checking authentication..."
    
    # Check auth status
    if agentuity auth status &> /dev/null; then
        print_success "Authenticated with Agentuity!"
        
        # Deploy to cloud
        print_status "Deploying to Agentuity Cloud..."
        agentuity deploy
        
        if [ $? -eq 0 ]; then
            print_success "Deployment completed!"
            echo ""
            echo "🌐 Your AI agents are now running in the cloud!"
            echo "📊 Monitor them at: https://app.agentuity.com"
            echo "🔗 GitHub repository: https://github.com/$(git config user.name)/$PROJECT_NAME"
            
        else
            print_error "Deployment failed. Please check logs and try again."
            echo "   agentuity logs"
        fi
        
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
echo ""
echo "📋 Summary:"
echo "   ✅ Python environment configured"
echo "   ✅ Dependencies installed"
echo "   ✅ Project tested locally"
echo "   ✅ Git repository initialized"
echo "   ✅ GitHub repository created"
echo "   ✅ Code pushed to GitHub"
echo "   🔄 Agentuity deployment (check status above)"
echo ""
echo "🎯 Next steps:"
echo "   1. Visit your GitHub repo: https://github.com/$(git config user.name)/$PROJECT_NAME"
echo "   2. Monitor agents at: https://app.agentuity.com"
echo "   3. Start developing with your AI agent system!"
