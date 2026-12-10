# Dockerfile — công thức build image cho backend Django (PR-004).
# Chạy từng dòng từ trên xuống; mỗi dòng RUN/COPY tạo một "layer" được cache lại.

# Image gốc: Python 3.12 (D-017), bản "slim" = Debian rút gọn, nhỏ hơn bản đầy đủ.
FROM python:3.12-slim

# Không ghi file .pyc vào đĩa (container không cần) và in log ra ngay, không đệm lại.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Thư mục làm việc trong container; các lệnh bên dưới chạy ở đây.
WORKDIR /app

# Chỉ copy requirements.txt TRƯỚC, rồi mới cài thư viện.
# Nhờ vậy khi chỉ sửa code, Docker dùng lại layer đã cài, build nhanh hơn nhiều.
COPY requirements.txt .

# --no-cache-dir: không giữ cache của pip trong image, image nhẹ hơn.
RUN pip install --no-cache-dir -r requirements.txt

# Copy code Django (manage.py, config/...) vào image. Đặt SAU khi cài thư viện
# để sửa code không làm mất cache của bước pip install ở trên.
COPY . .

# Cổng server lắng nghe bên trong container (compose nối ra 127.0.0.1:8000 của máy bạn).
EXPOSE 8000

# Lệnh mặc định (PR-009): server dev của Django. Chỉ dùng để code, PR-067 đổi sang gunicorn.
# 0.0.0.0 ở đây là "mọi card mạng BÊN TRONG container". Nếu để 127.0.0.1 thì Docker
# không chuyển request từ máy bạn vào được. Phía máy bạn vẫn chỉ mở 127.0.0.1 (xem compose.yaml).
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
