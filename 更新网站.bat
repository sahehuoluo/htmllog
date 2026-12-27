@echo off
cd /d "%~dp0"
echo [1/4] git add + commit ...
git add .
git commit -m "update log"
echo [2/4] push main to Gitee + GitHub ...
git push origin main
if errorlevel 1 goto fail
echo [3/4] sync Gitee master ...
git checkout master
git merge main -m "sync master"
git push origin master
if errorlevel 1 goto fail
git checkout main
echo.
echo Done. GitHub Pages will update in about 1 minute.
echo Check: https://18583757392.github.io/htmllog/html/index.html
pause
exit /b 0
:fail
git checkout main
echo.
echo FAILED - check network or credentials.
pause
exit /b 1