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
  "id": "044",
  "slug": "tax-hkd-01cnkd-declaration",
  "title": "Kê khai thuế Hộ kinh doanh Mẫu 01/CNKD sau khi bỏ thuế khoán 2026",
  "description": "Hướng dẫn hộ kinh doanh, cá nhân kinh doanh chuyển đổi từ thuế khoán sang phương pháp kê khai theo doanh thu thực tế từ 01/01/2026 theo Nghị quyết 198/2025/QH15, xác định ngưỡng miễn thuế mới và lập Tờ khai 01/CNKD.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Ngành nghề kinh doanh",
      "detail": "Phân phối cung cấp hàng hóa; Dịch vụ, xây dựng không bao thầu NVL; Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu NVL; Hoạt động khác."
    },
    {
      "field": "Sổ sách doanh thu & chi phí",
      "detail": "Tổng doanh thu bán hàng hóa dịch vụ phát sinh thực tế trong tháng/quý, hóa đơn đầu ra (kể cả máy tính tiền)."
    },
    {
      "field": "Bảng kê hàng hóa mua vào/tồn kho",
      "detail": "Dữ liệu nhập - xuất - tồn hàng hóa và chi phí quản lý để điền Phụ lục 01-2/BK-HĐKD."
    },
    {
      "field": "Kỳ kê khai đăng ký",
      "detail": "Kê khai theo tháng (nếu doanh thu lớn) hay theo quý (mặc định cho hộ kê khai)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra ngưỡng doanh thu miễn thuế năm 2026",
      "actions": [
        "Tính tổng doanh thu dự kiến/thực tế cả năm dương lịch của hộ kinh doanh.",
        "Nếu tổng doanh thu <= 200 triệu đồng/năm (theo Luật 48/2024 áp dụng từ 01/01/2026): thuộc diện không chịu thuế GTGT và không phải nộp thuế TNCN (vẫn thực hiện khai báo doanh thu theo hướng dẫn quản lý thuế)."
      ]
    },
    {
      "stepTitle": "Phân loại doanh thu theo 4 nhóm tỷ lệ % ngành nghề",
      "actions": [
        "Nhóm 1 - Phân phối, cung cấp hàng hóa: GTGT 1%, TNCN 0,5%.",
        "Nhóm 2 - Dịch vụ, xây dựng không bao thầu NVL: GTGT 5%, TNCN 2% (Cho thuê tài sản: GTGT 5%, TNCN 5%). Nhóm 3 - Sản xuất, vận tải, ăn uống, xây dựng có bao thầu NVL: GTGT 3%, TNCN 1,5%. Nhóm 4 - Khác: GTGT 2%, TNCN 1%."
      ]
    },
    {
      "stepTitle": "Lập sổ sách kế toán hộ kinh doanh và hóa đơn máy tính tiền",
      "actions": [
        "Mở hệ thống sổ kế toán đơn giản theo Thông tư 88/2021/TT-BTC (Sổ doanh thu, sổ chi tiết vật liệu/hàng hóa, sổ chi phí, sổ quỹ tiền mặt/ngân hàng).",
        "Sử dụng HĐĐT khởi tạo từ máy tính tiền nếu hộ kinh doanh thuộc nhóm bán lẻ, ăn uống, lưu trú trực tiếp đến người tiêu dùng."
      ]
    },
    {
      "stepTitle": "Lập Tờ khai Mẫu 01/CNKD và Phụ lục 01-2/BK-HĐKD",
      "actions": [
        "Điền doanh thu thực tế theo từng nhóm ngành nghề vào Mẫu 01/CNKD để phần mềm tự động nhân tỷ lệ % ra số thuế GTGT và TNCN phải nộp.",
        "Điền đầy đủ bảng kê nhập - xuất - tồn hàng hóa và chi phí hoạt động trong kỳ vào Phụ lục 01-2/BK-HĐKD."
      ]
    },
    {
      "stepTitle": "Nộp tờ khai và tiền thuế qua eTax Mobile / eTax",
      "actions": [
        "Nộp tờ khai 01/CNKD chậm nhất ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý).",
        "Lưu ý: Không còn phải nộp lệ phí môn bài cho hộ kinh doanh từ năm 2026 theo NQ 198/2025/QH15."
      ]
    }
  ],
  "rules": [
    "Thuế GTGT phải nộp = Doanh thu tính thuế GTGT x Tỷ lệ % thuế GTGT (1%, 2%, 3%, hoặc 5%).",
    "Thuế TNCN phải nộp = Doanh thu tính thuế TNCN x Tỷ lệ % thuế TNCN (0,5%, 1%, 1,5%, 2%, hoặc 5%).",
    "Ngưỡng doanh thu không chịu thuế từ 01/01/2026: <= 200.000.000 đồng/năm."
  ],
  "pitfalls": [
    "Không tách riêng doanh thu bán hàng hóa (1,5%) và doanh thu dịch vụ/ăn uống (4,5% hoặc 7%) trên sổ sách và tờ khai, dẫn đến bị áp toàn bộ doanh thu theo mức tỷ lệ cao nhất.",
    "Bán hàng thu tiền qua tài khoản cá nhân hoặc ví điện tử nhưng bỏ sót không xuất hóa đơn và không kê khai doanh thu trên 01/CNKD.",
    "Quên lập Phụ lục 01-2/BK-HĐKD (bảng kê chi phí và hàng tồn kho) nộp kèm tờ khai 01/CNKD."
  ],
  "checklist": [
    "Tờ khai 01/CNKD kèm Phụ lục 01-2/BK-HĐKD đã nộp đúng hạn.",
    "Bảng phân loại doanh thu theo từng nhóm tỷ lệ % ngành nghề.",
    "Bộ sổ kế toán hộ kinh doanh theo Thông tư 88/2021/TT-BTC và dữ liệu HĐĐT máy tính tiền.",
    "Giấy nộp tiền NSNN (GTGT và TNCN hộ kinh doanh) khớp số liệu tờ khai."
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
