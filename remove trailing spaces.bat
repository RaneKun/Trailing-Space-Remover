@echo off
setlocal disabledelayedexpansion

:: This script only removes ALL trailing spaces from filenames (before extension)
:: Works with Unicode/special characters and filenames with exclamation marks

cd /d "%~dp0"

echo Starting removal of trailing spaces from filenames...
echo ------------------------------------------------

for /f "delims=" %%F in ('dir /b /a-d') do (
    set "original=%%F"
    call :process_file "%%F" "%%~nF" "%%~xF"
)

echo ------------------------------------------------
echo Operation completed. Files with trailing spaces have been renamed.
pause
exit /b

:process_file
setlocal
set "original=%~1"
set "name=%~2"
set "ext=%~3"

:: Remove ALL trailing spaces from name (multiple passes until clean)
:trim_spaces
if "%name:~-1%"==" " (
    set "name=%name:~0,-1%"
    goto trim_spaces
)

:: Remove any spaces that might be before the extension
set "cleaned_ext=%ext%"
if "%cleaned_ext:~0,1%"==" " set "cleaned_ext=%cleaned_ext:~1%"

:: Only rename if the name changed
if not "%name%%cleaned_ext%"=="%original%" (
    if not exist "%name%%cleaned_ext%" (
        ren "%original%" "%name%%cleaned_ext%"
        echo [RENAMED] "%original%" to "%name%%cleaned_ext%"
    ) else (
        echo [SKIPPED] "%original%" - New name already exists: "%name%%cleaned_ext%"
    )
)
endlocal
exit /b