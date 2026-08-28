@echo off
chcp 936 >nul
title ESurfingDialer-Onekey - 首次配置
setlocal enabledelayedexpansion

set "config_file=%~dp0config.txt"

echo ============================================
echo   天翼校园拨号器 - 首次配置
echo   请输入你的账号和密码，将保存到 config.txt
echo ============================================
echo.

set /p "account=请输入账号: "
if "!account!"=="" (
  echo.
  echo [错误] 账号不能为空，已取消。
  pause
  exit /b 1
)

set /p "pwd=请输入密码: "
if "!pwd!"=="" (
  echo.
  echo [错误] 密码不能为空，已取消。
  pause
  exit /b 1
)

echo account=!account!>"%config_file%"
echo pwd=!pwd!>>"%config_file%"

echo.
echo [完成] 配置已保存到 config.txt
echo   账号: !account!
echo   密码: !pwd!
echo.
echo 现在可以运行 启动天翼脚本.bat 开始拨号了。
echo.
pause
