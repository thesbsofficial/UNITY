@echo off
echo Creating clean version without deletion detection...
echo.
copy "sbs-media-hub-FINAL.html" "sbs-media-hub-BACKUP-with-deletion.html"
echo Backup created: sbs-media-hub-BACKUP-with-deletion.html
echo.
echo Now removing deletion detection features...