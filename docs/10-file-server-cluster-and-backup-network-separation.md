# 10 — File-Server, Cluster, and Backup Network Separation

## Separate service planes

A file server may participate in several networks with different security and performance requirements:

- client SMB access;
- management;
- cluster heartbeat and witness;
- storage and replication;
- backup and recovery;
- monitoring and logging; and
- out-of-band hardware management.

Do not treat every interface as an alternate route to the same trust zone. Define allowed services, routing, DNS registration, metrics, and firewall behavior per interface.

## Client access plane

Expose only the service name, VIP, or node addresses required for supported access. Client zones should not reach cluster management, storage replication, backup repositories, hypervisor management, or out-of-band interfaces.

Validate behavior during node failover. A firewall rule that permits only the active node at design time may fail when ownership moves.

## Cluster and storage traffic

SMB Direct, multichannel, Storage Spaces Direct, CSV, Hyper-V live migration, and vendor clustering can use SMB in ways that differ from ordinary file sharing. Apply product-specific design and do not block these flows based on a generic TCP 445 policy without understanding interface roles.

Conversely, do not allow user endpoints onto storage or cluster networks because those networks use SMB.

## Backup plane

Backup systems are high-value targets. Design the backup plane so that:

- only named backup components communicate;
- service identities are separate from normal administration;
- repositories do not accept user SMB access;
- production credentials cannot delete protected recovery copies;
- immutable or offline copies exist according to risk;
- management is restricted to privileged paths;
- backup traffic is encrypted where the transport or network warrants it; and
- restore operations work during identity or production-network failure.

Avoid mounting backup repositories permanently on user-facing file servers with reusable high-privilege credentials.

## Replication is not backup

DFS Replication, storage replication, NAS replication, and cluster redundancy improve availability but can reproduce deletion, corruption, and ransomware encryption. Define independent backup retention and recovery testing.

## Monitoring plane

Monitoring systems need health, event, and performance access, not broad read/write access to user data. Forward logs out of the protected system where possible. Restrict monitoring identities and validate that segmentation does not create blind spots.

## Multi-homing risks

Multi-homed servers can unintentionally route traffic, register wrong DNS addresses, bypass firewalls, or allow management through a data interface. Review:

- IP forwarding and routing;
- interface metrics;
- DNS registration;
- default gateways;
- weak-host behavior;
- host firewall profiles and address scopes;
- SMB multichannel interface selection; and
- cluster network roles.

## Recovery design

Document a recovery network that can restore DNS, identity, file services, and data without reopening broad production access. Preserve offline copies of firewall, switch, server, NAS, backup, and identity configuration.

Acceptance includes successful failover, backup, and restore across the intended paths. High-risk embedded clients are handled next in [IoT and legacy exceptions](11-printers-scanners-iot-and-legacy-smb-exceptions.md).
