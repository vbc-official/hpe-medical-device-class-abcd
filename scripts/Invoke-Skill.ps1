<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-medical-device-class-abcd.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-medical-device-class-abcd'
)

$ErrorActionPreference = 'Stop'
$SkillId = '354'
$SkillSlug = 'hpe-medical-device-class-abcd'
$RepoUrl = 'https://github.com/vbc-official/hpe-medical-device-class-abcd.git'

$RequiredInputs = @(
    @{ Field = 'Catalogue & Tài liệu kỹ thuật (IFU)'; Detail = 'Thông số kỹ thuật, hướng dẫn sử dụng (IFU), nguyên lý hoạt động, thời gian tiếp xúc với cơ thể và mục đích sử dụng từ nhà sản xuất.' },
    @{ Field = 'Giấy chứng nhận ISO 13485'; Detail = 'Chứng chỉ hệ thống quản lý chất lượng ISO 13485 của cơ sở sản xuất còn hiệu lực và đúng phạm vi sản phẩm.' },
    @{ Field = 'CFS & Thư ủy quyền (LOA)'; Detail = 'Giấy chứng nhận lưu hành tự do (CFS) còn hạn và Thư ủy quyền của chủ sở hữu trang thiết bị y tế (theo mẫu Nghị định 98).' },
    @{ Field = 'Giấy xác nhận đủ điều kiện bảo hành'; Detail = 'Văn bản xác nhận cơ sở đủ điều kiện bảo hành do chủ sở hữu cấp (trừ thiết bị sử dụng một lần).' }
)
$Checklist = @(
    'Bản phân loại Trang thiết bị y tế (A/B/C/D) kèm luận giải quy tắc theo Thông tư 05/2022/TT-BYT.',
    'Bộ hồ sơ pháp lý chuẩn hóa: ISO 13485, CFS, LOA, Giấy xác nhận bảo hành và bản dịch tiếng Việt.',
    'Bản tiêu chuẩn áp dụng và Tài liệu hướng dẫn sử dụng tiếng Việt (đối với Loại A, B) hoặc Bộ hồ sơ CSDT (đối với Loại C, D).',
    'Phiếu tiếp nhận Công bố tiêu chuẩn áp dụng / Số lưu hành và xác nhận kê khai giá.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Phân loại Trang thiết bị y tế (Loại A, B, C, D) và công bố tiêu chuẩn'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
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
