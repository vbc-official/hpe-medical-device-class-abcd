---
name: hpe-medical-device-class-abcd
description: >-
  Kích hoạt khi: Doanh nghiệp nhập khẩu hoặc sản xuất thiết bị y tế, vật tư tiêu hao, phần mềm y tế, sinh phẩm chẩn đoán in-vitro (IVD) cần xác định đúng phân loại A/B/C/D. Hướng dẫn phân loại mức độ rủi ro Trang thiết bị y tế (Loại A, B, C, D) theo quy tắc pháp luật Việt Nam, chuẩn bị hồ sơ Công bố tiêu chuẩn áp dụng (Loại A, B) hoặc Đăng ký lưu hành (Loại C, D). Đầu ra: Bản phân loại Trang thiết bị y tế (A/B/C/D) kèm luận giải quy tắc theo Thông tư 05/2022/TT-BYT.
---

# Phân loại Trang thiết bị y tế (Loại A, B, C, D) và công bố tiêu chuẩn

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Repository:** `vbc-official/hpe-medical-device-class-abcd`

## 1. Khi nào kích hoạt
- Doanh nghiệp nhập khẩu hoặc sản xuất thiết bị y tế, vật tư tiêu hao, phần mềm y tế, sinh phẩm chẩn đoán in-vitro (IVD) cần xác định đúng phân loại A/B/C/D.
- Cần lập hồ sơ Công bố tiêu chuẩn áp dụng đối với Trang thiết bị y tế loại A, B tại Sở Y tế trước khi thông quan và bán hàng.
- Cần chuẩn bị hồ sơ kỹ thuật chung ASEAN (CSDT) để xin Số lưu hành cho Trang thiết bị y tế loại C, D tại Cục Hạ tầng và Thiết bị y tế.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Nghị định 98/2021/NĐ-CP về quản lý trang thiết bị y tế và Nghị định 07/2023/NĐ-CP sửa đổi, bổ sung một số điều của Nghị định 98/2021/NĐ-CP.
- Thông tư 05/2022/TT-BYT quy định chi tiết thi hành một số điều của Nghị định 98/2021/NĐ-CP (bao gồm quy tắc phân loại trang thiết bị y tế).
- Thông tư 19/2021/TT-BYT quy định mẫu văn bản, báo cáo thực hiện quản lý trang thiết bị y tế và Hồ sơ kỹ thuật chung ASEAN (CSDT).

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
| **Catalogue & Tài liệu kỹ thuật (IFU)** | Thông số kỹ thuật, hướng dẫn sử dụng (IFU), nguyên lý hoạt động, thời gian tiếp xúc với cơ thể và mục đích sử dụng từ nhà sản xuất. |
| **Giấy chứng nhận ISO 13485** | Chứng chỉ hệ thống quản lý chất lượng ISO 13485 của cơ sở sản xuất còn hiệu lực và đúng phạm vi sản phẩm. |
| **CFS & Thư ủy quyền (LOA)** | Giấy chứng nhận lưu hành tự do (CFS) còn hạn và Thư ủy quyền của chủ sở hữu trang thiết bị y tế (theo mẫu Nghị định 98). |
| **Giấy xác nhận đủ điều kiện bảo hành** | Văn bản xác nhận cơ sở đủ điều kiện bảo hành do chủ sở hữu cấp (trừ thiết bị sử dụng một lần). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Xác định phạm vi trang thiết bị y tế và phân loại rủi ro (A, B, C, D)
  - Áp dụng 16 quy tắc phân loại (TTBYT thông thường) hoặc 7 quy tắc (IVD) tại Phụ lục I Thông tư 05/2022/TT-BYT dựa trên mức độ xâm lấn, thời gian tiếp xúc và nguồn năng lượng.
  - Lập Bản phân loại trang thiết bị y tế bởi đơn vị đứng tên công bố/đăng ký lưu hành (chịu trách nhiệm pháp lý về kết quả phân loại).

