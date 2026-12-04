# Linux System Audit Script

A simple Bash-based system auditing tool developed as part of my Linux learning journey.

This project provides a basic analysis of Linux system information, users, configuration files, logs, and file permissions.

## Features

The script performs four main operations:

### 1. User Analysis
- Lists all system users.
- Identifies users with `/bin/bash` as their login shell.
- Demonstrates shell replacement using `sed` (preview only).

### 2. System Information
- Displays kernel name and version.
- Shows system architecture.
- Generates a summary of selected system groups.

### 3. Logs & Configuration Files
- Lists `.conf` files in `/etc`.
- Identifies the top 10 largest non-directory entries in `/var/log`.

### 4. File Permissions
- Creates a backup of `/etc/hosts`.
- Changes the backup file permissions to `600`.
- Displays the resulting file permissions.

## Requirements

- Linux operating system or WSL2 with Ubuntu
- Bash
- Standard Linux utilities:
  - `awk`
  - `sed`
  - `chmod`
  - `cp`
  - `uname`
  - `xargs`

## Installation & Usage

Clone the repository:

```bash
git clone git@github.com:haniehvzr/System-Audit-Script.git
```

Navigate to the project directory:

```bash
cd System-Audit-Script
```

Make the script executable:

```bash
chmod +x system_audit_exam.sh
```

Run the script:

```bash
./system_audit_exam.sh
```

## Menu Options

When executed, the script displays two options:

- `1` – Start system analysis and generate report files.
- `2` – Clear generated `.txt` files while preserving selected files.

## Output Structure

The script generates its results inside `exam_results/audit/`:

```text
exam_results/
└── audit/
    ├── notes.txt
    ├── cwd.txt
    ├── users.txt
    ├── bash_users.txt
    ├── shell_perview.txt
    ├── sysinfo.txt
    ├── group_summary.txt
    ├── conf_fils.txt
    ├── top_logs.txt
    ├── hosts.bak
    └── hosts_perm.txt
```

## Learning Objectives

This project was created to practice:

- Bash scripting
- Conditional statements (`case`)
- User and group information analysis
- Text processing with `awk` and `sed`
- File and directory management
- Linux file permissions
- Basic system administration

## Author

**Hanieh Vaziri**

GitHub: [@haniehvzr](https://github.com/haniehvzr)

---

*This is an educational project developed for practicing Linux command-line tools and Bash scripting.*
