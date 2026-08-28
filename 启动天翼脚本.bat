@echo off
chcp 936 >nul
title ESurfingDialer-Onekey
setlocal enabledelayedexpansion

set "DIRNAME=%~dp0"
set "config_file=%DIRNAME%config.txt"
set "jar_file=%DIRNAME%ESurfingDialer-1.5.0-all.jar"

rem ===== 读取账号密码 =====
set "account="
set "pwd="
if exist "%config_file%" (
  for /F "usebackq tokens=1,2 delims==" %%a in ("%config_file%") do (
    if "%%a"=="account" set "account=%%b"
    if "%%a"=="pwd" set "pwd=%%b"
  )
)

rem ===== 首次使用引导配置 =====
if not defined account if not defined pwd (
  echo [提示] 未找到账号配置，正在引导首次配置...
  echo.
  call "%DIRNAME%首次配置.bat"
  set "account="
  set "pwd="
  if exist "%config_file%" (
    for /F "usebackq tokens=1,2 delims==" %%a in ("%config_file%") do (
      if "%%a"=="account" set "account=%%b"
      if "%%a"=="pwd" set "pwd=%%b"
    )
  )
)

if not defined account goto :noconfig
if not defined pwd goto :noconfig

rem ===== 定位 Java 运行环境 =====
set "JAVA_EXE="
if exist "%DIRNAME%jre\bin\java.exe" set "JAVA_EXE=%DIRNAME%jre\bin\java.exe"
if not defined JAVA_EXE (
  where java >nul 2>nul
  if not errorlevel 1 set "JAVA_EXE=java"
)
if not defined JAVA_EXE goto :nojava

rem ===== 启动拨号 =====
echo 账号为 %account%，开始拨号...
"%JAVA_EXE%" -jar "%jar_file%" -u "%account%" -p "%pwd%"
exit /b %errorlevel%

:noconfig
echo.
echo [错误] 未配置账号密码，请先运行 首次配置.bat
pause
exit /b 1

:nojava
echo.
echo [错误] 未找到 Java 运行环境。
echo 请按 README.md 说明下载 JRE 放到 jre\ 目录，或安装 Java 21 后重试。
pause
exit /b 1
