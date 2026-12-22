@echo off
setlocal
set "mode=install"
if /i "%~1"=="undo" set "mode=undo"
pushd "%~dp0" || exit /b 1
if not exist "Setup.ahk" goto missing
if not exist "Keys.ahk" goto missing
call :findahk
if defined ahk goto setup
if "%mode%"=="undo" goto manual
where winget.exe >nul 2>&1 || goto manual
winget.exe install --id AutoHotkey.AutoHotkey --exact --source winget
call :findahk
if not defined ahk goto manual
:setup
"%ahk%" /ErrorStdOut /Validate "Keys.ahk" || goto fail
"%ahk%" /ErrorStdOut /Validate "Setup.ahk" || goto fail
start "" /wait "%ahk%" "%CD%\Setup.ahk" %mode%
if errorlevel 1 goto fail
popd
exit /b 0
:findahk
set "ahk="
for %%D in ("%ProgramFiles%" "%LOCALAPPDATA%\Programs" "%ProgramFiles(x86)%") do (
    for %%B in (AutoHotkey64.exe AutoHotkey32.exe) do (
        if not defined ahk if exist "%%~D\AutoHotkey\v2\%%B" set "ahk=%%~D\AutoHotkey\v2\%%B"
    )
)
exit /b 0
:manual
echo Install AutoHotkey v2 from https://www.autohotkey.com/ and retry.
goto fail
:missing
echo Extract the entire ZIP before running Install.cmd.
:fail
echo Setup failed.
popd
pause
exit /b 1
