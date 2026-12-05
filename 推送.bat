@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==========================================
echo   推送"习题详解"站点到 GitHub Pages
echo   仓库：https://github.com/THUYX/linsys-answers
echo ==========================================
echo.
echo 如果这是第一次推送，会弹出浏览器让你登录 GitHub，
echo 登录并授权后，文件会自动上传。
echo.
pause
git push -u origin main
echo.
if errorlevel 1 (
  echo [失败] 请确认：
  echo   1. 已在 GitHub 上创建了公开仓库 linsys-answers（不要勾选 README）；
  echo   2. 已登录有该仓库权限的 GitHub 账号。
) else (
  echo [成功] 代码已推送。
  echo 接下来：打开仓库 Settings -^> Pages -^> Branch 选 main、目录选 / (root) -^> Save。
  echo 等 1-2 分钟后访问：https://thuyx.github.io/linsys-answers/
)
echo.
pause
