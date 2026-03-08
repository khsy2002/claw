#!/bin/bash
# Git 快捷提交脚本

cd /root/.openclaw/workspace || exit 1

echo "=== Git Status ==="
git status --short

echo ""
echo "=== 添加所有改动并提交 ==="
git add .

# 获取提交信息
if [ -z "$1" ]; then
    echo "请输入提交信息："
    read msg
else
    msg="$1"
fi

git commit -m "$msg"

echo ""
echo "=== 提交完成 ==="
git log --oneline -3
