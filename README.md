Bash File Integrity Monitor

~~~Project Overview

A defensive cybersecurity project built with Bash scripting

This tool monitors files in a specified directory using SHA-256 checksums. It compares the current state of files against a previously created baseline and reports detected changes



~~~Features

-- Generates SHA-256 file hashes.
-- Creates a baseline of monitored files.
-- Detects added files.
-- Detects modified files.
-- Detects removed files.
-- Records scan reports in a log file.
-- Includes basic error handling


~~~Technologies Used

-- Bash
-- Linux
-- SHA-256
-- GNU Coreutils
-- Git


~~~Project Structure

file-integrity-monitor/
|__baseline/
|__logs/
|__scripts/
|  |__file-integrity-monitor.sh
|__test-files/
|__README.md


~~~How It Works

-- Files in the target directory are scanned.
-- SHA-256 checksums are calculated.
-- Current checksums are compared with the saved baseline.
-- Differences are reported as added, modified, or removed files.
-- Scan reports are recorded in the log.


~~~Security Purpose

File integrity monitoring can help identify unexpected changes to important files. It is a useful defensive technique in system administration and cybersecurity monitoring.


~~~Learning Outcomes

Through this project, I practised:
-- Bash functions and scripting.
-- SHA-256 hashing.
-- Linux file management.
-- File handling and filename safety.
-- Error handling and exit codes.
-- Logging
-- Git version control.


~~~Project Scope

This is a learning project for monitoring regular files in a test directory. It is not a replacement for a production-grade file integrity monitoring system. 
