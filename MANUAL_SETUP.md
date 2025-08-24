# 🚀 Manual Setup Guide - Gallery Project AI Agents

Since there are shell issues, here's a step-by-step manual setup guide.

## 📋 Prerequisites Check

First, let's check what's available on your system:

### 1. Check Python Installation
Open a new terminal and run:
```bash
# Check for Python 3
python3 --version

# Check for Python
python --version

# Check for pip3
pip3 --version

# Check for pip
pip --version
```

### 2. Check Homebrew
```bash
brew --version
```

## 🔧 Step 1: Install Python (if needed)

### Option A: Using Homebrew (Recommended)
```bash
# Install Python 3.11
brew install python@3.11

# Add to PATH (for Apple Silicon Macs)
echo 'export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# For Intel Macs, use:
# echo 'export PATH="/usr/local/opt/python@3.11/bin:$PATH"' >> ~/.zshrc
```

### Option B: Download from Python.org
1. Go to [https://www.python.org/downloads/](https://www.python.org/downloads/)
2. Download Python 3.11.x for macOS
3. Run the installer
4. Make sure to check "Add Python to PATH"

### Option C: Using pyenv
```bash
# Install pyenv
brew install pyenv

# Install Python 3.11
pyenv install 3.11.0
pyenv global 3.11.0

# Add to shell
echo 'eval "$(pyenv init --path)"' >> ~/.zshrc
echo 'eval "$(pyenv init -)"' >> ~/.zshrc
source ~/.zshrc
```

## 📦 Step 2: Install Dependencies

Once Python is working:
```bash
cd agentuity-project
python3.11 -m pip install -r requirements.txt
```

## 🧪 Step 3: Test Project Setup

```bash
python3.11 test_setup.py
```

You should see all tests pass.

## 🐙 Step 4: Setup Git and GitHub

### 4.1 Initialize Git Repository
```bash
git init
git add .
git commit -m "Initial commit: Gallery Project AI Agent Orchestrator"
```

### 4.2 Create GitHub Repository
1. Go to [https://github.com/new](https://github.com/new)
2. Repository name: `gallery-project-ai-agents`
3. Description: `Gallery Project AI Agent Orchestrator - Multi-agent system for photo gallery development`
4. Make it Public
5. Don't initialize with README (we already have one)
6. Click "Create repository"

### 4.3 Push to GitHub
```bash
# Add remote origin (replace YOUR_USERNAME with your GitHub username)
git remote add origin git@github.com:YOUR_USERNAME/gallery-project-ai-agents.git

# Set main branch and push
git branch -M main
git push -u origin main
```

## ☁️ Step 5: Deploy to Agentuity

### 5.1 Install Agentuity CLI
```bash
curl -fsS https://agentuity.sh | sh
```

### 5.2 Authenticate
```bash
agentuity auth signup  # If new user
agentuity login        # If existing user
```

### 5.3 Deploy
```bash
agentuity deploy
```

## 🔍 Troubleshooting

### Python Not Found
```bash
# Check Python locations
ls -la /usr/bin/python*
ls -la /usr/local/bin/python*
ls -la /opt/homebrew/bin/python*

# Add to PATH manually
export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"
```

### pip Not Found
```bash
# Install pip manually
curl https://bootstrap.pypa.io/get-pip.py -o get-pip.py
python3.11 get-pip.py
```

### Git Issues
```bash
# Check Git installation
git --version

# Install Git if needed
brew install git
```

### SSH Issues with GitHub
```bash
# Test SSH connection
ssh -T git@github.com

# Generate SSH key if needed
ssh-keygen -t ed25519 -C "your_email@example.com"
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub
# Add this to GitHub SSH keys
```

## 🎯 Quick Commands Summary

```bash
# 1. Setup Python
brew install python@3.11
export PATH="/opt/homebrew/opt/python@3.11/bin:$PATH"

# 2. Install dependencies
cd agentuity-project
python3.11 -m pip install -r requirements.txt

# 3. Test setup
python3.11 test_setup.py

# 4. Setup Git
git init && git add . && git commit -m "Initial commit"

# 5. Create GitHub repo manually, then:
git remote add origin git@github.com:YOUR_USERNAME/gallery-project-ai-agents.git
git push -u origin main

# 6. Deploy to Agentuity
curl -fsS https://agentuity.sh | sh
agentuity login
agentuity deploy
```

## 🏆 Success Indicators

You'll know everything is working when:
- ✅ `python3.11 --version` shows Python 3.11.x
- ✅ `python3.11 test_setup.py` passes all tests
- ✅ Code is pushed to GitHub
- ✅ `agentuity deploy` succeeds
- ✅ You can see your agents at [https://app.agentuity.com](https://app.agentuity.com)

## 🆘 Getting Help

- **Python Issues**: Check [python.org](https://python.org)
- **Homebrew Issues**: Check [brew.sh](https://brew.sh)
- **GitHub Issues**: Check [docs.github.com](https://docs.github.com)
- **Agentuity Issues**: Check [agentuity.dev](https://agentuity.dev)

---

**🎉 Once you complete these steps, your AI agent system will be running in the cloud!**
