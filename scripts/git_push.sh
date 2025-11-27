#!/bin/bash

# ------------------------
# Safe Git Push Script
# ------------------------

REPO_URL="https://github.com/Naser507/audio-transformer-suite-3.1-Naser507.git"

echo "📌 Adding all files..."
git add -A

echo "✏️ Enter commit message:"
read commit_message

echo "📌 Committing..."
git commit -m "$commit_message"

echo "🔗 Setting upstream to the correct repo..."
git remote set-url origin "$REPO_URL"

echo "⬆️ Pushing to GitHub..."
git push -u origin main

echo "✅ Push complete!"

