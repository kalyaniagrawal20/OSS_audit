# OSS Audit — LibreOffice
### Open Source Software | Capstone Project | VIT

---

## Student Details

| Field              | Details                         |
|--------------------|---------------------------------|
| **Student Name**   | KALYANI AGRAWAL                 |
| **Roll Number**    | 24BCE10283                      |
| **Slot**           | E22                             |
| **Date of Submission** | 30/MAR/2026                     |
| **Course**         | Open Source Software (OSS NGMC) |
| **Chosen Software**| LibreOffice                     |

---

## About This Project

This repository is the technical deliverable for **The Open Source Audit** capstone project. The audit examines **LibreOffice** — a free and open-source office productivity suite licensed under the Mozilla Public License 2.0 (MPL 2.0). LibreOffice was born from a community fork of OpenOffice.org in 2010 and is maintained by The Document Foundation.

The project covers the philosophy, licensing, Linux footprint, FOSS ecosystem, and a comparison against its proprietary alternative (Microsoft Office). Five shell scripts accompany the written report to demonstrate practical Linux and shell scripting skills.

---

## Repository Structure

```
oss-audit-[rollnumber]/
│
├── README.md                  ← This file
├── script1_system_identity.sh ← System Identity Report
├── script2_package_inspector.sh ← FOSS Package Inspector
├── script3_disk_auditor.sh    ← Disk and Permission Auditor
├── script4_log_analyzer.sh    ← Log File Analyzer
└── script5_manifesto.sh       ← Open Source Manifesto Generator
```

---

## Script Descriptions

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a welcome-style system summary including the Linux distribution name, kernel version, currently logged-in user, home directory, system uptime, current date/time, and the open-source license that governs the OS.

**Shell concepts used:** Variables, `echo`, command substitution `$()`, `/etc/os-release` parsing, `uname`, `uptime`, `date`, basic output formatting.

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether LibreOffice is installed on the system, retrieves its version using `dpkg`, and uses a `case` statement to print a short philosophy note about the package based on its name. Also checks for related FOSS packages (git, python3, firefox).

**Shell concepts used:** `if-then-else`, `case` statement, `dpkg -l`, pipe with `grep`, conditional logic.

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_auditor.sh`

Loops through a predefined list of important system directories and reports the disk usage, owner, and permissions for each. Also checks whether LibreOffice's configuration directory exists and prints its permissions.

**Shell concepts used:** `for` loop, arrays, `du`, `ls -ld`, `awk`, `cut`, directory existence checks with `[ -d ]`.

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts occurrences of a given keyword (default: `error`), and prints a summary. Accepts the log file path and keyword as command-line arguments. Also prints the last 5 matching lines.

**Shell concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep`, `tail`.

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto.sh`

Interactively asks the user three questions about open source values, composes a personalised philosophy statement from their answers, and saves it to a `.txt` file with a timestamp.

**Shell concepts used:** `read` for user input, string concatenation, writing to file with `>` and `>>`, `date` command, `cat`, aliases concept explained via comments.

---

## How to Run the Scripts

### Prerequisites

Make sure you are running **Ubuntu 22.04 / Debian 11** or later. No additional dependencies are required — all commands used are part of the standard Linux environment.

### Step 1 — Clone the Repository

```bash
git clone https://github.com/Sahilkumar121/oss-audit.git
cd oss-audit
```

### Step 2 — Make Scripts Executable

```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto.sh
```

### Step 3 — Install LibreOffice (Required for Script 2)

```bash
sudo apt update
sudo apt install libreoffice -y
```

Verify the installation:

```bash
libreoffice --version
dpkg -l | grep libreoffice
```

### Step 4 — Run Each Script

**Script 1 — System Identity Report**
```bash
./script1_system_identity.sh
```

**Script 2 — FOSS Package Inspector**
```bash
./script2_package_inspector.sh
```

**Script 3 — Disk and Permission Auditor**
```bash
./script3_disk_auditor.sh
```

**Script 4 — Log File Analyzer**

Pass a log file path and an optional keyword:
```bash
./script4_log_analyzer.sh /var/log/syslog error
```

If you want to test with a sample file:
```bash
./script4_log_analyzer.sh /var/log/dpkg.log install
```

> **Note:** You may need `sudo` permissions to read some log files. If access is denied, try:
> ```bash
> sudo ./script4_log_analyzer.sh /var/log/syslog error
> ```

**Script 5 — Open Source Manifesto Generator**
```bash
./script5_manifesto.sh
```
Follow the on-screen prompts. Your personalised manifesto will be saved as `manifesto_[username].txt` in the current directory.

---

## Dependencies

| Dependency   | Purpose                          | Install Command                  |
|--------------|----------------------------------|----------------------------------|
| `libreoffice`| Audited software (Script 2)      | `sudo apt install libreoffice`   |
| `bash`       | Required to run all scripts      | Pre-installed on Ubuntu/Debian   |
| `dpkg`       | Package inspection (Script 2)    | Pre-installed on Ubuntu/Debian   |
| `awk`        | Field extraction (Script 3)      | Pre-installed on Ubuntu/Debian   |
| `grep`       | Pattern matching (Scripts 2 & 4) | Pre-installed on Ubuntu/Debian   |

All other tools (`uname`, `uptime`, `date`, `du`, `ls`, `whoami`, `cat`) are standard POSIX utilities included in every Ubuntu/Debian installation.

---

## Software Overview — LibreOffice

| Field           | Details                                               |
|-----------------|-------------------------------------------------------|
| **License**     | Mozilla Public License 2.0 (MPL 2.0)                 |
| **Category**    | Office Suite                                          |
| **Maintained by** | The Document Foundation                             |
| **Homepage**    | https://www.libreoffice.org                           |
| **Source Code** | https://git.libreoffice.org/core                      |
| **First Release** | 2011 (forked from OpenOffice.org in 2010)           |
| **Proprietary Alternative** | Microsoft Office                        |

---

## Academic Integrity

All written content in the project report is the original work of the student listed above. Shell scripts have been independently written and tested on a live Ubuntu system. AI tools were used only for concept clarification and script debugging — not for writing any part of the report.

---

## References

- GNU Free Software Definition: https://gnu.org/philosophy/free-sw.html
- Open Source Initiative: https://opensource.org/osd
- MPL 2.0 License Text: https://www.mozilla.org/en-US/MPL/2.0/
- The Document Foundation: https://www.documentfoundation.org
- LibreOffice Bug Tracker: https://bugs.documentfoundation.org
- The Linux Command Line (W. Shotts): https://linuxcommand.org
- SPDX License List: https://spdx.org/licenses
