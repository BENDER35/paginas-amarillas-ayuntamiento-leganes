@echo off
REM Ejecuta la version Windows ya compilada (publish\). Si no existe, compila antes.
setlocal
cd /d "%~dp0"
if not exist "publish\PaginasAmarillasLeganes.exe" call compilar-windows.bat || exit /b 1
cd publish
PaginasAmarillasLeganes.exe %*
endlocal
