#!/bin/bash
# ============================================
# RX MusicAI Pro - Termux GitHub Push Script
# R4XGAMEZ
# ============================================

echo "🎵 RX MusicAI Pro — GitHub Push Setup"
echo "======================================"

# Check git
if ! command -v git &>/dev/null; then
  echo "📦 Installing git..."
  pkg install git -y
fi

# Config (change these)
read -p "GitHub Username: " GH_USER
read -p "Repo name (e.g. RX-MusicAI-Pro): " REPO_NAME
read -p "GitHub Token (from Settings > Developer): " GH_TOKEN

# Init repo
git init
git config user.email "${GH_USER}@users.noreply.github.com"
git config user.name "${GH_USER}"

# Create .gitignore
cat > .gitignore << 'EOF'
*.iml
.gradle/
local.properties
.idea/
.DS_Store
build/
captures/
.externalNativeBuild/
.cxx/
EOF

# Add all files
git add .
git commit -m "🎵 Initial: RX MusicAI Pro APK"

# Create GitHub repo via API
echo ""
echo "📡 Creating GitHub repo..."
curl -s -X POST \
  -H "Authorization: token ${GH_TOKEN}" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"${REPO_NAME}\",\"description\":\"RX MusicAI Pro — AI Music Generator App\",\"private\":false}" \
  | python3 -c "import sys,json; d=json.load(sys.stdin); print('✅ Repo:', d.get('html_url','Check GitHub'))"

# Push
git remote add origin "https://${GH_USER}:${GH_TOKEN}@github.com/${GH_USER}/${REPO_NAME}.git"
git branch -M main
git push -u origin main

echo ""
echo "✅ DONE! GitHub Actions building APK now..."
echo "🔗 Go to: https://github.com/${GH_USER}/${REPO_NAME}/actions"
echo "📥 APK will be in: Actions > Latest run > Artifacts"
echo "🚀 Also auto-released in: Releases tab"
