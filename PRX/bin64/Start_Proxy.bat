@echo off
color 0a
echo ================================
echo      Menjalankan 3Proxy...
echo ================================
start "" 3proxy.exe 3proxy.cfg

:: Tunggu 1 detik supaya 3proxy mulai
timeout /t 1 >nul

:: Cek apakah 3proxy.exe berjalan
tasklist /FI "IMAGENAME eq 3proxy.exe" | find /I "3proxy.exe" >nul
if %errorlevel%==0 (
    echo [OK] Proxy sedang berjalan ✔
) else (
    echo [ERROR] Proxy gagal dijalankan ✘
)

pause
