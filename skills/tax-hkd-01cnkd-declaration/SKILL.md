---
name: tax-hkd-01cnkd-declaration
description: >-
  Kích hoạt khi: Hộ kinh doanh, cá nhân kinh doanh chuyển từ phương pháp thuế khoán sang phương pháp kê khai tự tính tự nộp từ năm 2026. Hướng dẫn hộ kinh doanh, cá nhân kinh doanh chuyển đổi từ thuế khoán sang phương pháp kê khai theo doanh thu thực tế từ 01/01/2026 theo Nghị quyết 198/2025/QH15, xác định ngưỡng miễn thuế mới và lập Tờ khai 01/CNKD. Đầu ra: Tờ khai 01/CNKD kèm Phụ lục 01-2/BK-HĐKD đã nộp đúng hạn.
---

# Kê khai thuế Hộ kinh doanh Mẫu 01/CNKD sau khi bỏ thuế khoán 2026

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Repository:** `vbc-official/tax-hkd-01cnkd-declaration`

## 1. Khi nào kích hoạt
- Hộ kinh doanh, cá nhân kinh doanh chuyển từ phương pháp thuế khoán sang phương pháp kê khai tự tính tự nộp từ năm 2026.
- Cần xác định ngưỡng doanh thu không phải nộp thuế GTGT/TNCN (theo quy định Luật Thuế GTGT 48/2024 nâng ngưỡng lên 200 triệu/năm từ 01/01/2026) và tỷ lệ thuế theo ngành nghề.
- Lập Tờ khai thuế đối với hộ kinh doanh Mẫu 01/CNKD kèm Phụ lục Bảng kê hoạt động kinh doanh 01-2/BK-HĐKD.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Nghị quyết 198/2025/QH15 quy định chấm dứt áp dụng phương pháp thuế khoán đối với hộ kinh doanh, cá nhân kinh doanh từ ngày 01/01/2026 (hoặc lộ trình xóa bỏ thuế khoán 2026) và bãi bỏ lệ phí môn bài.
- Luật Thuế GTGT 48/2024/QH15 nâng ngưỡng doanh thu không chịu thuế của hộ, cá nhân kinh doanh lên 200 triệu đồng/năm từ 01/01/2026.
- Thông tư 40/2021/TT-BTC (và các văn bản sửa đổi) về tỷ lệ % tính thuế GTGT, TNCN theo ngành nghề và Mẫu biểu 01/CNKD.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Ngành nghề kinh doanh** | Phân phối cung cấp hàng hóa; Dịch vụ, xây dựng không bao thầu NVL; Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu NVL; Hoạt động khác. |
| **Sổ sách doanh thu & chi phí** | Tổng doanh thu bán hàng hóa dịch vụ phát sinh thực tế trong tháng/quý, hóa đơn đầu ra (kể cả máy tính tiền). |
| **Bảng kê hàng hóa mua vào/tồn kho** | Dữ liệu nhập - xuất - tồn hàng hóa và chi phí quản lý để điền Phụ lục 01-2/BK-HĐKD. |
| **Kỳ kê khai đăng ký** | Kê khai theo tháng (nếu doanh thu lớn) hay theo quý (mặc định cho hộ kê khai). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Kiểm tra ngưỡng doanh thu miễn thuế năm 2026
  - Tính tổng doanh thu dự kiến/thực tế cả năm dương lịch của hộ kinh doanh.
  - Nếu tổng doanh thu <= 200 triệu đồng/năm (theo Luật 48/2024 áp dụng từ 01/01/2026): thuộc diện không chịu thuế GTGT và không phải nộp thuế TNCN (vẫn thực hiện khai báo doanh thu theo hướng dẫn quản lý thuế).

### Bước 2: Phân loại doanh thu theo 4 nhóm tỷ lệ % ngành nghề
  - Nhóm 1 - Phân phối, cung cấp hàng hóa: GTGT 1%, TNCN 0,5%.
  - Nhóm 2 - Dịch vụ, xây dựng không bao thầu NVL: GTGT 5%, TNCN 2% (Cho thuê tài sản: GTGT 5%, TNCN 5%). Nhóm 3 - Sản xuất, vận tải, ăn uống, xây dựng có bao thầu NVL: GTGT 3%, TNCN 1,5%. Nhóm 4 - Khác: GTGT 2%, TNCN 1%.

### Bước 3: Lập sổ sách kế toán hộ kinh doanh và hóa đơn máy tính tiền
  - Mở hệ thống sổ kế toán đơn giản theo Thông tư 88/2021/TT-BTC (Sổ doanh thu, sổ chi tiết vật liệu/hàng hóa, sổ chi phí, sổ quỹ tiền mặt/ngân hàng).
  - Sử dụng HĐĐT khởi tạo từ máy tính tiền nếu hộ kinh doanh thuộc nhóm bán lẻ, ăn uống, lưu trú trực tiếp đến người tiêu dùng.

### Bước 4: Lập Tờ khai Mẫu 01/CNKD và Phụ lục 01-2/BK-HĐKD
  - Điền doanh thu thực tế theo từng nhóm ngành nghề vào Mẫu 01/CNKD để phần mềm tự động nhân tỷ lệ % ra số thuế GTGT và TNCN phải nộp.
  - Điền đầy đủ bảng kê nhập - xuất - tồn hàng hóa và chi phí hoạt động trong kỳ vào Phụ lục 01-2/BK-HĐKD.

### Bước 5: Nộp tờ khai và tiền thuế qua eTax Mobile / eTax
  - Nộp tờ khai 01/CNKD chậm nhất ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý).
  - Lưu ý: Không còn phải nộp lệ phí môn bài cho hộ kinh doanh từ năm 2026 theo NQ 198/2025/QH15.

## 5. Công thức & Quy tắc kiểm soát
- Thuế GTGT phải nộp = Doanh thu tính thuế GTGT x Tỷ lệ % thuế GTGT (1%, 2%, 3%, hoặc 5%).
- Thuế TNCN phải nộp = Doanh thu tính thuế TNCN x Tỷ lệ % thuế TNCN (0,5%, 1%, 1,5%, 2%, hoặc 5%).
- Ngưỡng doanh thu không chịu thuế từ 01/01/2026: <= 200.000.000 đồng/năm.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Không tách riêng doanh thu bán hàng hóa (1,5%) và doanh thu dịch vụ/ăn uống (4,5% hoặc 7%) trên sổ sách và tờ khai, dẫn đến bị áp toàn bộ doanh thu theo mức tỷ lệ cao nhất.
- [!] Bán hàng thu tiền qua tài khoản cá nhân hoặc ví điện tử nhưng bỏ sót không xuất hóa đơn và không kê khai doanh thu trên 01/CNKD.
- [!] Quên lập Phụ lục 01-2/BK-HĐKD (bảng kê chi phí và hàng tồn kho) nộp kèm tờ khai 01/CNKD.

### Checklist đầu ra bắt buộc
- [ ] Tờ khai 01/CNKD kèm Phụ lục 01-2/BK-HĐKD đã nộp đúng hạn.
- [ ] Bảng phân loại doanh thu theo từng nhóm tỷ lệ % ngành nghề.
- [ ] Bộ sổ kế toán hộ kinh doanh theo Thông tư 88/2021/TT-BTC và dữ liệu HĐĐT máy tính tiền.
- [ ] Giấy nộp tiền NSNN (GTGT và TNCN hộ kinh doanh) khớp số liệu tờ khai.
