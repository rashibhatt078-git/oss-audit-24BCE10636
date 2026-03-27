# oss-audit-24BCE10636

## Open Source Software — Capstone Project
**The Open Source Audit | VITyarthi**

| Field | Details |
|---|---|
| **Student Name** | Rashi Bhatt |
| **Registration Number** | 24BCE10636 |
| **Course** | Open Source Software (OSS NGMC) |
| **Chosen Software** | **Git** (Version Control System) |
| **License** | GPL v2 (GNU General Public License, Version 2) |

---

## About the Chosen Software — Git

**Git** is a free and open-source distributed version control system created by **Linus Torvalds** in 2005. It was built after BitKeeper — the proprietary VCS previously used by the Linux kernel team — revoked its free licence. Rather than submit to a proprietary tool, Torvalds wrote Git in a matter of weeks. Today, Git is the backbone of virtually all modern software development, powering platforms like GitHub, GitLab, and Bitbucket.

Git is licensed under the **GPL v2**, meaning anyone can freely use, study, modify, and redistribute it.

---

## Repository Contents

```
oss-audit-24BCE10636/
├── script1_system_identity.sh       # System welcome screen with OS info
├── script2_package_inspector.sh     # Checks if Git is installed + philosophy note
├── script3_disk_permission_auditor.sh # Audits key directories + Git config paths
├── script4_log_analyzer.sh          # Scans a log file for a keyword
├── script5_manifesto_generator.sh   # Generates a personalised OSS manifesto
└── README.md                        # This file
```

---

## Script Descriptions

### Script 1 — System Identity Report (`script1_system_identity.sh`)
Displays a formatted welcome screen showing:
- Linux distribution name and kernel version
- Logged-in username and home directory
- System uptime and current date/time
- The OS licence (GPL v2)

**Concepts used:** Variables, `echo`, command substitution `$()`, output formatting.

---

### Script 2 — FOSS Package Inspector (`script2_package_inspector.sh`)
Checks whether **Git** is installed on the system using `dpkg`. If installed, it displays the version and description. Uses a `case` statement to print a philosophy note for several well-known open-source packages.

**Concepts used:** `if-then-else`, `case` statement, `dpkg -l`, `dpkg-query`, `grep`.

---

### Script 3 — Disk and Permission Auditor (`script3_disk_permission_auditor.sh`)
Loops through a predefined list of system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports permissions, owner, and disk usage for each. Also checks Git-specific paths: `~/.gitconfig`, `/etc/gitconfig`, and the `git` binary.

**Concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, `which`.

---

### Script 4 — Log File Analyzer (`script4_log_analyzer.sh`)
Reads a log file line by line and counts how many lines contain a given keyword (default: `error`). Prints the last 5 matching lines. Includes a do-while style retry if the file is not found on the first attempt.

**Concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep`, `tail`.

**Usage:**
```bash
./script4_log_analyzer.sh /var/log/dpkg.log error
./script4_log_analyzer.sh /var/log/apt/history.log install
```

---

### Script 5 — Open Source Manifesto Generator (`script5_manifesto_generator.sh`)
Interactively asks the user three questions and composes a personalised open-source philosophy statement. Saves the result to `manifesto_<username>.txt` and displays it.

**Concepts used:** `read` for user input, string concatenation, writing to a file with `>` and `>>`, `date` command, alias concept (demonstrated via a shell function).

---

## Dependencies

All scripts are designed to run on **Ubuntu** (including WSL — Windows Subsystem for Linux).

| Dependency | Purpose | Install command |
|---|---|---|
| `bash` | Script interpreter | Pre-installed |
| `git` | The audited software | `sudo apt install git` |
| `dpkg` / `dpkg-query` | Package inspection | Pre-installed on Ubuntu |
| `coreutils` (`du`, `df`, `ls`, `date`, `whoami`) | System utilities | Pre-installed |
| `grep` | Text search | Pre-installed |

---

## How to Run Each Script on Linux (WSL / Ubuntu)

### Step 1 — Clone the repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BCE10636.git
cd oss-audit-24BCE10636
```

### Step 2 — Make all scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run each script

**Script 1:**
```bash
./script1_system_identity.sh
```

**Script 2:**
```bash
./script2_package_inspector.sh
```

**Script 3:**
```bash
./script3_disk_permission_auditor.sh
```

**Script 4:**
```bash
# Replace the log file path with one that exists on your system
./script4_log_analyzer.sh /var/log/dpkg.log error

# Other usable log files on Ubuntu/WSL:
./script4_log_analyzer.sh /var/log/apt/history.log install
./script4_log_analyzer.sh /var/log/auth.log warning
```

**Script 5:**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts — answer 3 questions
# Output will be saved as: manifesto_<yourusername>.txt
```

---

## Notes

- All scripts were written and tested on **Ubuntu 22.04 LTS via WSL2** on Windows.
- Scripts use `dpkg` and `dpkg-query` (Debian/Ubuntu package tools) rather than `rpm`, as the environment is Ubuntu-based.
- Script 4 requires an existing log file as an argument. On WSL, `/var/log/dpkg.log` is a reliable option.
- Every script is fully commented as required by the course rubric.

---

*VITyarthi | Open Source Software Capstone Project*
