#!/bin/bash

# ============================================
# Azure Resource Monitoring Tool
# Author : Saurabh
# Version : 1.0
# ============================================

set -x

mkdir -p logs reports

REPORT_DATE=$(date +%F-%H-%M-%S)

GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
BLUE="\e[34m"
RESET="\e[0m"

# ============================================
# Banner Function
# ============================================

show_banner() {

    echo -e "${BLUE}"
    echo "=================================================="
    echo "        AZURE RESOURCE MONITORING TOOL            "
    echo "=================================================="
    echo -e "${RESET}"
}

# ============================================
# Azure Login Check
# ============================================

check_azure_login() {

    az account show > /dev/null 2>&1

    if [ $? -ne 0 ]
    then
        echo -e "${RED}Please login to Azure first${RESET}"
        echo "Run: az login"
        exit 1
    fi
}

# ============================================
# Show Account Details
# ============================================

show_account_details() {

    echo -e "${YELLOW}Azure Account Details:${RESET}"

    az account show --output table

    echo ""
}

# ============================================
# Show Resource Groups
# ============================================

show_resource_groups() {

    echo -e "${YELLOW}Azure Resource Groups:${RESET}"

    az group list --output table

    echo ""
}

# ============================================
# Show Virtual Machines
# ============================================

show_virtual_machines() {

    echo -e "${YELLOW}Azure Virtual Machines:${RESET}"

    az vm list --output table

    echo ""
}

# ============================================
# Show VM Status
# ============================================

show_vm_status() {

    echo -e "${YELLOW}VM Power States:${RESET}"

    az vm list -d --output table

    echo ""
}

# ============================================
# Show VM IPs
# ============================================

show_vm_ips() {

    echo -e "${YELLOW}VM IP Addresses:${RESET}"

    az vm list-ip-addresses --output table

    echo ""
}

# ============================================
# Save Logs
# ============================================

save_logs() {

    echo "===================================" >> logs/system.log
    echo "Monitoring Run: $(date)" >> logs/system.log
    echo "===================================" >> logs/system.log

    az vm list -d --output table >> logs/system.log

    echo "" >> logs/system.log
}

# ============================================
# Generate Reports
# ============================================

generate_reports() {

    echo -e "${GREEN}Generating Reports...${RESET}"

    az vm list -d --output table \
    > reports/vm-report-$REPORT_DATE.txt

    az group list --output table \
    > reports/resource-group-report-$REPORT_DATE.txt

    echo ""
    echo "Reports Generated Successfully"
    echo ""
}

# ============================================
# MAIN EXECUTION
# ============================================

show_banner

echo -e "${GREEN}Checking Azure Login...${RESET}"

check_azure_login

echo ""
echo -e "${GREEN}Login Successful${RESET}"

echo ""
echo -e "${GREEN}Current Date & Time:${RESET}"

date

echo ""

show_account_details

show_resource_groups

show_virtual_machines

show_vm_status

show_vm_ips

save_logs

generate_reports

echo -e "${GREEN}Monitoring Completed Successfully${RESET}"

echo ""
echo "Check:"
echo "logs/"
echo "reports/"
echo ""
