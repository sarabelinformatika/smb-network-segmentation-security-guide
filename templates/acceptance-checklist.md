# Acceptance Checklist

## Architecture and network

- [ ] Zone diagram and flow matrix approved
- [ ] Internet TCP 445 blocked inbound and outbound
- [ ] Client-to-client SMB blocked
- [ ] Only approved clients/applications reach named file services
- [ ] Management and backup planes separated
- [ ] Host firewall policy aligned

## Protocol and identity

- [ ] SMB1 removed or excepted
- [ ] Signing policy verified
- [ ] Encryption policy verified
- [ ] Guest and anonymous access denied
- [ ] Kerberos/SPN/DNS/time validated
- [ ] NTLM exceptions documented

## Authorization and operations

- [ ] Share owners and access groups reviewed
- [ ] Sensitive audit events collected
- [ ] Monitoring and response tested
- [ ] Configuration backup completed
- [ ] Failover and recovery tested
- [ ] Exceptions approved with expiry

## Sign-off

| Role | Name | Decision | Date |
|---|---|---|---|
| Business owner | | | |
| Network owner | | | |
| Platform owner | | | |
| Security owner | | | |
| Recovery owner | | | |
