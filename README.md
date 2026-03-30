# The Open Source Audit — OSS Capstone Project

**Student Name:** [Your Name]  
**Registration Number:** [Your Roll Number]  
**Chosen Software:** Git  
**Course:** Open Source Software (Units 1–5)  
**Date of Submission:** [Date]

---

## About This Project

This repository contains the shell scripts for **The Open Source Audit** — a capstone project for the Open Source Software course. The project involves conducting a structured audit of **Git**, the distributed version control system created by Linus Torvalds in 2005.

Git was chosen because of its compelling origin story (built when proprietary tools failed the Linux community), its GPL v2 license, and its foundational role in the open-source ecosystem.

---

## Scripts Overview

| # | Script | Description | Key Concepts |
|---|--------|-------------|--------------|
| 1 | `script1_system_identity.sh` | Displays a system welcome screen with Linux distribution name, kernel version, logged-in user, home directory, system uptime, current date/time, and a note about the OS license. | Variables, `echo`, command substitution `$()`, output formatting |
| 2 | `script2_package_inspector.sh` | Checks whether Git (or any FOSS package) is installed on the system, displays its version and package details, and prints a philosophy note using a `case` statement. | `if-then-else`, `case` statement, `dpkg -s` / `rpm -q`, `grep`, pipe |
| 3 | `script3_disk_auditor.sh` | Loops through important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports disk usage, ownership, and permissions. Also checks Git's configuration directory. | `for` loop, arrays, `df`, `du`, `ls -ld`, `awk`, `cut` |
| 4 | `script4_log_analyzer.sh` | Reads a log file line by line, counts occurrences of a keyword (default: "error"), displays a summary with match percentage, and shows the last 5 matching lines. Includes a retry mechanism for invalid files. | `while read` loop, `if-then`, counter variables `$(())`, command-line arguments `$1` `$2`, `grep`, `tail` |
| 5 | `script5_manifesto_generator.sh` | Interactively asks three questions about open-source philosophy, composes a personalised manifesto paragraph using the answers, and saves it to a `.txt` file. | `read` (user input), string concatenation, file writing with `>` and `>>`, `date` command, aliases (`shopt -s expand_aliases`) |

---

## How to Run

### Prerequisites

- **Operating System:** Any Linux distribution (Ubuntu recommended) or Windows Subsystem for Linux (WSL)
- **Shell:** Bash (pre-installed on all Linux systems)
- **Git:** Must be installed for Script 2 to show package details
  ```bash
  sudo apt install git    # Debian/Ubuntu
  sudo dnf install git    # Fedora/RHEL
  ```

### Step-by-Step Instructions

1. **Clone the repository:**
   ```bash
   git clone https://github.com/[YOUR-USERNAME]/oss-audit-[ROLLNUMBER].git
   cd oss-audit-[ROLLNUMBER]
   ```

2. **Make all scripts executable:**
   ```bash
   chmod +x *.sh
   ```

3. **Run Script 1 — System Identity Report:**
   ```bash
   ./script1_system_identity.sh
   ```
   This will display your Linux system information in a formatted report.

4. **Run Script 2 — FOSS Package Inspector:**
   ```bash
   ./script2_package_inspector.sh
   ```
   This checks if Git is installed and shows package details. To inspect a different package, edit the `PACKAGE` variable inside the script.

5. **Run Script 3 — Disk and Permission Auditor:**
   ```bash
   ./script3_disk_auditor.sh
   ```
   This audits key system directories. Some directories may require `sudo` for accurate size reporting:
   ```bash
   sudo ./script3_disk_auditor.sh
   ```

6. **Run Script 4 — Log File Analyzer:**
   ```bash
   ./script4_log_analyzer.sh /var/log/syslog error
   ```
   - First argument: path to the log file
   - Second argument (optional): keyword to search for (default: "error")
   
   More examples:
   ```bash
   ./script4_log_analyzer.sh /var/log/syslog warning
   ./script4_log_analyzer.sh /var/log/auth.log failed
   ```

7. **Run Script 5 — Open Source Manifesto Generator:**
   ```bash
   ./script5_manifesto_generator.sh
   ```
   Answer the three interactive questions. Your manifesto will be saved as `manifesto_[username].txt`.

---

## Dependencies

| Dependency | Required By | How to Install |
|-----------|-------------|----------------|
| `bash` | All scripts | Pre-installed on all Linux systems |
| `git` | Script 2 | `sudo apt install git` |
| `coreutils` | Scripts 1, 3 | Pre-installed (provides `ls`, `du`, `cut`, etc.) |
| `grep` | Scripts 2, 4 | Pre-installed on all Linux systems |
| `awk` | Scripts 3, 4 | Pre-installed (part of `gawk` or `mawk`) |

---

## Project Structure

```
oss-audit-[ROLLNUMBER]/
├── README.md                          # This file
├── script1_system_identity.sh         # System Identity Report
├── script2_package_inspector.sh       # FOSS Package Inspector
├── script3_disk_auditor.sh            # Disk and Permission Auditor
├── script4_log_analyzer.sh            # Log File Analyzer
└── script5_manifesto_generator.sh     # Open Source Manifesto Generator
```

---

## Chosen Software: Git

**Git** is a free and open-source distributed version control system designed to handle everything from small to very large projects with speed and efficiency. It was created by **Linus Torvalds** in 2005 for development of the Linux kernel, after the proprietary tool BitKeeper revoked its free-use license for the Linux community.

- **License:** GNU General Public License v2 (GPL-2.0)
- **Official Website:** https://git-scm.com
- **Source Code:** https://github.com/git/git
- **Category:** Version Control System

---

## License

This project is submitted as part of an academic course requirement for the Open Source Software course.
