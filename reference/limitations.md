# Limitations

## Environment specificity

The examples cannot determine the correct subnets, identities, application dependencies, cluster paths, backup design, compliance scope, or risk tolerance for a specific organization.

## Version differences

Windows, Samba, NAS firmware, firewall, switch, VPN, and backup capabilities change between versions. Policy names, defaults, event IDs, and command output may differ.

## Discovery completeness

A short observation period may miss month-end, quarterly, recovery, maintenance, failover, or dormant legacy workflows. Firewall logs alone do not prove business necessity.

## Protocol scope

SMB may support file sharing, printing, named pipes, clustering, replication, live migration, and application communication. A generic TCP 445 rule cannot distinguish every higher-level purpose.

## Security boundaries

VLANs, signing, encryption, endpoint protection, ACLs, and backups solve different problems. No single control makes an over-permissive architecture safe.

## Script limitations

The included scripts are read-only snapshots. They do not prove compliance, discover every interface, interpret vendor appliances, validate effective user access, or replace monitoring and packet/flow evidence.

## Operational risk

Segmentation and SMB changes can interrupt production and recovery. Use an approved change plan, console access, backups, representative testing, and explicit rollback.
