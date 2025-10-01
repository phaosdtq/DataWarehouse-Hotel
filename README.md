# 🏨 Hotel Data Warehouse

Dự án Data Warehouse cho hệ thống Quản lý Khách Sạn.  
Mục tiêu: xây dựng kho dữ liệu (DW) từ dữ liệu gốc (booking, khách hàng, dịch vụ, thanh toán),  
sau đó phục vụ cho phân tích doanh thu, tỉ lệ lấp phòng, phân khúc khách hàng.

## 📂 Cấu trúc
- `data/` : dữ liệu thô và dữ liệu đã ETL
- `etl/` : script ETL (Extract - Transform - Load)
- `warehouse/` : thiết kế schema, script SQL cho DW
- `reports/` : notebook phân tích

## 🚀 Cách chạy
```bash
pip install -r requirements.txt
python etl/extract.py
python etl/transform.py
python etl/load.py
```

## 📊 Ví dụ báo cáo
- Doanh thu theo tháng
- Tỉ lệ lấp phòng (Occupancy Rate)
- Phân khúc khách hàng theo tần suất đặt phòng
