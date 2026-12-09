#!/bin/bash
# Author: Rohan Tomar (2601420022)

echo "========================================"
echo "Name: Rohan Tomar | Roll No: 2601420022 | Date: $(date)"
echo "========================================"
echo "CPU Info:"
lscpu | grep -E "Model name|CPU\(s\):"
echo "----------------------------------------"
echo "Memory Usage:"
free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}'
echo "----------------------------------------"
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "========================================"
echo "Report generated successfully."
