#!/usr/bin/env bash
# manage.sh — chạy lệnh "python manage.py ..." BÊN TRONG container api-secure.
# Ví dụ:  ./scripts/manage.sh migrate
#         ./scripts/manage.sh showmigrations
#         ./scripts/manage.sh createsuperuser

set -euo pipefail
cd "$(dirname "$0")/.."

# exec = chạy lệnh trong container đang chạy (phải bật bằng dev-up.sh trước).
# "$@" = mọi tham số bạn gõ sau tên script, giữ nguyên (kể cả có dấu cách).
docker compose --profile dev exec api-secure python manage.py "$@"
