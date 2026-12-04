
#!/bin/bash

# Linux Administration Toolkit
# Author: Gayatri Dhotre

clear

echo "========================================"
echo "       LINUX ADMINISTRATION TOOLKIT"
echo "========================================"

echo "1. System Information"
echo "2. CPU and Memory Monitoring"
echo "3. Disk Usage Monitoring"
echo "4. User Management"
echo "5. File Management"
echo "6. Backup Automation"
echo "7. Log Analysis"
echo "8. Process Management"
echo "9. Network Information"
echo "10. Service Management"
echo "11. System Health Report"
echo "12. Exit"

echo "========================================"

read -p "Enter your choice: " choice

case $choice in
    1)
        echo "System Information Selected"
        ;;
    2)
        echo "CPU and Memory Monitoring Selected"
        ;;
    3)
        echo "Disk Monitoring Selected"
        ;;
    4)
        echo "User Management Selected"
        ;;
    5)
        echo "File Management Selected"
        ;;
    6)
        echo "Backup Automation Selected"
        ;;
    7)
        echo "Log Analysis Selected"
        ;;
    8)
        echo "Process Management Selected"
        ;;
    9)
        echo "Network Information Selected"
        ;;
    10)
        echo "Service Management Selected"
        ;;
    11)
        echo "System Health Report Selected"
        ;;
    12)
        echo "Exiting Linux Toolkit..."
        exit 0
        ;;
    *)
        echo "Invalid choice! Please try again."
        ;;
esac

