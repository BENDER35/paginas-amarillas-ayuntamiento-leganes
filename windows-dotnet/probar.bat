@echo off
REM Prueba la version Windows (.NET): compila y ejecuta busquedas reales.
setlocal
cd /d "%~dp0"
dotnet build PaginasAmarillasLeganesWindows\PaginasAmarillasLeganesWindows.csproj -c Release -v q --nologo || exit /b 1
set DLL=PaginasAmarillasLeganesWindows\bin\Release\net8.0\PaginasAmarillasLeganes.dll
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Recuenco | findstr /I "Recuenco" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar 010 | findstr "91 248 90 10" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Alcaldia | findstr /I "Recuenco" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --listar | findstr "91 248 90 00" || exit /b 1
dotnet "%DLL%" --csv ..\datos\contactos.csv --buscar Recuenco --json | findstr "Recuenco" || exit /b 1
echo TODO OK (.NET Windows)
endlocal
