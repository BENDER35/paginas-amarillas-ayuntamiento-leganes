# 📖 Educational guide — Yellow Pages of the Leganés Town Council

A step-by-step guide for anyone who has never programmed or never used the terminal.
By the end you will be able to run the search tool on Linux (Java) and Windows (.NET),
run searches, understand the data and add your own cards to the CSV.

**Contents:** 1. What this is · 2. Requirements · 3. Unzip · 4. Linux (Java) ·
5. Windows (.NET) · 6. First searches (exercises) · 7. How to read a card ·
8. Add or correct data · 9. Build and test · 10. Common problems · 11. Glossary

---

## 1. What this is

It is a "phone book" of the Leganés Town Council made as a program:

- It contains **51 cards** (27 reference people: the Mayor, the 6 deputy mayors,
  delegated councillors and the 2023-2027 Corporation opposition; municipal services
  such as 010, Local Police or Social Services; and the 3 District Councils).
- Each card gives name, role/area, phone, email (if published), address, website,
  hours, notes and **the official source** (the leganes.org page the data came from).
- There are two twin programs: one in **Java for Linux** and one in **.NET for Windows**.
  Both read the same data file `datos/contactos.csv`.

> ⚠️ If a direct phone number is not published on the municipal website, the card says
> so ("use switchboard/010"). We do not invent numbers: honest data beats fake data.

## 2. Requirements

| You need | For what | How to check |
|---|---|---|
| **Java 11 or higher** | Run the Linux version (`buscador.jar`) | In a terminal: `java -version` |
| **.NET 8** (runtime or SDK) | Run/build the Windows version | In cmd/PowerShell: `dotnet --version` |
| **Python 3** (optional) | Validate the database | `python3 --version` |

Without Java/.NET the program will not start: like trying to open a PDF without a reader.
Install them from <https://adoptium.net> (Java) or <https://dotnet.microsoft.com/download>
(.NET 8). The Windows ZIP built with `--self-contained false` needs the .NET 8 runtime;
rebuild it as self-contained (see §9) if you do not want to install it.

## 3. Unzip

1. Download the ZIP from the **Releases** tab (or use the project as it is).
2. Right-click → *Extract here* (or `unzip paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip`).
3. You will get a folder with `java/`, `windows-dotnet/`, `datos/`, `docs/` and this guide.

**Important:** the program looks for its data in the `datos/` folder next to it.
Do not move the `.jar`/`.exe` alone to another folder without `datos/contactos.csv`,
or it will say "Data file not found". Move everything together and it works.

## 4. Linux (Java)

Open a terminal inside the project folder (right-click → *Open terminal here*):

```bash
java -jar java/buscador.jar            # interactive menu
java -jar java/buscador.jar --ayuda    # command help
```

In the interactive menu choose `1` to search, `2` to list everything,
`3` to see only reference people and `0` to exit.

## 5. Windows (.NET)

1. With the release ZIP: go into `windows/` and run `PaginasAmarillasLeganes.exe`.
   - Quick way: double-click `ejecutar-windows.bat` (builds if needed and opens the program).
2. From source (with the .NET SDK installed):

```bat
cd windows-dotnet
compilar-windows.bat          :: creates publish\PaginasAmarillasLeganes.exe + data
ejecutar-windows.bat --buscar 010
probar.bat                    :: test suite (must say TODO OK)
```

In the Windows terminal every command in this project works the same:
`PaginasAmarillasLeganes.exe --listar`, `--buscar hacienda`, `--buscar Recuenco --json`…

## 6. First searches (exercises)

Try these commands and watch the result (on Linux prefix `java -jar java/buscador.jar`):

