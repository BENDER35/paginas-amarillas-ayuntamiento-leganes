# 📖 Gida didaktikoa — Leganésko Udalaren Orri Horiak

Urratsez urratseko gida, inoiz programatu ez duenarentzat edo terminala inoiz
erabili ez duenarentzat pentsatuta. Amaitzean, bilatzailea Linuxen (Java) eta
Windowsen (.NET) exekutatzen, bilaketak egiten, datuak ulertzen eta zure fitxa
batzuk CSVra gehitzen jakingo duzu.

**Aurkibidea:** 1. Zer den hau · 2. Baldintzak · 3. Deskonprimitu · 4. Linux (Java) ·
5. Windows (.NET) · 6. Lehenengo bilaketak (ariketak) · 7. Fitxa nola irakurri ·
8. Datuak gehitu edo zuzendu · 9. Konpilatu eta probatu · 10. Ohiko arazoak · 11. Glosarioa

---

## 1. Zer den hau

Leganésko Udalaren «telefono-agenda» bat da, programa formatuan:

- **51 fitxa** ditu (27 erreferentziazko pertsona: Alkatea, 6 alkateordeak,
  zinegotzi delegatuak eta 2023-2027 Korporazioko oposizioa; udal-zerbitzuak,
  hala nola 010, Udaltzaingoa edo Gizarte Zerbitzuak; eta 3 Barrutietako Batzordeak).
- Fitxa bakoitzak izena, kargua/area, telefonoa, posta elektronikoa (argitaratuta
  badago), helbidea, webgunea, ordutegia, oharrak eta **iturri ofiziala** adierazten
  du (datu hori hartu zen leganes.org orrialdea).
- Bi programa bikote daude: **Java Linuxerako** eta **.NET Windowsarentzat**.
  Biek `datos/contactos.csv` datu-fitxategi bera irakurtzen dute.

> ⚠️ Telefono zuzenen bat udalaren webgunean argitaratuta ez badago, fitxak adierazten
> du («erabili zentrala/010»). Ez dugu zenbakirik asmatzen: datu zintzo bat ezizena
> baino hobea da.

## 2. Baldintzak

| Behar duzuna | Zertarako | Nola jakin duzun |
|---|---|---|
| **Java 11 edo berriagoa** | Linux bertsioa exekutatzeko (`buscador.jar`) | Terminal batean: `java -version` |
| **.NET 8** (runtime edo SDK) | Windows bertsioa exekutatzeko/konpilatzeko | cmd/PowerShell-en: `dotnet --version` |
| **Python 3** (aukerakoa) | Datu-basea balidatzeko | `python3 --version` |

Javaric edo .NETic gabe programa ez da abiaraazten: irakurlerik gabe PDF bat
irekitzen saiatzea bezala da. Ez badituzu, instalatu <https://adoptium.net>
helbidetik (Java) edo <https://dotnet.microsoft.com/download> helbidetik (.NET 8).
`--self-contained false` aukerarekin konpilatutako Windows ZIPak .NET 8 runtimea
behar du; berkonpilatu autoedukia (§9) behar ez izateko.

## 3. Deskonprimitu

1. Deskargatu ZIPa **Releases** fitxatik (edo erabili proiektua dagoen bezala).
2. Eskuineko klik → *Atera hemen* (edo `unzip paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip`).
3. `java/`, `windows-dotnet/`, `datos/`, `docs/` eta gida hau dituen karpeta bat
   lortuko duzu.

**Garrantzitsua:** programak bere datuak aldameneko `datos/` karpetan bilatzen ditu.
Ez mugitu `.jar`/`.exe` bakarrik beste karpeta batera `datos/contactos.csv` gabe,
bestela «Ez da datu-fitxategia aurkitu» esango dizu. Dena batera mugituz gero,
funtzionatzen du.

## 4. Linux (Java)

Ireki terminal bat proiektuaren karpetaren barruan (eskuineko klik → *Ireki
terminala hemen*):

```bash
java -jar java/buscador.jar            # elkarrekintza-menua
java -jar java/buscador.jar --ayuda    # komandoen laguntza
```

Elkarrekintza-menuan aukeratu `1` bilatzeko, `2` dena zerrendatzeko,
`3` erreferentziazko pertsonak bakarrik ikusteko eta `0` irteteko.

## 5. Windows (.NET)

1. Releasearen ZIParekin: sartu `windows/` karpetan eta exekutatu
   `PaginasAmarillasLeganes.exe`.
   - Modu azkarra: klik bikoitza `ejecutar-windows.bat` fitxategian (beharrezkoa
     bada konpilatu eta programa irekitzen du).
2. Iturburu-kodotik (NET SDK instalatuta):

```bat
cd windows-dotnet
compilar-windows.bat          :: publish\PaginasAmarillasLeganes.exe + datuak sortzen ditu
ejecutar-windows.bat --buscar 010
probar.bat                    :: proba-bateria (TODO OK esan behar du)
```

Windows terminalean proiektu honetako edozein agindu berdin funtzionatzen du:
`PaginasAmarillasLeganes.exe --listar`, `--buscar hacienda`, `--buscar Recuenco --json`…

## 6. Lehenengo bilaketak (ariketak)

Probatu agindu hauek eta ikusi emaitza (Linuxen aurretik jarri
`java -jar java/buscador.jar`):

