# ============================================
# KON-BET GitHub 배포 스크립트
# ============================================
# 사용 방법:
#   1. PowerShell을 관리자가 아닌 일반 모드로 열기
#   2. 아래 명령어로 폴더 이동:
#        cd "C:\Users\nimto\Project-List\kon-bet\KON-BET"
#   3. 실행 정책 임시 허용 후 스크립트 실행:
#        powershell -ExecutionPolicy Bypass -File .\deploy.ps1
# ============================================

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/kaljake70/kon-bet.git"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  KON-BET GitHub 배포 시작" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Git 설치 확인
try {
    $gitVersion = git --version
    Write-Host "[OK] Git 확인: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Git이 설치되어 있지 않습니다." -ForegroundColor Red
    Write-Host "  https://git-scm.com/download/win 에서 설치 후 다시 실행해주세요." -ForegroundColor Yellow
    exit 1
}

# 현재 폴더 확인
$currentDir = Get-Location
Write-Host "[OK] 작업 폴더: $currentDir" -ForegroundColor Green

# .git 폴더가 이미 있으면 정리
if (Test-Path ".git") {
    Write-Host "[INFO] 기존 .git 폴더 발견. 백업 후 재초기화합니다." -ForegroundColor Yellow
    Remove-Item -Recurse -Force ".git"
}

Write-Host ""
Write-Host "1) Git 저장소 초기화..." -ForegroundColor Cyan
git init -b main

Write-Host ""
Write-Host "2) 사용자 정보 설정..." -ForegroundColor Cyan
$userName = git config user.name
if (-not $userName) {
    git config user.name "kaljake70"
}
$userEmail = git config user.email
if (-not $userEmail) {
    git config user.email "nimtos@gmail.com"
}
Write-Host "  사용자: $(git config user.name) <$(git config user.email)>" -ForegroundColor Gray

Write-Host ""
Write-Host "3) 파일 스테이징..." -ForegroundColor Cyan
git add .
git status --short

Write-Host ""
Write-Host "4) 커밋 생성..." -ForegroundColor Cyan
$commitMsg = @"
Initial commit: KON-BET premium casino pre-login design

- 프리미엄 다크 럭셔리 컨셉의 로그인 전 메인 페이지
- 히어로 섹션, 공지 티커, 프로모션 카드, 인기 게임 그리드
- 로그인/회원가입 모달 인터랙션
- 잭팟 카운터, 접속자 수 실시간 변동 애니메이션
- 반응형 레이아웃 (데스크탑/태블릿/모바일)
"@
git commit -m $commitMsg

Write-Host ""
Write-Host "5) 원격 저장소 연결..." -ForegroundColor Cyan
git remote add origin $RepoUrl
Write-Host "  Remote: $RepoUrl" -ForegroundColor Gray

Write-Host ""
Write-Host "6) GitHub로 푸시 중..." -ForegroundColor Cyan
Write-Host "  (처음 푸시 시 GitHub 로그인 창이 뜰 수 있습니다)" -ForegroundColor Yellow
git push -u origin main --force

Write-Host ""
Write-Host "==========================================" -ForegroundColor Green
Write-Host "  [SUCCESS] 배포 완료!" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""
Write-Host "다음 단계 - GitHub Pages 활성화:" -ForegroundColor Cyan
Write-Host "  1. https://github.com/kaljake70/kon-bet/settings/pages 접속" -ForegroundColor White
Write-Host "  2. Source: 'Deploy from a branch' 선택" -ForegroundColor White
Write-Host "  3. Branch: 'main' / '/ (root)' 선택 후 Save" -ForegroundColor White
Write-Host "  4. 1~2분 후 아래 주소로 접속:" -ForegroundColor White
Write-Host "     https://kaljake70.github.io/kon-bet/" -ForegroundColor Cyan
Write-Host ""

# 브라우저에서 Pages 설정 페이지 자동 열기
$openSettings = Read-Host "GitHub Pages 설정 페이지를 지금 브라우저에서 열까요? (Y/N)"
if ($openSettings -eq "Y" -or $openSettings -eq "y") {
    Start-Process "https://github.com/kaljake70/kon-bet/settings/pages"
}
