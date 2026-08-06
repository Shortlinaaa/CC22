#!/bin/bash

# Define report file
REPORT_FILE="daily_report.log"

{
    echo "=========================================="
    echo "       SYSTEM MONITORING REPORT           "
    echo "=========================================="
    echo "Date: $(date)"
    echo "Current User: $(whoami)"
    echo "------------------------------------------"
    echo "Root Filesystem Usage (/):"
    df -h /
    echo "------------------------------------------"
    echo "Memory Usage (Free/Total):"
    free -m
    echo "=========================================="
    echo ""
} | tee -a "$REPORT_FILE"
