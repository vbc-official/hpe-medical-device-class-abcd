#!/usr/bin/env python3
"""Python runner and input validator for hpe-medical-device-class-abcd."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "354",
  "slug": "hpe-medical-device-class-abcd",
  "title": "Phân loại Trang thiết bị y tế (Loại A, B, C, D) và công bố tiêu chuẩn",
  "description": "Hướng dẫn phân loại mức độ rủi ro Trang thiết bị y tế (Loại A, B, C, D) theo quy tắc pháp luật Việt Nam, chuẩn bị hồ sơ Công bố tiêu chuẩn áp dụng (Loại A, B) hoặc Đăng ký lưu hành (Loại C, D).",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Catalogue & Tài liệu kỹ thuật (IFU)",
      "detail": "Thông số kỹ thuật, hướng dẫn sử dụng (IFU), nguyên lý hoạt động, thời gian tiếp xúc với cơ thể và mục đích sử dụng từ nhà sản xuất."
    },
    {
      "field": "Giấy chứng nhận ISO 13485",
      "detail": "Chứng chỉ hệ thống quản lý chất lượng ISO 13485 của cơ sở sản xuất còn hiệu lực và đúng phạm vi sản phẩm."
    },
    {
      "field": "CFS & Thư ủy quyền (LOA)",
      "detail": "Giấy chứng nhận lưu hành tự do (CFS) còn hạn và Thư ủy quyền của chủ sở hữu trang thiết bị y tế (theo mẫu Nghị định 98)."
    },
    {
      "field": "Giấy xác nhận đủ điều kiện bảo hành",
      "detail": "Văn bản xác nhận cơ sở đủ điều kiện bảo hành do chủ sở hữu cấp (trừ thiết bị sử dụng một lần)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định phạm vi trang thiết bị y tế và phân loại rủi ro (A, B, C, D)",
      "actions": [
        "Áp dụng 16 quy tắc phân loại (TTBYT thông thường) hoặc 7 quy tắc (IVD) tại Phụ lục I Thông tư 05/2022/TT-BYT dựa trên mức độ xâm lấn, thời gian tiếp xúc và nguồn năng lượng.",
        "Lập Bản phân loại trang thiết bị y tế bởi đơn vị đứng tên công bố/đăng ký lưu hành (chịu trách nhiệm pháp lý về kết quả phân loại)."
      ]
    },
    {
      "stepTitle": "Kiểm tra điều kiện cơ sở đứng tên và bộ hồ sơ pháp lý nguồn gốc",
      "actions": [
        "Xác minh doanh nghiệp có chức năng kinh doanh/sản xuất phù hợp; nếu là thiết bị loại B, C, D cần hoàn thành thủ tục Công bố đủ điều kiện mua bán TTBYT loại B, C, D.",
        "Kiểm tra tính đồng nhất tên thiết bị, mã model/reference, tên và địa chỉ chủ sở hữu/nhà sản xuất giữa ISO 13485, CFS, LOA và Catalogue."
      ]
    },
    {
      "stepTitle": "Chuẩn bị hồ sơ Công bố tiêu chuẩn áp dụng (Loại A, B)",
      "actions": [
        "Soạn Bản tiêu chuẩn áp dụng của trang thiết bị y tế, Bản phân loại, Tài liệu hướng dẫn sử dụng tiếng Việt và mẫu nhãn dự kiến.",
        "Nộp hồ sơ trực tuyến trên Hệ thống dịch vụ công trực tuyến quản lý trang thiết bị y tế (imda.moh.gov.vn) thuộc Sở Y tế nơi đặt trụ sở."
      ]
    },
    {
      "stepTitle": "Chuẩn bị hồ sơ Đăng ký lưu hành (Loại C, D)",
      "actions": [
        "Biên soạn Hồ sơ kỹ thuật chung ASEAN (CSDT) gồm tóm tắt thiết kế, đánh giá rủi ro, dữ liệu tiền lâm sàng/lâm sàng và quy trình sản xuất.",
        "Nộp hồ sơ xin cấp Số lưu hành lên Bộ Y tế (Cục Hạ tầng và Thiết bị y tế) và theo dõi tiến độ thẩm định chuyên môn."
      ]
    },
    {
      "stepTitle": "Kê khai giá và thực hiện nghĩa vụ sau lưu hành",
      "actions": [
        "Thực hiện kê khai giá trang thiết bị y tế trên cổng thông tin công khai giá của Bộ Y tế trước khi bán hàng hoặc tham gia đấu thầu.",
        "Thiết lập quy trình theo dõi sự cố bất lợi (Adverse Event) và thu hồi thiết bị nếu có cảnh báo an toàn từ nhà sản xuất."
      ]
    }
  ],
  "rules": [
    "Quy tắc phân loại cao nhất: Nếu một trang thiết bị y tế có thể áp dụng nhiều quy tắc khác nhau -> Chọn mức phân loại có độ rủi ro CAO NHẤT (D > C > B > A).",
    "Thẩm quyền quản lý: Loại A, B -> Sở Y tế tiếp nhận Công bố tiêu chuẩn áp dụng; Loại C, D -> Bộ Y tế thẩm định cấp Số lưu hành.",
    "Số lưu hành trang thiết bị y tế có giá trị không thời hạn (theo Nghị định 98/2021/NĐ-CP), nhưng phải cập nhật ngay khi thay đổi thông tin pháp lý/kỹ thuật."
  ],
  "pitfalls": [
    "Phân loại sai mức độ rủi ro (ví dụ đẩy thiết bị xâm lấn hoặc có nguồn năng lượng chẩn đoán loại B xuống loại A) dẫn đến bị thu hồi số công bố khi hậu kiểm.",
    "Thư ủy quyền (LOA) hoặc Giấy xác nhận bảo hành không đúng mẫu quy định tại Phụ lục Nghị định 98/2021/NĐ-CP hoặc thiếu hợp pháp hóa lãnh sự.",
    "Chưa thực hiện Công bố đủ điều kiện mua bán trang thiết bị y tế loại B, C, D tại Sở Y tế trước khi xuất bán hóa đơn cho bệnh viện, phòng khám."
  ],
  "checklist": [
    "Bản phân loại Trang thiết bị y tế (A/B/C/D) kèm luận giải quy tắc theo Thông tư 05/2022/TT-BYT.",
    "Bộ hồ sơ pháp lý chuẩn hóa: ISO 13485, CFS, LOA, Giấy xác nhận bảo hành và bản dịch tiếng Việt.",
    "Bản tiêu chuẩn áp dụng và Tài liệu hướng dẫn sử dụng tiếng Việt (đối với Loại A, B) hoặc Bộ hồ sơ CSDT (đối với Loại C, D).",
    "Phiếu tiếp nhận Công bố tiêu chuẩn áp dụng / Số lưu hành và xác nhận kê khai giá."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
