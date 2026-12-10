#!/bin/bash
# Prueba la versión Java (Linux): compila y ejecuta búsquedas reales.
set -eu
cd "$(dirname "$0")/.."
fallos=0
comprobar() { # descripcion, patron esperado, salida
  if printf '%s' "$3" | grep -qi -- "$2"; then echo "OK  $1"; else echo "FALLO $1 (se esperaba: $2)"; printf '%s\n' "$3" | head -20; fallos=$((fallos+1)); fi
}
./java/compilar.sh
comprobar "busca alcalde sin tilde" "Miguel Ángel Recuenco" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Recuenco)"
comprobar "busca el 010" "91 248 90 10" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 010)"
comprobar "busca alcalde por cargo" "Miguel Ángel Recuenco" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Alcaldia)"
comprobar "busca por area sin acentos" "Jesús Rodríguez" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 'servicios sociales')"
comprobar "busca teniente de alcalde" "Carlos José Delgado" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar 'Zarzaquemada')"
comprobar "busca policia local por telefono" "912 489 092" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar '912 489 092')"
comprobar "sin resultados no rompe" "sin resultados" "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar xyznoexiste)"
comprobar "listar todo incluye centralita" "91 248 90 00" "$(java -jar java/buscador.jar --csv datos/contactos.csv --listar)"
comprobar "salida JSON valida" '"nombre":"Miguel Ángel Recuenco' "$(java -jar java/buscador.jar --csv datos/contactos.csv --buscar Recuenco --json | tr -d '\n')"
comprobar "modo interactivo (buscar y salir)" "Clara Polonio" "$(printf '1\nClara Polonio\n0\n' | java -jar java/buscador.jar --csv datos/contactos.csv)"
cd java && javac -encoding UTF-8 -d /tmp/clases-test-leganes ../java/src/PaginasAmarillasLeganes.java && java -cp /tmp/clases-test-leganes PaginasAmarillasLeganes --ayuda >/dev/null && echo "OK  arranque por clase + --ayuda"
[ "$fallos" -eq 0 ] && echo "TODO OK (Java)" || { echo "FALLOS: $fallos"; exit 1; }
