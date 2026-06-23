# 仓库合并指南

本文档描述如何使用 git subtree 将多个 Java 课程仓库合并到 `java-modern-dev-coursework`。

## 合并的源仓库

1. **modenDev** - 主要仓库，包含 ch1_1 ~ ch10_2 的完整内容
2. **6666** - 包含 ch7_1, ch7_2
3. **555** - 包含 ch6_1, ch6_4, ch6_5
4. **ch5_3** - Maven Spring Boot 项目
5. **ch4_1** - Maven Spring Boot 项目
6. **14** - Eclipse 项目

## 操作步骤

在本地克隆 `java-modern-dev-coursework` 后执行以下命令：

### 1. 添加所有源仓库作为远程分支

```bash
git remote add modenDev https://github.com/whitesweater/modenDev.git
git remote add repo6666 https://github.com/whitesweater/6666.git
git remote add repo555 https://github.com/whitesweater/555.git
git remote add ch5_3 https://github.com/whitesweater/ch5_3.git
git remote add ch4_1 https://github.com/whitesweater/ch4_1.git
git remote add repo14 https://github.com/whitesweater/14.git
```

### 2. 获取所有远程分支

```bash
git fetch --all
```

### 3. 使用 git subtree 添加各仓库内容

#### 步骤 3.1: 添加 modenDev（最大的仓库）
```bash
git subtree add --prefix=modenDev modenDev/master
```

#### 步骤 3.2: 添加其他仓库
```bash
# 添加 6666
git subtree add --prefix=6666 repo6666/master

# 添加 555
git subtree add --prefix=555 repo555/master

# 添加 ch5_3
git subtree add --prefix=ch5_3 ch5_3/master

# 添加 ch4_1
git subtree add --prefix=ch4_1 ch4_1/master

# 添加 14
git subtree add --prefix=repo14 repo14/master
```

### 4. 推送到远程

```bash
git push origin master
```

## 验证

完成后，你应该看到以下结构：

```
java-modern-dev-coursework/
├── modenDev/
│   ├── ch1_1/
│   ├── ch1_2/
│   ├── ...
│   └── ch10_2/
├── 6666/
│   ├── ch7_1/
│   └── ch7_2/
├── 555/
│   ├── ch6_1/
│   ├── ch6_4/
│   └── ch6_5/
├── ch5_3/
├── ch4_1/
└── repo14/
```

## 后续更新

如果源仓库有更新，使用以下命令更新子树：

```bash
git subtree pull --prefix=modenDev modenDev/master --squash
git subtree pull --prefix=6666 repo6666/master --squash
# ... 其他仓库
git push origin master
```

## 注意事项

- 第一次执行 `git subtree add` 可能需要一些时间
- 如果遇到冲突，使用 `git merge --abort` 并检查是否有重复内容
- 建议在本地完全测试后再推送到远程
