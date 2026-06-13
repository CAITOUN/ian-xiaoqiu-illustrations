# Xiaoqiu Illustrations Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Convert the repository into a complete `Xiaoqiu Illustrations` Codex Skill using the approved orange Shiba Inu character sheet and `$xiaoqiu-illustrations` invocation name.

**Architecture:** Keep the existing declarative Codex Skill structure, but rename the installable directory and replace every runtime-facing Xiaohei rule with Xiaoqiu identity rules. Add one repository validation script that checks naming, required assets, stale references, and key configuration values.

**Tech Stack:** Markdown, YAML, PNG assets, PowerShell, Git

---

### Task 1: Add a failing repository validator

**Files:**
- Create: `scripts/validate-skill.ps1`

- [ ] **Step 1: Write the validator**

The script must check:

```powershell
$skill = Join-Path $PSScriptRoot '..\xiaoqiu-illustrations'
$required = @(
  "$skill\SKILL.md",
  "$skill\agents\openai.yaml",
  "$skill\references\xiaoqiu-ip.md",
  "$skill\references\style-dna.md",
  "$skill\references\composition-patterns.md",
  "$skill\references\prompt-template.md",
  "$skill\references\qa-checklist.md",
  "$skill\assets\character\xiaoqiu-character-sheet.png"
)

$errors = [System.Collections.Generic.List[string]]::new()
foreach ($path in $required) {
  if (-not (Test-Path -LiteralPath $path)) {
    $errors.Add("Missing: $path")
  }
}

$runtimeFiles = @(
  "$skill\SKILL.md",
  "$skill\agents\openai.yaml",
  "$skill\references\xiaoqiu-ip.md",
  "$skill\references\style-dna.md",
  "$skill\references\composition-patterns.md",
  "$skill\references\prompt-template.md",
  "$skill\references\qa-checklist.md",
  (Join-Path $PSScriptRoot '..\README.md'),
  (Join-Path $PSScriptRoot '..\examples\prompts.md')
)

foreach ($path in $runtimeFiles) {
  if (-not (Test-Path -LiteralPath $path)) { continue }
  $content = Get-Content -Raw -LiteralPath $path
  if ($content -match '小黑|ian-xiaohei-illustrations|\$ian-xiaohei-illustrations') {
    $errors.Add("Stale Xiaohei reference: $path")
  }
}

if (Test-Path -LiteralPath "$skill\SKILL.md") {
  $skillContent = Get-Content -Raw -LiteralPath "$skill\SKILL.md"
  if ($skillContent -notmatch '(?m)^name: xiaoqiu-illustrations$') {
    $errors.Add('SKILL.md name is not xiaoqiu-illustrations')
  }
}

if (Test-Path -LiteralPath "$skill\agents\openai.yaml") {
  $agentContent = Get-Content -Raw -LiteralPath "$skill\agents\openai.yaml"
  if ($agentContent -notmatch '\$xiaoqiu-illustrations') {
    $errors.Add('openai.yaml does not use $xiaoqiu-illustrations')
  }
}

if (Test-Path -LiteralPath (Join-Path $PSScriptRoot '..\examples\images')) {
  $errors.Add('Old root example images still exist')
}

if (Test-Path -LiteralPath "$skill\assets\examples") {
  $errors.Add('Old Skill example images still exist')
}

if ($errors.Count -gt 0) {
  $errors | ForEach-Object { Write-Error $_ }
  exit 1
}

Write-Output 'Xiaoqiu Skill validation passed.'
```

- [ ] **Step 2: Run the validator and confirm the expected failure**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-skill.ps1
```

Expected: exit code `1`, with missing `xiaoqiu-illustrations` paths and stale Xiaohei references.

- [ ] **Step 3: Commit the validator**

```powershell
git add scripts/validate-skill.ps1
git commit -m "test: add Xiaoqiu skill validator"
```

### Task 2: Rename the installable Skill and add the approved character sheet

**Files:**
- Rename: `ian-xiaohei-illustrations/` -> `xiaoqiu-illustrations/`
- Rename: `xiaoqiu-illustrations/references/xiaohei-ip.md` -> `xiaoqiu-illustrations/references/xiaoqiu-ip.md`
- Create: `xiaoqiu-illustrations/assets/character/xiaoqiu-character-sheet.png`
- Delete: `xiaoqiu-illustrations/assets/examples/`
- Delete: `examples/images/`

- [ ] **Step 1: Rename the directories and role definition**

Use native PowerShell `Move-Item` after resolving and verifying both source and destination are inside the repository root.

- [ ] **Step 2: Copy the approved character sheet**

Copy:

```text
C:\Users\pci\AppData\Local\Temp\codex-clipboard-fc280877-114d-4cb3-bae3-b73d62168f7e.png
```

to:

```text
xiaoqiu-illustrations/assets/character/xiaoqiu-character-sheet.png
```

Do not edit or recompress the approved image.

- [ ] **Step 3: Remove old Xiaohei visual examples**

Delete only:

```text
examples/images/
xiaoqiu-illustrations/assets/examples/
```

Verify resolved absolute paths remain inside the repository before recursive deletion.

- [ ] **Step 4: Run the validator**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-skill.ps1
```

Expected: still fails because runtime text files contain Xiaohei references.

- [ ] **Step 5: Commit the asset and directory changes**

```powershell
git add -A
git commit -m "refactor: rename Skill and add Xiaoqiu character"
```

### Task 3: Rewrite the installable Skill runtime

