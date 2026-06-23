#!/bin/bash

# 仓库合并自动化脚本
# 用途: 将多个Java课程仓库合并到java-modern-dev-coursework

set -e  # 遇到错误立即退出

echo "=========================================="
echo "开始合并Java课程仓库"
echo "=========================================="

# 1. 添加所有源仓库作为远程分支
echo ""
echo "[步骤 1/4] 添加远程仓库..."

git remote add -f modenDev https://github.com/whitesweater/modenDev.git 2>/dev/null || true
git remote add -f repo6666 https://github.com/whitesweater/6666.git 2>/dev/null || true
git remote add -f repo555 https://github.com/whitesweater/555.git 2>/dev/null || true
git remote add -f ch5_3 https://github.com/whitesweater/ch5_3.git 2>/dev/null || true
git remote add -f ch4_1 https://github.com/whitesweater/ch4_1.git 2>/dev/null || true
git remote add -f repo14 https://github.com/whitesweater/14.git 2>/dev/null || true

echo "✓ 远程仓库已添加"

# 2. 获取所有分支
echo ""
echo "[步骤 2/4] 获取远程分支..."
git fetch --all
echo "✓ 远程分支已获取"

# 3. 使用 git subtree 添加各仓库
echo ""
echo "[步骤 3/4] 合并子仓库..."

echo "  添加 modenDev..."
git subtree add --prefix=modenDev modenDev/master --message="Merge modenDev as subtree" || echo "  (modenDev 可能已存在)"

echo "  添加 6666..."
git subtree add --prefix=6666 repo6666/master --message="Merge 6666 as subtree" || echo "  (6666 可能已存在)"

echo "  添加 555..."
git subtree add --prefix=555 repo555/master --message="Merge 555 as subtree" || echo "  (555 可能已存在)"

echo "  添加 ch5_3..."
git subtree add --prefix=ch5_3 ch5_3/master --message="Merge ch5_3 as subtree" || echo "  (ch5_3 可能已存在)"

echo "  添加 ch4_1..."
git subtree add --prefix=ch4_1 ch4_1/master --message="Merge ch4_1 as subtree" || echo "  (ch4_1 可能已存在)"

echo "  添加 14..."
git subtree add --prefix=repo14 repo14/master --message="Merge 14 as subtree" || echo "  (14 可能已存在)"

echo "✓ 所有子仓库已合并"

# 4. 显示最终结构
echo ""
echo "[步骤 4/4] 验证结构..."
echo ""
echo "目录结构:"
find . -maxdepth 2 -type d ! -path '*/\.*' | head -20
echo ""

# 5. 推送到远程
echo "=========================================="
echo "合并完成！"
echo "=========================================="
echo ""
echo "接下来，请执行:"
echo "  git push origin merge/consolidate-courses"
echo ""
echo "然后在GitHub上创建Pull Request合并到master分支"
echo ""
