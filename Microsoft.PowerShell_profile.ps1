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
    Write-Output "$Path adding to $Env succeed!"
}

# Get environment variables
function Get-Path {
    [CmdletBinding()] 
    param(  
        [Parameter()] 
        [ValidateSet('Machine','User')] 
        [string] $Env="Machine"
    )

    [Environment]::GetEnvironmentVariable("Path", $Env) | Write-Output
}

# VirtualBox Ports Forwarding
function Add-VboxPort {

    [CmdletBinding()] 
    param(  
        [Parameter(Mandatory = $true)]
        [ValidatePattern('^\d+-\d+$')]
        [string]$VboxPorts,

        [Parameter(Mandatory)]  
        [string] $VboxName
    )

    if ($VboxPorts -match '^(\d+)-(\d+)$') {
        $start = [int]$Matches[1]
        $end   = [int]$Matches[2]
        if ($start -lt $end) {
            for($VboxPort = $start; $VboxPort -lt $end; $VboxPort++) {
                $LocalPort = 41000 + $VboxPort
                VBoxManage modifyvm $VBoxName --natpf1 "pf_$VboxPort,tcp,127.0.0.1,$LocalPort,,$VboxPort"
            }
        }
    }
}
