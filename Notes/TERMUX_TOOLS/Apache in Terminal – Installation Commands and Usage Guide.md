Apache is a popular open-source web server used to host websites and web applications on Linux. It can be easily installed and managed using simple terminal commands. Apache allows you to start a local web server, create website files, manage configurations, and check server logs.

---

🔧 Features of Apache Command-Line Tool

· Start and stop the Apache web server
· Host websites on a Linux system
· Create and manage virtual hosts
· Enable Apache modules
· Test Apache configuration files
· View website access and error logs
· Run websites using the local server
· Manage Apache from the terminal

---

📦 Apache Installation Command

Below is the simple command to install Apache on a Debian or Ubuntu-based Linux system.

Update the package list

```bash
apt update
```

Install Apache

```bash
apt install apache2 -y
```

Apache is now installed and ready to use.

---

🚀 Apache Usage Commands

After installing Apache, you can use different commands to start the server, check its status, test your website, manage modules, and view logs.

Start Apache

```bash
apachectl start
```

Note: You may see a ServerName warning when starting Apache. You can ignore this warning if Apache is running successfully, and you can still access your website at http://localhost:8080/.

Check if Apache is running

```bash
pgrep httpd
```

Test the Apache configuration

```bash
apachectl -t
```

If the configuration is correct, you should see:

```
Syntax OK
```

Open the Apache website in your browser

```
http://localhost:8080
```

Test the local server from the terminal

```bash
curl http://localhost:8080
```

Check the HTTP response headers

```bash
curl -I http://localhost:8080
```

---

📁 Default Apache Website Files

Default Apache website files are stored in:

```
$PREFIX/share/apache2/default-site/htdocs
```

List the website files

```bash
ls $PREFIX/share/apache2/default-site/htdocs
```

Open the default webpage

```bash
nano $PREFIX/share/apache2/default-site/htdocs/index.html
```

You can replace the existing content with your own HTML code and then open:

```
http://localhost:8080
```

---

🔄 Server Management

Restart Apache after making configuration changes

```bash
apachectl restart
```

Stop Apache

```bash
apachectl stop
```

View the Apache configuration file

```bash
nano $PREFIX/etc/apache2/httpd.conf
```

View the Apache log directory

```bash
ls $PREFIX/var/log/apache2
```

View the error log

```bash
cat $PREFIX/var/log/apache2/error_log
```

Watch the error log in real time

```bash
tail -f $PREFIX/var/log/apache2/error_log
```

Check the Apache process

```bash
ps -A | grep httpd
```

---

📋 Quick Command Reference
Command Purpose
apachectl start Start Apache server
apachectl stop Stop Apache server
apachectl restart Restart Apache server
apachectl -t Test configuration syntax
pgrep httpd Check if Apache is running
curl http://localhost:8080 Test local server
curl -I http://localhost:8080 Check HTTP headers

---

📁 Important File Locations

Path Purpose
$PREFIX/share/apache2/default-site/htdocs/ Default website files
$PREFIX/etc/apache2/httpd.conf Main configuration file
$PREFIX/var/log/apache2/ Log directory

---

📋 End Note

Apache is a simple web server that is easy to install and manage from the terminal. You can use it to run a local website, test web pages, and learn basic web server management on Linux.

---

[^1]

[^1]: Part of KDCN47K V1.0.0 – Foundation Phase Maintainer: KENNEDY KITANGA (KINGMAN KE)