#!/bin/bash

# TechVentures Blog - Setup Script
# This script sets up the Astro blog project

set -e  # Exit on error

echo "🚀 Setting up TechVentures Blog with Astro..."
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed!"
    echo ""
    echo "Please install Node.js 18 or higher:"
    echo "  - Ubuntu/Debian: sudo apt-get install nodejs npm"
    echo "  - macOS: brew install node"
    echo "  - Windows: Download from https://nodejs.org/"
    echo ""
    exit 1
fi

NODE_VERSION=$(node -v)
echo "✅ Node.js found: $NODE_VERSION"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is not installed!"
    exit 1
fi

NPM_VERSION=$(npm -v)
echo "✅ npm found: $NPM_VERSION"
echo ""

# Create new branch (if not already on it)
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "none")

if [ "$CURRENT_BRANCH" = "none" ]; then
    echo "⚠️  Not a git repository - skipping branch creation"
elif [ "$CURRENT_BRANCH" != "feature/astro-migration" ]; then
    echo "📦 Creating new branch: feature/astro-migration"
    git checkout -b feature/astro-migration || git checkout feature/astro-migration
    echo "✅ Checked out to feature/astro-migration branch"
else
    echo "✅ Already on feature/astro-migration branch"
fi
echo ""

# Install dependencies
echo "📦 Installing dependencies..."
npm install
echo "✅ Dependencies installed"
echo ""

# Build the project
echo "🔨 Building the project..."
npm run build
echo "✅ Build complete"
echo ""

echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Start development server:"
echo "     npm run dev"
echo ""
echo "  2. Visit: http://localhost:4321"
echo ""
echo "  3. Create new posts in: src/content/blog/"
echo ""
echo "To create a new post, run:"
echo "  src/content/blog/your-post.md"
echo ""
echo "Happy blogging! ✨"
