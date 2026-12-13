#Requires -Version 5.1
<#
.SYNOPSIS
Collects a read-only SMB security snapshot from a Windows host.
.DESCRIPTION
The script queries SMB client/server configuration, optional SMB1 state, shares,
sessions, and connections. It makes no configuration changes.
#>

[CmdletBinding()]
param()

$ErrorActionPreference = 'Continue'

function Write-Section {
    param([Parameter(Mandatory)][string]$Title)
    Write-Host ''
    Write-Host "===== $Title =====" -ForegroundColor Cyan
}

Write-Section 'System'
Get-ComputerInfo | Select-Object CsName, WindowsProductName, WindowsVersion, OsBuildNumber

Write-Section 'SMB server configuration'
Get-SmbServerConfiguration | Select-Object EnableSMB1Protocol, EnableSMB2Protocol,
    RequireSecuritySignature, EnableSecuritySignature, EncryptData,
    RejectUnencryptedAccess, EnableMultiChannel, AuditSmb1Access

Write-Section 'SMB client configuration'
Get-SmbClientConfiguration | Select-Object EnableSecuritySignature,
    RequireSecuritySignature, EnableInsecureGuestLogons, EnableMultiChannel

Write-Section 'SMB1 optional feature'
Get-WindowsOptionalFeature -Online -FeatureName SMB1Protocol -ErrorAction SilentlyContinue |
    Select-Object FeatureName, State

Write-Section 'Shares'
Get-SmbShare | Select-Object Name, Path, Description, EncryptData,
    FolderEnumerationMode, ConcurrentUserLimit | Sort-Object Name | Format-Table -AutoSize

Write-Section 'Inbound SMB sessions'
Get-SmbSession -ErrorAction SilentlyContinue |
    Select-Object ClientComputerName, ClientUserName, Dialect, Signed, Encrypted,
        NumOpens, SecondsIdle | Sort-Object ClientComputerName | Format-Table -AutoSize

Write-Section 'Outbound SMB connections'
Get-SmbConnection -ErrorAction SilentlyContinue |
    Select-Object ServerName, ShareName, UserName, Dialect, Signed, Encrypted |
    Sort-Object ServerName, ShareName | Format-Table -AutoSize

Write-Section 'Relevant SMB audit logs'
Get-WinEvent -ListLog 'Microsoft-Windows-SMBClient/Audit',
    'Microsoft-Windows-SMBServer/Audit' -ErrorAction SilentlyContinue |
    Select-Object LogName, IsEnabled, RecordCount, LogMode, MaximumSizeInBytes

Write-Host ''
Write-Host 'Read-only assessment complete.' -ForegroundColor Green
