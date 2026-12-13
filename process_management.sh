# PROCESS MANAGEMENT MODULE

process_management() {

    while true
    do
        clear

        echo "=========================================="
        echo "           PROCESS MANAGEMENT"
        echo "=========================================="
        echo "1. List All Processes"
        echo "2. View Running Processes"
        echo "3. View Process by PID"
        echo "4. Search Process by Name"
        echo "5. Display Top CPU Processes"
        echo "6. Display Top Memory Processes"
        echo "7. View Process Tree"
        echo "8. Check Process Status"
        echo "9. Terminate Process"
        echo "10. Force Kill Process"
        echo "11. Kill Process by Name"
        echo "12. Change Process Priority"
        echo "13. Start Process with Priority"
        echo "14. List Background Jobs"
        echo "15. Move Job to Background"
        echo "16. Bring Job to Foreground"
        echo "17. Display Process Count"
        echo "18. View Process Open Files"
        echo "19. Monitor Process in Real Time"
        echo "20. Back to Main Menu"
        echo "=========================================="

        read -r -p "Enter your choice: " choice

        case $choice in

            1)
                echo "----- ALL PROCESSES -----"
                ps -ef
                ;;

            2)
                echo "----- RUNNING PROCESSES -----"
                ps -eo pid,ppid,user,stat,%cpu,%mem,comm |
                awk 'NR==1 || $5+0 > 0'
                ;;

            3)
                read -r -p "Enter Process ID (PID): " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    echo "----- PROCESS DETAILS -----"
                    ps -p "$pid" -o pid,ppid,user,stat,%cpu,%mem,etime,cmd
                else
                    echo "Invalid PID or process not found."
                fi
                ;;

            4)
                read -r -p "Enter process name: " pname

                if [[ -n "$pname" ]]; then
                    pgrep -a -f -- "$pname" ||
                    echo "No matching process found."
                else
                    echo "Process name cannot be empty."
                fi
                ;;

            5)
                echo "----- TOP CPU PROCESSES -----"
                ps -eo pid,user,%cpu,%mem,comm \
                    --sort=-%cpu | head -n 11
                ;;

            6)
                echo "----- TOP MEMORY PROCESSES -----"
                ps -eo pid,user,%mem,%cpu,rss,comm \
                    --sort=-%mem | head -n 11
                ;;

            7)
                echo "----- PROCESS TREE -----"
                pstree -p 2>/dev/null || ps -ef --forest
                ;;

            8)
                read -r -p "Enter PID: " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    echo "----- PROCESS STATUS -----"
                    ps -p "$pid" -o pid,stat,etime,cmd
                    grep -E '^(Name|State|Pid|PPid|Threads):' "/proc/$pid/status"
                else
                    echo "Process not found."
                fi
                ;;

            9)
                read -r -p "Enter PID to terminate: " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    read -r -p "Confirm termination? (y/n): " confirm

                    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                        if kill -TERM "$pid"; then
                            echo "Termination signal sent."
                        else
                            echo "Unable to terminate process."
                        fi
                    else
                        echo "Operation cancelled."
                    fi
                else
                    echo "Invalid PID or process not found."
                fi
                ;;

            10)
                read -r -p "Enter PID to force kill: " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    read -r -p "Force kill this process? (y/n): " confirm

                    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                        if sudo kill -KILL "$pid"; then
                            echo "SIGKILL signal sent."
                        else
                            echo "Unable to kill process."
                        fi
                    else
                        echo "Operation cancelled."
                    fi
                else
                    echo "Invalid PID or process not found."
                fi
                ;;

            11)
                read -r -p "Enter exact process name: " pname

                if [[ -n "$pname" ]]; then
                    pgrep -x "$pname" >/dev/null

                    if [[ $? -eq 0 ]]; then
                        echo "Matching processes:"
                        pgrep -a -x "$pname"
                        read -r -p "Terminate these processes? (y/n): " confirm

                        if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
                            pkill -TERM -x "$pname"
                            echo "Termination signal sent."
                        fi
                    else
                        echo "Process not found."
                    fi
                else
                    echo "Process name cannot be empty."
                fi
                ;;

            12)
                read -r -p "Enter PID: " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    read -r -p "Enter new priority (-20 to 19): " priority

                    if [[ "$priority" =~ ^-?[0-9]+$ ]] &&
                       (( priority >= -20 && priority <= 19 )); then
                        sudo renice -n "$priority" -p "$pid"
                    else
                        echo "Invalid priority. Use -20 to 19."
                    fi
                else
                    echo "Process not found."
                fi
                ;;

            13)
                read -r -p "Enter nice value (-20 to 19): " priority
                read -r -p "Enter command to execute: " command

                if [[ "$priority" =~ ^-?[0-9]+$ ]] &&
                   (( priority >= -20 && priority <= 19 )) &&
                   [[ -n "$command" ]]; then
                    echo "Starting process..."
                    nice -n "$priority" bash -c "$command"
                else
                    echo "Invalid priority or command."
                fi
                ;;

            14)
                echo "----- BACKGROUND JOBS -----"
                jobs -l
                ;;

            15)
                read -r -p "Enter Job ID (example: 1): " jobid

                if [[ "$jobid" =~ ^[0-9]+$ ]]; then
                    bg "%$jobid"
                else
                    echo "Invalid job ID."
                fi
                ;;

            16)
                read -r -p "Enter Job ID (example: 1): " jobid

                if [[ "$jobid" =~ ^[0-9]+$ ]]; then
                    fg "%$jobid"
                else
                    echo "Invalid job ID."
                fi
                ;;

            17)
                echo "----- PROCESS COUNT -----"

                echo "Total Processes:"
                ps -e --no-headers | wc -l

                echo ""
                echo "Running Processes:"
                ps -e -o stat= | grep -c '^R'

                echo ""
                echo "Sleeping Processes:"
                ps -e -o stat= | grep -c '^S'

                echo ""
                echo "Zombie Processes:"
                ps -e -o stat= | grep -c '^Z'
                ;;

            18)
                read -r -p "Enter PID: " pid

                if [[ "$pid" =~ ^[0-9]+$ ]] && [[ -d "/proc/$pid" ]]; then
                    echo "----- OPEN FILES -----"
                    sudo lsof -p "$pid" 2>/dev/null ||
                    echo "lsof unavailable or no accessible open files."
                else
                    echo "Process not found."
                fi
                ;;

            19)
                echo "----- REAL-TIME PROCESS MONITORING -----"
                echo "Press q to exit."
                top
                ;;

            20)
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