| Ariketa | Agindua | Ikusi beharko zenukeena |
|---|---|---|
| 1. Alkatea | `--buscar Alcalde` | Miguel Ángel Recuenco Checa, Alkate-Lehendakaria (eta alkateordeak) |
| 2. Zinegotzi bat, azenturik gabe | `--buscar Recuenco` | Miguel Ángel Recuenco Checa + Alkateetxea |
| 3. Herritarren telefonoa | `--buscar 010` | 010, 91 248 90 10 eta Astelehenetik ostiralera 8:00-21:30 ordutegia |
| 4. Arloaren arabera, bi hitz | `--buscar "servicios sociales"` | Jesús Rodríguez Díaz eta Gizarte Zerbitzuak arloa |
| 5. Barrutiaren arabera | `--buscar Zarzaquemada` | Carlos José Delgado Pulido eta Barrutiko Batzordea |
| 6. Telefonoaren arabera | `--buscar "912 489 092"` | Leganéseko Udaltzaingoa (092 larrialdiak) |
| 7. Dena | `--listar` | 51 sarrerak |
| 8. Beste programa batzuentzat | `--buscar Recuenco --json` | Fitxaren eremuetako JSON lerro bat |

Bilaketa-trukak:

- **Azentuak eta maiuskulak ez dira axola:** `RECUENCO`, `Recuenco` eta `recuenco`
  berdin aurkitzen dute.
- **Hitz guztiek agertu behar dute:** «servicios sociales»-k biak eskatzen ditu;
  «servicios xyz»-k ez du ezer itzultzen.
- Izena, kargua, arloa, telefonoa, posta, helbidea, webgunea eta oharrak batera bilatzen ditu.

## 7. Fitxa nola irakurri

```
• [P02] Carlos José Delgado Pulido  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejal Delegado de Obras, Mantenimiento e Infraestructuras, Patrimonio y Presidente de la Junta de Distrito de Zarzaquemada
  Teléfono   : 91 248 90 00 / 010 (91 248 90 10 desde fuera)
  Dirección  : Plaza Mayor 1, 28911 Leganés (Madrid)
  Web        : https://www.leganes.org/gobierno-municipal
  Notas      : Concejal del Grupo Municipal Unión por Leganés (ULEG), legislatura 2023-2027…
  Fuente     : https://www.leganes.org/gobierno-municipal
```

- `[P02]` fitxaren **kodea** da (P=pertsona, S=zerbitzua, D=barrutia).
- **Telefonoa**: `91 248 90 00` bakarrik badio, zentrala da: deitu eta eskatu
  dagokion sailera bideratzea. **010** herritarren informazio-telefonoa da.
- **Iturria**: kopiatu helbide hori nabigatzailean datu eguneratua egiaztatzeko.

## 8. Datuak gehitu edo zuzendu

1. Ireki `datos/contactos.csv` testu-editore batekin (Excel-ekin bakarrik ez:
   formatua alda dezake). Lerro bakoitza fitxa bat da; bereizlea `;` da.
2. Kopiatu dagoen lerro bat, aldatu `id` eremua (adib. `P28`) eta bete eremuak:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo`: `persona`, `servicio` edo `distrito`.
   - Helbide batek bi lerro betetzen baditu, bereizi `|` karakterearekin (programak
     `, ` bezala bistaratuko du).
   - **Ez erabili `;` eremu baten barruan**: erabili komak.
3. Gorde eta balidatu: `python3 herramientas/validar-datos.py` «OK» esan behar du.
4. Bilatu berriro: `--buscar zure-abizena` fitxa berria aurkitu beharko luke.

## 9. Konpilatu eta probatu

```bash
./probar-todo.sh                 # datuak + Java + .NET: TODO OK-rekin amaitu behar da
./java/compilar.sh               # java/buscador.jar berriz sortzen du
./scripts/empaquetar-release.sh  # releasearen ZIPa sortzen du
```

Windowsen: `windows-dotnet\compilar-windows.bat` eta `probar.bat`.
.NET instalatuta behar ez duen `.exe` batentzat (autoedukia):

```bat
dotnet publish windows-dotnet\PaginasAmarillasLeganesWindows\...\*.csproj -c Release -r win-x64 --self-contained true -o publish
```

## 10. Ohiko arazoak

| Arazoa | Arrazoi probablea | Irtenbidea |
|---|---|---|
| «java: comando no encontrado» | Java falta da | Instalatu JDK 11+ bat (§2) |
| «Ez da datu-fitxategia aurkitu» | `.jar`/`.exe` `datos/` gabe mugitu duzu | Mugitu karpeta osoa edo erabili `--csv bidea/contactos.csv` |
| `.exe`k ez du irekitzen | .NET 8 runtimea falta da | Instalatu, edo berkonpilatu `--self-contained true` aukerarekin |
| Bilaketa batek ez du ezer aurkitzen | Bi hitz idatzi dituzu eta bakarra agertzen da fitxan | Probatu hitz bakar batekin (abizena edo arloa) |
| Datu zaharkituak | Udalak webgunea aldatu du | Editatu CSVa (§8) eta egiaztatu fitxaren iturria |

## 11. Glosarioa

- **CSV**: zutabeak `;` bidez bereizita dituen testua. Proiektu honetako «datu-basea» da.
- **JAR**: exekutagarria den Java paketea (.exe bat bezala, baina plataforma anitzekoa).
- **Zentrala**: zure deiari dagokion sailera bideratzen dion zenbaki orokorra (91 248 90 00).
- **010**: Leganésko Udalaren herritarren informazio eta arreta telefonoa.
- **Iturria**: datu bakoitza hartu zen leganes.org orrialde ofiziala; erabili egiaztatzeko.

Galderarik? Ikusi `README.md` osoa eta goiko ariketak: `--buscar 010` eta
`--buscar Alcalde` aginduekin lanaren erdia egina duzu. 🙂
