# OSS Audit — Git
### Open Source Software | Capstone Project

| Field | Details |
|---|---|
| **Student Name** | Krishna Rajani |
| **Registration Number** | 24BME10005 |
| **Course** | Open Source Software (OSS NGMC) |
| **Chosen Software** | **Git** — Version Control System |
| **License** | GNU General Public License v2 (GPL v2) |

---

## About This Project

This repository is the technical submission for the **Open Source Audit** capstone project. The project involved a structured audit of **Git**, one of the most widely used open-source tools in software development, covering its origin story, licensing, Linux footprint, FOSS ecosystem, and a comparison with proprietary alternatives.

Alongside the written report, five shell scripts demonstrate practical Linux and shell scripting skills.

---

## Repository Structure

```
oss-audit-24BME10005/
├── script1_system_identity.sh      # System Identity Report
├── script2_package_inspector.sh    # FOSS Package Inspector
├── script3_disk_auditor.sh         # Disk and Permission Auditor
├── script4_log_analyzer.sh         # Log File Analyzer
├── script5_manifesto_generator.sh  # Open Source Manifesto Generator
└── README.md                       # This file
```

---

## Script Descriptions

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a formatted welcome screen with system identity information including the Linux distribution name, kernel version, current logged-in user, home directory, system uptime, current date and time, and the open-source license that covers the OS (GPL v2 for the Linux kernel).

**Shell Concepts Used:** Variables, `echo`, command substitution `$()`, basic output formatting with `printf`-style alignment.

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether a specified package (default: `git`) is installed on the system, displays its version and license, and uses a `case` statement to print a short philosophy note about the package. Supports both `dpkg` (Debian/Ubuntu) and `rpm` (RHEL/Fedora) package managers.

**Shell Concepts Used:** `if-then-else`, `case` statement, `dpkg -l` / `rpm -qi`, pipe with `grep`.

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

Loops through a list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/usr/share`, `/var`) and reports the permissions, owner, group, and disk usage of each. Also checks Git's config directory and binary specifically.

**Shell Concepts Used:** `for` loop, array iteration, `ls -ld`, `du -sh`, `awk`, `cut`.

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines contain a specified keyword (default: `error`), and prints a summary. Includes a do-while style retry loop if the file is empty, and prints the last 5 matching lines. Accepts command-line arguments for flexibility.

**Shell Concepts Used:** `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep` with `tail`.

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Interactively asks the user three questions, then composes a personalised open-source philosophy manifesto using their answers and saves it to a `.txt` file named after the current user. Demonstrates the alias concept via an inline comment.

**Shell Concepts Used:** `read` for user input, string concatenation, writing to file with `>` and `>>`, `date` command, alias concept (demonstrated via comment).

---

## How to Run Each Script on Linux

### Prerequisites

- A Linux system (Ubuntu, Debian, Fedora, CentOS, or any modern distro)
- Bash shell (version 4.0 or later recommended)
- `git` installed (for scripts 2 and 3 to show Git-specific output)

Install Git if not present:
```bash
# Debian/Ubuntu
sudo apt install git

# RHEL/Fedora/CentOS
sudo dnf install git
```

### Step-by-Step Instructions

**1. Clone the repository:**
```bash
git clone https://github.com/<your-username>/oss-audit-24BME10005.git
cd oss-audit-24BME10005
```

**2. Make all scripts executable:**
```bash
chmod +x *.sh
```

**3. Run Script 1 — System Identity Report:**
```bash
./script1_system_identity.sh
```

**4. Run Script 2 — FOSS Package Inspector:**
```bash
# Check git (default)
./script2_package_inspector.sh

# Check a different package
./script2_package_inspector.sh firefox
./script2_package_inspector.sh vlc
```

**5. Run Script 3 — Disk and Permission Auditor:**
```bash
./script3_disk_auditor.sh
```
> Note: Some directories may require root access for accurate size calculation. Run with `sudo` for full output.

**6. Run Script 4 — Log File Analyzer:**
```bash
# Analyze system log for 'error' (default keyword)
./script4_log_analyzer.sh /var/log/syslog

# Use a custom keyword
./script4_log_analyzer.sh /var/log/syslog warning

# On RHEL/CentOS
./script4_log_analyzer.sh /var/log/messages error
```

**7. Run Script 5 — Open Source Manifesto Generator:**
```bash
./script5_manifesto_generator.sh
```
> This script is interactive — it will ask you three questions. Answer them and your manifesto will be saved as `manifesto_<username>.txt`.

---

## Dependencies

| Dependency | Purpose | Install |
|---|---|---|
| `bash` | Shell interpreter | Pre-installed on all Linux distros |
| `git` | For Script 2 & 3 package inspection | `sudo apt install git` |
| `dpkg` or `rpm` | Package info in Script 2 | Pre-installed on respective distros |
| `awk`, `cut`, `grep` | Text processing in Scripts 3 & 4 | Pre-installed (GNU coreutils) |
| `du`, `df` | Disk usage in Script 3 | Pre-installed (GNU coreutils) |

---

## License

The shell scripts in this repository are submitted as academic work for the OSS NGMC course at VIT. They are made available for educational reference.
