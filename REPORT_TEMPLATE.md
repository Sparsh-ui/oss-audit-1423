# The Open Source Audit — Project Report

---

**Course:** Open Source Software | **Units:** 1–5  
**Student Name:** ______________________  
**Registration Number:** ______________________  
**Slot:** ______________________  
**Date of Submission:** ______________________  
**Chosen Software:** Git  

---

## Table of Contents

1. Introduction
2. Part A — Origin and Philosophy
   - A1. The Problem Git Was Created to Solve
   - A2. The License — What It Actually Says
   - A3. The Ethics of Open Source
3. Part B — Linux Footprint
4. Part C — The FOSS Ecosystem
5. Part D — Open Source vs Proprietary
6. Shell Scripts
   - Script 1: System Identity Report
   - Script 2: FOSS Package Inspector
   - Script 3: Disk and Permission Auditor
   - Script 4: Log File Analyzer
   - Script 5: Open Source Manifesto Generator
7. Conclusion
8. References

---

## 1. Introduction (Write ~half a page)

<!-- 
WHAT TO WRITE HERE (in your own words):
- What is open-source software in general?
- Why does understanding it matter for your career?
- What software you chose (Git) and why
- Brief overview of what this report covers
-->

[Write your introduction here — explain what open source means to you, 
why you picked Git, and what this report will cover]

---

## Part A — Origin and Philosophy

### A1. The Problem Git Was Created to Solve (Write 2–3 pages)

<!-- 
RESEARCH NOTES — use these FACTS to write in YOUR OWN WORDS:

TIMELINE OF EVENTS:
- Before 2005: Linux kernel developers used a proprietary tool called BitKeeper 
  for version control (managing code changes across thousands of developers)
- BitKeeper was made by a company called BitMover, and they let Linux use it for free
- In 2005: Andrew Tridgell (a Linux developer) reverse-engineered BitKeeper's protocol
- BitMover was angry and REVOKED the free license for all Linux developers
- Linus Torvalds was now stuck: thousands of developers, no version control tool
- Existing open-source alternatives (CVS, Subversion) were too SLOW and CENTRALIZED
  - CVS/SVN required a central server — if the server went down, nobody could work
  - They couldn't handle the Linux kernel's massive size (millions of lines of code)
- In April 2005, Linus started writing Git himself — from scratch
- His design goals were:
  1. SPEED — must be fast for a huge codebase
  2. DISTRIBUTED — every developer has a full copy, no central server needed  
  3. DATA INTEGRITY — every file is checksummed (SHA-1 hash)
  4. NON-LINEAR DEVELOPMENT — support thousands of parallel branches
