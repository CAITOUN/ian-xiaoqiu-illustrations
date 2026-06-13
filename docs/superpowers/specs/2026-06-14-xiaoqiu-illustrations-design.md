# Xiaoqiu Illustrations 派生改造设计

## 目标

将 `Ian Xiaohei Illustrations` 完整改造成用户自有的“小秋”正文配图 Skill：

- 角色由黑色小怪物“小黑”替换为橙色柴犬“小秋”。
- Skill 调用名由 `$ian-xiaohei-illustrations` 改为 `$xiaoqiu-illustrations`。
- 项目名称改为 `Xiaoqiu Illustrations`。
- 保留原仓库有效的白底、手绘、留白、怪诞隐喻和正文配图工作流。
- 清除会让图像模型继续生成“小黑”的文字和视觉参考。

## 角色基准

角色定稿图由用户提供，实施时保存为：

```text
xiaoqiu-illustrations/assets/character/xiaoqiu-character-sheet.png
```

小秋的固定识别特征：

- 橙色柴犬，直立拟人比例。
- 高而尖的三角耳，耳尖为深棕色，内耳为奶白色。
- 奶白色口鼻、脸颊、胸腹、手掌和脚掌。
- 暖棕色眼睛，白色眉斑，小黑鼻，简洁嘴线。
- 深森林绿色三角围巾，带克制的浅绿色叶片纹样。
- 卷曲柴犬尾巴，尾尖为奶白色。
- 轮廓清楚，四肢适合搬、拉、推、接、拆和操作机器。

角色气质：

- 认真、可靠、沉着、亲和。
- 略带倔强和冷幽默。
- 可以可爱，但不能幼儿化、Q 版化或表情包化。
- 必须承担画面核心动作，不能只站在角落当吉祥物。

## 画风边界

继续保留：

- 16:9 横版中文正文配图。
- 纯白背景。
- 黑色、轻微抖动的手绘线稿。
- 大量留白，主体约占画面 40%-60%。
- 少量红、橙、蓝中文手写批注。
- 每张图只表达一个动作、结构、状态或隐喻。
- 低科技、怪诞但成立的物理隐喻。

为适配小秋而调整：

- 小秋允许使用稳定的橙色、奶白色、深棕色和森林绿色平涂。
- 小秋是画面中唯一允许持续使用较完整固有色的主体。
- 取消原规则中的“黑色实心、白点眼、空表情、不可爱”。
- 新规则改为“亲和但克制、可爱但不幼儿化、认真参与工作”。
- 小秋的围巾和脸部标记必须保持一致，不能每张图随机变化。

## 文件与目录改造

仓库根目录保持为 Git 仓库，安装用子目录重命名：

```text
ian-xiaohei-illustrations/  ->  xiaoqiu-illustrations/
```

核心文件职责：

- `xiaoqiu-illustrations/SKILL.md`
  - Skill 名称改为 `xiaoqiu-illustrations`。
  - 总流程改用“小秋”术语。
  - 明确读取角色参考图和角色定义。
- `xiaoqiu-illustrations/references/xiaoqiu-ip.md`
  - 由 `xiaohei-ip.md` 重命名。
  - 完整重写外形、性格、动作、禁忌和一致性标准。
- `xiaoqiu-illustrations/references/style-dna.md`
  - 保留整体正文配图画风。
  - 增加小秋固有色和角色一致性规则。
- `xiaoqiu-illustrations/references/composition-patterns.md`
  - 将所有“小黑动作”替换为“小秋动作”。
  - 保留原创隐喻和反复刻原则。
- `xiaoqiu-illustrations/references/prompt-template.md`
  - 重写英文角色描述。
  - 要求模型将角色设定图作为身份参考。
  - 增加围巾、脸部标记、耳朵、尾巴一致性约束。
- `xiaoqiu-illustrations/references/qa-checklist.md`
  - 增加角色身份一致性检查。
  - 删除与黑色怪物相关的检查项。
- `xiaoqiu-illustrations/agents/openai.yaml`
  - 显示名改为“小秋正文配图”。
  - 默认调用改为 `$xiaoqiu-illustrations`。
- `examples/prompts.md`
  - 所有用户示例切换为新 Skill 名和“小秋”。
- `README.md`
  - 项目名称、安装目录、使用示例、目录树全部同步。
- `NOTICE.md`
  - 保留 Ian 和原仓库来源说明。
  - 标明本仓库为派生版本，小秋角色资产由用户提供。

## 示例资产策略

原 `assets/examples/` 中的图片包含“小黑”，继续让 Agent 查看会导致角色污染。

实施方案：

- 从安装用 Skill 中移除旧小黑示例图。
- 根目录展示用旧示例图也移除，避免 README 与新角色冲突。
- 只保留新角色设定图作为强制身份参考。
- 暂不生成新的正文配图示例，避免把未经用户验收的图片作为风格基准。
- 后续用户确认一批小秋正文配图后，再建立新的 `assets/examples/` 校准集。

## 生成流程

1. 读取文章，提炼认知锚点。
2. 输出 shot list，明确每张图的核心意思和小秋动作。
3. 选择一种构图结构。
4. 为当前文章重新发明低科技隐喻。
5. 读取小秋角色设定图和 `xiaoqiu-ip.md`。
6. 将角色、画风、构图和短标注组装为单图 Prompt。
7. 每张图单独调用 `image_gen`。
8. 按 QA 检查角色身份、白底、留白、文字和非 PPT 感。
9. 保存到 `assets/<article-slug>-illustrations/`。

## 验收标准

- `rg` 搜索核心 Skill 和文档时，不再出现“小黑”、`xiaohei` 或旧调用名。
- 安装目录名为 `xiaoqiu-illustrations`。
- `SKILL.md` 的 frontmatter 名称为 `xiaoqiu-illustrations`。
- 默认调用文本使用 `$xiaoqiu-illustrations`。
- 角色设定图存在于 Skill 内，且 Prompt 明确要求参考该图。
- 旧小黑示例图不再位于默认或低频生成路径。
- README 中的 PowerShell 安装示例可直接执行。
- YAML 可解析，Markdown 内部路径全部存在。
- Git diff 只包含本次角色替换、完整重命名和必要的署名调整。

## 不在本次范围

- 不生成新的正文配图示例集。
- 不改造图像模型或增加外部 API。
- 不增加角色配置系统或多角色切换能力。
- 不修改原 MIT License 文本。
- 不提交本地 `.superpowers/` 视觉讨论临时文件。

## 许可与署名

本派生版本保留原 `LICENSE`，并在 `NOTICE.md` 与 README 中说明：

- 原始 Skill：`Ian Xiaohei Illustrations`
- 原作者：Ian / `helloianneo`
- 派生改造：`Xiaoqiu Illustrations`
- 小秋角色设定图：用户提供

这满足原仓库 NOTICE 的署名要求，并保留 MIT License 要求的版权和许可文本。
