#Requires -Version 5.1
<#
.SYNOPSIS
Reports SMB listeners, firewall rules, local shares, and network profiles.
.DESCRIPTION
This is a read-only assessment. No firewall or service state is changed.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = 'Continue'

function Write-Section {
    param([Parameter(Mandatory)][string]$Title)
    Write-Host ''
    Write-Host "===== $Title =====" -ForegroundColor Cyan
}

Write-Section 'Network profiles and addresses'
Get-NetConnectionProfile | Select-Object InterfaceAlias, NetworkCategory, IPv4Connectivity, IPv6Connectivity
Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
    Where-Object AddressState -eq 'Preferred' |
    Select-Object InterfaceAlias, IPAddress, PrefixLength

Write-Section 'TCP 445 listeners'
Get-NetTCPConnection -State Listen -LocalPort 445 -ErrorAction SilentlyContinue |
    Select-Object LocalAddress, LocalPort, OwningProcess

Write-Section 'Server service'
Get-Service -Name LanmanServer -ErrorAction SilentlyContinue |
    Select-Object Name, Status, StartType

Write-Section 'Enabled inbound SMB-related firewall rules'
Get-NetFirewallRule -Direction Inbound -Enabled True -ErrorAction SilentlyContinue |
    Where-Object DisplayGroup -Match 'File and Printer Sharing' |
    ForEach-Object {
        $rule = $_
        $ports = $rule | Get-NetFirewallPortFilter
        $addresses = $rule | Get-NetFirewallAddressFilter
        [pscustomobject]@{
            Rule = $rule.DisplayName
            Profile = $rule.Profile
            Action = $rule.Action
            Protocol = $ports.Protocol
            LocalPort = $ports.LocalPort
            RemoteAddress = $addresses.RemoteAddress -join ','
        }
    } | Format-Table -AutoSize -Wrap

Write-Section 'Outbound Internet SMB policy candidates'
Get-NetFirewallRule -Direction Outbound -Enabled True -ErrorAction SilentlyContinue |
    ForEach-Object {
        $rule = $_
        $ports = $rule | Get-NetFirewallPortFilter
        if ($ports.RemotePort -contains '445' -or $ports.RemotePort -eq '445') {
            [pscustomobject]@{
                Rule = $rule.DisplayName
                Action = $rule.Action
                Profile = $rule.Profile
                RemotePort = $ports.RemotePort -join ','
            }
        }
    } | Format-Table -AutoSize

Write-Section 'Non-special shares'
Get-SmbShare -Special $false -ErrorAction SilentlyContinue |
    Select-Object Name, Path, EncryptData, FolderEnumerationMode |
    Sort-Object Name | Format-Table -AutoSize

Write-Host ''
Write-Host 'Read-only exposure assessment complete.' -ForegroundColor Green
