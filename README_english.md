# 📒 Yellow Pages of the Leganés Town Council

Search tool for **contact details and reference people of the Ayuntamiento de Leganés**
(Mayor's office, delegated councillorates, Citizen Service 010, municipal services
and District Councils).

> 🌐 Languages: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Step-by-step educational guide: [Spanish](docs/GUIA_espanol.md) ·
> [English](docs/GUIA_english.md) · [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 GitHub ↔ GitLab mirror: see [docs/MIRROR.md](docs/MIRROR.md)

## What is included?

| Content | Detail |
|---|---|
| 👤 **Reference people** | The **27 members of the Local Corporation 2023-2027**: Mayor **Miguel Ángel Recuenco Checa**, deputy mayors (Delgado Pulido, Oporto Martín, Polonio Córdoba, Benito Serrano, Bonet Atienza, Estévez Sánchez), the rest of the government team (Neria Castellano, Rodríguez Díaz, Jiménez García, Marín García, González Vergara) and the opposition (PSOE, Más Madrid, VOX and Podemos-IU-Alianza Verde), with role and municipal group |
| ☎️ **Key phones** | Switchboard **91 248 90 00** (Plaza Mayor, 1), Citizen Service **010** (from Leganés) / **91 248 90 10** (from outside), Mon-Fri 8:00-21:30 and weekends 10:00-20:00 |
| 🏛️ **Services and districts** | Electronic Office, Prior Appointment, Transparency, Local Police (092), Civil Protection, Social Services, Health, Urban Planning, Citizen Participation, the District Councils of San Nicasio, Zarzaquemada and La Fortuna, and information cards for the National Police and Civil Guard in Leganés |
| 🔎 **Search** | By name (with or without accents), role, councillorate, phone or keyword; interactive and command-line mode; JSON output |

Data checked on the official website **[www.leganes.org](https://www.leganes.org/)**
(Municipal Government, Local Corporation, Addresses and Phones and Municipal Services)
on 2026-12-10. When a direct phone number is not published, the card says so and
refers you to the switchboard/010: **no numbers or personal emails have been invented**.
Always confirm the data on the municipal website before using it for a procedure.

## Versions

| Platform | Technology | How to run it |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, no dependencies) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (console) | `PaginasAmarillasLeganes.exe --buscar hacienda` |

Both versions share the same data (`datos/contactos.csv`, `;` separator) and the same
options. They can also be tested on the other system (Java is cross-platform and the
.NET project builds on Linux).

## Quick use

```bash
# No arguments: interactive menu (search / list all / people / exit)
java -jar java/buscador.jar

# Direct searches (without accents also works: «recuenco»)
java -jar java/buscador.jar --buscar Recuenco
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "servicios sociales"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Recuenco --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # another data file
```

On Windows, the same commands with `PaginasAmarillasLeganes.exe`
(see `windows-dotnet\ejecutar-windows.bat`).

## Build and test

```bash
./probar-todo.sh          # data + Java + .NET (full test suite)
./java/compilar.sh        # builds java/buscador.jar
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publishes publish\PaginasAmarillasLeganes.exe
windows-dotnet\probar.bat             :: .NET test suite
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Structure

```
datos/contactos.csv                 ← database (51 entries, official source cited in each row)
java/src/PaginasAmarillasLeganes.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasLeganesWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← build / test / run on Windows
herramientas/validar-datos.py       ← database validation
probar-todo.sh · scripts/           ← full suite, packaging and mirror
docs/GUIA_*.md · docs/MIRROR.md     ← educational guide (4 languages) and bidirectional mirror
.github/workflows/ · .gitlab-ci.yml ← CI and automatic GitHub ↔ GitLab mirror
```

## Download (release)

The **Releases** tab includes a ZIP with the Java `.jar`, the Windows `.exe`,
the data and the documentation. You can also package it yourself:

```bash
./scripts/empaquetar-release.sh   # creates paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip
```

## Notice

Informational project with no official affiliation to the Leganés Town Council.
People and phone numbers correspond to the Corporation and services published on
leganes.org (2023/2027 term); they may change: if in doubt, call **010** or visit
[www.leganes.org](https://www.leganes.org/). In an emergency, call **112**.

## Licence

MIT — see `LICENSE`.
