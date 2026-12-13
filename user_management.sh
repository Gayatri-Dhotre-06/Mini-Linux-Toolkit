
# User Management Module

user_management() {

    while true
    do
        clear

        echo "========================================"
        echo "          USER MANAGEMENT"
        echo "========================================"
        echo "1. Create User"
        echo "2. Delete User"
        echo "3. Change User Password"
        echo "4. Create Group"
        echo "5. Delete Group"
        echo "6. Add User to Group"
        echo "7. Remove User from Group"
        echo "8. Display User Information"
        echo "9. List All Users"
        echo "10. List All Groups"
        echo "11. Check User Login Status"
        echo "12. Lock User Account"
        echo "13. Unlock User Account"
        echo "14. Back to Main Menu"
        echo "========================================"

        read -p "Enter your choice: " choice

        case $choice in

            1)
                read -p "Enter username: " username

                if id "$username" &>/dev/null; then
                    echo "User already exists!"
                else
                    sudo useradd -m "$username"
                    echo "User $username created successfully."
                fi
                ;;

            2)
                read -p "Enter username to delete: " username

                if id "$username" &>/dev/null; then
                    sudo userdel -r "$username"
                    echo "User deleted successfully."
                else
                    echo "User does not exist!"
                fi
                ;;

            3)
                read -p "Enter username: " username

                if id "$username" &>/dev/null; then
                    sudo passwd "$username"
                else
                    echo "User does not exist!"
                fi
                ;;

            4)
                read -p "Enter group name: " groupname

                if getent group "$groupname" >/dev/null; then
                    echo "Group already exists!"
                else
                    sudo groupadd "$groupname"
                    echo "Group created successfully."
                fi
                ;;

            5)
                read -p "Enter group name to delete: " groupname

                if getent group "$groupname" >/dev/null; then
                    sudo groupdel "$groupname"
                    echo "Group deleted successfully."
                else
                    echo "Group does not exist!"
                fi
                ;;

            6)
                read -p "Enter username: " username
                read -p "Enter group name: " groupname

                if id "$username" &>/dev/null && getent group "$groupname" >/dev/null; then
                    sudo usermod -aG "$groupname" "$username"
                    echo "User added to group successfully."
                else
                    echo "User or group does not exist!"
                fi
                ;;

            7)
                read -p "Enter username: " username
                read -p "Enter group name: " groupname

                if id "$username" &>/dev/null && getent group "$groupname" >/dev/null; then
                    sudo gpasswd -d "$username" "$groupname"
                else
                    echo "User or group does not exist!"
                fi
                ;;

            8)
                read -p "Enter username: " username

                if id "$username" &>/dev/null; then
                    id "$username"
                    finger "$username" 2>/dev/null || getent passwd "$username"
                else
                    echo "User does not exist!"
                fi
                ;;

            9)
                echo "System Users:"
                cut -d: -f1 /etc/passwd
                ;;

            10)
                echo "System Groups:"
                cut -d: -f1 /etc/group
                ;;

            11)
                read -p "Enter username: " username

                if id "$username" &>/dev/null; then
                    who | grep -w "$username" || echo "User is not currently logged in."
                else
                    echo "User does not exist!"
                fi
                ;;

            12)
                read -p "Enter username to lock: " username

                if id "$username" &>/dev/null; then
                    sudo passwd -l "$username"
                    echo "Account locked."
                else
                    echo "User does not exist!"
                fi
                ;;

            13)
                read -p "Enter username to unlock: " username

                if id "$username" &>/dev/null; then
                    sudo passwd -u "$username"
                    echo "Account unlocked."
                else
                    echo "User does not exist!"
                fi
                ;;

            14)
                break
                ;;

            *)
                echo "Invalid choice! Try again."
                ;;
        esac

        echo ""
        read -p "Press Enter to continue..."
    done
}
