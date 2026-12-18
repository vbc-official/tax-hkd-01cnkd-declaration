<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-hkd-01cnkd-declaration.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-hkd-01cnkd-declaration'
)

$ErrorActionPreference = 'Stop'
$SkillId = '044'
$SkillSlug = 'tax-hkd-01cnkd-declaration'
$RepoUrl = 'https://github.com/vbc-official/tax-hkd-01cnkd-declaration.git'

$RequiredInputs = @(
    @{ Field = 'Ngành nghề kinh doanh'; Detail = 'Phân phối cung cấp hàng hóa; Dịch vụ, xây dựng không bao thầu NVL; Sản xuất, vận tải, dịch vụ có gắn với hàng hóa, xây dựng có bao thầu NVL; Hoạt động khác.' },
    @{ Field = 'Sổ sách doanh thu & chi phí'; Detail = 'Tổng doanh thu bán hàng hóa dịch vụ phát sinh thực tế trong tháng/quý, hóa đơn đầu ra (kể cả máy tính tiền).' },
    @{ Field = 'Bảng kê hàng hóa mua vào/tồn kho'; Detail = 'Dữ liệu nhập - xuất - tồn hàng hóa và chi phí quản lý để điền Phụ lục 01-2/BK-HĐKD.' },
    @{ Field = 'Kỳ kê khai đăng ký'; Detail = 'Kê khai theo tháng (nếu doanh thu lớn) hay theo quý (mặc định cho hộ kê khai).' }
)
$Checklist = @(
    'Tờ khai 01/CNKD kèm Phụ lục 01-2/BK-HĐKD đã nộp đúng hạn.',
    'Bảng phân loại doanh thu theo từng nhóm tỷ lệ % ngành nghề.',
    'Bộ sổ kế toán hộ kinh doanh theo Thông tư 88/2021/TT-BTC và dữ liệu HĐĐT máy tính tiền.',
    'Giấy nộp tiền NSNN (GTGT và TNCN hộ kinh doanh) khớp số liệu tờ khai.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kê khai thuế Hộ kinh doanh Mẫu 01/CNKD sau khi bỏ thuế khoán 2026'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
