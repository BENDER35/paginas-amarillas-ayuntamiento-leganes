# 📒 Páginas Amarillas del Ayuntamiento de Leganés

Buscador de **datos de contacto y personas de referencia del Ayuntamiento de Leganés**
(Alcaldía, concejalías delegadas, Atención a la Ciudadanía 010, servicios municipales
y Juntas de Distrito).

> 🌐 Idiomas / Languages / Hizkuntzak / Llingües: [Español](README.md) ·
> [English](README_english.md) · [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáctica paso a paso: [Español](docs/GUIA_espanol.md) ·
> [English](docs/GUIA_english.md) · [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 Espejo GitHub ↔ GitLab: ver [docs/MIRROR.md](docs/MIRROR.md)

## ¿Qué incluye?

| Contenido | Detalle |
|---|---|
| 👤 **Personas de referencia** | Las **27 personas de la Corporación Local 2023-2027**: Alcalde **Miguel Ángel Recuenco Checa**, los tenientes de alcalde (Delgado Pulido, Oporto Martín, Polonio Córdoba, Benito Serrano, Bonet Atienza, Estévez Sánchez), el resto del equipo de gobierno (Neria Castellano, Rodríguez Díaz, Jiménez García, Marín García, González Vergara) y la oposición (PSOE, Más Madrid, VOX y Podemos-IU-Alianza Verde), con cargo y grupo municipal |
| ☎️ **Teléfonos clave** | Centralita **91 248 90 00** (Plaza Mayor, 1), Atención a la Ciudadanía **010** (desde Leganés) / **91 248 90 10** (desde fuera), Lun-Vie 8:00-21:30 y fines de semana 10:00-20:00 |
| 🏛️ **Servicios y distritos** | Sede Electrónica, Cita Previa, Transparencia, Policía Local (092), Protección Civil, Servicios Sociales, Salud, Urbanismo, Participación Ciudadana, las Juntas de Distrito de San Nicasio, Zarzaquemada y La Fortuna, y fichas informativas de Policía Nacional y Guardia Civil en Leganés |
| 🔎 **Búsqueda** | Por nombre (con o sin tildes), cargo, concejalía, teléfono o palabra clave; modo interactivo y por comandos; salida JSON |

Datos consultados en la web oficial **[www.leganes.org](https://www.leganes.org/)**
(Gobierno Municipal, Corporación Local, Direcciones y Teléfonos y Servicios Municipales)
el 10-12-2026. Cuando un teléfono directo no está publicado, la ficha lo indica y remite
a la centralita/010: **no se han inventado números ni correos personales**. Confirma
siempre los datos en la web municipal antes de usarlos en un trámite.

## Versiones

| Plataforma | Tecnología | Cómo se ejecuta |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, sin dependencias) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasLeganes.exe --buscar hacienda` |

Ambas versiones comparten los mismos datos (`datos/contactos.csv`, separador `;`) y
las mismas opciones. Se pueden probar también en el otro sistema (Java es
multiplataforma y el proyecto .NET compila en Linux).

## Uso rápido

```bash
# Sin argumentos: menú interactivo (buscar / listar todo / personas / salir)
java -jar java/buscador.jar

# Búsquedas directas (sin tilde también funciona: «recuenco»)
java -jar java/buscador.jar --buscar Recuenco
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "servicios sociales"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Recuenco --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # otro archivo de datos
```

En Windows, los mismos comandos con `PaginasAmarillasLeganes.exe`
(ver `windows-dotnet\ejecutar-windows.bat`).

## Compilar y probar

```bash
./probar-todo.sh          # datos + Java + .NET (toda la batería)
./java/compilar.sh        # genera java/buscador.jar
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publica publish\PaginasAmarillasLeganes.exe
windows-dotnet\probar.bat             :: batería de pruebas .NET
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Estructura

```
datos/contactos.csv                 ← base de datos (51 entradas, fuente oficial citada en cada fila)
java/src/PaginasAmarillasLeganes.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasLeganesWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← compilar / probar / ejecutar en Windows
herramientas/validar-datos.py       ← validación de la base de datos
probar-todo.sh · scripts/           ← batería completa, empaquetado y espejo
docs/GUIA_*.md · docs/MIRROR.md     ← guía didáctica (4 idiomas) y espejo bidireccional
.github/workflows/ · .gitlab-ci.yml ← CI y espejo automático GitHub ↔ GitLab
```

## Descarga (release)

La pestaña **Releases** incluye un ZIP con el `.jar` de Java, el `.exe` de Windows,
los datos y la documentación. También puedes empaquetarlo tú:

```bash
./scripts/empaquetar-release.sh   # genera paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip
```

## Aviso

Proyecto informativo sin afiliación oficial con el Ayuntamiento de Leganés.
Las personas y teléfonos corresponden a la Corporación y servicios publicados en
leganes.org (legislatura 2023/2027); pueden cambiar: ante la duda, llama al
**010** o entra en [www.leganes.org](https://www.leganes.org/). En una emergencia,
llama al **112**.

## Licencia

MIT — ver `LICENSE`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`probar-todo.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-ayuntamiento-leganes.cmd` / `windows/paginas-amarillas-ayuntamiento-leganes.ps1`, o el proyecto .NET: `windows-dotnet/PaginasAmarillasLeganesWindows/PaginasAmarillasLeganesWindows.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-ayuntamiento-leganes.ps1 --list` · `windows\paginas-amarillas-ayuntamiento-leganes.cmd` |
| Android (APK) | `android/paginas-amarillas-ayuntamiento-leganes.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-ayuntamiento-leganes.sh` | `bash termux/paginas-amarillas-ayuntamiento-leganes.sh --install` · `bash termux/paginas-amarillas-ayuntamiento-leganes.sh --list` · `bash termux/paginas-amarillas-ayuntamiento-leganes.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-ayuntamiento-leganes · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-ayuntamiento-leganes
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
