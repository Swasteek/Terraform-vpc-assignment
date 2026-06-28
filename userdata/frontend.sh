#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y httpd nc

systemctl enable httpd
systemctl start httpd

cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Frontend Instance</title>
</head>
<body>
  <h1>Frontend EC2 is running</h1>
  <p>Apache HTTPD is serving this page from Amazon Linux 2023.</p>
  <p>Backend MongoDB endpoint: ${backend_private_ip}:${mongodb_port}</p>
</body>
</html>
EOF

if nc -z -w5 ${backend_private_ip} ${mongodb_port}; then
  echo "Backend MongoDB port is reachable from frontend." > /var/www/html/connectivity.txt
else
  echo "Backend MongoDB port is not reachable yet. Re-check after cloud-init completes on the backend." > /var/www/html/connectivity.txt
fi
