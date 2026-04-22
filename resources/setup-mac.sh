#!/bin/bash

# AI Weekender — Quick Setup (macOS)
# Run with: curl -fsSL https://raw.githubusercontent.com/pranav-growthx/ai-weekender/main/resources/setup-mac.sh | bash
# Or: chmod +x setup-mac.sh && ./setup-mac.sh

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   AI WEEKENDER SETUP (macOS)${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Track installs
INSTALLED_HOMEBREW=false
INSTALLED_NODE=false
INSTALLED_PYTHON=false
INSTALLED_GIT=false
INSTALLED_GH=false
INSTALLED_CLAUDE=false
INSTALLED_VERCEL=false

# ----------------------------
# [1/9] Xcode Command Line Tools
# ----------------------------
echo -e "${YELLOW}[1/9] Checking Xcode Command Line Tools...${NC}"
if ! xcode-select -p &> /dev/null; then
    echo "Installing Xcode Command Line Tools..."
    xcode-select --install
    echo -e "${YELLOW}A popup appeared. Click 'Install' and wait for it to finish.${NC}"
    echo "Press ENTER when installation is done..."
    read -r < /dev/tty
else
    echo -e "${GREEN}✓ Xcode Command Line Tools already installed${NC}"
fi

# ----------------------------
# [2/9] Homebrew
# ----------------------------
echo ""
echo -e "${YELLOW}[2/9] Checking Homebrew...${NC}"
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    if [[ $(uname -m) == "arm64" ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    else
        echo 'eval "$(/usr/local/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/usr/local/bin/brew shellenv)"
    fi

    INSTALLED_HOMEBREW=true
    echo -e "${GREEN}✓ Homebrew installed${NC}"
else
    echo -e "${GREEN}✓ Homebrew already installed${NC}"
fi

# ----------------------------
# [3/9] Node.js
# ----------------------------
echo ""
echo -e "${YELLOW}[3/9] Checking Node.js...${NC}"
if ! command -v node &> /dev/null; then
    echo "Installing Node.js (LTS)..."
    brew install node
    INSTALLED_NODE=true
    echo -e "${GREEN}✓ Node.js installed${NC}"
else
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✓ Node.js already installed ($NODE_VERSION)${NC}"
fi

# ----------------------------
# [4/9] Python
# ----------------------------
echo ""
echo -e "${YELLOW}[4/9] Checking Python...${NC}"
if ! command -v python3 &> /dev/null; then
    echo "Installing Python..."
    brew install python
    INSTALLED_PYTHON=true
    echo -e "${GREEN}✓ Python installed${NC}"
else
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    echo -e "${GREEN}✓ Python already installed ($PYTHON_VERSION)${NC}"
fi

# ----------------------------
# [5/9] Git
# ----------------------------
echo ""
echo -e "${YELLOW}[5/9] Checking Git...${NC}"
if ! command -v git &> /dev/null; then
    echo "Installing Git..."
    brew install git
    INSTALLED_GIT=true
    echo -e "${GREEN}✓ Git installed${NC}"
else
    GIT_VERSION=$(git --version | cut -d' ' -f3)
    echo -e "${GREEN}✓ Git already installed ($GIT_VERSION)${NC}"
fi

# ----------------------------
# [6/9] GitHub CLI
# ----------------------------
echo ""
echo -e "${YELLOW}[6/9] Checking GitHub CLI...${NC}"
if ! command -v gh &> /dev/null; then
    echo "Installing GitHub CLI..."
    brew install gh
    INSTALLED_GH=true
    echo -e "${GREEN}✓ GitHub CLI installed${NC}"
else
    GH_VERSION=$(gh --version | head -n1 | cut -d' ' -f3)
    echo -e "${GREEN}✓ GitHub CLI already installed ($GH_VERSION)${NC}"
fi

# ----------------------------
# [7/9] Claude Code
# ----------------------------
echo ""
echo -e "${YELLOW}[7/9] Checking Claude Code...${NC}"
if ! command -v claude &> /dev/null; then
    echo "Installing Claude Code (native installer)..."
    curl -fsSL https://claude.ai/install.sh | bash
    # Pick up claude in this session if the installer added it to a new PATH dir
    export PATH="$HOME/.claude/local/bin:$PATH"
    INSTALLED_CLAUDE=true
    echo -e "${GREEN}✓ Claude Code installed${NC}"
else
    CLAUDE_VERSION=$(claude --version 2>/dev/null || echo "installed")
    echo -e "${GREEN}✓ Claude Code already installed ($CLAUDE_VERSION)${NC}"
fi

# ----------------------------
# [8/9] Vercel CLI
# ----------------------------
echo ""
echo -e "${YELLOW}[8/9] Checking Vercel CLI...${NC}"
if ! command -v vercel &> /dev/null; then
    echo "Installing Vercel CLI..."
    npm install -g vercel
    INSTALLED_VERCEL=true
    echo -e "${GREEN}✓ Vercel CLI installed${NC}"
else
    VERCEL_VERSION=$(vercel --version 2>/dev/null || echo "installed")
    echo -e "${GREEN}✓ Vercel CLI already installed ($VERCEL_VERSION)${NC}"
fi

# ----------------------------
# [9/9] Git config
# ----------------------------
echo ""
echo -e "${YELLOW}[9/9] Checking Git configuration...${NC}"

GIT_NAME=$(git config --global user.name 2>/dev/null || echo "")
GIT_EMAIL=$(git config --global user.email 2>/dev/null || echo "")

if [[ -z "$GIT_NAME" ]]; then
    echo -e "${YELLOW}Git name not set.${NC}"
    read -r -p "Enter your name (for git commits): " INPUT_NAME < /dev/tty
    git config --global user.name "$INPUT_NAME"
    echo -e "${GREEN}✓ Git name set to: $INPUT_NAME${NC}"
else
    echo -e "${GREEN}✓ Git name: $GIT_NAME${NC}"
fi

if [[ -z "$GIT_EMAIL" ]]; then
    echo -e "${YELLOW}Git email not set.${NC}"
    read -r -p "Enter your email (for git commits): " INPUT_EMAIL < /dev/tty
    git config --global user.email "$INPUT_EMAIL"
    echo -e "${GREEN}✓ Git email set to: $INPUT_EMAIL${NC}"
else
    echo -e "${GREEN}✓ Git email: $GIT_EMAIL${NC}"
fi

# Default branch to main
git config --global init.defaultBranch main 2>/dev/null || true

# ----------------------------
# Summary
# ----------------------------
echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   SETUP COMPLETE${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

echo -e "${GREEN}Installed versions:${NC}"
echo "  Node.js:    $(node --version)"
echo "  npm:        $(npm --version)"
echo "  Python:     $(python3 --version | cut -d' ' -f2)"
echo "  Git:        $(git --version | cut -d' ' -f3)"
echo "  gh:         $(gh --version | head -n1 | cut -d' ' -f3)"
echo "  claude:     $(claude --version 2>/dev/null || echo 'installed')"
echo "  vercel:     $(vercel --version 2>/dev/null || echo 'installed')"
echo ""

if $INSTALLED_HOMEBREW || $INSTALLED_NODE || $INSTALLED_PYTHON || $INSTALLED_GIT || $INSTALLED_GH || $INSTALLED_CLAUDE || $INSTALLED_VERCEL; then
    echo -e "${YELLOW}New installs this run:${NC}"
    $INSTALLED_HOMEBREW && echo "  - Homebrew"
    $INSTALLED_NODE     && echo "  - Node.js"
    $INSTALLED_PYTHON   && echo "  - Python"
    $INSTALLED_GIT      && echo "  - Git"
    $INSTALLED_GH       && echo "  - GitHub CLI"
    $INSTALLED_CLAUDE   && echo "  - Claude Code"
    $INSTALLED_VERCEL   && echo "  - Vercel CLI"
    echo ""
fi

echo -e "${GREEN}Git config:${NC}"
echo "  Name:  $(git config --global user.name)"
echo "  Email: $(git config --global user.email)"
echo ""

echo -e "${BLUE}Next: account linking${NC}"
echo "  Open quick-setup.md in the repo and follow the 'Link your accounts' section."
echo "  You'll log into: GitHub (SSH), Claude Code, Vercel, Convex."
echo ""
echo -e "${GREEN}You're ready to build.${NC}"
echo ""
