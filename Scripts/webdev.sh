#!/data/data/com.termux/files/usr/bin/bash

while true
do
clear

echo "══════════════════════════════════════"
echo "        🌐 KDCN37K WEB DEVELOPMENT"
echo "══════════════════════════════════════"
echo ""
echo "1. 📁 Open WebDev Workspace"
echo "2. 🚀 Start Local PHP Server"
echo "3. 📝 Create New HTML Project"
echo "4. 🎨 Create New CSS Project"
echo "5. ⚡ Create New JavaScript Project"
echo "6. 📦 Install Node.js"
echo "7. 📥 Install GitHub Project"
echo "8. 📂 List Projects"
echo "0. ⬅ Back"
echo ""
read -p "Select: " option

case $option in

1)
cd ~/KDCN37K/WebDev
bash
;;

2)
cd ~/KDCN37K/WebDev
php -S localhost:8000
;;

3)
read -p "Project name: " NAME
mkdir -p ~/KDCN37K/WebDev/$NAME
cat > ~/KDCN37K/WebDev/$NAME/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<title>$NAME</title>
</head>
<body>
<h1>Welcome to $NAME</h1>
</body>
</html>
EOF
echo "Project created."
read
;;

4)
read -p "Project name: " NAME
mkdir -p ~/KDCN37K/WebDev/$NAME
touch ~/KDCN37K/WebDev/$NAME/style.css
echo "CSS project created."
read
;;

5)
read -p "Project name: " NAME
mkdir -p ~/KDCN37K/WebDev/$NAME
touch ~/KDCN37K/WebDev/$NAME/script.js
echo "JavaScript project created."
read
;;

6)
pkg install nodejs -y
read
;;

7)
read -p "GitHub URL: " URL
cd ~/KDCN37K/WebDev
git clone "$URL"
read
;;

8)
tree ~/KDCN37K/WebDev
read
;;

0)
break
;;

*)
echo "Invalid option."
sleep 1
;;

esac
done
