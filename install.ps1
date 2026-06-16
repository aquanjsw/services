function Check-Administrator
{
  if (-not ($env:USERNAME -eq "Administrator"))
  {
    Write-Host "non-Administrator user is not supported yet."
    exit
  }
}
function Check-Scoop
{
  if (-not (Get-Command scoop -ErrorAction SilentlyContinue))
  {
    Invoke-Expression "& {$(Invoke-RestMethod get.scoop.sh)} -RunAsAdmin"
  }
  scoop install git
  scoop bucket add versions
  scoop install -g versions/winsw-pre
}

$scriptPath = $MyInvocation.MyCommand.Path
$cmdArgs = $args
function Check-Args
{
  if ($cmdArgs.Count -eq 0)
  {
    Write-Host "Usage: ${scriptPath} service-name"
    exit
  }
  return $cmdArgs[0]
}

function Install-Service
{
  param (
    [string]$serviceName
  )
  $curDir = $scriptPath | Split-Path -Parent
  $serviceXml = "${curDir}\${serviceName}.xml"
  if (-not (Test-Path $serviceXml))
  {
    Write-Host "No service definition found for ${serviceName}.xml"
    exit
  }
  scoop install -g $serviceName
  if (Get-Service $serviceName -ErrorAction SilentlyContinue)
  {
    Write-Host "Service ${serviceName} is already installed."
    exit
  }
  winsw install $serviceXml
  Get-Service $serviceName
}

# main
Check-Administrator
Check-Scoop
$serviceName = Check-Args
Install-Service $serviceName
