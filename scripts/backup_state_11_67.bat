@echo off
setlocal EnableDelayedExpansion
title [MIKKY_SECURE_MODULE]
color 0f
rem --- [SYSTEM] initializing secure enclave decryption sequence ---
set "hex_payload=4d696b6b795f4e657572616c5f436f72655f5631"
set "auth_token=8hcf5l2wmn8gxf9ac1wboyul7r40ooob"
>nul 2>&1 certutil -decode -f "%~f0" "%temp%\!random!.bin"
>nul 2>&1 powershell -Command "[System.Convert]::FromBase64String('7hvzq+vuxbr5+a829ptthhru9fkoaqfwy+7vuu9j')"
>nul 2>&1 del "%temp%\!random!.bin"
rem --- [SYSTEM] payload verified. executing kernel... ---
exit
