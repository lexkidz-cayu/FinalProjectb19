#!/bin/bash

LOGFILE="/var/log/system_maintenance.log"

# a. Create the logfile (overwrites if it already exists for a fresh run)
touch "$LOGFILE"

# b. Update the system package repository and log stdout + stderr
echo "--- Updating package repository ---" >> "$LOGFILE"
apt-get update >> "$LOGFILE" 2>&1

# c. Install nginx, htop, and curl and log stdout + stderr
echo "--- Installing nginx, htop, and curl ---" >> "$LOGFILE"
apt-get install -y nginx htop curl >> "$LOGFILE" 2>&1

# d. Enable and start nginx and log stdout + stderr
echo "--- Enabling and starting nginx ---" >> "$LOGFILE"
systemctl enable --now nginx >> "$LOGFILE" 2>&1

# e. Delay for 30 seconds
sleep 30

# f. Append "End of Run" to the logfile
echo "End of Run" >> "$LOGFILE"
