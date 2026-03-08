---
name: git-workflow
description: Git version control workflows and best practices. Use for git operations, commits, branching, remote setup, and troubleshooting.
---

# Git Workflow

常用 Git 操作和最佳实践。

## 基础配置

```bash
# 设置身份
git config user.name "用户名"
git config user.email "邮箱"

# 查看配置
git config --list
```

## 日常 workflow

```bash
# 检查状态
git status

# 添加文件
git add 文件名      # 单个文件
git add .          # 所有改动

# 提交
git commit -m "提交信息"

# 查看日志
git log --oneline -10
```

## 远程仓库

```bash
# 添加远程仓库
git remote add origin https://github.com/用户名/仓库名.git

# 查看远程
git remote -v

# 推送（首次）
git push -u origin master

# 推送（后续）
git push
```

## 常用场景

### 修改最后一次提交
```bash
git commit --amend
```

### 查看某文件修改历史
```bash
git log -p 文件名
```

### 撤销未暂存的修改
```bash
git checkout -- 文件名
```

### 创建分支
```bash
git branch 分支名
git checkout 分支名
# 或
git checkout -b 分支名
```

## 本项目约定

- **Commit 信息**：英文简洁描述，如 "Add VNC troubleshooting notes"
- **身份配置**：name=`khsy2002`, email=`xujiang@outlook.com`
- **远程推送**：涉及登录验证时，先询问用户