- He wrote the first working version in about 2 WEEKS
- Named it "Git" (British slang for a stubborn person — Linus's humor)
- By June 2005, Git was managing the Linux kernel source code
- Today: Git is used by virtually every software company in the world
  - GitHub has 100+ million developers
  - GitLab, Bitbucket all built on top of Git

THE PROBLEM IT SOLVED:
- Proprietary tools can be taken away at any moment (BitKeeper proved this)
- Centralized version control was a bottleneck for large distributed teams
- The Linux community needed a tool they OWNED and could never lose

WHY OPEN SOURCE?
- Linus had already built Linux as open source — he believed in the model
- He released Git under GPL v2 (same license as Linux)
- This meant: nobody could ever take Git away from the community
- Anyone could read, modify, and improve the code
-->

[Write the origin story here in YOUR OWN words using the facts above.
Tell it as a STORY, not as bullet points. Start with the situation before Git,
the crisis with BitKeeper, and how Linus responded.]

---

### A2. The License — What It Actually Says (Write 2 pages)

<!-- 
RESEARCH NOTES for your answers:

GIT'S LICENSE: GNU General Public License version 2 (GPL-2.0)
Full text: https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html

THE FOUR FREEDOMS OF FREE SOFTWARE (defined by FSF/GNU):
  Freedom 0: The freedom to RUN the program for any purpose
  Freedom 1: The freedom to STUDY how the program works (requires source code access)
  Freedom 2: The freedom to REDISTRIBUTE copies to help others
  Freedom 3: The freedom to MODIFY the program and distribute your modifications

DOES GIT'S GPL v2 GRANT ALL FOUR? → YES, all four freedoms are granted.
  - GPL v2 requires that if you distribute modified versions, you MUST also 
    share your source code under the same license (this is called "copyleft")

CAN A COMPANY MODIFY AND SELL WITHOUT SHARING CHANGES?
  - NO (under GPL v2). If they distribute a modified version, they MUST release 
    the source code. This is the key feature of GPL — "copyleft."
  - Compare: MIT license DOES allow this — you can take MIT-licensed code, 
    modify it, and sell it without sharing your changes.

GPL vs MIT:
  - GPL: You MUST share modifications if you distribute them (strong copyleft)
  - MIT: You can do almost anything, including making it proprietary (permissive)
  - GPL protects community contributions; MIT maximizes freedom for businesses
  - YOUR opinion: which would YOU choose and why? (there's no wrong answer)

"FREE AS IN BEER" vs "FREE AS IN FREEDOM":
  - "Free beer" = costs nothing (zero price)
  - "Free freedom" = you have rights to use, study, modify, share
  - Git is BOTH: it costs nothing AND you have all four freedoms
  - Example: Windows is free to download (free beer) but you CANNOT see its 
    source code or modify it (no freedom). Git gives you both.
-->

[Answer each of the four questions in your own words. Don't just list facts — 
explain your understanding. For the GPL vs MIT question, give YOUR personal opinion.]

---

### A3. The Ethics of Open Source (Write 1–2 pages)

<!-- 
THINGS TO THINK ABOUT (write your OWN arguments):

1. SHOULD ALL SOFTWARE BE OPEN SOURCE?
   Arguments FOR:
   - Transparency builds trust (you can see what code is doing)
   - Security: more eyes on code = more bugs found
   - No vendor lock-in — you're not trapped by one company
   - Accelerates innovation — everyone builds on each other's work
   
   Arguments AGAINST:
   - Developers need to earn money — open source doesn't always pay
   - Some software has safety implications (weapons, surveillance)
   - Companies invest millions in R&D — they need to protect that investment
   - Not all open source is well-maintained — can have security holes

2. IS IT ETHICAL FOR COMPANIES TO PROFIT FROM FREE COMMUNITY LABOR?
   - Google uses Linux in Android (billions of phones, massive profit)
   - Meta uses open-source tools but contributes back (React, PyTorch)
   - Amazon's AWS runs on Linux but gives limited contributions back
   - Red Hat built a $34 billion business around Linux support
   - Think about: is it fair? Does it matter if they contribute back?

3. "STANDING ON THE SHOULDERS OF GIANTS":
   - Every app today uses open-source libraries, tools, operating systems
   - Git itself was built on ideas from earlier version control systems
   - Does this ENABLE innovation? (yes — you don't reinvent the wheel)
   - Does it UNDERMINE it? (some argue it reduces incentive to innovate)
-->

[Write your reflections in your own words. There are NO correct answers — 
they want to see YOUR thinking depth. Take a stand and defend it.]

---

## Part B — Linux Footprint (Write 2 pages + screenshots)

<!-- 
COMMANDS TO RUN IN WSL/LINUX — run these, take screenshots, and describe results:

INSTALLATION METHOD:
  sudo apt install git           # Debian/Ubuntu (using apt package manager)
  sudo dnf install git           # Fedora/RHEL (using dnf package manager)
  # Git can also be compiled from source: https://github.com/git/git

KEY DIRECTORIES:
  which git                      # Shows binary location: /usr/bin/git
  dpkg -L git | head -20         # Lists all files installed by git package
  ls -la /usr/bin/git            # Binary
  ls -la /usr/lib/git-core/      # Core Git commands
  ls -la /usr/share/doc/git/     # Documentation
  ls -la /etc/gitconfig          # System-wide config (if exists)
  ls -la ~/.gitconfig            # User-level config

USER AND GROUP:
  ls -la /usr/bin/git            # Shows owner (usually root:root)
  # Git runs as the CURRENT USER (not a daemon/service)
  # This matters for security: file permissions follow the user's permissions
  # Unlike Apache/MySQL which run as dedicated service users

SERVICE MANAGEMENT:
  # Git is NOT a service — it's a command-line tool
  # It does not have systemctl start/stop like Apache or MySQL
  # However, Git daemon can be run as a service for hosting repos:
  # git daemon --base-path=/srv/git --export-all --reuseaddr
  # Some setups use systemd to manage git-daemon.service

UPDATE MODEL:
  sudo apt update                # Downloads latest package lists
  sudo apt upgrade git           # Upgrades git to latest version
  git --version                  # Check current version
  # Security patches come through the distro's package manager
  # The Git community pushes fixes → distro maintainers package them → apt delivers
-->

[Run the commands above in WSL, take screenshots, and describe what each shows.
Explain WHY the user/group and permissions matter for security.]

---

## Part C — The FOSS Ecosystem (Write 1–2 pages)

<!-- 
RESEARCH NOTES:

WHAT DOES GIT DEPEND ON?
  - C language and GCC compiler (Git is written in C for speed)
  - OpenSSL or libcurl (for HTTPS communication)
  - zlib (for compression of objects)
  - POSIX shell (for some scripts)
  - Perl (for some helper commands like git-svn)
  - Python (for some contributed tools)

WHAT HAS GIT ENABLED/INSPIRED?
  - GitHub (2008) — 100M+ developers, largest code hosting platform
  - GitLab — open-source alternative to GitHub
  - Bitbucket — Atlassian's Git hosting
  - libgit2 — portable C library reimplementation of Git
  - Git LFS — extension for large files
  - Gerrit — code review tool built for Git
  - Entire CI/CD ecosystem (GitHub Actions, GitLab CI)

HOW DOES IT RELATE TO THE WEB / LAMP STACK?
  - Git doesn't directly sit in LAMP (Linux, Apache, MySQL, PHP)
  - But Git is used to DEPLOY code to LAMP servers
  - GitHub/GitLab are web applications that serve Git repos
  - Git is the backbone of DevOps: code → Git → CI/CD → deployment

COMMUNITY AND GOVERNANCE:
  - Maintained by Junio C Hamano (since 2005, appointed by Linus)
  - Git mailing list: git@vger.kernel.org (main development communication)
  - Annual Git Merge conference
  - Git Rev News — community newsletter
  - Licensed under GPL v2 — community-governed, no single company controls it
  - Source code: https://github.com/git/git
  - Contributors: 1500+ from around the world
-->

[Write about Git's ecosystem in your own words. Map out what it depends on,
what it has inspired, and who governs it.]

---

## Part D — Open Source vs Proprietary (Write 1–2 pages)

**Comparison: Git (Open Source) vs Perforce/SVN (Proprietary/Centralized)**

| Dimension | Git (Open Source) | Perforce Helix Core (Proprietary) |
|-----------|-------------------|-----------------------------------|
| **Cost** | [write: completely free...] | [write: expensive license per user...] |
| **Security (who can audit the code?)** | [write: anyone can read source code on GitHub...] | [write: closed source, only Perforce employees...] |
| **Support and reliability** | [write: community support, Stack Overflow, no official SLA...] | [write: paid enterprise support, guaranteed SLAs...] |
| **Freedom to modify** | [write: full freedom under GPL v2...] | [write: no modification allowed, proprietary binary...] |
| **Community vs corporate control** | [write: maintained by community + Junio Hamano...] | [write: controlled by Perforce Software Inc...] |
| **Your overall verdict** | [write your opinion...] | [write your opinion...] |

<!-- 
WRITE A TWO-PARAGRAPH CONCLUSION:
Paragraph 1: Given everything you've learned, would you recommend Git 
for a real-world deployment? Why? (Think: startups, large companies, solo developers)

Paragraph 2: Would YOU contribute to Git's source code? Why or why not?
What does contributing to open source mean to you?
-->

[Write your two-paragraph conclusion here in your own words.]

---

## Shell Scripts

### Script 1 — System Identity Report

**Purpose:** Displays a welcome screen with Linux system info including distribution name, 
kernel version, logged-in user, home directory, uptime, and license information.

**Concepts Used:** Variables, `echo`, command substitution `$()`, output formatting

**Code:**

```bash
[PASTE YOUR SCRIPT 1 CODE HERE]
```

**Screenshot:**

[INSERT SCREENSHOT OF SCRIPT 1 RUNNING IN TERMINAL]

**Explanation:**  
[Write 1 paragraph: explain what the script does and what bash concepts it demonstrates.
Mention variables, command substitution with $(), and how echo formats the output.]

---

### Script 2 — FOSS Package Inspector

**Purpose:** Checks if Git is installed, displays version and package details, 
and uses a case statement to print a philosophy note.

**Concepts Used:** `if-then-else`, `case` statement, `dpkg -s` / `rpm -q`, `grep`, pipe `|`

**Code:**

```bash
[PASTE YOUR SCRIPT 2 CODE HERE]
```

**Screenshot:**

[INSERT SCREENSHOT OF SCRIPT 2 RUNNING IN TERMINAL]

**Explanation:**  
[Write 1 paragraph explaining the if-then-else logic, how dpkg checks packages,
what the case statement does, and how grep filters output through pipes.]

---

### Script 3 — Disk and Permission Auditor

**Purpose:** Loops through system directories and reports disk usage, ownership, permissions.
Also checks Git's config directory.

**Concepts Used:** `for` loop, arrays, `df`, `du`, `ls -ld`, `awk`, `cut`

**Code:**

```bash
[PASTE YOUR SCRIPT 3 CODE HERE]
```

**Screenshot:**

[INSERT SCREENSHOT OF SCRIPT 3 RUNNING IN TERMINAL]

**Explanation:**  
[Write 1 paragraph about how the for loop iterates through an array of directories,
how du and ls -ld get sizes and permissions, and how awk extracts specific fields.]

---

### Script 4 — Log File Analyzer

**Purpose:** Reads log files line by line, counts keyword occurrences, shows summary 
and last matching lines. Includes retry for invalid files.

**Concepts Used:** `while read` loop, `if-then`, counter variables, command-line arguments `$1`

**Code:**

```bash
[PASTE YOUR SCRIPT 4 CODE HERE]
```

**Screenshot:**

[INSERT SCREENSHOT RUNNING: ./script4_log_analyzer.sh sample_log.txt error]

**Explanation:**  
[Write 1 paragraph about the while-read loop reading line by line, how $1 and $2
accept command-line arguments, the counter increment with $(( )), and the retry mechanism.]

---

### Script 5 — Open Source Manifesto Generator

**Purpose:** Asks three interactive questions, composes a personalised manifesto,
and saves it to a text file.

**Concepts Used:** `read`, string concatenation, file writing `>` and `>>`, `date`, aliases

**Code:**

```bash
[PASTE YOUR SCRIPT 5 CODE HERE]
```

**Screenshot:**

[INSERT SCREENSHOT OF SCRIPT 5 RUNNING AND SHOWING THE GENERATED MANIFESTO]

**Explanation:**  
[Write 1 paragraph about how read captures user input, how >> appends to a file,
how the date command formats timestamps, and how aliases create command shortcuts.]

---

## 7. Conclusion (Write ~half a page)

<!-- 
WHAT TO WRITE:
- What did you learn from this audit?
- How has your understanding of open source changed?
- What surprised you most about Git's history?
- Will you contribute to open source in the future?
-->

[Write your conclusion in your own words.]

---

## 8. References

1. Git Official Website — https://git-scm.com
2. Git Source Code Repository — https://github.com/git/git
3. GNU General Public License v2 — https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html
4. "The Free Software Definition" — https://www.gnu.org/philosophy/free-sw.html
5. Open Source Initiative — https://opensource.org/osd
6. Eric S. Raymond, "The Cathedral and the Bazaar" — http://catb.org/~esr/writings/cathedral-bazaar
7. Linus Torvalds on Git (Google Tech Talk, 2007) — https://www.youtube.com/watch?v=4XpnKHJAok8
8. The Linux Command Line by William Shotts — https://linuxcommand.org
9. GNU Bash Manual — https://www.gnu.org/software/bash/manual
10. SPDX License List — https://spdx.org/licenses
