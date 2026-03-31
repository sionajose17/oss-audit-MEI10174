# 🦊 OSS Firefox Audit

> A collection of Bash audit scripts created as part of the Open Source Software course capstone project.

---

## 👩‍💻 Student Details

| Field | Details |
|---|---|
| **Name** | Siona Rita Jose |
| **Registration No.** | 24MEI10174 |
| **Course** | Open Source Software |
| **Unit Coverage** | Units 1 – 5 |
| **Software Audited** | Mozilla Firefox |
| **Slot** | A24 |

---

## 📁 Repository Structure
```
oss-firefox-audit/
├── script1.sh   # System Information Auditor
├── script2.sh   # Package and License Auditor
├── script3.sh   # Disk and Permission Auditor
├── script4.sh   # Network and Connectivity Auditor
├── script5.sh   # Process and Security Auditor
└── README.md
```

---

## 📜 Script Descriptions

### script1.sh — System Information Auditor
Displays system-level details including hostname, kernel version, OS, architecture, CPU, memory, and checks if Firefox is installed.

### script2.sh — Package and License Auditor
Checks installation status and version of key packages (firefox, curl, wget, git, python3, bash). Also displays Firefox's MPL 2.0 license information and profile path.

### script3.sh — Disk and Permission Auditor
Audits permissions and disk usage of critical directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and checks the Firefox config directory.

### script4.sh — Network and Connectivity Auditor
Lists network interfaces, checks reachability of key hosts (mozilla.org, github.com, etc.), and verifies connectivity to Mozilla's update server.

### script5.sh — Process and Security Auditor
Checks for running Firefox processes, lists open listening ports, audits Firefox profile directory permissions, and shows recent system logins.

---

## ▶️ How to Run

Clone the repository and run any script directly in Git Bash or a Linux terminal:
```bash
git clone https://github.com/your-username/oss-firefox-audit.git
cd oss-firefox-audit
bash script1.sh
bash script2.sh
bash script3.sh
bash script4.sh
bash script5.sh
```

> **Note:** Scripts are designed to run on Linux/Unix environments and Git Bash on Windows. Some commands (like `free`, `ss`, `last`) may not be available on all systems — the scripts handle this gracefully.

---

## 🔍 About the Project

This project audits **Mozilla Firefox** — one of the most well-known open source browsers in the world, released under the **Mozilla Public License 2.0 (MPL 2.0)**.

The audit covers:
- Origin and philosophy of Firefox
- Licensing and the four freedoms of free software
- Linux footprint (installation, directories, permissions)
- The FOSS ecosystem (dependencies, forks, community)
- Comparison with proprietary alternatives (Google Chrome)

---

## 📄 License

This project is submitted for academic purposes as part of the Open Source Software course.  
Scripts are free to use and modify for educational purposes.
