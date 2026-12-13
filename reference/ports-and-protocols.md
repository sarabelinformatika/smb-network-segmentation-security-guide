# Ports and Protocols

This table is an investigation aid, not a rule set.

| Transport/port | Typical purpose | Security guidance |
|---|---|---|
| TCP 445 | Direct-hosted SMB | Allow only between approved sources and file services |
| TCP 139 | NetBIOS session service | Legacy; remove or isolate when possible |
| UDP 137 | NetBIOS name service | Legacy; prefer managed DNS |
| UDP 138 | NetBIOS datagram service | Legacy; remove or isolate when possible |
| UDP 443 | SMB over QUIC | Permit only to approved QUIC service; control clients/certificates |
| TCP 443 | KDC proxy/management depending on design | Separate service purpose and destination |
| TCP/UDP 53 | DNS | Permit to managed resolvers, not arbitrary peers |
| TCP/UDP 88 | Kerberos | Scope to approved domain services |
| TCP/UDP 389 | LDAP | Scope and protect according to domain design |
| TCP 636 | LDAPS | Validate certificates and actual dependency |
| TCP 3268/3269 | Global Catalog | Scope to domain requirements |
| UDP 123 | Time | Use managed time hierarchy |
| TCP 135 and dynamic RPC | Windows management/domain dependencies | Document exact role; never permit broadly by habit |

SMB clustering, RDMA, multichannel, backup, replication, and vendor appliances can require additional traffic. Use product-specific primary documentation and a flow capture before enforcement.

At the Internet edge, raw TCP 445 should be blocked inbound and outbound unless an explicitly approved provider dependency exists.
