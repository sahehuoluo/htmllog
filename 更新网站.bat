@echo off
cd /d "%~dp0"
echo [1/3] git add + commit ...
git add .
git commit -m "update log"
git branch -f master main
echo [2/3] push main + master to Gitee + GitHub ...
git push origin main master
if errorlevel 1 goto fail
echo [3/3] Done. GitHub Pages will update in about 1 minute.
echo Check: https://18583757392.github.io/htmllog/html/index.html
pause
exit /b 0
:fail
echo.
echo FAILED - check network or credentials.
pause
exit /b 1