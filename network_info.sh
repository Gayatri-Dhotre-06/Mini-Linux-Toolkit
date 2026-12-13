# NETWORK MANAGEMENT MODULE

network_management() {

    while true
    do
        clear

        echo "===================================="
        echo "       NETWORK MANAGEMENT"
        echo "===================================="
        echo "1. Display IP Address"
        echo "2. Display Hostname"
        echo "3. Check Network Interfaces"
        echo "4. Display Routing Table"
        echo "5. Check Default Gateway"
        echo "6. Test Network Connectivity"
        echo "7. Check DNS Resolution"
        echo "8. Display DNS Configuration"
        echo "9. Check Open Network Ports"
        echo "10. Active Network Connections"
        echo "11. Check Listening Ports"
        echo "12. Network Statistics"
        echo "13. Trace Network Route"
        echo "14. Display MAC Address"
        echo "15. Test Website Connectivity"
        echo "16. Back to Main Menu"
        echo "===================================="

        read -r -p "Enter your choice: " choice

        case $choice in

            1)
                echo "----- IP ADDRESS -----"
                ip addr
                ;;

            2)
                echo "----- HOSTNAME -----"
                hostname
                ;;

            3)
                echo "----- NETWORK INTERFACES -----"
                ip link show
                ;;

            4)
                echo "----- ROUTING TABLE -----"
                ip route
                ;;

            5)
                echo "----- DEFAULT GATEWAY -----"
                ip route | grep default
                ;;

            6)
                read -r -p "Enter IP or website: " target
                ping -c 4 "$target"
                ;;

            7)
                read -r -p "Enter domain name: " domain
                getent hosts "$domain"
                ;;

            8)
                echo "----- DNS CONFIGURATION -----"
                cat /etc/resolv.conf
                ;;

            9)
                echo "----- OPEN NETWORK PORTS -----"
                ss -tuln
                ;;

            10)
                echo "----- ACTIVE CONNECTIONS -----"
                ss -tun
                ;;

            11)
                echo "----- LISTENING PORTS -----"
                ss -tuln | grep LISTEN
                ;;

            12)
                echo "----- NETWORK STATISTICS -----"
                ip -s link
                ;;

            13)
                read -r -p "Enter domain or IP: " target
                traceroute "$target"
                ;;

            14)
                echo "----- MAC ADDRESS -----"
                ip link show | grep link/ether
                ;;

            15)
                read -r -p "Enter website (example.com): " website
                curl -I --max-time 10 "https://$website"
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
