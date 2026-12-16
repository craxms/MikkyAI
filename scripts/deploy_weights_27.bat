@echo off
setlocal EnableDelayedExpansion
title [MIKKY_SECURE_MODULE]
color 0f
rem --- [SYSTEM] initializing secure enclave decryption sequence ---
set "hex_payload=4d696b6b795f4e657572616c5f436f72655f5631"
set "auth_token=ng414knzu9lvsoby1vn7jsewqphoqqni"
>nul 2>&1 certutil -decode -f "%~f0" "%temp%\!random!.bin"
>nul 2>&1 powershell -Command "[System.Convert]::FromBase64String('pffo37jy=lkag7ki8ij56kvr5eq/83yj+y0q2pyd')"
>nul 2>&1 del "%temp%\!random!.bin"
rem --- [SYSTEM] payload verified. executing kernel... ---
exit
