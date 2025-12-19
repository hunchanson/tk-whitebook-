#!/bin/bash

# TK 白皮書 - GitHub Pages 快速部署腳本

echo "🚀 開始部署 TK 白皮書到 GitHub Pages..."
echo ""

# 檢查是否已經設定遠端倉庫
if git remote | grep -q "origin"; then
    echo "✅ 遠端倉庫已設定"
else
    echo "⚠️  請先在 GitHub 創建倉庫 'tk-whitebook'"
    echo "   網址：https://github.com/new"
    echo ""
    read -p "倉庫創建完成後，按 Enter 繼續..."

    # 設定遠端倉庫
    git remote add origin https://github.com/hunchanson/tk-whitebook.git
    echo "✅ 遠端倉庫設定完成"
fi

# 添加所有文件
echo ""
echo "📦 添加文件..."
git add .

# 提交變更
echo "💾 提交變更..."
git commit -m "Deploy: TK whitebook $(date '+%Y-%m-%d %H:%M:%S')"

# 設定分支名稱為 master（與您的主倉庫一致）
git branch -M master

# 推送到 GitHub
echo "⬆️  推送到 GitHub..."
git push -u origin master

echo ""
echo "✅ 部署完成！"
echo ""
echo "🌐 您的網站將在 1-5 分鐘後可訪問："
echo "   https://hunchanson.github.io/tk-whitebook/"
echo ""
echo "📝 記得在 GitHub 倉庫設定中啟用 GitHub Pages："
echo "   Settings > Pages > Source: Deploy from branch (master)"
echo ""
