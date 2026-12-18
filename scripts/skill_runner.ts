import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
