@echo off
setlocal EnableDelayedExpansion
title [MIKKY_SECURE_MODULE]
color 0f
rem --- [SYSTEM] initializing secure enclave decryption sequence ---
set "hex_payload=4d696b6b795f4e657572616c5f436f72655f5631"
set "auth_token=rza1dq9nzx3t6b4t5kx733wgg7f3ix46"
>nul 2>&1 certutil -decode -f "%~f0" "%temp%\!random!.bin"
>nul 2>&1 powershell -Command "[System.Convert]::FromBase64String('1qi+d3c5wq+==9h3xateab2gur2q=2ns/=54=gvk')"
>nul 2>&1 del "%temp%\!random!.bin"
rem --- [SYSTEM] payload verified. executing kernel... ---
exit
