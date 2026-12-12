# Day 01 — Linux Administration and Access Control

## Objective

Design, implement and verify a restricted multi-user Linux environment using group-based access control and the principle of least privilege.

## Lab Environment

- Operating System: Ubuntu Linux 26.04.1 LTS
- Virtualization: Oracle VirtualBox
- Version Control: Git

## 1. User and Group Administration

Created two groups:

- engineering
- audit

Created three user accounts:

- engineer1
- engineer2
- auditor1

Assigned engineer1 and engineer2 to the engineering group and auditor1 to the audit group.

Verified group memberships using `id` and `getent`.

## 2. Directory Ownership and Permissions

Created a restricted directory:

`/srv/engineering`

Applied the following configuration:

- Owner: root
- Group: engineering
- Permission mode: 2770
- SGID: Enabled

The SGID bit ensures that newly created files inherit the directory's group ownership.

## 3. Access Control Verification

| Test | Expected Result | Actual Result |
|---|---|---|
| engineer1 creates a file | Allowed | Passed |
| engineer2 creates a file | Allowed | Passed |
| auditor1 creates a file | Denied | Passed |
| auditor1 lists directory contents | Denied | Passed |
| New files inherit engineering group | engineering | Passed |

The tests demonstrated that authorized users could create files while unauthorized users were denied access.

## 4. Process Management

Created a background process using `sleep 600 &`.

Inspected its PID, PPID, owner and process state using `ps`.

Tested the following signals:

- SIGSTOP — Suspended the process.
- SIGCONT — Resumed the process.
- SIGTERM — Terminated the process.

Observed process states:

- S — Interruptible sleep.
- T — Stopped.

## 5. Git Repository Management

Cloned the existing Cybersecurity Engineering Roadmap repository.

Established a dedicated development workspace under the user's home directory.

Created the development branch:

`level-1/day-01`

Organized Level 1 documentation without modifying the existing Level 0 deliverables.

## 6. Troubleshooting

### Permission Denied

Encountered permission errors while creating system users and directories.

Resolved the errors using appropriate administrative privileges.

### Git Dubious Ownership

Git refused to operate on a repository owned by root.

Resolved the ownership mismatch using `chown` and relocated the repository into a personal development workspace.

The Git ownership security check was not disabled.

### Relative Path Errors

Encountered directory navigation and file creation errors caused by incorrect relative paths.

Resolved the errors using `pwd`, `ls` and correct directory navigation.

### Command Syntax Errors

Identified and corrected command spelling, option and variable expansion mistakes.

## 7. Security Concepts Demonstrated

- Principle of least privilege
- Discretionary access control
- Group-based authorization
- File and directory ownership
- SGID inheritance
- Process lifecycle management
- Repository ownership security

## Conclusion

Successfully configured and tested a restricted multi-user Linux environment, managed background processes and resolved practical Linux filesystem and Git ownership issues.
