# Security Control Catalogue

| Control ID | Objective | Minimum evidence |
|---|---|---|
| SMB-NET-01 | Block inbound Internet TCP 445 | Edge policy and deny test |
| SMB-NET-02 | Block outbound Internet TCP 445 | Edge policy, alert, and deny test |
| SMB-NET-03 | Prevent client-to-client SMB | Network/host policy and peer test |
| SMB-NET-04 | Allow only named client-to-service flows | Approved matrix and firewall export |
| SMB-NET-05 | Separate management and backup planes | Diagram and access test |
| SMB-PRO-01 | Remove or isolate SMB1 | Feature/config evidence |
| SMB-PRO-02 | Enforce signing according to baseline | Policy and active session evidence |
| SMB-PRO-03 | Enforce encryption for defined paths | Share/client policy and session evidence |
| SMB-ID-01 | Deny guest and anonymous access | Configuration and negative test |
| SMB-ID-02 | Prefer Kerberos and reduce NTLM | Authentication evidence and exception list |
| SMB-ID-03 | Restrict service and privileged identities | Group/logon policy and review |
| SMB-DAT-01 | Apply owned, group-based share authorization | Share/ACL export and owner sign-off |
| SMB-MON-01 | Centralize network, authentication, and SMB logs | Collection health and query result |
| SMB-MON-02 | Detect policy-violating SMB paths | Tested alert and response owner |
| SMB-RES-01 | Protect independent recovery copies | Backup architecture and immutability evidence |
| SMB-RES-02 | Test restoration through recovery paths | Recovery report with achieved RPO/RTO |
| SMB-GOV-01 | Time-limit legacy exceptions | Approved register with expiry |
| SMB-GOV-02 | Recertify rules, access, and architecture | Review records and remediation actions |

Map controls to organizational or regulatory frameworks only through an approved governance process. This catalogue does not claim certification or compliance.
