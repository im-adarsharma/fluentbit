@echo off
REM Run this script as Administrator!

REM Switch to D: drive and Fluent Bit directory
D:
cd \fluentbit

REM Install Fluent Bit as a Windows service with explicit service name and config path
.\fluent-bit.exe --install-service --service-name FluentBit --config D:\fluentbit\fluent-bit.conf

REM Start the Fluent Bit service
net start FluentBit

REM Pause to see any messages
pause