### Bước 2: Kiểm tra điều kiện cơ sở đứng tên và bộ hồ sơ pháp lý nguồn gốc
  - Xác minh doanh nghiệp có chức năng kinh doanh/sản xuất phù hợp; nếu là thiết bị loại B, C, D cần hoàn thành thủ tục Công bố đủ điều kiện mua bán TTBYT loại B, C, D.
  - Kiểm tra tính đồng nhất tên thiết bị, mã model/reference, tên và địa chỉ chủ sở hữu/nhà sản xuất giữa ISO 13485, CFS, LOA và Catalogue.

### Bước 3: Chuẩn bị hồ sơ Công bố tiêu chuẩn áp dụng (Loại A, B)
  - Soạn Bản tiêu chuẩn áp dụng của trang thiết bị y tế, Bản phân loại, Tài liệu hướng dẫn sử dụng tiếng Việt và mẫu nhãn dự kiến.
  - Nộp hồ sơ trực tuyến trên Hệ thống dịch vụ công trực tuyến quản lý trang thiết bị y tế (imda.moh.gov.vn) thuộc Sở Y tế nơi đặt trụ sở.

### Bước 4: Chuẩn bị hồ sơ Đăng ký lưu hành (Loại C, D)
  - Biên soạn Hồ sơ kỹ thuật chung ASEAN (CSDT) gồm tóm tắt thiết kế, đánh giá rủi ro, dữ liệu tiền lâm sàng/lâm sàng và quy trình sản xuất.
  - Nộp hồ sơ xin cấp Số lưu hành lên Bộ Y tế (Cục Hạ tầng và Thiết bị y tế) và theo dõi tiến độ thẩm định chuyên môn.

### Bước 5: Kê khai giá và thực hiện nghĩa vụ sau lưu hành
  - Thực hiện kê khai giá trang thiết bị y tế trên cổng thông tin công khai giá của Bộ Y tế trước khi bán hàng hoặc tham gia đấu thầu.
  - Thiết lập quy trình theo dõi sự cố bất lợi (Adverse Event) và thu hồi thiết bị nếu có cảnh báo an toàn từ nhà sản xuất.

## 5. Công thức & Quy tắc kiểm soát
- Quy tắc phân loại cao nhất: Nếu một trang thiết bị y tế có thể áp dụng nhiều quy tắc khác nhau -> Chọn mức phân loại có độ rủi ro CAO NHẤT (D > C > B > A).
- Thẩm quyền quản lý: Loại A, B -> Sở Y tế tiếp nhận Công bố tiêu chuẩn áp dụng; Loại C, D -> Bộ Y tế thẩm định cấp Số lưu hành.
- Số lưu hành trang thiết bị y tế có giá trị không thời hạn (theo Nghị định 98/2021/NĐ-CP), nhưng phải cập nhật ngay khi thay đổi thông tin pháp lý/kỹ thuật.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Phân loại sai mức độ rủi ro (ví dụ đẩy thiết bị xâm lấn hoặc có nguồn năng lượng chẩn đoán loại B xuống loại A) dẫn đến bị thu hồi số công bố khi hậu kiểm.
- [!] Thư ủy quyền (LOA) hoặc Giấy xác nhận bảo hành không đúng mẫu quy định tại Phụ lục Nghị định 98/2021/NĐ-CP hoặc thiếu hợp pháp hóa lãnh sự.
- [!] Chưa thực hiện Công bố đủ điều kiện mua bán trang thiết bị y tế loại B, C, D tại Sở Y tế trước khi xuất bán hóa đơn cho bệnh viện, phòng khám.

### Checklist đầu ra bắt buộc
- [ ] Bản phân loại Trang thiết bị y tế (A/B/C/D) kèm luận giải quy tắc theo Thông tư 05/2022/TT-BYT.
- [ ] Bộ hồ sơ pháp lý chuẩn hóa: ISO 13485, CFS, LOA, Giấy xác nhận bảo hành và bản dịch tiếng Việt.
- [ ] Bản tiêu chuẩn áp dụng và Tài liệu hướng dẫn sử dụng tiếng Việt (đối với Loại A, B) hoặc Bộ hồ sơ CSDT (đối với Loại C, D).
- [ ] Phiếu tiếp nhận Công bố tiêu chuẩn áp dụng / Số lưu hành và xác nhận kê khai giá.
