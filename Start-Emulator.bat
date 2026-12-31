@echo off
set ANDROID_HOME=C:\Android\Sdk
set ANDROID_SDK_ROOT=C:\Android\Sdk
start "" "C:\Android\Sdk\emulator\emulator.exe" -avd Test_Android15 -no-snapshot-load
