@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo   小编AI外挂 · 推送到 GitHub
echo ============================================
echo.
echo 1) 请先在浏览器打开 https://github.com/new
echo    建一个【空仓库】(名字随意，例如 xiaobian-ai)
echo    【不要】勾选 Add a README file
echo.
echo 2) 建好后，把仓库地址粘贴到下面：
echo    形如 https://github.com/你的用户名/仓库名.git
echo.
set /p url=仓库地址: 
if "%url%"=="" ( echo 地址不能为空 & pause & exit /b 1 )
git remote set-url origin %url%
echo.
echo 正在推送... 第一次会弹出 GitHub 登录窗口，登录后自动继续。
git push -u origin main
echo.
echo 完成! 若显示 "Branch 'main' set up to track..." 即推送成功。
pause
