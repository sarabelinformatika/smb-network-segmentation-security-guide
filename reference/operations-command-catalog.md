# Operations Command Catalogue

Commands are read-only unless explicitly marked otherwise. Confirm support on the target version.

## Windows SMB

```powershell
Get-SmbServerConfiguration
Get-SmbClientConfiguration
Get-SmbShare
Get-SmbShareAccess -Name <share>
Get-SmbSession
Get-SmbConnection
Get-SmbOpenFile
Get-WindowsOptionalFeature -Online -FeatureName SMB1Protocol
Get-NetTCPConnection -LocalPort 445
Get-NetFirewallRule -DisplayGroup 'File and Printer Sharing'
```

## Windows identity and name

```powershell
Resolve-DnsName <server-fqdn>
Test-NetConnection <server-fqdn> -Port 445
klist
setspn -Q cifs/<server-fqdn>
nltest /sc_verify:<domain>
w32tm /query /status
```

`setspn -Q` is a query. Other `setspn` modes can change directory state and require a change plan.

## Samba/Linux

```bash
smbd --version
testparm -s
smbstatus
ss -lntup
systemctl status smbd nmbd winbind --no-pager
nft list ruleset
smbclient -L //<server> --use-kerberos=required
```

Interactive SMB client commands can access data. Use a test identity and approved test share.

## Network

```bash
getent ahosts <server>
nc -z -w 3 <server> 445
ip route get <server-ip>
```

Connectivity success proves reachability only. It does not prove correct authentication, authorization, signing, encryption, or business approval.
