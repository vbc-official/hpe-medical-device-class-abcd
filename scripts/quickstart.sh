#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="354"
SKILL_SLUG="hpe-medical-device-class-abcd"
REPO_URL="https://github.com/vbc-official/hpe-medical-device-class-abcd.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Catalogue & Tài liệu kỹ thuật (IFU)" "Thông số kỹ thuật, hướng dẫn sử dụng (IFU), nguyên lý hoạt động, thời gian tiếp xúc với cơ thể và mục đích sử dụng từ nhà sản xuất."
  printf '  - %s: %s\n' "Giấy chứng nhận ISO 13485" "Chứng chỉ hệ thống quản lý chất lượng ISO 13485 của cơ sở sản xuất còn hiệu lực và đúng phạm vi sản phẩm."
  printf '  - %s: %s\n' "CFS & Thư ủy quyền (LOA)" "Giấy chứng nhận lưu hành tự do (CFS) còn hạn và Thư ủy quyền của chủ sở hữu trang thiết bị y tế (theo mẫu Nghị định 98)."
  printf '  - %s: %s\n' "Giấy xác nhận đủ điều kiện bảo hành" "Văn bản xác nhận cơ sở đủ điều kiện bảo hành do chủ sở hữu cấp (trừ thiết bị sử dụng một lần)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản phân loại Trang thiết bị y tế (A/B/C/D) kèm luận giải quy tắc theo Thông tư 05/2022/TT-BYT."
  printf '%s\n' "2. [ ] Bộ hồ sơ pháp lý chuẩn hóa: ISO 13485, CFS, LOA, Giấy xác nhận bảo hành và bản dịch tiếng Việt."
  printf '%s\n' "3. [ ] Bản tiêu chuẩn áp dụng và Tài liệu hướng dẫn sử dụng tiếng Việt (đối với Loại A, B) hoặc Bộ hồ sơ CSDT (đối với Loại C, D)."
  printf '%s\n' "4. [ ] Phiếu tiếp nhận Công bố tiêu chuẩn áp dụng / Số lưu hành và xác nhận kê khai giá."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Xác định phạm vi trang thiết bị y tế và phân loại rủi ro (A, B, C, D)"
  printf '   - %s\n' "Áp dụng 16 quy tắc phân loại (TTBYT thông thường) hoặc 7 quy tắc (IVD) tại Phụ lục I Thông tư 05/2022/TT-BYT dựa trên mức độ xâm lấn, thời gian tiếp xúc và nguồn năng lượng."
  printf '   - %s\n' "Lập Bản phân loại trang thiết bị y tế bởi đơn vị đứng tên công bố/đăng ký lưu hành (chịu trách nhiệm pháp lý về kết quả phân loại)."
  printf '%s\n' "2. Kiểm tra điều kiện cơ sở đứng tên và bộ hồ sơ pháp lý nguồn gốc"
  printf '   - %s\n' "Xác minh doanh nghiệp có chức năng kinh doanh/sản xuất phù hợp; nếu là thiết bị loại B, C, D cần hoàn thành thủ tục Công bố đủ điều kiện mua bán TTBYT loại B, C, D."
  printf '   - %s\n' "Kiểm tra tính đồng nhất tên thiết bị, mã model/reference, tên và địa chỉ chủ sở hữu/nhà sản xuất giữa ISO 13485, CFS, LOA và Catalogue."
  printf '%s\n' "3. Chuẩn bị hồ sơ Công bố tiêu chuẩn áp dụng (Loại A, B)"
  printf '   - %s\n' "Soạn Bản tiêu chuẩn áp dụng của trang thiết bị y tế, Bản phân loại, Tài liệu hướng dẫn sử dụng tiếng Việt và mẫu nhãn dự kiến."
  printf '   - %s\n' "Nộp hồ sơ trực tuyến trên Hệ thống dịch vụ công trực tuyến quản lý trang thiết bị y tế (imda.moh.gov.vn) thuộc Sở Y tế nơi đặt trụ sở."
  printf '%s\n' "4. Chuẩn bị hồ sơ Đăng ký lưu hành (Loại C, D)"
  printf '   - %s\n' "Biên soạn Hồ sơ kỹ thuật chung ASEAN (CSDT) gồm tóm tắt thiết kế, đánh giá rủi ro, dữ liệu tiền lâm sàng/lâm sàng và quy trình sản xuất."
  printf '   - %s\n' "Nộp hồ sơ xin cấp Số lưu hành lên Bộ Y tế (Cục Hạ tầng và Thiết bị y tế) và theo dõi tiến độ thẩm định chuyên môn."
  printf '%s\n' "5. Kê khai giá và thực hiện nghĩa vụ sau lưu hành"
  printf '   - %s\n' "Thực hiện kê khai giá trang thiết bị y tế trên cổng thông tin công khai giá của Bộ Y tế trước khi bán hàng hoặc tham gia đấu thầu."
  printf '   - %s\n' "Thiết lập quy trình theo dõi sự cố bất lợi (Adverse Event) và thu hồi thiết bị nếu có cảnh báo an toàn từ nhà sản xuất."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc phân loại cao nhất: Nếu một trang thiết bị y tế có thể áp dụng nhiều quy tắc khác nhau -> Chọn mức phân loại có độ rủi ro CAO NHẤT (D > C > B > A)."
  printf '  * %s\n' "Thẩm quyền quản lý: Loại A, B -> Sở Y tế tiếp nhận Công bố tiêu chuẩn áp dụng; Loại C, D -> Bộ Y tế thẩm định cấp Số lưu hành."
  printf '  * %s\n' "Số lưu hành trang thiết bị y tế có giá trị không thời hạn (theo Nghị định 98/2021/NĐ-CP), nhưng phải cập nhật ngay khi thay đổi thông tin pháp lý/kỹ thuật."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
