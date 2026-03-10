#Example
#.\mkv-rename.ps1 -Path "\\IP\Media\My\Show" -ShowName "Show Name" -WhatIf
#May have to update regex depending on how the original backup of the show isS
#-WhatIf:$false to actually update the files


param(
    [string]$Path,
    [string]$ShowName,
    [switch]$WhatIf = $true
)

$escaped = $ShowName -replace ' ', '\.'
Write-Host "Regex pattern: $escaped\.(\d+)"

Get-ChildItem $Path -Filter "*.mkv" | ForEach-Object {
    Write-Host "Checking: $($_.Name)"
    if ($_.Name -match "$escaped\.(\d+)") {
        $ep = $matches[1]
        Rename-Item $_.FullName "$ShowName - E$ep.mkv" -WhatIf:$WhatIf
    } else {
        Write-Host "  NO MATCH"
    }
}