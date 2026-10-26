# Links every skill in this repo into ~/.claude/skills as a directory junction,
# so edits here apply to Claude Code immediately. Safe to re-run.
# A real folder already in the way is moved to ~/.claude/skills-backup/ first.

$repoSkills = Join-Path $PSScriptRoot 'skills'
$target = Join-Path $HOME '.claude\skills'
$backup = Join-Path $HOME ".claude\skills-backup\install-$(Get-Date -Format 'yyyy-MM-dd-HHmmss')"

New-Item -ItemType Directory -Force $target | Out-Null

foreach ($skill in Get-ChildItem $repoSkills -Directory) {
    $link = Join-Path $target $skill.Name
    $existing = Get-Item $link -Force -ErrorAction SilentlyContinue

    if ($existing -and $existing.LinkType -eq 'Junction') {
        if ($existing.Target -contains $skill.FullName) { Write-Host "ok      $($skill.Name)"; continue }
        $existing.Delete()
    } elseif ($existing) {
        New-Item -ItemType Directory -Force $backup | Out-Null
        Move-Item $link (Join-Path $backup $skill.Name)
        Write-Host "backup  $($skill.Name) -> $backup"
    }

    New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
    Write-Host "linked  $($skill.Name)"
}
