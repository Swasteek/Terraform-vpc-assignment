#!/bin/bash
set -euxo pipefail

cat > /etc/yum.repos.d/mongodb-org-7.0.repo <<'EOF'
[mongodb-org-7.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/amazon/2023/mongodb-org/7.0/x86_64/
gpgcheck=1
enabled=1
gpgkey=https://pgp.mongodb.com/server-7.0.asc
EOF

dnf update -y
dnf install -y mongodb-org

PRIVATE_IP=$(TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600") && curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/local-ipv4)

sed -i "s/^  bindIp: .*/  bindIp: 127.0.0.1,$${PRIVATE_IP}/" /etc/mongod.conf
sed -i "s/^  port: .*/  port: ${mongodb_port}/" /etc/mongod.conf

systemctl enable mongod
systemctl start mongod
