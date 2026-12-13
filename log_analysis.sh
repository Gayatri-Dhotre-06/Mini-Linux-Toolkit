# LOG ANALYSIS MODULE

log_analysis() {

    while true
    do
        clear

        echo "===================================="
        echo "          LOG ANALYSIS"
        echo "===================================="
        echo "1. View System Logs"
        echo "2. View Authentication Logs"
        echo "3. View Kernel Logs"
        echo "4. View Boot Logs"
        echo "5. View Recent Logs"
        echo "6. View Live Logs"
        echo "7. Search for Errors"
        echo "8. Search for Warnings"
        echo "9. Search Logs by Keyword"
        echo "10. Check Failed Login Attempts"
        echo "11. View SSH Logs"
        echo "12. View Service Logs"
        echo "13. Check Log File Size"
        echo "14. Display Available Log Files"
        echo "15. Generate Log Report"
        echo "16. Back to Main Menu"
        echo "===================================="

        read -r -p "Enter your choice: " choice

        case $choice in

            1)
                echo "----- SYSTEM LOGS -----"
                sudo journalctl -n 50 --no-pager
                ;;

            2)
                echo "----- AUTHENTICATION LOGS -----"

                if [[ -f /var/log/auth.log ]]; then
                    sudo tail -n 50 /var/log/auth.log
                else
                    sudo journalctl -u ssh -n 50 --no-pager
                fi
                ;;

            3)
                echo "----- KERNEL LOGS -----"
                sudo dmesg | tail -n 50
                ;;

            4)
                echo "----- BOOT LOGS -----"
                sudo journalctl -b -n 50 --no-pager
                ;;

            5)
                echo "----- RECENT SYSTEM LOGS -----"
                sudo journalctl -n 100 --no-pager
                ;;

            6)
                echo "----- LIVE LOG MONITORING -----"
                echo "Press Ctrl+C to stop monitoring."
                sudo journalctl -f
                ;;

            7)
                echo "----- ERROR LOGS -----"
                sudo journalctl -p err -n 50 --no-pager
                ;;

            8)
                echo "----- WARNING LOGS -----"
                sudo journalctl -p warning -n 50 --no-pager
                ;;

            9)
                read -r -p "Enter keyword: " keyword

                if [[ -n "$keyword" ]]; then
                    sudo journalctl --no-pager | grep -i -- "$keyword" | tail -n 50
                else
                    echo "Keyword cannot be empty."
                fi
                ;;

            10)
                echo "----- FAILED LOGIN ATTEMPTS -----"

                if [[ -f /var/log/auth.log ]]; then
                    sudo grep -i "failed" /var/log/auth.log | tail -n 30
                else
                    sudo journalctl --no-pager | grep -i "failed password" | tail -n 30
                fi
                ;;

            11)
                echo "----- SSH LOGS -----"
                sudo journalctl -u ssh -n 50 --no-pager
                ;;

            12)
                read -r -p "Enter service name: " service
                sudo journalctl -u "$service" -n 50 --no-pager
                ;;

            13)
                echo "----- LOG FILE SIZES -----"
                sudo du -sh /var/log/* 2>/dev/null
                ;;

            14)
                echo "----- AVAILABLE LOG FILES -----"
                sudo find /var/log -type f
                ;;

            15)
                report="log_report_$(date +%Y%m%d_%H%M%S).txt"

                {
                    echo "================================"
                    echo "       LOG ANALYSIS REPORT"
                    echo "================================"
                    echo ""
                    echo "Generated on:"
                    date

                    echo ""
                    echo "SYSTEM LOGS:"
                    sudo journalctl -n 30 --no-pager

                    echo ""
                    echo "ERROR LOGS:"
                    sudo journalctl -p err -n 30 --no-pager

                    echo ""
                    echo "WARNING LOGS:"
                    sudo journalctl -p warning -n 30 --no-pager

                    echo ""
                    echo "FAILED LOGIN ATTEMPTS:"
                    if [[ -f /var/log/auth.log ]]; then
                        sudo grep -i "failed" /var/log/auth.log | tail -n 20
                    else
                        sudo journalctl --no-pager | grep -i "failed password" | tail -n 20
                    fi

                    echo ""
                    echo "LOG FILE SIZES:"
                    sudo du -sh /var/log/* 2>/dev/null

                } > "$report"

                echo "Log report generated successfully!"
                echo "File: $report"
                ;;

            16)
                break
                ;;

            *)
                echo "Invalid choice!"
                ;;

        esac

        echo ""
        read -r -p "Press Enter to continue..."

    done
}
