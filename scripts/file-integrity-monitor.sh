#!/bin/bash
set -o pipefail

# File Integrity Monitor
# Project 2 - Cybersecurity Home Lab

TARGET_DIR="test-files"
BASELINE="baseline/baseline.txt"
CURRENT_SCAN="logs/current-scan.txt"
LOG_FILE="logs/monitor.log"

# Generate a fresh scan
scan_files() { if [[ ! -d "$TARGET_DIR" ]]; then
                   echo "ERROR: Target directory does not exist."
                   return 1
               fi

               if [[ ! -f "$BASELINE" ]]; then
                   echo "ERROR: Baseline file does not exist."
                   return 1
               fi
    find "$TARGET_DIR" -type f -print0 |
        sort -z |
        xargs -0 -r sha256sum > "$CURRENT_SCAN"
}

# Compare the baseline with the latest scan
compare_files() {

    declare -A old_hashes
    declare -A new_hashes

    local old_file new_file old_hash new_hash

    # Load original baseline
    while read -r old_hash old_file; do
        old_hashes["$old_file"]="$old_hash"
    done < "$BASELINE"

    # Load latest scan
    while read -r new_hash new_file; do
        new_hashes["$new_file"]="$new_hash"
    done < "$CURRENT_SCAN"

    echo "===== FILE INTEGRITY REPORT ====="
    echo "Scan date: $(date)" | tee -a "$LOG_FILE"

    # Detect added and modified files
    for new_file in "${!new_hashes[@]}"; do

        if [[ ! -v "old_hashes[$new_file]" ]]; then
            echo "[ADDED] $new_file" | tee -a "$LOG_FILE"

        elif [[ "${old_hashes[$new_file]}" != "${new_hashes[$new_file]}" ]]; then
            echo "[MODIFIED] $new_file" | tee -a "$LOG_FILE"
        fi
     done

     # Detect removed files
     for old_file in "${!old_hashes[@]}"; do

         if [[ ! -v  "new_hashes[$old_file]" ]]; then
             echo "[REMOVED] $old_file" | tee -a "$LOG_FILE"
         fi
     done
}

# Run the monitor
if ! scan_files; then
    echo "ERROR: Scanning failed. Monitor stopped."
    exit 2
fi

compare_files