**Files:**
- Modify: `xiaoqiu-illustrations/SKILL.md`
- Rewrite: `xiaoqiu-illustrations/references/xiaoqiu-ip.md`
- Modify: `xiaoqiu-illustrations/references/style-dna.md`
- Modify: `xiaoqiu-illustrations/references/composition-patterns.md`
- Modify: `xiaoqiu-illustrations/references/prompt-template.md`
- Modify: `xiaoqiu-illustrations/references/qa-checklist.md`
- Modify: `xiaoqiu-illustrations/agents/openai.yaml`

- [ ] **Step 1: Rewrite the role definition**

Define the approved identity anchors exactly:

```text
橙色柴犬；高尖三角耳；深棕耳尖；奶白内耳、口鼻、脸颊、胸腹、手脚；
暖棕眼睛；白色眉斑；小黑鼻；深森林绿色叶片纹三角围巾；
卷曲尾巴和奶白尾尖。
```

Require a serious, reliable, friendly, slightly stubborn personality. Allow cuteness, but prohibit childish, chibi, plush-toy, anime-eye, costume-heavy, or decorative-only treatment.

- [ ] **Step 2: Update the overall Skill workflow**

Set frontmatter:

```yaml
name: xiaoqiu-illustrations
```

Require reading both:

```text
references/xiaoqiu-ip.md
assets/character/xiaoqiu-character-sheet.png
```

Keep the existing article analysis, shot list, single-image generation, QA, and output folder workflow.

- [ ] **Step 3: Update style, composition, prompt, and QA rules**

Preserve white background, hand-drawn lines, whitespace, sparse annotations, one concept per image, and fresh low-tech metaphors.

Add:

```text
Xiaoqiu is the only recurring full-color subject.
Use stable orange, cream, dark brown, and forest green flat colors.
Preserve ear shape, facial markings, bandana, body proportions, and curled tail.
```

The prompt template must explicitly identify the character sheet as the identity reference and prohibit identity drift.

- [ ] **Step 4: Update agent metadata**

Use:

```yaml
interface:
  display_name: "小秋正文配图"
  short_description: "为中文文章生成清爽怪诞、由小秋参与核心动作的正文配图"
  default_prompt: "Use $xiaoqiu-illustrations to 为这篇中文文章设计并生成几张小秋正文配图。"
policy:
  allow_implicit_invocation: true
```

- [ ] **Step 5: Run the validator**

Expected: runtime Skill files pass stale-reference and configuration checks; README and public examples may still fail.

- [ ] **Step 6: Commit runtime changes**

```powershell
git add xiaoqiu-illustrations
git commit -m "feat: define Xiaoqiu illustration Skill"
```

### Task 4: Rewrite public documentation and attribution

**Files:**
- Rewrite: `README.md`
- Rewrite: `examples/prompts.md`
- Modify: `NOTICE.md`
- Modify: `.gitignore`

- [ ] **Step 1: Rewrite README**

Document:

- `Xiaoqiu Illustrations`
- `$xiaoqiu-illustrations`
- PowerShell installation into `$HOME\.codex\skills\xiaoqiu-illustrations`
- planning, article generation, single-concept generation, and image-edit examples
- updated directory tree without old example images
- Xiaoqiu identity summary
- original Ian Skill attribution

- [ ] **Step 2: Rewrite prompt examples**

Use only Xiaoqiu naming and the new invocation name. Examples must retain the existing four use cases:

```text
只做配图规划
直接生成正文配图
单个观点生成
改图与增强角色参与
```

- [ ] **Step 3: Update NOTICE**

Preserve the original MIT attribution and state:

```text
Xiaoqiu Illustrations is derived from Ian Xiaohei Illustrations by Ian
(helloianneo). The Xiaoqiu character sheet was supplied by the user.
```

Historical names are allowed in `NOTICE.md` and the design/plan documents only.

- [ ] **Step 4: Ignore local brainstorming files**

Append:

```gitignore
.superpowers/
```

- [ ] **Step 5: Run the validator**

Expected: `Xiaoqiu Skill validation passed.`

- [ ] **Step 6: Commit documentation changes**

```powershell
git add README.md examples/prompts.md NOTICE.md .gitignore
git commit -m "docs: document Xiaoqiu illustration workflow"
```

### Task 5: Final repository verification

**Files:**
- Verify all changed files

- [ ] **Step 1: Run structural validation**

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\validate-skill.ps1
```

Expected:

```text
Xiaoqiu Skill validation passed.
```

- [ ] **Step 2: Check formatting**

```powershell
git diff --check HEAD~3
```

Expected: no output and exit code `0`.

- [ ] **Step 3: Check runtime stale references**

```powershell
rg -n "小黑|ian-xiaohei-illustrations|\$ian-xiaohei-illustrations" README.md examples xiaoqiu-illustrations
```

Expected: no matches.

- [ ] **Step 4: Verify required files and image dimensions**

```powershell
Add-Type -AssemblyName System.Drawing
$image = [System.Drawing.Image]::FromFile(
  (Resolve-Path '.\xiaoqiu-illustrations\assets\character\xiaoqiu-character-sheet.png')
)
"$($image.Width)x$($image.Height)"
$image.Dispose()
```

Expected:

```text
1456x1086
```

- [ ] **Step 5: Review repository state**

```powershell
git status --short --branch
git log --oneline -5
```

Expected: only intended committed changes, with `.superpowers/` ignored.
