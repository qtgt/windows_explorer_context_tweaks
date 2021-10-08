@echo off
title Windows 11 新旧版资源管理器切换

>NUL 2>&1 REG.exe query "HKU\S-1-5-19" || (
    ECHO SET UAC = CreateObject^("Shell.Application"^) > "%TEMP%\Getadmin.vbs"
    ECHO UAC.ShellExecute "%~f0", "%1", "", "runas", 1 >> "%TEMP%\Getadmin.vbs"
    "%TEMP%\Getadmin.vbs"
    DEL /f /q "%TEMP%\Getadmin.vbs" 2>NUL
    Exit /b
)

:menu
cls
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
echo 欢迎使用落尘之木脚本
echo.
echo 请选择项目: 
echo.&echo 【1】Win11转回旧版资源管理器
echo.&echo 【2】Win11恢复新版资源管理器
echo.&echo 请输入数字1回车确认
echo.

set /p user_input=请输入数字:
if %user_input% equ 1 goto old
if %user_input% equ 2 goto new
echo 输入错误, 请重新输入数字.
pause
goto menu

:old
reg add "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /v "{e2bf9676-5f8f-435c-97eb-11607a5bedf7}" /f
taskkill /f /im explorer.exe & start explorer.exe
echo 已成功转到旧版资源管理器
pause
goto menu

:new
reg delete "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked" /f
taskkill /f /im explorer.exe & start explorer.exe
echo 已成功恢复新版资源管理器
pause
goto menu
