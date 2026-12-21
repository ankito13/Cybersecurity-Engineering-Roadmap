# Day 02 - Systemd and Logging

## Objective
Understand Linux service management, system logging, troubleshooting and log rotation.

## Environment
- Ubuntu Linux VM
- Oracle VirtualBox
- Bash
- systemd
- journald
- logrotate

## Practical Tasks
- Managed system services using systemctl.
- Investigated system logs using journalctl.
- Created a custom Linux health-monitoring service.
- Collected uptime, memory and disk usage every 30 seconds.
- Configured automatic startup and restart on failure.
- Diagnosed and repaired a service execution failure.
- Created a logrotate configuration for a separate test log.

## Security Controls
- Applied the principle of least privilege using User=nobody.
- Configured NoNewPrivileges=true.
- Set script ownership to root:root and permissions to 755.

## Troubleshooting
The service failed with status 203/EXEC after executable permissions were removed from the script.

The failure was identified using journalctl and resolved by restoring executable permissions with chmod 755 and starting the service again.

## Learning Outcomes
- Linux service lifecycle management.
- Systemd unit configuration.
- Log filtering and live monitoring.
- Service failure diagnosis and recovery.
- Log retention and rotation.
- Least privilege and secure service execution.

## Files
- health-monitor.sh: System health monitoring script.
- health-monitor.service: Systemd unit configuration.
- health-logrotate.conf: Sample log rotation configuration for the standalone lab.

## Result
The health-monitor service was successfully created, tested and recovered from an intentional permission failure.
