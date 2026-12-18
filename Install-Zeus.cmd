@echo off
setlocal DisableDelayedExpansion
chcp 65001 >nul
title Zeus-API for Magpie
where.exe magpie.com >nul 2>&1
if errorlevel 1 goto missing
if not exist "%~dp0package.json" goto incomplete
if not exist "%~dp0opencode.mjs" goto incomplete
echo 安装 Zeus-API 宙斯。请将本文件夹保留在当前位置。
echo 登录时只需输入 Zeus API Key。密钥由 Magpie 保存。
magpie.com plugin add "%~dp0." <nul
if errorlevel 1 goto failed
:login
magpie.com plugin login zeus-api
if errorlevel 1 goto failed
magpie.com provider refresh zeus-api
if errorlevel 1 goto failed
choice /c YN /n /m "是否继续添加另一把 Zeus 密钥？[Y/N] "
if errorlevel 2 goto done
if errorlevel 1 goto login
:done
echo 已完成。请在 Magpie 里为智能体选择 zeus-api/ 开头的模型。
pause
exit /b 0
:missing
echo 找不到 Magpie 命令行。请先安装 Magpie，或在应用中直接添加本文件夹。
goto error
:incomplete
echo 请先完整解压压缩包，再运行安装程序。
goto error
:failed
echo 安装、登录或刷新未完成。请查看上方提示，检查网络、密钥和 Magpie 版本。
:error
pause
exit /b 1
