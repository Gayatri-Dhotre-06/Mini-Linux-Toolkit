# SERVICE MANAGEMENT MODULE

service_management() {

    while true
    do
        clear

        echo "=========================================="
        echo "           SERVICE MANAGEMENT"
        echo "=========================================="
        echo "1. List All Services"
        echo "2. List Running Services"
        echo "3. List Failed Services"
        echo "4. Check Service Status"
        echo "5. Start a Service"
        echo "6. Stop a Service"
        echo "7. Restart a Service"
        echo "8. Reload a Service"
        echo "9. Enable a Service"
        echo "10. Disable a Service"
        echo "11. Check if Service is Enabled"
        echo "12. View Service Logs"
        echo "13. View Recent System Logs"
        echo "14. List Active Services"
        echo "15. Show Service Dependencies"
        echo "16. Back to Main Menu"
        echo "=========================================="

        read -p "Enter your choice: " choice

        case $choice in

            1)
                echo "----- ALL SERVICES -----"
                systemctl list-units --type=service --all
                ;;

            2)
                echo "----- RUNNING SERVICES -----"
                systemctl list-units --type=service --state=running
                ;;

            3)
                echo "----- FAILED SERVICES -----"
                systemctl --failed --type=service
                ;;

            4)
                read -p "Enter service name: " service

                if systemctl status "$service" --no-pager; then
                    :
                else
                    echo "Unable to retrieve service status."
                fi
                ;;

            5)
                read -p "Enter service name to start: " service

                if sudo systemctl start "$service"; then
                    echo "Service started successfully."
                else
                    echo "Failed to start service."
                fi
                ;;

            6)
                read -p "Enter service name to stop: " service

                if sudo systemctl stop "$service"; then
                    echo "Service stopped successfully."
                else
                    echo "Failed to stop service."
                fi
                ;;

            7)
                read -p "Enter service name to restart: " service

                if sudo systemctl restart "$service"; then
                    echo "Service restarted successfully."
                else
                    echo "Failed to restart service."
                fi
                ;;

            8)
                read -p "Enter service name to reload: " service

                if sudo systemctl reload "$service"; then
                    echo "Service reloaded successfully."
                else
                    echo "Reload failed. Check whether the service supports reload."
                fi
                ;;

            9)
                read -p "Enter service name to enable: " service

                if sudo systemctl enable "$service"; then
                    echo "Service enabled at boot."
                else
                    echo "Failed to enable service."
                fi
                ;;

            10)
                read -p "Enter service name to disable: " service

                if sudo systemctl disable "$service"; then
                    echo "Service disabled at boot."
                else
                    echo "Failed to disable service."
                fi
                ;;

            11)
                read -p "Enter service name: " service

                systemctl is-enabled "$service"
                ;;

            12)
                read -p "Enter service name: " service

                echo "----- SERVICE LOGS -----"
                sudo journalctl -u "$service" -n 50 --no-pager
                ;;

            13)
                echo "----- RECENT SYSTEM LOGS -----"
                sudo journalctl -n 50 --no-pager
                ;;

            14)
                echo "----- ACTIVE SERVICES -----"
                systemctl list-units --type=service --state=active
                ;;

            15)
                read -p "Enter service name: " service

                echo "----- SERVICE DEPENDENCIES -----"
                systemctl list-dependencies "$service"
                ;;

            16)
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
