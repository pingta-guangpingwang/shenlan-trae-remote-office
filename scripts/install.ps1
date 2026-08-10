param([string]$ProjectRoot=(Get-Location).Path,[string]$RuntimeLabel="TRAE · $env:COMPUTERNAME",[string]$RuntimeExecutable='')
$ErrorActionPreference='Stop'
if([string]::IsNullOrWhiteSpace($env:SHENLAN_AGENT_INTERACTION_KEY)){throw '缺少当前进程的 SHENLAN_AGENT_INTERACTION_KEY。'}
if([int]((node --version).TrimStart('v').Split('.')[0])-lt 20){throw '需要 Node.js 20 或更高版本。'}
$project=[IO.Path]::GetFullPath($ProjectRoot);if([IO.Path]::GetPathRoot($project)-eq $project-or $project-eq [Environment]::GetFolderPath('UserProfile')){throw '拒绝授权磁盘根目录或整个用户主目录。'}
if([string]::IsNullOrWhiteSpace($RuntimeExecutable)){$RuntimeExecutable=Join-Path $env:LOCALAPPDATA 'Programs\Trae CN\bin\trae-cn.cmd'}
if(-not (Test-Path -LiteralPath $RuntimeExecutable)){throw '没有找到 TRAE CN 命令行入口。'};& $RuntimeExecutable --version|Out-Null
$source=Split-Path $PSScriptRoot -Parent;$target=Join-Path $env:USERPROFILE '.trae-cn\skills\shenlan-trae-remote-office'
if([IO.Path]::GetFullPath($source) -ne [IO.Path]::GetFullPath($target)){New-Item -ItemType Directory $target -Force|Out-Null;Copy-Item (Join-Path $source '*') $target -Recurse -Force}
$manifest=Invoke-RestMethod 'https://ailishishu.com/agents/downloads/release.json';$temp=Join-Path ([IO.Path]::GetTempPath()) ('shenlan-trae-'+[guid]::NewGuid().ToString('N'));New-Item -ItemType Directory $temp|Out-Null
try{$archive=Join-Path $temp $manifest.filename;Invoke-WebRequest ('https://ailishishu.com/agents/downloads/'+$manifest.filename) -OutFile $archive;if((Get-FileHash $archive -Algorithm SHA256).Hash.ToLowerInvariant()-ne [string]$manifest.sha256){throw '同步服务安装包校验失败。'};npm install -g $archive|Out-Null;& shenlan-agent setup --adapter trae --project-root $project --runtime-label $RuntimeLabel --runtime-executable $RuntimeExecutable;if($LASTEXITCODE-ne 0){throw 'TRAE MCP 或同步服务配置失败。'};& shenlan-agent status --adapter trae;if($LASTEXITCODE-ne 0){throw '同步服务没有保持运行。'}}finally{Remove-Item -LiteralPath $temp -Recurse -Force -ErrorAction SilentlyContinue}
