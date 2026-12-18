#!/usr/bin/env python3
"""Python runner and input validator for tax-hkd-01cnkd-declaration."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