| Exercise | Command | What you should see |
|---|---|---|
| 1. The Mayor | `--buscar Alcalde` | Miguel Ángel Recuenco Checa, Mayor-President (and the deputy mayors) |
| 2. A councillor, no accent | `--buscar Recuenco` | Miguel Ángel Recuenco Checa + Mayor's Office |
| 3. The citizen phone | `--buscar 010` | 010, 91 248 90 10 and Mon-Fri 8:00-21:30 hours |
| 4. By area, two words | `--buscar "servicios sociales"` | Jesús Rodríguez Díaz and Social Services |
| 5. By district | `--buscar Zarzaquemada` | Carlos José Delgado Pulido and the District Council |
| 6. By phone | `--buscar "912 489 092"` | Leganés Local Police (emergency 092) |
| 7. Everything | `--listar` | All 51 entries |
| 8. For other programs | `--buscar Recuenco --json` | A JSON line with the card fields |

Search tricks:

- **Accents and case do not matter:** `RECUENCO`, `Recuenco` and `recuenco` find the same thing.
- **Every word must appear:** "servicios sociales" requires both; "servicios xyz" returns nothing.
- It searches name, role, area, phone, email, address, website and notes at once.

## 7. How to read a card

```
• [P02] Carlos José Delgado Pulido  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejal Delegado de Obras, Mantenimiento e Infraestructuras, Patrimonio y Presidente de la Junta de Distrito de Zarzaquemada
  Teléfono   : 91 248 90 00 / 010 (91 248 90 10 desde fuera)
  Dirección  : Plaza Mayor 1, 28911 Leganés (Madrid)
  Web        : https://www.leganes.org/gobierno-municipal
  Notas      : Concejal del Grupo Municipal Unión por Leganés (ULEG), legislatura 2023-2027…
  Fuente     : https://www.leganes.org/gobierno-municipal
```

- `[P02]` is the card **code** (P=person, S=service, D=district).
- **Phone**: `91 248 90 00` alone is the switchboard: call and ask to be put through.
  **010** is the citizen information phone.
- **Source**: copy that address into your browser to check the updated data.

## 8. Add or correct data

1. Open `datos/contactos.csv` with a text editor (not Excel alone: it may change the format).
   Each line is a card; the separator is `;`.
2. Copy an existing line, change the `id` (e.g. `P28`) and fill in the fields:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo`: `persona`, `servicio` or `distrito`.
   - If an address spans two lines, separate them with `|` (shown as `, `).
   - **Do not use `;` inside a field**: use commas.
3. Save and validate: `python3 herramientas/validar-datos.py` must say "OK".
4. Search again: `--buscar your-surname` should find the new card.

## 9. Build and test

```bash
./probar-todo.sh                 # data + Java + .NET: must end with TODO OK
./java/compilar.sh               # rebuilds java/buscador.jar
./scripts/empaquetar-release.sh  # creates the release ZIP
```

On Windows: `windows-dotnet\compilar-windows.bat` and `probar.bat`.
For an `.exe` that needs no .NET installed (self-contained):

```bat
dotnet publish windows-dotnet\PaginasAmarillasLeganesWindows\...\*.csproj -c Release -r win-x64 --self-contained true -o publish
```

## 10. Common problems

| Problem | Likely cause | Solution |
|---|---|---|
| "java: command not found" | Java is missing | Install JDK 11+ (see §2) |
| "Data file not found" | You moved the `.jar`/`.exe` without `datos/` | Move the whole folder or use `--csv path/to/contactos.csv` |
| The `.exe` does not open | .NET 8 runtime is missing | Install it, or rebuild with `--self-contained true` |
| A search finds nothing | You typed two words and only one appears on the card | Try one word (surname or area) |
| Outdated data | The council changed its website | Edit the CSV (§8) and check the card's source |

## 11. Glossary

- **CSV**: text with `;`-separated columns. It is this project's "database".
- **JAR**: executable Java package (like an .exe, but cross-platform).
- **Switchboard**: the general number (91 248 90 00) that routes your call to a department.
- **010**: citizen information and service phone of the Leganés Town Council.
- **Source**: official leganes.org page each data item came from; use it to verify.

Questions? Check the full `README.md` and the exercises above: with
`--buscar 010` and `--buscar Alcalde` you have done half the work. 🙂
