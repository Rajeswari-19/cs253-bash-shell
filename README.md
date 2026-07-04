# Automated Intrusion Detection System

A Bash Shell Scripting project developed as part of **CS253** at **Indian Institute of Technology Kanpur (IIT Kanpur)**.

This project implements a simple **Intrusion Detection System (IDS)** that analyzes Linux authentication logs, detects brute-force login attempts, generates firewall rules to block malicious IP addresses, and provides useful security reports.

---

## Features

### sanitize.sh
- Removes corrupted log entries.
- Anonymizes privileged user accounts (`root` and `admin`).
- Standardizes log delimiters into CSV format.
- Generates a cleaned log file for further analysis.

### detect.sh
- Detects IP addresses with repeated failed login attempts.
- Counts failed password events for each IP.
- Ignores trusted IPs using a whitelist.
- Automatically generates firewall rules for suspicious IP addresses.

### report.sh
- Analyzes failed login attempts.
- Generates a summary of targeted ports.
- Displays a formatted report in the terminal.

### timeline.sh
- Extracts timestamps from authentication logs.
- Counts failed login attempts for every hour.
- Displays an hourly attack timeline.

---

## Technologies Used

- Bash Shell
- Linux
- Shell Scripting
- grep
- sed
- awk

---

## Concepts Demonstrated

- Shell scripting
- Linux command-line tools
- Log file analysis
- Text processing
- Automation
- File handling
- Loops and conditional statements
- Pattern matching

---

## Repository Structure

```
.
├── detect.sh
├── report.sh
├── sanitize.sh
├── timeline.sh
└── README.md
```

---

## How to Run

### Make the scripts executable

```bash
chmod +x *.sh
```

### Run the sanitizer

```bash
./sanitize.sh auth.log
```

### Detect brute-force attackers

```bash
./detect.sh clean_log.csv whitelist.txt firewall_rules.sh
```

### Generate the port analysis report

```bash
./report.sh clean_log.csv
```

### Generate the hourly threat timeline

```bash
./timeline.sh clean_log.csv
```

---

## Learning Outcomes

Through this project, I gained practical experience with:

- Linux shell scripting
- Log processing and analysis
- Text manipulation using `grep`, `sed`, and `awk`
- Bash automation
- Security log analysis
- Basic intrusion detection techniques

---

## Course Information

**Course:** CS253  
**Institution:** Indian Institute of Technology Kanpur

---

## Author

**Rajeswari K**
