#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時安裝 Docker 並啟動網站
# 主機的 80 port 對應到容器的 8080 port
set -euxo pipefail

dnf install -y docker
systemctl enable --now docker
docker run -d --name site --restart unless-stopped -p 80:8080 neo7m/agent-collab-site:latest
