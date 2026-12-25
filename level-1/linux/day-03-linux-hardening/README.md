
# Day 03 - Linux Hardening

## Objective
Secure an Ubuntu Linux VM by implementing SSH hardening,
firewall rules, access controls and security verification.

## Environment
- Ubuntu 26.04.1 LTS
- Oracle VirtualBox
- OpenSSH
- UFW
- systemd and journald

## Practical Tasks
- Conducted a baseline Linux security audit.
- Inspected user privileges and listening ports.
- Generated a dedicated ED25519 SSH key pair.
- Configured public-key authentication.
- Disabled password-based SSH authentication.
- Disabled direct root SSH login.
- Restricted authorized SSH users.
- Configured and validated SSH security policies.
- Tested configuration rollback and restoration.
- Implemented a default-deny inbound firewall policy.
- Enabled firewall logging.
- Practiced adding and removing firewall rules.

## Security Principles
- Least privilege
- Defense in depth
- Attack surface reduction
- Credential separation
- Default deny
- Secure change management

## Results
- Public-key SSH authentication successful.
- Password-only SSH authentication rejected.
- UFW active and enabled.
- Local SSH connectivity verified.
- Zero failed systemd units.
- Existing health-monitor service remains operational.

## Limitations
SSH connectivity was tested through localhost.
External connectivity and firewall enforcement testing
will be performed during the networking phase.

## Files
- 00-linux-hardening-lab.conf: SSH security configuration.
- firewall-commands.md: UFW configuration and commands.
- security-audit.md: Security findings and verification.
