#Example
#.\mkv-folder.ps1 -Path "\\IP\Media\Path\Folder" -DestinationPath "\\IP\Media\Path\New" -WhatIf
#-WhatIf:$false to actually move the files

param(
    [string]$Path,
    [string]$TargetPath = $Path,
    [switch]$WhatIf = $true
)

Get-ChildItem $Path -Filter "*.mkv" | ForEach-Object {
    $folderName = [System.IO.Path]::GetFileNameWithoutExtension($_.Name)
    $destination = Join-Path $TargetPath $folderName
    New-Item -ItemType Directory -Path $destination -WhatIf:$WhatIf
    Move-Item $_.FullName -Destination $destination -WhatIf:$WhatIf
}