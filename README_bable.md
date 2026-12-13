# 📒 Páxines Amarilles del Conceyu de Leganés

Ferramienta de busca de **datos de contautu y persones de referencia del Conceyu de
Leganés** (Alcaldía, conceyalíes delegaes, Serviciu d'Atención a la Ciudadanía 010,
servicios municipales y Xuntes de Distritu).

> 🌐 Llingües: [Español](README.md) · [English](README_english.md) ·
> [Euskera](README_euskera.md) · [Bable / Asturianu](README_bable.md)
>
> 📖 Guía didáctica pasu a pasu: [Español](docs/GUIA_espanol.md) ·
> [English](docs/GUIA_english.md) · [Euskera](docs/GUIA_euskera.md) · [Bable](docs/GUIA_bable.md)
>
> 🔁 Espeyu GitHub ↔ GitLab: mira [docs/MIRROR.md](docs/MIRROR.md)

## Qué inclúi?

| Conteníu | Detalle |
|---|---|
| 👤 **Persones de referencia** | Les **27 persones de la Corporación Local 2023-2027**: l'Alcalde, **Miguel Ángel Recuenco Checa**, los tenientes d'alcalde (Delgado Pulido, Oporto Martín, Polonio Córdoba, Benito Serrano, Bonet Atienza, Estévez Sánchez), el restu del equipu de gobiernu (Neria Castellano, Rodríguez Díaz, Jiménez García, Marín García, González Vergara) y la oposición (PSOE, Más Madrid, VOX y Podemos-IU-Alianza Verde), con cargu y grupu municipal |
| ☎️ **Teléfonos clave** | Centralina **91 248 90 00** (Plaza Mayor, 1), Atención a la Ciudadanía **010** (dende Leganés) / **91 248 90 10** (dende fuera), llunes a vienres 8:00-21:30 y fines de selmana 10:00-20:00 |
| 🏛️ **Servicios y distritos** | Sede Eletrónica, Cita Previa, Tresparencia, Policía Llocal (092), Protección Civil, Servicios Sociales, Salú, Urbanismu, Participación Ciudadana, les Xuntes de Distritu de San Nicasio, Zarzaquemada y La Fortuna, y fiches informatives de Policía Nacional y Guardia Civil en Leganés |
| 🔎 **Busca** | Por nome (con o ensin tildes), cargu, conceyalía, teléfonu o pallabra clave; mou interactivu y por comandos; salida JSON |

