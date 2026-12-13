
# RESOURCE MONITORING MODULE

resource_monitoring() {

    while true
    do
        clear

        echo "=========================================="
        echo "          RESOURCE MONITORING"
        echo "=========================================="
        echo "1. CPU Usage"
        echo "2. Memory Usage"
        echo "3. Disk Usage"
        echo "4. Disk I/O"
        echo "5. System Load Average"
        echo "6. Top CPU Processes"
        echo "7. Top Memory Processes"
        echo "8. Process Count"
        echo "9. Process Details"
        echo "10. Real-time Monitoring"
        echo "11. Memory Statistics"
        echo "12. Virtual Memory Statistics"
        echo "13. Swap Usage"
        echo "14. Filesystem Inodes"
        echo "15. Network Statistics"
        echo "16. Resource Summary"
        echo "17. Generate Resource Report"
        echo "18. Back to Main Menu"
        echo "=========================================="

        read -r -p "Enter your choice: " choice

        case $choice in

            1)
                echo "----- CPU USAGE -----"

                awk '/^cpu / {
                    idle=$5
                    total=0
                    for(i=2;i<=NF;i++) total+=$i
                    print idle, total
                }' /proc/stat > /tmp/cpu_before

                sleep 1

                awk '
                NR==FNR {
                    idle1=$1
                    total1=$2
                    next
                }
                /^cpu / {
                    idle2=$5
                    total2=0
                    for(i=2;i<=NF;i++) total2+=$i

                    usage=100*(1-(idle2-idle1)/(total2-total1))
                    printf "CPU Utilization: %.2f%%\n", usage
                }' /tmp/cpu_before /proc/stat

                rm -f /tmp/cpu_before
                echo ""
                lscpu | grep -E "CPU\(s\)|Model name"
                ;;

            2)
                echo "----- MEMORY USAGE -----"
                free -h
                echo ""
                free -m
                ;;

            3)
                echo "----- DISK USAGE -----"
                df -hT
                echo ""
                echo "Largest Directories in Root:"
                sudo du -xhd1 / 2>/dev/null | sort -hr | head -n 10
                ;;

            4)
                echo "----- DISK I/O -----"

                if command -v iostat >/dev/null 2>&1; then
                    iostat -xz 1 2
                else
                    echo "iostat is not installed."
                    echo "Install using: sudo apt install sysstat"
                    echo ""
                    cat /proc/diskstats
                fi
                ;;

            5)
                echo "----- SYSTEM LOAD AVERAGE -----"
                uptime
                echo ""
                cat /proc/loadavg
                ;;

            6)
                echo "----- TOP CPU CONSUMING PROCESSES -----"
                ps -eo pid,ppid,user,%cpu,%mem,stat,comm \
                    --sort=-%cpu | head -n 11
                ;;

            7)
                echo "----- TOP MEMORY CONSUMING PROCESSES -----"
                ps -eo pid,ppid,user,%mem,%cpu,rss,comm \
                    --sort=-%mem | head -n 11
                ;;

            8)
                echo "----- PROCESS COUNT -----"
                echo "Total Processes:"
                ps -e --no-headers | wc -l

                echo ""
                echo "Running Processes:"
                ps -e -o stat= | grep -c '^R'

                echo ""
                echo "Sleeping Processes:"
                ps -e -o stat= | grep -c '^S'
                ;;

            9)
                read -r -p "Enter Process ID (PID): " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    echo "----- PROCESS DETAILS -----"
                    ps -p "$pid" -o pid,ppid,user,stat,%cpu,%mem,etime,cmd
                else
                    echo "Invalid PID or process does not exist."
                fi
                ;;

            10)
                echo "----- REAL-TIME SYSTEM MONITORING -----"
                echo "Press q to exit top."
                top
                ;;

            11)
                echo "----- MEMORY STATISTICS -----"
                grep -E 'MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree' /proc/meminfo
                ;;

            12)
                echo "----- VIRTUAL MEMORY STATISTICS -----"
                vmstat 1 5
                ;;

            13)
                echo "----- SWAP USAGE -----"
                free -h
                echo ""
                swapon --show
                ;;

            14)
                echo "----- FILESYSTEM INODE USAGE -----"
                df -i
                ;;

            15)
                echo "----- NETWORK STATISTICS -----"
                ip -s link
                echo ""
                echo "Network Connections:"
                ss -s
                ;;

            16)
                echo "=========================================="
                echo "             RESOURCE SUMMARY"
                echo "=========================================="

                echo ""
                echo "CPU LOAD:"
                uptime

                echo ""
                echo "MEMORY:"
                free -h

                echo ""
                echo "DISK:"
                df -hT

                echo ""
                echo "TOP CPU PROCESSES:"
                ps -eo pid,%cpu,%mem,comm \
                    --sort=-%cpu | head -n 6

                echo ""
                echo "SWAP:"
                swapon --show

                echo ""
                echo "NETWORK:"
                ip -brief address
                ;;

            17)
                report="resource_report_$(date +%Y%m%d_%H%M%S).txt"

                {
                    echo "=========================================="
                    echo "         RESOURCE MONITORING REPORT"
                    echo "=========================================="

                    echo ""
                    echo "Report Generated:"
                    date

                    echo ""
                    echo "HOSTNAME:"
                    hostname

                    echo ""
                    echo "CPU LOAD:"
                    uptime

                    echo ""
                    echo "CPU INFORMATION:"
                    lscpu

                    echo ""
                    echo "MEMORY INFORMATION:"
                    free -h

                    echo ""
                    echo "DISK USAGE:"
                    df -hT

                    echo ""
                    echo "INODE USAGE:"
                    df -i

                    echo ""
                    echo "TOP CPU PROCESSES:"
                    ps -eo pid,user,%cpu,%mem,comm \
                        --sort=-%cpu | head -n 11

                    echo ""
                    echo "TOP MEMORY PROCESSES:"
                    ps -eo pid,user,%mem,%cpu,comm \
                        --sort=-%mem | head -n 11

                    echo ""
                    echo "SWAP INFORMATION:"
                    swapon --show

                    echo ""
                    echo "NETWORK STATISTICS:"
                    ip -s link

                    echo ""
                    echo "PROCESS COUNT:"
                    ps -e --no-headers | wc -l

                    echo ""
                    echo "=========================================="
                    echo "           END OF REPORT"
                    echo "=========================================="

                } > "$report"

                echo "Resource report generated successfully!"
                echo "Report Name: $report"
                echo "Location: $(pwd)"
                ;;

            18)
                break
                ;;

            *)
                echo "Invalid choice! Please try again."
                ;;

        esac

        echo ""
        read -r -p "Press Enter to continue..."
    done
}
