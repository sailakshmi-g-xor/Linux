echo "======== User Creation ========"

if [ "$EUID" -ne 0 ]; then
	echo "Please run this script with sudo"
	exit 1
fi

read -rp "Enter username: " username

if [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
	echo "Invalid username."
	exit 1
fi

if id "$username" &>/dev/null; then 
	echo "User $username already exists."
	exit 1
fi

if useradd -m -s /bin/bash "$username"; then
	echo "User $username created successfully."
	echo "Set password for the user:"
	if passwd "$username"; then
		echo "Password configured successfully."
	else
		echo "User created, but password setup failed."
		exit 1
	fi

	echo "----- User Details -----"
	id "$username"
	
	echo "----- Home Directory -----"
	ls -ld "/home/$username"
else
	echo "User creation failed."
	exit 1
fi
