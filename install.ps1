# Links every skill in this repo into Claude Code and Gemini (Antigravity) as directory
# junctions, so edits here apply immediately. Safe to re-run.
# A real folder already in the way is moved to ~/.claude/skills-backup/ first.
# Links to skills that were deleted from this repo are removed.

$repoSkills = Join-Path $PSScriptRoot 'skills'
$stamp = Get-Date -Format 'yyyy-MM-dd-HHmmss'
$targets = [ordered]@{
    claude = Join-Path $HOME '.claude\skills'
    gemini = Join-Path $HOME '.gemini\config\skills'
}

foreach ($name in $targets.Keys) {
    $target = $targets[$name]
    if ($name -eq 'gemini' -and -not (Test-Path (Split-Path $target))) { continue }
    New-Item -ItemType Directory -Force $target | Out-Null
    $backup = Join-Path $HOME ".claude\skills-backup\install-$stamp-$name"

    foreach ($link in Get-ChildItem $target -Directory -Force | Where-Object LinkType -eq 'Junction') {
        $source = @($link.Target)[0]
        if ($source -like "$repoSkills\*" -and -not (Test-Path -LiteralPath $source)) {
            $link.Delete()
            Write-Host "$name  removed $($link.Name)"
        }
    }

    foreach ($skill in Get-ChildItem $repoSkills -Directory) {
        $link = Join-Path $target $skill.Name
        $existing = Get-Item $link -Force -ErrorAction SilentlyContinue

        if ($existing -and $existing.LinkType -eq 'Junction') {
            if ($existing.Target -contains $skill.FullName) { Write-Host "$name  ok      $($skill.Name)"; continue }
            $existing.Delete()
        } elseif ($existing) {
            New-Item -ItemType Directory -Force $backup | Out-Null
            Move-Item $link (Join-Path $backup $skill.Name)
            Write-Host "$name  backup  $($skill.Name) -> $backup"
        }

        New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
        Write-Host "$name  linked  $($skill.Name)"
    }
}