Datos consultaos na web oficial **[www.leganes.org](https://www.leganes.org/)**
(Gobiernu Municipal, Corporación Local, Direiciones y Teléfonos y Servicios
Municipales) el 10-12-2026. Cuando un teléfonu direutu nun ta publicáu, la ficha
dízlo y remite a la centralina/010: **nun s'inventaron númberos nin corréos
personales**. Comproba siempre los datos na web municipal antes d'usarlos nun
trámite.

## Versiones

| Plataforma | Teunoloxía | Cómo s'executa |
|---|---|---|
| 🐧 **Linux** | Java (JDK 11+, ensin dependencies) | `java -jar java/buscador.jar --buscar hacienda` |
| 🪟 **Windows** | .NET 8 (consola) | `PaginasAmarillasLeganes.exe --buscar hacienda` |

Dambes versiones comparten los mesmos datos (`datos/contactos.csv`, separador `;`)
y les mesmes opciones. Pueden probase tamién nel otru sistema (Java ye multiplataforma
y el proyeutu .NET compila en Linux).

## Usu rápidu

```bash
# Ensin argumentos: menú interactivu (buscar / llistar tou / persones / salir)
java -jar java/buscador.jar

# Busques direutes (ensin tilde tamién funciona: «recuenco»)
java -jar java/buscador.jar --buscar Recuenco
java -jar java/buscador.jar --buscar 010
java -jar java/buscador.jar --buscar "servicios sociales"
java -jar java/buscador.jar --listar
java -jar java/buscador.jar --buscar Recuenco --json
java -jar java/buscador.jar --csv datos/contactos.csv --listar   # otru archivu de datos
```

En Windows, los mesmos comandos con `PaginasAmarillasLeganes.exe`
(mira `windows-dotnet\ejecutar-windows.bat`).

## Compilar y probar

```bash
./probar-todo.sh          # datos + Java + .NET (toda la batería)
./java/compilar.sh        # xenera java/buscador.jar
./windows-dotnet/probar.sh
python3 herramientas/validar-datos.py
```

Windows (PowerShell/cmd):

```bat
windows-dotnet\compilar-windows.bat   :: publica publish\PaginasAmarillasLeganes.exe
windows-dotnet\probar.bat             :: batería de pruebes .NET
windows-dotnet\ejecutar-windows.bat --buscar 010
```

## Estructura

```
datos/contactos.csv                 ← base de datos (51 entraes, fonte oficial citada en cada fila)
java/src/PaginasAmarillasLeganes.java · java/compilar.sh · java/probar.sh
windows-dotnet/PaginasAmarillasLeganesWindows/Program.cs (+ .csproj)
windows-dotnet/*.bat                ← compilar / probar / executar en Windows
herramientas/validar-datos.py       ← validación de la base de datos
probar-todo.sh · scripts/           ← batería completa, empaquetáu y espeyu
docs/GUIA_*.md · docs/MIRROR.md     ← guía didáctica (4 llingües) y espeyu bidireccional
.github/workflows/ · .gitlab-ci.yml ← CI y espeyu automáticu GitHub ↔ GitLab
```

## Descarga (release)

La pestaña **Releases** inclúi un ZIP col `.jar` de Java, el `.exe` de Windows,
los datos y la documentación. Tamién pues empaquetalu tu:

```bash
./scripts/empaquetar-release.sh   # xenera paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip
```

## Avisu

Proyeutu informativu ensin afiliación oficial col Conceyu de Leganés.
Les persones y teléfonos correspuenden a la Corporación y servicios publicaos en
leganes.org (lexislatura 2023/2027); pueden camudar: ante la dulda, llama al
**010** o entra en [www.leganes.org](https://www.leganes.org/). Nuna emerxencia,
llama al **112**.

## Llicencia

MIT — mira `LICENSE`.

---

## Avisu llegal

- **Carácter non oficial:** Esti proyeutu ye una iniciativa ciudadana ya informativa, ensin vinculación cola alministración, organismu o empresa de la que se recueyen los datos. Nun ye un canal oficial d'atención nin de tramitación.
- **Veracidá y actualización:** Los datos vienen de fontes públiques y oficiales cuando asina s'indica, pero pueden contener fallos o quedar desactualizaos ensin preavisu. Verifica siempre la información na fonte oficial enantes de cualquier usu oficial o relevante.
- **Datos personales:** Solo s'inclúin datos de contautu públicos (cargos, teléfonos de centralina/servicios y webs institucionales). Si yes una persona afeutada y quies solicitar la correición, actualización o eliminación de los tos datos, abre un *issue* nesti repositoriu o contauta cola persona titular del proyeutu. El tratamientu realízase conforme al Reglamentu (UE) 2016/679 (RGPD) y la Llei Orgánica 3/2018 (LOPDGDD).
- **Propiedá intelectual y reutilización:** El códigu distribúise baxo la llicencia indicada en `LICENSE`, si esiste. Los datos y conteníos de terceros pertenecen a los sos correspondientes titulares y tienen que reutilizase respetando les condiciones publicaes por cada fonte (por exemplu, términos d'*open data* o llicencia ODbL cuando proceda).
- **Responsabilidá:** La persona autora nun responde del usu que se faiga de la información nin de los daños derivaos de decisiones tomaes basándose nella, nin de los conteníos de los sitios enllazaos. L'usu d'esti proyeutu implica aceptar esti avisu.
- **Emerxencies y unviu de currículums:** Nun uses los teléfonos, correos electrónicos nin direiciones d'esti direutoriu pa casos d'emerxencia nin pa unviar el tos currículum al departamentu de recursos humanos de nengún organismu nin empresa. Nuna emerxencia llama al 112 o contauta direutamente col serviciu oficial correspondiente, y pa unviar el tos currículum usa namái los canales oficiales d'emplegu de cada organismu o empresa. Esti proyeutu ye namái un direutoriu informativu y nun ye un canal oficial d'atención, tramitación nin selección de personal.

<!-- email-linkedin-v1.1.0 -->
## Busca por corréu electrónicu y LinkedIn (v1.1.0, 2026-12-13)

Toles les bases de datos d'esta serie acepten busca por corréu electrónicu y por cuenta de LinkedIn. Ferramienta común ensin dependencies:

```bash
python3 buscar_contactos.py --email testu
python3 buscar_contactos.py --linkedin empresa
python3 buscar_contactos.py --con-email
python3 buscar_contactos.py --con-linkedin
```

La columna `email_verificacion` amuesa l'estáu de cada corréu (`ok_mx`, `sintaxis_ok_sin_mx`, `sintaxis_invalida`, `sin_correo_publicado`) y la columna `linkedin` contién la páxina corporativa verificada cuando esiste. Detalle por repositoriu: `VERIFICACION_EMAIL_LINKEDIN_2026-12-13.md`.
