#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="044"
SKILL_SLUG="tax-hkd-01cnkd-declaration"
REPO_URL="https://github.com/vbc-official/tax-hkd-01cnkd-declaration.git"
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
  printf '  - %s: %s\n' "Ngành nghề kinh doanh" "Phân phối cung cấp hàng hóa; Dịch vụ, xây dựng không bao thầu NVL; Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu NVL; Hoạt động khác."
  printf '  - %s: %s\n' "Sổ sách doanh thu & chi phí" "Tổng doanh thu bán hàng hóa dịch vụ phát sinh thực tế trong tháng/quý, hóa đơn đầu ra (kể cả máy tính tiền)."
  printf '  - %s: %s\n' "Bảng kê hàng hóa mua vào/tồn kho" "Dữ liệu nhập - xuất - tồn hàng hóa và chi phí quản lý để điền Phụ lục 01-2/BK-HĐKD."
  printf '  - %s: %s\n' "Kỳ kê khai đăng ký" "Kê khai theo tháng (nếu doanh thu lớn) hay theo quý (mặc định cho hộ kê khai)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Tờ khai 01/CNKD kèm Phụ lục 01-2/BK-HĐKD đã nộp đúng hạn."
  printf '%s\n' "2. [ ] Bảng phân loại doanh thu theo từng nhóm tỷ lệ % ngành nghề."
  printf '%s\n' "3. [ ] Bộ sổ kế toán hộ kinh doanh theo Thông tư 88/2021/TT-BTC và dữ liệu HĐĐT máy tính tiền."
  printf '%s\n' "4. [ ] Giấy nộp tiền NSNN (GTGT và TNCN hộ kinh doanh) khớp số liệu tờ khai."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra ngưỡng doanh thu miễn thuế năm 2026"
  printf '   - %s\n' "Tính tổng doanh thu dự kiến/thực tế cả năm dương lịch của hộ kinh doanh."
  printf '   - %s\n' "Nếu tổng doanh thu <= 200 triệu đồng/năm (theo Luật 48/2024 áp dụng từ 01/01/2026): thuộc diện không chịu thuế GTGT và không phải nộp thuế TNCN (vẫn thực hiện khai báo doanh thu theo hướng dẫn quản lý thuế)."
  printf '%s\n' "2. Phân loại doanh thu theo 4 nhóm tỷ lệ % ngành nghề"
  printf '   - %s\n' "Nhóm 1 - Phân phối, cung cấp hàng hóa: GTGT 1%, TNCN 0,5%."
  printf '   - %s\n' "Nhóm 2 - Dịch vụ, xây dựng không bao thầu NVL: GTGT 5%, TNCN 2% (Cho thuê tài sản: GTGT 5%, TNCN 5%). Nhóm 3 - Sản xuất, vận tải, ăn uống, xây dựng có bao thầu NVL: GTGT 3%, TNCN 1,5%. Nhóm 4 - Khác: GTGT 2%, TNCN 1%."
  printf '%s\n' "3. Lập sổ sách kế toán hộ kinh doanh và hóa đơn máy tính tiền"
  printf '   - %s\n' "Mở hệ thống sổ kế toán đơn giản theo Thông tư 88/2021/TT-BTC (Sổ doanh thu, sổ chi tiết vật liệu/hàng hóa, sổ chi phí, sổ quỹ tiền mặt/ngân hàng)."
  printf '   - %s\n' "Sử dụng HĐĐT khởi tạo từ máy tính tiền nếu hộ kinh doanh thuộc nhóm bán lẻ, ăn uống, lưu trú trực tiếp đến người tiêu dùng."
  printf '%s\n' "4. Lập Tờ khai Mẫu 01/CNKD và Phụ lục 01-2/BK-HĐKD"
  printf '   - %s\n' "Điền doanh thu thực tế theo từng nhóm ngành nghề vào Mẫu 01/CNKD để phần mềm tự động nhân tỷ lệ % ra số thuế GTGT và TNCN phải nộp."
  printf '   - %s\n' "Điền đầy đủ bảng kê nhập - xuất - tồn hàng hóa và chi phí hoạt động trong kỳ vào Phụ lục 01-2/BK-HĐKD."
  printf '%s\n' "5. Nộp tờ khai và tiền thuế qua eTax Mobile / eTax"
  printf '   - %s\n' "Nộp tờ khai 01/CNKD chậm nhất ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý)."
  printf '   - %s\n' "Lưu ý: Không còn phải nộp lệ phí môn bài cho hộ kinh doanh từ năm 2026 theo NQ 198/2025/QH15."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Thuế GTGT phải nộp = Doanh thu tính thuế GTGT x Tỷ lệ % thuế GTGT (1%, 2%, 3%, hoặc 5%)."
  printf '  * %s\n' "Thuế TNCN phải nộp = Doanh thu tính thuế TNCN x Tỷ lệ % thuế TNCN (0,5%, 1%, 1,5%, 2%, hoặc 5%)."
  printf '  * %s\n' "Ngưỡng doanh thu không chịu thuế từ 01/01/2026: <= 200.000.000 đồng/năm."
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
