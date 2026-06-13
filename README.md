# Xiaoqiu Illustrations

> 把中文文章里的判断、流程、状态和隐喻，变成由橙色柴犬“小秋”参与核心动作的白底手绘正文配图。
>
> 16:9 横版 | 小秋 IP | 纯白手绘 | 怪诞隐喻 | 少量中文批注 | Codex Skill

## 这是什么

Xiaoqiu Illustrations 是一个 Codex Skill，用于为中文文章、帖子、博客、Notion 文档、工作流和方法论内容设计正文配图。

它不是独立生图程序，也没有 Python 或 JavaScript 生成脚本。Skill 通过 Markdown 和 YAML 告诉 Codex 如何：

1. 找到文章中的认知锚点。
2. 设计 shot list。
3. 发明一个低科技、怪诞但成立的物理隐喻。
4. 让小秋承担核心动作。
5. 调用内置 `image_gen` 单独生成每张图。
6. 检查角色一致性、白底、留白、文字和非 PPT 感。

## 小秋 IP

![小秋角色设定图](xiaoqiu-illustrations/assets/character/xiaoqiu-character-sheet.png)

小秋是一只直立拟人的橙色柴犬，固定识别特征包括：

- 高尖三角耳和深棕耳尖
- 奶白色口鼻、脸颊、胸腹、手脚和尾尖
- 暖棕色眼睛和白色眉斑
- 深森林绿色叶片纹三角围巾
- 卷曲柴犬尾巴

小秋认真、可靠、亲和，略带倔强和冷幽默。它可以可爱，但不能幼儿化、Q 版化或变成表情包。每张图里，小秋必须亲自搬、拉、推、接、修补或操作机器，不能只当装饰。

## 视觉风格

- 16:9 横版正文配图
- 纯白背景
- 黑色、轻微抖动的手绘线稿
- 大量留白，主体约占画面 40%-60%
- 小秋使用稳定的橙、奶白、深棕和森林绿色
- 少量红、橙、蓝中文手写批注
- 一张图只讲一个核心动作、结构、状态或隐喻
- 怪诞、清爽、有记忆点，但不是 PPT 或儿童插画

## 安装

进入仓库根目录后，在 PowerShell 中执行：

```powershell
$skills = Join-Path $HOME ".codex\skills"
New-Item -ItemType Directory -Force $skills | Out-Null

Copy-Item `
  ".\xiaoqiu-illustrations" `
  (Join-Path $skills "xiaoqiu-illustrations") `
  -Recurse -Force
```

如果目标目录已经存在，上述命令会更新同名文件。安装或更新后，新建一个 Codex 对话。

## 使用

### 只做配图规划

```text
Use $xiaoqiu-illustrations 先不要生图。
请分析下面这篇文章哪里值得配图，输出 5 张左右的 shot list。
每张图写清楚：放在哪段后、主题、核心意思、结构类型、小秋正在做什么、建议元素和中文标注词。

<粘贴文章>
```

### 直接生成正文配图

```text
Use $xiaoqiu-illustrations 把下面这篇文章生成 4 张小秋正文配图。
每张单独生成，16:9 横版、纯白背景、黑色手绘线稿、大量留白。
小秋必须承担核心动作，并严格保持角色设定图中的耳朵、脸部标记、绿色围巾和卷尾。

<粘贴文章>
```

### 为单个观点生成一张图

```text
Use $xiaoqiu-illustrations 为这个观点生成一张正文配图：

信任不是喊出来的，而是一块证据一块证据铺过去。

请重新发明一个低科技隐喻，让小秋亲自完成铺设或搭建动作。
```

### 编辑已有图片

```text
Use $xiaoqiu-illustrations 编辑这张图。
删除左上角的“流程图”标题，其他内容保持不变。
保持小秋的角色身份和画面构图不变，不要新增文字或物件。
```

更多可复制示例见 [examples/prompts.md](examples/prompts.md)。

## 工作流程

1. 读取正文、Markdown、Notion 页面、截图或主题。
2. 提炼核心观点、认知转折和适合视觉化的段落。
3. 输出 4-8 张 shot list，每张只选一个认知锚点。
4. 选择 Workflow、系统局部、前后对比、角色状态、概念隐喻、方法分层、地图路线或小漫画分镜。
5. 为当前文章重新发明物理隐喻。
6. 查看小秋角色设定图，让小秋承担核心动作。
7. 每张图单独调用图像模型。
8. 按 QA checklist 检查并迭代。
9. 保存 PNG 到 `assets/<article-slug>-illustrations/`。

## 目录结构

```text
.
├── README.md
├── LICENSE
├── NOTICE.md
├── examples/
│   └── prompts.md
├── scripts/
│   └── validate-skill.ps1
└── xiaoqiu-illustrations/
    ├── SKILL.md
    ├── agents/
    │   └── openai.yaml
    ├── assets/
    │   └── character/
    │       └── xiaoqiu-character-sheet.png
    └── references/
        ├── xiaoqiu-ip.md
        ├── style-dna.md
        ├── composition-patterns.md
        ├── prompt-template.md
        └── qa-checklist.md
```

真正安装到 Codex 的是 `xiaoqiu-illustrations/` 子目录。

## 修改指南

- 改角色：`xiaoqiu-illustrations/references/xiaoqiu-ip.md`
- 换角色设定图：`xiaoqiu-illustrations/assets/character/xiaoqiu-character-sheet.png`
- 改画风：`xiaoqiu-illustrations/references/style-dna.md`
- 改构图逻辑：`xiaoqiu-illustrations/references/composition-patterns.md`
- 改实际生图模板：`xiaoqiu-illustrations/references/prompt-template.md`
- 改质量标准：`xiaoqiu-illustrations/references/qa-checklist.md`
- 改默认调用：`xiaoqiu-illustrations/agents/openai.yaml`

## 验证

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-skill.ps1
```

成功时输出：

```text
Xiaoqiu Skill validation passed.
```

## 来源与许可

本项目派生自 Ian 创建的 [Ian Xiaohei Illustrations](https://github.com/helloianneo/ian-xiaohei-illustrations)。

原始 Skill 工作流和文档结构版权归 Ian 所有；小秋角色设定图由本派生版本的用户提供。详细署名见 [NOTICE.md](NOTICE.md)。

MIT License，见 [LICENSE](LICENSE)。
