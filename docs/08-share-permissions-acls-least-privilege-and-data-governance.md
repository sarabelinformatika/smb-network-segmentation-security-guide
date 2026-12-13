# 08 — Share Permissions, ACLs, Least Privilege, and Data Governance

## Two authorization layers

SMB access normally combines share permissions with filesystem ACLs. Effective access is constrained by both. A clean operating model avoids contradictory, undocumented rules and grants access through owned groups rather than directly to individuals.

Network segmentation decides **who can reach the service**. Share and filesystem authorization decide **what an authenticated identity can do**. Both are required.

## Group-based access model

Use role groups that reflect business access and resource groups that reflect permissions. A common pattern is:

```text
User → business role group → resource permission group → share/folder ACL
```

Document local conventions and avoid uncontrolled nesting. Separate read, modify, and administrative access. Full Control should be rare because it includes permission-management capabilities beyond normal content modification.

## Share design principles

- One clear business owner per share.
- One documented purpose and data classification.
- Separate collaboration, application, drop, archive, and administrative workflows.
- Avoid a universal `Everyone: Full Control` model without a deliberate, constrained filesystem design and risk review.
- Disable guest and anonymous access.
- Use access-based enumeration where it improves confidentiality and usability, while recognizing that it is not an authorization control by itself.
- Protect share roots from accidental permission inheritance changes.
- Do not expose backup repositories as ordinary user shares.

## Least-privilege questions

For every access grant:

1. Does the person or service need the share?
2. Does it need write, delete, rename, or permission-change capability?
3. Does access apply to the entire tree or one folder?
4. Is the grant temporary?
5. Can the identity access the share from any host, or only an approved workload?
6. Is sensitive access reviewed by the data owner?
7. Is the activity logged at a useful level?

## Drop folders and machine workflows

Printer, scanner, and application drop folders require special care. Prefer a workflow in which the source can create content but cannot browse, overwrite, or delete unrelated files. Move content into a protected processing area with a separate identity. Validate the exact behavior because SMB and filesystem semantics may make "write-only" designs more complex than expected.

## Administrative access

Separate data ownership from server administration. Help-desk and application teams should not automatically receive file-server local administrator rights. Privileged group membership must be time-bound or regularly reviewed and monitored.

Use a controlled management path for administrative shares. Blocking administrative SMB from user networks reduces credential exposure and lateral movement opportunities.

## Access review

Review:

- direct user ACEs;
- unresolved SIDs and departed users;
- nested groups and transitive privilege;
- broad built-in groups;
- stale temporary grants;
- service accounts with interactive use;
- inherited ACL breaks;
- share permissions that do not match documentation; and
- sensitive data present outside approved locations.

Access reviews must result in approved removals, exceptions, or owner attestations. A report without disposition is not control evidence.

## Change safety

Export current share and ACL state before modification. Test against a representative path and user. Changes to inheritance can propagate widely and take significant time. Define rollback based on a validated ACL backup, not screenshots.

## Auditing and privacy

Audit sensitive access, permission changes, unusual delete/rename activity, and high-risk identities. Avoid indiscriminate object-access auditing that overwhelms storage and analysts. Align log content and retention with privacy, legal, and contractual requirements.

Use the [share-access example](../examples/share-access-policy.example.yaml) and [share-access register](../templates/share-access-register.md). Endpoint containment follows in [client isolation](09-client-isolation-and-endpoint-firewall-policy.md).
