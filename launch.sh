#!/bin/bash
# TechVentures Blog Launcher

echo "🚀 Starting TechVentures Blog..."
echo ""
echo "Opening blog in your browser..."
echo ""

# Detect the OS and open accordingly
case "$OSTYPE" in
  linux-gnu*)
    xdg-open "file:///home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html" 2>/dev/null || \
    firefox "file:///home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html" 2>/dev/null || \
    google-chrome "file:///home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html" 2>/dev/null || \
    echo "Please open this URL in your browser:"
    echo "file:///home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html"
    ;;
  darwin*)
    open "/home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html"
    ;;
  msys*|cygwin*)
    start "/home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html"
    ;;
  *)
    echo "Please open this URL in your browser:"
    echo "file:///home/arizmuajianisan/.picoclaw/workspace/tech-blog/index.html"
    ;;
esac

echo ""
echo "📖 Blog documentation available in README.md"
echo "🔧 To start a local server, run: python3 server.py"
