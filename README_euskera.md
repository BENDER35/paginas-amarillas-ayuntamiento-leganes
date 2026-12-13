# 📒 Leganésko Udalaren Orri Horiak

Leganésko **Udalaren harremanetarako datuak eta erreferentziazko pertsonak** bilatzeko
tresna (Alkateetxea, zinegotziordetzak, Herritarren Arretarako 010 Zerbitzua,
udalerriko zerbitzuak eta Barrutietako Batzordeak).

> 🌐 Hizkuntzak: [Gaztelania](README.md) · [Ingelesa](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Urratsez urratseko gida didaktikoa: [Gaztelaniaz](docs/GUIA_espanol.md) ·
> [Ingelesez](docs/GUIA_english.md) · [Euskaraz](docs/GUIA_euskera.md) · [Bableraz](docs/GUIA_bable.md)
>
> 🔁 GitHub ↔ GitLab ispilu-errepika: ikus [docs/MIRROR.md](docs/MIRROR.md)

## Zer dakar berekin?

| Edukia | Xehetasuna |
|---|---|
| 👤 **Erreferentziazko pertsonak** | **2023-2027 Toki Korporazioko 27 pertsonak**: Alkatea, **Miguel Ángel Recuenco Checa**, alkateordeak (Delgado Pulido, Oporto Martín, Polonio Córdoba, Benito Serrano, Bonet Atienza, Estévez Sánchez), gobernu-taldearen gainerakoak (Neria Castellano, Rodríguez Díaz, Jiménez García, Marín García, González Vergara) eta oposizioa (PSOE, Más Madrid, VOX eta Podemos-IU-Alianza Verde), kargua eta udal-taldea adierazita |
| ☎️ **Telefono garrantzitsuak** | Zentrala **91 248 90 00** (Plaza Mayor, 1), Herritarren Arreta **010** (Leganés barrutik) / **91 248 90 10** (kanpotik), Astelehenetik ostiralera 8:00-21:30 eta asteburuetan 10:00-20:00 |
| 🏛️ **Zerbitzuak eta barrutiak** | Egoitza Elektronikoa, Aurretiko Hitzordua, Gardentasuna, Udaltzaingoa (092), Babes Zibila, Gizarte Zerbitzuak, Osasuna, Hirigintza, Herritarren Partaidetza, San Nicasio, Zarzaquemada eta La Fortuna Barrutietako Batzordeak, eta Leganéseko Polizia Nazionalari eta Guardia Zibilari buruzko informazio-fitxak |
| 🔎 **Bilaketa** | Izenaren, karguaren, zinegotzitzaren, telefonoaren edo gako-hitzaren arabera (azenturik gabe ere bai); elkarrekintza-modua eta komandoak; JSON irteera |

Datuak webgune ofizialean egiaztatuta daude **[www.leganes.org](https://www.leganes.org/)**
(Udal Gobernua, Toki Korporazioa, Helbideak eta Telefonoak eta Udal Zerbitzuak)
2026-12-10ean. Telefono zuzenen bat argitaratuta ez badago, fitxak adierazten du eta
zentralara/010-era bideratzen zaitu: **ez da telefono-zenbaki ezta posta elektroniko
pertsonalik asmatu**. Egiaztatu beti datuak udalaren webgunean tramiteren bat egin
aurretik.

## Bertsioak

| Plataforma | Teknologia | Nola exekutatu |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, mendekotasunik gabe) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (kontsola) | `PaginasAmarillasLeganes.exe --buscar hacienda` |

Bi bertsioek datu berberak partekatzen dituzte (`datos/contactos.csv`, `;` bereizlea)
eta aukera berberak. Beste sisteman ere proba daitezke (Java plataforma anitzekoa da
eta .NET proiektua Linuxen konpilatzen da).

## Erabilera azkarra

```bash
# Argumenturik gabe: elkarrekintza-menua (bilatu / dena zerrendatu / pertsonak / irten)
java -jar java/buscador.jar

# Bilaketa zuzenak (azenturik gabe ere funtzionatzen du: «recuenco»)
java -jar java/buscador.jar --buscar Recuenco
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "servicios sociales"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Recuenco --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # beste datu-fitxategi bat
```

Windowsen, komando berberak `PaginasAmarillasLeganes.exe` programarekin
(ikus `windows-dotnet\ejecutar-windows.bat`).

## Konpilatu eta probatu

```bash
./probar-todo.sh          # datuak + Java + .NET (proba-bateria osoa)
./java/compilar.sh        # java/buscador.jar sortzen du
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windowsen (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publish\PaginasAmarillasLeganes.exe argitaratzen du
windows-dotnet\probar.bat             :: .NET proba-bateria
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Egitura

```
datos/contactos.csv                 ← datu-basea (51 sarrera, iturri ofiziala aipatuta lerro bakoitzean)
java/src/PaginasAmarillasLeganes.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasLeganesWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← konpilatu / probatu / exekutatu Windowsen
herramientas/validar-datos.py       ← datu-basearen balidazioa
probar-todo.sh · scripts/           ← bateria osoa, paketatzea eta ispilua
docs/GUIA_*.md · docs/MIRROR.md     ← gida didaktikoa (4 hizkuntza) eta norabide biko ispiluak
.github/workflows/ · .gitlab-ci.yml ← CI eta GitHub ↔ GitLab ispilu automatikoa
```

## Deskarga (release)

**Releases** fitxak Java `.jar`, Windows `.exe`, datuak eta dokumentazioa dituen ZIP
bat dakar. Zuk zeuk ere paketatu dezakezu:

```bash
./scripts/empaquetar-release.sh   # paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip sortzen du
```

## Oharra

Proiektu informatiboa, Leganésko Udalarekin lotura ofizialik gabea.
Pertsonak eta telefonoak leganes.org-en argitaratutako Korporazioari eta zerbitzuei
dagozkio (2023/2027 legegintzaldia); alda daitezke: zalantzarik izanez gero, deitu
**010** telefonora edo sartu [www.leganes.org](https://www.leganes.org/) helbidera.
Larrialdian, deitu **112** telefonora.

## Lizentzia

MIT — ikus `LICENSE`.

---

## Lege-oharra

- **Izaki ez-ofiziala:** Proiektu hau herritarren ekimen informatiboa da, eta ez du loturarik datuak biltzen diren administrazio, erakunde edo enpresarekin. Ez da arreta edo tramiteetarako bide ofizial bat.
- **Egiazintasuna eta eguneratzea:** Datuak iturri publiko eta ofizialetatik datoz, hala adierazita dagoenean, baina akatsak izan ditzakete edo eguneratu gabe gelditu daitezke aurretiko abisurik gabe. Egiaztatu informazioa beti iturri ofizialean, erabilera ofizial edo garrantzitsuren aurretik.
- **Datu pertsonalak:** Harremanetarako datu publikoak bakarrik sartzen dira (kargu publikoak, zentralitako eta zerbitzuetako telefonoak, eta erakunde-webguneak). Kaltetutako pertsona bazara eta zure datuen zuzenketa, eguneratzea edo ezabatzea eskatu nahi baduzu, ireki *issue* bat biltegi honetan edo jarri harremanetan proiektuaren titularrarekin. Tratamendua (EB) 2016/679 Erregelamenduaren (DBEO/GDPR) eta 3/2018 Lege Organikoaren (LOPDGDD) arabera egiten da.
- **Jabetza intelektuala eta berrerabilpena:** Kodea `LICENSE` fitxategian adierazitako lizentziaren babesean banatzen da, halakorik badago. Hirugarrenen datuak eta edukiak dagozkien titularrenak dira, eta iturri bakoitzak argitaratutako baldintzak errespetatuz berrerabili behar dira (adibidez, open data baldintzak edo ODbL lizentzia, hala dagokionean).
- **Erantzukizuna:** Egilea ez da informazioaren erabileraz, horretan oinarritutako erabakietatik sortutako kalteez, ezta estekatutako guneetako edukiez ere erantzule egiten. Proiektu hau erabiltzeak lege-oharra onartzea dakar.
- **Larrialdiak eta curriculumak bidaltzea:** Ez erabili direktorio honetako telefonoak, helbide elektronikoak ezta helbideak ere larrialdietarako edo erakunderen edo enpresaren giza baliabideen sailera zure curriculuma bidaltzeko. Larrialdi-kasu batean deitu 112 zenbakira edo jarri harremanetan zuzenean dagokion zerbitzu ofizialarekin, eta zure curriculuma bidaltzeko erabili erakunde edo enpresa bakoitzaren lan-kanal ofizialak bakarrik. Proiektu hau informazio-direktorio bat baino ez da, eta ez da arreta, izapide edo langileen hautaketarako bide ofizial bat.

<!-- email-linkedin-v1.1.0 -->
## Posta elektronikoaren eta LinkedInen bidezko bilaketa (v1.1.0, 2026-12-13)

Serie honetako datu-base guztiek posta elektronikoaren eta LinkedIn kontuaren bidezko bilaketa onartzen dute. Mendekotasunik gabeko tresna komun:

```bash
python3 buscar_contactos.py --email testua
python3 buscar_contactos.py --linkedin enpresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

`email_verificacion` zutabeak posta bakoitzaren egoera erakusten du (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) eta `linkedin` zutabeak egiaztatutako enpresa orria dauka existitzen bada. Xehetasunak: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
