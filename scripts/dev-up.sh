#!/usr/bin/env bash
# dev-up.sh — bật môi trường dev (db-secure + api-secure) bằng một lệnh.
# Cách chạy (Git Bash hoặc Linux), từ thư mục gốc repo:  ./scripts/dev-up.sh

# Dừng ngay nếu có lệnh lỗi (-e), dùng biến chưa đặt (-u), hoặc lỗi giữa pipe (pipefail).
set -euo pipefail

# Luôn chạy từ thư mục gốc repo (nơi có compose.yaml), dù bạn gọi script từ đâu.
cd "$(dirname "$0")/.."

if [ ! -f .env.secure ]; then
  echo "Chưa có file .env.secure. Tạo bằng: cp .env.example .env.secure rồi đổi giá trị." >&2
  exit 1
fi

echo "==> Build image và bật container (profile dev)..."
# --build: build lại image nếu Dockerfile/requirements.txt đổi. -d: chạy nền.
# --wait: chờ tới khi container chạy xong (db-secure phải healthy) rồi mới trả về.
docker compose --profile dev up -d --build --wait

echo "==> Chạy migration (tạo/cập nhật bảng trong database)..."
./scripts/manage.sh migrate

echo "==> Xong. Thử: curl http://127.0.0.1:8000/api/v1/health"
