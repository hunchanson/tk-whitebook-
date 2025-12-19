# 方案 A：在現有倉庫中添加白皮書

## 📍 最終網址
`https://hunchanson.github.io/whitebook/`

## 🚀 部署步驟

### 1. 克隆您的現有倉庫

```bash
cd /Users/hunsonchen/myenv_all
git clone https://github.com/hunchanson/hunchanson.github.io.git
cd hunchanson.github.io
```

### 2. 創建 whitebook 子目錄

```bash
mkdir whitebook
```

### 3. 複製所有白皮書文件到 whitebook 目錄

```bash
# 從 TK_WhiteBook 目錄複製所有必要文件
cp /Users/hunsonchen/myenv_all/TK_WhiteBook/index.html whitebook/
cp /Users/hunsonchen/myenv_all/TK_WhiteBook/_coverpage.md whitebook/
cp /Users/hunsonchen/myenv_all/TK_WhiteBook/_sidebar.md whitebook/
cp /Users/hunsonchen/myenv_all/TK_WhiteBook/README.md whitebook/
cp /Users/hunsonchen/myenv_all/TK_WhiteBook/.nojekyll whitebook/

# 複製所有章節目錄
cp -r /Users/hunsonchen/myenv_all/TK_WhiteBook/導讀 whitebook/
cp -r /Users/hunsonchen/myenv_all/TK_WhiteBook/產業趨勢洞察章節 whitebook/
cp -r /Users/hunsonchen/myenv_all/TK_WhiteBook/戰略參考指引章節 whitebook/
```

### 4. 提交並推送

```bash
git add whitebook/
git commit -m "Add: TK whitebook documentation"
git push origin master
```

### 5. 等待部署

- GitHub 會自動部署（約 1-3 分鐘）
- 訪問：`https://hunchanson.github.io/whitebook/`

## ✅ 優點

- 不影響現有網站
- 所有內容在同一個倉庫中，易於管理
- 可以在主頁添加連結到白皮書

## 📝 在主頁添加連結

您可以在 `index.md` 中添加白皮書連結：

```markdown
[查看 TK 白皮書](whitebook/)
```
