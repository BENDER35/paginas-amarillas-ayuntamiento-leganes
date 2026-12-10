#!/bin/bash
# Prueba la versión .NET (compilable también en Linux). En Windows: probar.bat
set -eu
cd "$(dirname "$0")/.."
PROJ=windows-dotnet/PaginasAmarillasLeganesWindows/PaginasAmarillasLeganesWindows.csproj
fallos=0
comprobar() {
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
dotnet build "$PROJ" -c Release -v q --nologo >/tmp/dotnet-build-leganes.log 2>&1 || { cat /tmp/dotnet-build-leganes.log; exit 1; }
DLL=$(find windows-dotnet/PaginasAmarillasLeganesWindows/bin/Release -name 'PaginasAmarillasLeganes.dll' | head -1)
comprobar "busca alcalde sin tilde" "Miguel Ángel Recuenco" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Recuenco)"
comprobar "busca el 010" "91 248 90 10" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "Miguel Ángel Recuenco" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Alcaldia)"
comprobar "busca por area sin acentos" "Jesús Rodríguez" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 'servicios sociales')"
comprobar "busca por distrito" "Carlos José Delgado" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 'Zarzaquemada')"
comprobar "busca policia local" "912 489 092" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar 'policia local')"
comprobar "sin resultados no rompe" "sin resultados" "$(dotnet "$DLL" --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 248 90 00" "$(dotnet "$DLL" --csv datos/contactos.csv --listar)"
comprobar "salida JSON" '"nombre":"Miguel Ángel Recuenco' "$(dotnet "$DLL" --csv datos/contactos.csv --buscar Recuenco --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Clara Polonio" "$(printf '1\nClara Polonio\n0\n' | dotnet "$DLL" --csv datos/contactos.csv)"
[ "$fallos" -eq 0 ] && echo "TODO OK (.NET)" || { echo "FALLOS: $fallos"; exit 1; }
