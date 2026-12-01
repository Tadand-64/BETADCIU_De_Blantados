@echo off
setlocal EnableDelayedExpansion
title BETADCIU - Lanzador
set "CFG=%~dp0rutas_betadciu.txt"
if not exist "%CFG%" call :configurar
for /f "usebackq tokens=1,* delims==" %%A in ("%CFG%") do set "%%A=%%B"

:menu
cls
echo ==========================================
echo              B E T A D C I U
echo ==========================================
echo.
echo   [1] Primera parte  - Engine Reworked
echo   [2] Segunda parte  - Update 11.6
echo   [C] Cambiar las rutas de los juegos
echo   [S] Salir
echo.
choice /c 12CS /n /m "Elige una opcion: "
if errorlevel 4 exit /b
if errorlevel 3 goto cambiar
if errorlevel 2 goto p2
if errorlevel 1 goto p1
goto menu

:p1
if not exist "!PARTE1!" (
  echo No encuentro la primera parte. Elige C para cambiar la ruta.
  pause
  goto menu
)
for %%F in ("!PARTE1!") do start "" /D "%%~dpF" "%%~fF"
exit /b

:p2
if not exist "!PARTE2!" (
  echo No encuentro la segunda parte. Elige C para cambiar la ruta.
  pause
  goto menu
)
for %%F in ("!PARTE2!") do start "" /D "%%~dpF" "%%~fF"
exit /b

:cambiar
del "%CFG%" >nul 2>&1
call :configurar
for /f "usebackq tokens=1,* delims==" %%A in ("%CFG%") do set "%%A=%%B"
goto menu

:configurar
echo Se abriran dos ventanas para que elijas los juegos.
call :elegir "PRIMERA parte - Engine Reworked, elige su BETADCIU.exe" P1
call :elegir "SEGUNDA parte - Update 11.6, elige su BETADCIU.exe" P2
>"%CFG%" echo PARTE1=!P1!
>>"%CFG%" echo PARTE2=!P2!
exit /b

:elegir
set "%~2="
for /f "usebackq delims=" %%I in (`powershell -NoProfile -Command "Add-Type -AssemblyName System.Windows.Forms; $d=New-Object System.Windows.Forms.OpenFileDialog; $d.Title='%~1'; $d.Filter='BETADCIU.exe|*.exe'; if($d.ShowDialog() -eq 'OK'){$d.FileName}"`) do set "%~2=%%I"
exit /b
