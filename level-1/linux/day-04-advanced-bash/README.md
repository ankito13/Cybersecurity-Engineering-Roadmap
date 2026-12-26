# Day 04 — Advanced Bash Scripting & System Audit Automation

## Objective

Develop Bash scripting skills for Linux administration, security auditing, system monitoring, and reliable infrastructure automation.

## Lab Environment

- Ubuntu 26.04 LTS
- Oracle VirtualBox
- Bash
- systemd
- OpenSSH
- UFW
- ShellCheck
- Git and GitHub

## Concepts Practiced

- Variables and variable expansion
- Command substitution
- Single and double quoting
- Positional arguments
- Conditional statements
- For and while loops
- Functions and local variables
- Exit codes and return values
- Error handling
- Bash execution options
- Standard output and standard error
- Pipes and redirection
- Logging using tee
- Syntax validation and debugging
- ShellCheck static analysis

## Main Project — Linux System Audit Tool

The system audit tool automates system information collection, resource monitoring, service verification, and basic security configuration checks.

### Features

- Hostname, username, kernel version and date collection
- System uptime, memory and disk usage monitoring
- System health verification
- Critical service status checks
- SSH security configuration verification
- UFW firewall status verification
- PASS and WARNING counters
- Timestamped audit reports
- Restricted report permissions
- Exit-status-based reporting

## Usage

```bash
chmod +x system-audit.sh
sudo -v
./system-audit.sh
echo $?
```

The script runs as a regular user and uses elevated privileges where required for security checks.

## Exit Codes

| Code | Description |
|---|---|
| 0 | All audit checks passed |
| 1 | One or more audit warnings |
| 3 | Report-writing failure |

## Validation and Debugging

```bash
bash -n system-audit.sh
shellcheck system-audit.sh
bash -x system-audit.sh
```

ShellCheck may report SC2329 informational diagnostics for indirectly invoked functions.

## Observed Audit Results

| Audit Check | Result |
|---|---|
| System health | PASS |
| cron.service | PASS |
| health-monitor.service | PASS |
| ssh.socket | PASS |
| SSH security settings | PASS |
| UFW firewall status | PASS |

```text
===== AUDIT SUMMARY =====
Total checks: 6
Passed: 6
Warnings: 0

Exit status: 0
```

## Security Considerations

- Restricted report permissions using umask 077.
- Generated reports excluded from version control.
- No private keys or credentials stored in the repository.
- Read-only auditing rather than automatic configuration changes.
- SSH configuration and firewall status checks do not constitute a comprehensive security assessment.

## Learning Outcomes

- Developed reusable Bash functions.
- Implemented service monitoring and automated checks.
- Used exit statuses to control script execution.
- Practiced debugging syntax and runtime errors.
- Generated local audit reports.
- Combined Linux administration, systemd, and security hardening into a single automation project.

## Current Limitations

- Designed for the Ubuntu-based Level 1 lab environment.
- Depends on services configured during previous labs.
- External firewall enforcement is not tested by the script.
- Final integrated failure-path testing remains pending.

## Roadmap

Level 1 — Engineering Foundation

Day 04 — Advanced Bash Scripting and System Audit Automation
