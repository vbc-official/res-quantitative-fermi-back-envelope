<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-quantitative-fermi-back-envelope.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-quantitative-fermi-back-envelope'
)

$ErrorActionPreference = 'Stop'
$SkillId = '474'
$SkillSlug = 'res-quantitative-fermi-back-envelope'
$RepoUrl = 'https://github.com/vbc-official/res-quantitative-fermi-back-envelope.git'

$RequiredInputs = @(
    @{ Field = 'Target Quantity'; Detail = 'Exact metric to estimate (with units, geography, and time period, e.g., annual server cost, daily rides).' },
    @{ Field = 'Known Anchor Facts'; Detail = 'Any verified numbers already known (population, price, latency, conversion rate).' },
    @{ Field = 'Required Confidence'; Detail = 'Order-of-magnitude sanity check vs. tighter range for budget scoping.' },
    @{ Field = 'Claim to Audit (Optional)'; Detail = 'An external number or proposal being sanity-checked.' }
)
$Checklist = @(
    'Explicit target definition and unit-verified decomposition formula.',
    'Factor table with Low, High, and Geometric-Mean Base values.',
    'Central estimate with plausible order-of-magnitude range.',
    'Independent cross-check calculation and sanity-check verdict.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Rapid Back-of-the-Envelope Fermi Estimation for Sanity Checking'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
