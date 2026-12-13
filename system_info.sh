system_information() {

  while true
  do

    clear

    echo "=========================================="
        echo "          SYSTEM INFORMATION"
        echo "=========================================="
        echo "1. Hostname Information"
        echo "2. Operating System Information"
        echo "3. Kernel Version"
        echo "4. System Architecture"
        echo "5. System Uptime"
        echo "6. Current Date and Time"
        echo "7. Logged-in Users"
        echo "8. Last Login Information"
        echo "9. System Boot Time"
        echo "10. Running Processes"
        echo "11. CPU Information"
        echo "12. Memory Information"
        echo "13. Disk Information"
        echo "14. IP Address Information"
        echo "15. Network Interface Information"
        echo "16. DNS Configuration"
        echo "17. System Load Average"
        echo "18. Back to Main Menu"
        echo "=========================================="

    read -p "Enter your choice: " choice

    case $choice in

      1)
          echo "----HOST INFORMATION----"
          hostname
          hostnamectl 2> /dev/null
          ;;

      2)
                echo "----- OPERATING SYSTEM -----"
                cat /etc/os-release
                ;;

            3)
                echo "----- KERNEL VERSION -----"
                uname -r
                uname -a
                ;;

            4)
                echo "----- SYSTEM ARCHITECTURE -----"
                uname -m
                lscpu | grep -E "Architecture|CPU op-mode"
                ;;

            5)
                echo "----- SYSTEM UPTIME -----"
                uptime -p
                uptime -s
                ;;

            6)
                echo "----- CURRENT DATE AND TIME -----"
                date
                timedatectl 2>/dev/null
                ;;

            7)
                echo "----- LOGGED-IN USERS -----"
                who
                echo ""
                echo "Currently logged-in user:"
                whoami
                ;;

            8)
                echo "----- LAST LOGIN INFORMATION -----"
                last -n 10
                ;;

            9)
                echo "----- SYSTEM BOOT TIME -----"
                who -b
                ;;

            10)
                echo "----- RUNNING PROCESSES -----"
                ps aux --sort=-%cpu | head -n 11
                echo ""
                echo "Total process count:"
                ps -e --no-headers | wc -l
                ;;

            11)
                echo "----- CPU INFORMATION -----"
                lscpu
                ;;

            12)
                echo "----- MEMORY INFORMATION -----"
                free -h
                ;;

            13)
                echo "----- DISK INFORMATION -----"
                df -hT
                echo ""
                echo "Block Devices:"
                lsblk
                ;;

            14)
                echo "----- IP ADDRESS INFORMATION -----"
                ip -brief address
                echo ""
                echo "Default Gateway:"
                ip route | grep default
                ;;

            15)
                echo "----- NETWORK INTERFACES -----"
                ip link show
                ;;

            16)
                echo "----- DNS CONFIGURATION -----"
                cat /etc/resolv.conf
                ;;

            17)
                echo "----- SYSTEM LOAD AVERAGE -----"
                uptime
                echo ""
                cat /proc/loadavg
                ;;

            18)
                break
                ;;

            *)
                echo "Invalid choice! Please try again."
                ;;
        esac

        echo ""
        read -p "Press Enter to continue..."
    done
    
}
