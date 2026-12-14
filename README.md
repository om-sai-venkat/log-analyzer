# Log Analyzer

A lightweight Linux tool that scans system or application log files to quickly highlight errors, warnings, and key events.

## Why Use This?
Reading through thousands of lines of raw logs manually is slow and tedious. This project automates the process so anyone can spot critical issues in seconds.

## Features
* **Error & Warning Detection:** Automatically filters out noise and flags `ERROR`, `CRITICAL`, or `WARNING` entries.
* **Summary Report:** Counts total occurrences of each issue type for quick troubleshooting.
* **Easy to Run:** Works directly from the Linux terminal with minimal setup.

## Prerequisites
* A Linux environment (e.g., Ubuntu, Linux Mint, or WSL)
* [Insert requirement, e.g., Bash / Python 3.x]

## How to Use
1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd log-analyzer
   ```

2. **Make the script executable** *(skip if using Python)*:
   ```bash
   chmod +x [your-script-name.sh]
   ```

3. **Run the analyzer on a log file:**
   ```bash
   ./[your-script-name.sh] /var/log/syslog
   ```
   *(If using Python, replace with: `python3 [your-script-name.py] /var/log/syslog`)*

## Example Output
```text
--- Log Analysis Summary ---
Total Lines Scanned: 1,420
Errors Found: 3
Warnings Found: 12
```

## Project Structure
* `[your-script-name]` — Main script that parses and summarizes log files.
* `README.md` — Project documentation.
