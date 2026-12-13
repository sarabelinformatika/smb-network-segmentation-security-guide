# 05 — Windows SMB Protocol and Server Hardening

## Establish the current state

Inventory configuration and active sessions before changing policy:

```powershell
Get-SmbServerConfiguration
Get-SmbClientConfiguration
Get-SmbShare | Select-Object Name, Path, EncryptData, FolderEnumerationMode
Get-SmbSession | Select-Object ClientComputerName, ClientUserName, Dialect, Signed, Encrypted
Get-SmbConnection | Select-Object ServerName, ShareName, Dialect, Signed, Encrypted
Get-WindowsOptionalFeature -Online -FeatureName SMB1Protocol
```

Use the included [Windows SMB security audit](../scripts/windows-smb-security-audit.ps1) for a formatted read-only snapshot.

## Remove SMB1

SMB1 lacks modern security properties and should not be installed unless a documented, isolated legacy dependency remains. Removing SMB1 can affect old NAS systems, printers, scanners, industrial devices, and unsupported software. Discover, isolate, replace, and validate these dependencies; do not re-enable SMB1 globally to solve one device problem.

Also inspect server and client roles separately. A device may not need to serve SMB even when it needs to consume shares.

## Require signing deliberately

SMB signing protects message integrity and helps resist tampering and relay attacks. Newer Windows releases can require signing by default, but mixed environments must be measured before enforcement.

Recommended process:

1. Enable signing and encryption compatibility auditing where supported.
2. Identify third-party clients or servers that cannot comply.
3. Upgrade, replace, or isolate noncompliant systems.
4. Require signing on managed clients and servers through centrally managed policy.
5. Verify active sessions show the intended state.

Do not treat signing as encryption. Signed traffic can still expose data content to an observer.

## Use SMB encryption based on risk

SMB 3 encryption protects data in transit without requiring IPsec. Require it for sensitive shares, traffic crossing lower-trust networks, administrative workflows, and other paths identified by the risk assessment. Consider performance, appliance support, clustering, backup software, and WAN acceleration compatibility.

On Windows, encryption can be enabled per share. Client-side mandates and server rejection behavior vary by release and policy. Pilot with representative clients rather than assuming a setting applies uniformly across all supported systems.

## Disable insecure guest behavior

Guest access does not provide attributable identity and is incompatible with a defensible enterprise authorization model. Disable guest and anonymous access. Replace shared local credentials with domain or managed identities. If an appliance only supports guest access, place it in a legacy zone and use a controlled intermediary until replacement.

## Reduce NTLM dependencies

Kerberos is preferred in an Active Directory environment because it supports mutual authentication and avoids several NTLM relay and credential-handling risks. NTLM blocking for SMB should follow discovery and auditing:

- connect by correct FQDN/SPN, not arbitrary IP address;
- maintain DNS and time health;
- configure cluster, DFS, alias, and service SPNs correctly;
- investigate applications that force IP-based or local-account access;
- define narrow, reviewed exceptions only when necessary.

Blocking NTLM without correcting naming and SPN problems can cause outages or drive administrators toward unsafe workarounds.

## Dialect management and secure defaults

Supported Windows releases negotiate modern SMB automatically. Where Windows Server 2025 and Windows 11 24H2 capabilities are used, dialect controls, NTLM blocking, authentication rate limiting, signing requirements, and security auditing can strengthen the baseline. Do not copy release-specific policy onto older systems without verifying support.

## Minimize server role and administrative exposure

- Disable the SMB server service on systems that do not share files or provide SMB-dependent roles.
- Remove unused shares, including abandoned migration and temporary shares.
- Restrict administrative shares through network and privileged-access controls; do not depend on obscurity.
- Scope Windows Defender Firewall rules to approved source networks and profiles.
- Keep management protocols and privileged administration in the management zone.
- Patch the OS and file-service components within an owned lifecycle.

## Auditing

Collect the SMBClient and SMBServer operational/audit logs appropriate to the release. Monitor signing/encryption compatibility events, authentication failures, new client sources, session dialects, share changes, and sensitive object access. Object-access auditing must be scoped carefully to avoid unusable event volume.

## Validation

For each representative path, record:

- source and destination zone;
- user/service identity and authentication package;
- DNS name and SPN behavior;
- negotiated dialect;
- signing and encryption state;
- expected share access;
- blocked unauthorized access; and
- performance and failover behavior.

The [Windows baseline example](../examples/windows-smb-baseline.example.yaml) is a policy model, not an execution script. Cross-platform servers are covered in [Samba and NAS hardening](06-samba-and-nas-security-hardening.md).
