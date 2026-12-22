Traceroute: Network Route Tracing & Diagnostic Tool

Traceroute is a simple and useful network tool that helps you trace the path between your device and a website or IP address. It shows each network hop, measures the response time, and displays the route that data takes to reach the destination.Networking

Features of Traceroute Tool:

Trace the route to a website or server.
View all network hops.

Check the response time for each hop.

Identify where network delays occur.
Troubleshoot network connection problems.

Learn basic network routing.
Installation Commands
Installing Traceroute in Termux is simple. Run the commands below one by one to install the tool and start tracing network routes.

Update Termux packages.
``
```
apt update && apt upgrade -y
Install Traceroute.

apt install traceroute -y
Check the installed version.

traceroute --version
Traceroute is now installed and ready to use.

Usage Commands
After installing Traceroute, you can use different commands to trace the network path to a website or IP address.Network Monitoring & Management

Display the help menu.

traceroute --help
Trace the route to a website.

traceroute google.com
Trace the route to an IP address.

traceroute 8.8.8.8
Use IPv4.

traceroute -4 google.com
Use IPv6.

traceroute -6 google.com
Use ICMP packets.

traceroute -I google.com
Use TCP SYN packets.

traceroute -T google.com
Use UDP packets.Data Formats & Protocols

traceroute -U google.com
Do not resolve IP addresses to hostnames.

traceroute -n google.com
Set the maximum number of hops.

traceroute -m 20 google.com
Set the number of probes per hop.

traceroute -q 5 google.com
Set the destination port.

traceroute -p 80 google.com
Set the wait time for replies.

traceroute -w 5 google.com
Show ICMP extensions.

traceroute -e google.com
Display the installed version.

traceroute -V
You can use these commands to trace the route to any website or IP address, Traceroute will automatically trace the route to the destination and display each network hop along with its response time.

````

---
### Termux PhoneInfoga Tool – Latest Installation Commands and Usage

PhoneInfoga is a phone number reconnaissance tool designed for OSINT and information gathering tasks. It helps collect publicly available details related to phone numbers from different sources. You can easily install and use PhoneInfoga in Termux without root access.

Install PhoneInfoga in Termux
Below are the latest and working commands to install PhoneInfoga in Termux.Software

```
```Update Termux packages.

pkg update && pkg upgrade -y
Install Git and Python.

pkg install git python -y
Clone the PhoneInfoga repository.

git clone https://github.com/ExpertAnonymous/PhoneInfoga.git
Move into the PhoneInfoga directory.

cd PhoneInfoga
Run the installation script.

bash phoneinfoga.sh
Move back into the PhoneInfoga directory.

cd && cd PhoneInfoga
Install the required Python packages.

pip install -r requirements.txt
Install a compatible urllib3 version.Software

pip uninstall urllib3 && pip install "urllib3<2"
After completing the installation, PhoneInfoga will be ready to use inside the Termux terminal.

Use PhoneInfoga in Termux

Start PhoneInfoga.

python phoneinfoga.py
Display the help menu.

python phoneinfoga.py -h
Scan a phone number.Business & Personal Listings

python phoneinfoga.py -n +1234567890
Replace +1234567890 with the phone number you want to scan.

Scan multiple phone numbers from a file.

python phoneinfoga.py -i numbers.txt
Save scan results into a file.

python phoneinfoga.py -n +1234567890 -o result.txt
Use a specific scanner.

python phoneinfoga.py -n +1234567890 -s scanner-name
Launch custom format reconnaissance.

python phoneinfoga.py --recon
Disable colored output.

python phoneinfoga.py --no-ansi
Show the installed PhoneInfoga version.

python phoneinfoga.py -v
PhoneInfoga Termux Overview```
```



```
PhoneInfoga is one of the popular tools used for phone number OSINT and reconnaissance. 

By installing it in Termux, you can explore different phone number analysis features and practice information gathering techniques directly from your Android device.
```