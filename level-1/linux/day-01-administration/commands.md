# Day 01 — Linux Administration Command Reference

## Environment and Navigation

| Command | Purpose |
|---|---|
| `whoami` | Display current username |
| `id` | Display UID, GID and group memberships |
| `groups` | Display group memberships |
| `hostname` | Display system hostname |
| `cat /etc/os-release` | Display operating system information |
| `pwd` | Display current working directory |
| `ls -la` | List files, permissions and ownership |
| `ls -ld` | Inspect directory metadata |
| `ls -R` | Recursively list directory contents |
| `cd ..` | Navigate to parent directory |
| `cd ~` | Navigate to home directory |
| `sudo -l` | Inspect permitted sudo operations |

## User and Group Management

| Command | Purpose |
|---|---|
| `sudo groupadd engineering` | Create engineering group |
| `sudo groupadd audit` | Create audit group |
| `sudo useradd engineer1` | Create user account |
| `sudo usermod -aG engineering engineer1` | Append supplementary group membership |
| `getent passwd` | Query user account database |
| `getent group engineering` | Inspect engineering group |
| `id engineer1` | Verify user identity and memberships |

## Filesystem and Access Control

| Command | Purpose |
|---|---|
| `sudo mkdir -p /srv/engineering` | Create restricted directory |
| `sudo chown root:engineering /srv/engineering` | Configure directory ownership |
| `sudo chmod 2770 /srv/engineering` | Configure permissions and SGID |
| `sudo -u engineer1 touch /srv/engineering/engineer1.txt` | Test authorized file creation |
| `sudo -u auditor1 ls /srv/engineering` | Test unauthorized access |
| `mv` | Move or rename files and directories |
| `rmdir` | Remove empty directories |
| `chown -R` | Recursively change ownership |

## Process Management

| Command | Purpose |
|---|---|
| `sleep 600 &` | Start a background process |
| `echo $!` | Display PID of the most recent background job |
| `PID=$!` | Store background process PID |
| `jobs -l` | List shell jobs with process IDs |
| `ps -p "$PID" -o user,pid,ppid,stat,cmd` | Inspect process information |
| `kill -STOP "$PID"` | Suspend process |
| `kill -CONT "$PID"` | Resume process |
| `kill -TERM "$PID"` | Request process termination |

## Git and Documentation

| Command | Purpose |
|---|---|
| `git clone` | Clone an existing repository |
| `git remote -v` | Inspect remote URLs |
| `git branch` | List local branches |
| `git switch -c level-1/day-01` | Create and switch to development branch |
| `git status` | Inspect working tree status |
| `git status -uall` | Display individual untracked files |
| `git log --oneline -5` | Display five recent commits |
| `git rev-parse --show-toplevel` | Identify repository root |
| `touch` | Create an empty file or update timestamps |
| `nano` | Edit text files |
| `wc -l` | Count newline characters |
| `cat` | Display file contents |

## Troubleshooting Lessons

- Use lowercase L in `jobs -l` and `wc -l`, not the number one.
- Use `$PID` to expand the stored process ID.
- Use `cd ..` with a space.
- Verify the current directory using `pwd` before using relative paths.
- Avoid using sudo for normal Git development operations.
- Correct ownership problems instead of unnecessarily bypassing security checks.
- Apply administrative privileges only when required.
