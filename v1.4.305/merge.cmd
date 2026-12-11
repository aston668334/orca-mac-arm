@echo off
rem Merge the parts of the Windows installer and show its SHA-256.
rem Compare the result with the line for orca-windows-setup.exe in SHA256SUMS.
cd /d "%~dp0"
copy /b /y orca-windows-setup.exe.part00+orca-windows-setup.exe.part01+orca-windows-setup.exe.part02+orca-windows-setup.exe.part03+orca-windows-setup.exe.part04 orca-windows-setup.exe >nul
certutil -hashfile orca-windows-setup.exe SHA256
findstr orca-windows-setup.exe SHA256SUMS
