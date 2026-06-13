$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$skill = Join-Path $repoRoot 'xiaoqiu-illustrations'
$required = @(
    (Join-Path $skill 'SKILL.md'),
    (Join-Path $skill 'agents\openai.yaml'),
    (Join-Path $skill 'references\xiaoqiu-ip.md'),
    (Join-Path $skill 'references\style-dna.md'),
    (Join-Path $skill 'references\composition-patterns.md'),
    (Join-Path $skill 'references\prompt-template.md'),
    (Join-Path $skill 'references\qa-checklist.md'),
    (Join-Path $skill 'assets\character\xiaoqiu-character-sheet.png')
)

$errors = [System.Collections.Generic.List[string]]::new()

foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath $path)) {
        $errors.Add("Missing: $path")
    }
}

$runtimeFiles = @(
    (Join-Path $skill 'SKILL.md'),
    (Join-Path $skill 'agents\openai.yaml'),
    (Join-Path $skill 'references\xiaoqiu-ip.md'),
    (Join-Path $skill 'references\style-dna.md'),
    (Join-Path $skill 'references\composition-patterns.md'),
    (Join-Path $skill 'references\prompt-template.md'),
    (Join-Path $skill 'references\qa-checklist.md')
)

foreach ($path in $runtimeFiles) {
    if (-not (Test-Path -LiteralPath $path)) {
        continue
    }

    $content = Get-Content -Raw -LiteralPath $path
    if ($content -match '小黑|ian-xiaohei-illustrations|\$ian-xiaohei-illustrations') {
        $errors.Add("Stale Xiaohei reference: $path")
    }
}

$publicFiles = @(
    (Join-Path $repoRoot 'README.md'),
    (Join-Path $repoRoot 'examples\prompts.md')
)

foreach ($path in $publicFiles) {
    if (-not (Test-Path -LiteralPath $path)) {
        continue
    }

    $content = Get-Content -Raw -LiteralPath $path
    if ($content -match '小黑|\$ian-xiaohei-illustrations') {
        $errors.Add("Stale public Xiaohei reference: $path")
    }
}

$skillFile = Join-Path $skill 'SKILL.md'
if (Test-Path -LiteralPath $skillFile) {
    $skillContent = Get-Content -Raw -LiteralPath $skillFile
    if ($skillContent -notmatch '(?m)^name: xiaoqiu-illustrations$') {
        $errors.Add('SKILL.md name is not xiaoqiu-illustrations')
    }
}

$agentFile = Join-Path $skill 'agents\openai.yaml'
if (Test-Path -LiteralPath $agentFile) {
    $agentContent = Get-Content -Raw -LiteralPath $agentFile
    if ($agentContent -notmatch '\$xiaoqiu-illustrations') {
        $errors.Add('openai.yaml does not use $xiaoqiu-illustrations')
    }
}

if (Test-Path -LiteralPath (Join-Path $repoRoot 'examples\images')) {
    $errors.Add('Old root example images still exist')
}

if (Test-Path -LiteralPath (Join-Path $skill 'assets\examples')) {
    $errors.Add('Old Skill example images still exist')
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Output 'Xiaoqiu Skill validation passed.'
