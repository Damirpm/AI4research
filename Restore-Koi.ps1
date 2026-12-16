$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
if ((git branch --show-current) -ne 'main') {throw 'Expected main'}
$dir = Join-Path $HOME 'Documents\tree\AI4research'
$file = Join-Path $dir '.git'
$meta = (Resolve-Path '.git\worktrees\AI4research').Path.Replace('\','/')
if ((Get-Content "$meta/HEAD") -ne 'ref: refs/heads/koi-project' -or
    (Get-Content "$meta/gitdir" -Encoding UTF8) -ne $file.Replace('\','/')) {throw 'Unexpected worktree'}
$bytes = [Text.Encoding]::UTF8.GetBytes("gitdir: $meta`n")
$stream = [IO.File]::Open($file,[IO.FileMode]::CreateNew)
try { $stream.Write($bytes,0,$bytes.Length) } finally { $stream.Dispose() }
if ((git -C $dir branch --show-current) -ne 'koi-project') {throw 'Check worktree'}
git worktree list
git -C $dir --no-optional-locks status -sb
