#!/bin/bash
# ============================================================
# EMS - Deploy to GitHub Script
# Pre-configured for: aniopyadav7379-cloud
# ============================================================

GITHUB_USER="aniopyadav7379-cloud"
REPO_NAME="employee-management-system"
REPO_URL="https://github.com/${GITHUB_USER}/${REPO_NAME}.git"

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║  EMS → GitHub Deploy Script                                  ║"
echo "║  GitHub: https://github.com/${GITHUB_USER}                     ║"
echo "╠══════════════════════════════════════════════════════════════╣"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed."
    echo "   Download: https://git-scm.com/downloads"
    exit 1
fi

echo "✅ Git found"

# Check if GitHub CLI is installed
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI (gh) found"
    HAS_GH=true
else
    echo "⚠️  GitHub CLI (gh) not found. Install it for easier repo creation:"
    echo "   https://cli.github.com/"
    echo "   OR create the repo manually at: https://github.com/new"
    HAS_GH=false
fi

echo ""
echo "Target repository: ${REPO_URL}"
echo ""

# Initialize git if not already done
if [ ! -d .git ]; then
    echo "📦 Initializing git repository..."
    git init
    git branch -M main
else
    echo "📦 Git repository already initialized"
fi

# Configure git user if not set
GIT_USER=$(git config user.name 2>/dev/null || echo "")
GIT_EMAIL=$(git config user.email 2>/dev/null || echo "")

if [ -z "$GIT_USER" ] || [ -z "$GIT_EMAIL" ]; then
    echo ""
    echo "⚠️  Git user not configured. Please set it now:"
    if [ -z "$GIT_USER" ]; then
        read -p "Your full name (for git commits): " GIT_USER
        git config user.name "$GIT_USER"
    fi
    if [ -z "$GIT_EMAIL" ]; then
        read -p "Your email (for git commits): " GIT_EMAIL
        git config user.email "$GIT_EMAIL"
    fi
fi

# Add all files
echo ""
echo "📤 Adding all files..."
git add .

# Commit
echo "📤 Committing..."
git commit -m "EMS production-ready v1.0.0

Features:
- Full Employee Management System (Spring Boot + HTML/JS frontend)
- JWT authentication with role-based access (Admin, HR, Employee)
- Employee CRUD, Department management, Leave requests
- Interactive dashboard with Chart.js analytics
- Responsive design with CSS Grid/Flexbox

Fixes applied:
- Dynamic API URL (supports local + production)
- Fixed broken CSS path in edit-employee.html
- Removed debug password logging from AuthService
- Restricted CORS to explicit methods/headers (security fix)
- Removed duplicate DTOs
- Added @NoArgsConstructor to LoginRequest
- Added platform configs (render.yaml, vercel.json, railway.toml)
- Added local test server (server.js) for testing without Java
- Added DEPLOYMENT_GUIDE.md and .env.example

Deployment ready for:
- Render (backend + database + static frontend)
- Vercel (frontend static hosting)
- Railway (full-stack with MySQL)
- Docker (multi-stage build included)"

# Add remote
git remote remove origin 2>/dev/null
git remote add origin ${REPO_URL}

# Try to create repo with gh CLI and push
if [ "$HAS_GH" = true ]; then
    echo ""
    echo "🔧 Creating GitHub repository via GitHub CLI..."
    gh repo create ${REPO_NAME} --public --source=. --remote=origin --push
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "╔══════════════════════════════════════════════════════════════╗"
        echo "║  ✅ SUCCESS! Repository pushed to GitHub                     ║"
        echo "╠══════════════════════════════════════════════════════════════╣"
        echo "║  URL: ${REPO_URL}"
        echo "╠══════════════════════════════════════════════════════════════╣"
        echo "║  NEXT: Deploy to platforms                                   ║"
        echo "╠══════════════════════════════════════════════════════════════╣"
        echo "║                                                              ║"
        echo "║  🌐 RENDER (Backend + DB + Frontend):                        ║"
        echo "║     https://render.com                                       ║"
        echo "║     New + → Blueprint → Connect repo → Apply render.yaml     ║"
        echo "║                                                              ║"
        echo "║  🌐 VERCEL (Frontend only):                                  ║"
        echo "║     https://vercel.com                                       ║"
        echo "║     Add New → Import repo → Root Dir: frontend → Deploy      ║"
        echo "║                                                              ║"
        echo "║  🌐 RAILWAY (Full-stack):                                    ║"
        echo "║     https://railway.app                                      ║"
        echo "║     New Project → Deploy from GitHub → Add MySQL DB          ║"
        echo "║                                                              ║"
        echo "╚══════════════════════════════════════════════════════════════╝"
        exit 0
    fi
fi

# Manual push fallback
echo ""
echo "📤 Pushing to GitHub..."
echo "   If this is your first push, you may need to authenticate."
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║  ✅ SUCCESS! Repository pushed to GitHub                     ║"
    echo "╠══════════════════════════════════════════════════════════════╣"
    echo "║  URL: ${REPO_URL}"
    echo "╠══════════════════════════════════════════════════════════════╣"
    echo "║  NEXT: Deploy to platforms                                   ║"
    echo "╠══════════════════════════════════════════════════════════════╣"
    echo "║                                                              ║"
    echo "║  🌐 RENDER (Backend + DB + Frontend):                        ║"
    echo "║     https://render.com                                       ║"
    echo "║     New + → Blueprint → Connect repo → Apply render.yaml     ║"
    echo "║                                                              ║"
    echo "║  🌐 VERCEL (Frontend only):                                  ║"
    echo "║     https://vercel.com                                       ║"
    echo "║     Add New → Import repo → Root Dir: frontend → Deploy      ║"
    echo "║                                                              ║"
    echo "║  🌐 RAILWAY (Full-stack):                                    ║"
    echo "║     https://railway.app                                      ║"
    echo "║     New Project → Deploy from GitHub → Add MySQL DB          ║"
    echo "║                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
else
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║  ❌ Push failed. Here's how to fix it:                       ║"
    echo "╠══════════════════════════════════════════════════════════════╣"
    echo "║                                                              ║"
    echo "║  1. Create the repo on GitHub first:                         ║"
    echo "║     https://github.com/new?name=${REPO_NAME}"
    echo "║                                                              ║"
    echo "║  2. Install GitHub CLI for automatic repo creation:          ║"
    echo "║     https://cli.github.com/                                ║"
    echo "║     Then run:  gh auth login                               ║"
    echo "║                                                              ║"
    echo "║  3. OR authenticate with a Personal Access Token (PAT):      ║"
    echo "║     a) Go to: https://github.com/settings/tokens           ║"
    echo "║     b) Generate new token (classic) with 'repo' scope        ║"
    echo "║     c) Run: git push -u origin main                        ║"
    echo "║     d) Enter your username: ${GITHUB_USER}"
    echo "║     e) Enter password: your PAT token (not your password!) ║"
    echo "║                                                              ║"
    echo "║  4. OR use SSH (recommended for regular use):              ║"
    echo "║     a) Generate SSH key: ssh-keygen -t ed25519 -C your_email ║"
    echo "║     b) Add to GitHub: https://github.com/settings/keys     ║"
    echo "║     c) Change remote to SSH:                               ║"
    echo "║        git remote set-url origin                           ║"
    echo "║        git@github.com:${GITHUB_USER}/${REPO_NAME}.git      ║"
    echo "║     d) git push -u origin main                             ║"
    echo "║                                                              ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
fi
