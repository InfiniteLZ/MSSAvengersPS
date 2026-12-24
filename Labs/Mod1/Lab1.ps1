# Module 1, Lab 1: set up LON-SVR6 with a static IP, OpenSSH and domain membership
# Run as Administrator. The computer restarts at the end.

# Settings
$HostIPAddress = '172.16.0.26'
$InterfaceIndex = 6    # Run Get-NetAdapter to find the right number on your machine

# Network: turn off DHCP, then set a static IP address and the DNS server
# DNS has to be right first, because joining a domain relies on it
Set-NetIPInterface -InterfaceIndex $InterfaceIndex -Dhcp Disabled
New-NetIPAddress -InterfaceIndex $InterfaceIndex -IPAddress $HostIPAddress -DefaultGateway 172.16.0.1 -PrefixLength 16
Set-DnsClientServerAddress -InterfaceIndex $InterfaceIndex -ServerAddresses 172.16.0.10

# OpenSSH: install from the local source, start it, and start it on every boot
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0 -Source D:\Sources\SxS -LimitAccess
Start-Service sshd
Set-Service sshd -StartupType Automatic
Get-Service sshd

# Rename the computer and join the domain with a single restart
# This has to come last, because nothing after a restart would run
Add-Computer -DomainName Contoso.com -NewName LON-SVR6 -Credential Contoso\Administrator -Restart -Force
