#!/bin/bash

# ==============================
# System Information Tool
# ==============================

# -------- Help Option --------
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
    echo "System Information Tool"
    echo
    echo "Usage:"
    echo "  ./sysinfo.sh        Run the interactive menu"
    echo "  ./sysinfo.sh -h     Display this help message"
    echo
    echo "This script allows you to view system information,"
    echo "disk usage, logged-in users, and top CPU processes."
    exit 0
fi

# -------- Functions --------
timestamp() {
    date "+Generated on: %Y-%m-%d %H:%M:%S"
}

pause() {
    echo
    read -p "Press Enter to return to the menu..."
}

# -------- Main Menu Loop --------
while true; do
    clear
    echo "=============================================="
    echo "           SYSTEM INFO TOOL"
    echo "=============================================="
    echo
    echo "Welcome, select one of the following options using the number keys:"
    echo "1: Show System Info"
    echo "2: Show Disk Usage"
    echo "3: Show Current Users"
    echo "4: Show Top Processes"
    echo "5: Exit"
    echo

    read -p "Enter your choice: " choice
    echo

    case "$choice" in
        1)
            echo "----------------------------------------------"
            echo " SYSTEM INFORMATION"
            echo "----------------------------------------------"
            timestamp
            echo
            echo "Operating System : $(uname -o)"
            echo "Hostname         : $(hostname)"
            echo "Kernel Version   : $(uname -r)"
            echo "System Uptime    : $(uptime -p)"
            pause
            ;;

        2)
            echo "----------------------------------------------"
            echo " DISK USAGE (Human Readable)"
            echo "----------------------------------------------"
            timestamp
            echo
            df -h
            pause
            ;;

        3)
            echo "----------------------------------------------"
            echo " CURRENT LOGGED-IN USERS"
            echo "----------------------------------------------"
            timestamp
            echo
            w
            pause
            ;;

        4)
            echo "----------------------------------------------"
            echo " TOP 5 CPU-INTENSIVE PROCESSES"
            echo "----------------------------------------------"
            timestamp
            echo
            printf "+------+----------+--------+------------------+\n"
            printf "| PID  | User     | CPU%%   | Command          |\n"
            printf "+------+----------+--------+------------------+\n"

            ps -eo pid,user,%cpu,comm --sort=-%cpu | head -n 6 | tail -n 5 | \
            awk '{ printf "| %-4s | %-8s | %-6s | %-16s |\n", $1, $2, $3"%", $4 }'

            printf "+------+----------+--------+------------------+\n"
            pause
            ;;

        5)
            echo "Exiting the script. Goodbye!"
            exit 0
            ;;

        *)
            echo "Invalid option. Please select a number between 1 and 5."
            pause
            ;;
    esac
done


