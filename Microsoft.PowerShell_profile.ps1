# zoxide
Invoke-Expression (& { (zoxide init powershell | Out-String) })

# Add path to environment variables
function Add-Path {
    [CmdletBinding()] 
    param(  
        [Parameter(Mandatory)]  
        [string] $Path,

        [Parameter()] 
        [ValidateSet('Machine','User')] 
        [string] $Env="Machine"
    )

    [Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", $Env) + $Path + ";", $Env)
    Write-Host "$Path adding to $Env succeed!"
}

# Get environment variables
function Get-Path {
    [CmdletBinding()] 
    param(  
        [Parameter()] 
        [ValidateSet('Machine','User')] 
        [string] $Env="Machine"
    )

    [Environment]::GetEnvironmentVariable("Path", $Env) | Write-Host
}
