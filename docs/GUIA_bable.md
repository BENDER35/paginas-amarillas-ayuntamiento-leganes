# 📖 Guía didáctica — Páxines Amarilles del Conceyu de Leganés

Guía pasu a pasu, pensada pa quien enxamás programó o enxamás usó la terminal.
Al terminar vas saber executar el buscador en Linux (Java) y en Windows (.NET),
face busques, entender los datos y amestrar les tos propies fiches al CSV.

**Índiz:** 1. Qué ye esto · 2. Requisitos · 3. Descomprimir · 4. Linux (Java) ·
5. Windows (.NET) · 6. Primeres busques (exercicios) · 7. Cómo lleer una ficha ·
8. Amestar o correxir datos · 9. Compilar y probar · 10. Problemes habituales · 11. Glosariu

---

## 1. Qué ye esto

Ye una «axenda telefónica» del Conceyu de Leganés en formatu programa:

- Contién **51 fiches** (27 persones de referencia: l'Alcalde, los 6 tenientes
  d'alcalde, los conceyales delegaos y la oposición de la Corporación 2023-2027;
  servicios municipales como'l 010, la Policía Llocal o Servicios Sociales; y
  les 3 Xuntes de Distritu).
- Cada ficha indica nome, cargu/área, teléfonu, corréu (si ta publicáu), direición,
  web, horariu, notes y **la fonte oficial** (páxina de leganes.org d'onde salió'l datu).
- Hai dos programes ximielgos: unu en **Java pa Linux** y otru en **.NET pa Windows**.
  Los dos lleen el mesmu archivu de datos `datos/contactos.csv`.

> ⚠️ Si un teléfonu direutu nun ta publicáu na web municipal, la ficha dízlo
> («usar centralina/010»). Nun inventamos númberos: ye meyor un datu honestu que unu falsu.

## 2. Requisitos

| Precises | Pa qué | Cómo saber si lo tienes |
|---|---|---|
| **Java 11 o superior** | Executar la versión Linux (`buscador.jar`) | Nuna terminal: `java -version` |
| **.NET 8** (runtime o SDK) | Executar/compilar la versión Windows | En cmd/PowerShell: `dotnet --version` |
| **Python 3** (opcional) | Validar la base de datos | `python3 --version` |

Ensin Java/.NET el programa nun arranca: ye como intentar abrir un PDF ensin llector.
Si nun los tienes, instálalos dende <https://adoptium.net> (Java) o
<https://dotnet.microsoft.com/download> (.NET 8). La release ZIP de Windows compilada
con `--self-contained false` precisa'l runtime .NET 8; pues recompilala como
autocontenida (mira §9) pa nun precisalu.

## 3. Descomprimir

1. Descarga'l ZIP de la pestaña **Releases** (o usa'l proyeutu tal cual).
2. Clic derechu → *Estrayer equí* (o `unzip paginas-amarillas-ayuntamiento-leganes-v1.0.0.zip`).
3. Vas entrar nuna carpeta con `java/`, `windows-dotnet/`, `datos/`, `docs/` y esta guía.

**Importante:** el programa busca los sos datos na carpeta `datos/` xunto a él.
Nun muevas el `.jar`/`.exe` solo a otra carpeta ensin el so `datos/contactos.csv`,
o te dirá «Nun s'alcuentra l'archivu de datos». Si mueves tou xunto, funciona.

## 4. Linux (Java)

Abre una terminal dientro de la carpeta del proyeutu (botón derechu → *Abrir
terminal equí*):

```bash
java -jar java/buscador.jar            # menú interactivu
java -jar java/buscador.jar --ayuda    # ayuda de comandos
```

Nel menú interactivu escueye `1` pa buscar, `2` pa llistar tou,
`3` pa ver solo les persones de referencia y `0` pa salir.

## 5. Windows (.NET)

1. Si tienes el ZIP de la release: entra en `windows/` y executa `PaginasAmarillasLeganes.exe`.
   - Formatu rápidu: doble clic en `ejecutar-windows.bat` (compila si falta y abre'l programa).
2. Dende'l códigu fuente (col SDK de .NET instaláu):

```bat
cd windows-dotnet
compilar-windows.bat          :: xenera publish\PaginasAmarillasLeganes.exe + datos
ejecutar-windows.bat --buscar 010
probar.bat                    :: batería de pruebes (debe dicir TODO OK)
```

Na terminal de Windows cualquier orde d'esti proyeutu funciona igual:
`PaginasAmarillasLeganes.exe --listar`, `--buscar hacienda`, `--buscar Recuenco --json`…

## 6. Primeres busques (exercicios)

Prueba estes órdenes y mira'l resultáu (en Linux antepón `java -jar java/buscador.jar`):

| Exerciciu | Orde | Qué deberíes ver |
|---|---|---|
| 1. L'Alcalde | `--buscar Alcalde` | Miguel Ángel Recuenco Checa, Alcalde-Presidente (y los tenientes d'alcalde) |
| 2. Un conceyal, ensin tilde | `--buscar Recuenco` | Miguel Ángel Recuenco Checa + Alcaldía-Presidencia |
| 3. El teléfonu ciudadanu | `--buscar 010` | 010, 91 248 90 10 y l'horariu llunes-vienres 8:00-21:30 |
| 4. Por área, delles pallabres | `--buscar "servicios sociales"` | Jesús Rodríguez Díaz y l'área de Servicios Sociales |
| 5. Por distritu | `--buscar Zarzaquemada` | Carlos José Delgado Pulido y la Xunta de Distritu |
| 6. Por teléfonu | `--buscar "912 489 092"` | Policía Llocal de Leganés (urxencies 092) |
| 7. Tou | `--listar` | Les 51 entraes |
| 8. Pa otros programes | `--buscar Recuenco --json` | Una llinia JSON colos campos de la ficha |

Trucos de busca:

- **Nun importa la tilde nin les mayúscules:** `RECUENCO`, `Recuenco` y `recuenco` alcuentren lo mesmo.
- **Toles pallabres tienen qu'apaecer:** «servicios sociales» exixe dambes; «servicios xyz» nun devuelve nada.
- Busca en nome, cargu, área, teléfonu, corréu, direición, web y notes a la vez.

## 7. Cómo lleer una ficha

```
• [P02] Carlos José Delgado Pulido  (persona)
  Cargo/área : 1º Teniente de Alcalde - Concejal Delegado de Obras, Mantenimiento e Infraestructuras, Patrimonio y Presidente de la Junta de Distrito de Zarzaquemada
  Teléfono   : 91 248 90 00 / 010 (91 248 90 10 desde fuera)
  Dirección  : Plaza Mayor 1, 28911 Leganés (Madrid)
  Web        : https://www.leganes.org/gobierno-municipal
  Notas      : Concejal del Grupo Municipal Unión por Leganés (ULEG), legislatura 2023-2027…
  Fuente     : https://www.leganes.org/gobierno-municipal
```

- `[P02]` ye'l **códigu** de la ficha (P=persona, S=serviciu, D=distritu).
- **Teléfonu**: si diz `91 248 90 00` a secas, ye la centralina: llama y pide que
  te deriven a esa conceyalía/persona. El **010** ye'l teléfonu d'información ciudadana.
- **Fonte**: copia esa direición nel navegador pa comprobar el datu anováu.

## 8. Amestar o correxir datos

1. Abre `datos/contactos.csv` con un editor de testu (nun con Excel a secas: puede
   camudar el formatu). Cada llinia ye una ficha; el separador ye `;`.
2. Copia una llinia esistente, camuda'l `id` (p. ex. `P28`) y rellena los campos:
   `id;tipo;nombre;cargo_area;telefono;email;direccion;web;horario;notas;fuente`
   - `tipo`: `persona`, `serviciu` (servicio) o `distritu` (distrito).
   - Si una direición ocupa dos llinies, sepáralos con `|` (el programa amosarálu como `, `).
   - **Nun uses `;` dientro d'un campu**: usa comes.
3. Guarda y valida: `python3 herramientas/validar-datos.py` debe dicir «OK».
4. Vuelve buscar: `--buscar el-to-apellíu` debería alcontrar la ficha nueva.

## 9. Compilar y probar

```bash
./probar-todo.sh                 # datos + Java + .NET: debe terminar en TODO OK
./java/compilar.sh               # rexenera java/buscador.jar
./scripts/empaquetar-release.sh  # xenera'l ZIP de la release
```

En Windows: `windows-dotnet\compilar-windows.bat` y `probar.bat`.
Pa un `.exe` que nun precise .NET instaláu (autoconteníu):

```bat
dotnet publish windows-dotnet\PaginasAmarillasLeganesWindows\...\*.csproj -c Release -r win-x64 --self-contained true -o publish
```

## 10. Problemes habituales

| Problema | Causa probable | Solución |
|---|---|---|
| «java: command not found» | Falta Java | Instala un JDK 11+ (mira §2) |
| «Nun s'alcuentra l'archivu de datos» | Moviste el `.jar`/`.exe` ensin `datos/` | Mueve la carpeta entera o usa `--csv ruta/al/contactos.csv` |
| El `.exe` nun abre | Falta'l runtime .NET 8 | Instálalu, o recompila con `--self-contained true` |
| Una busca nun alcuentra nada | Escribiste dos pallabres y solo apaez una na ficha | Prueba con una sola pallabra (apellíu o área) |
| Datos desactualizaos | El conceyu camudó la web | Edita'l CSV (§8) y comprueba la fonte de la ficha |

## 11. Glosariu

- **CSV**: testu con columnes separaes por `;`. Ye la «base de datos» d'esti proyeutu.
- **JAR**: paquete Java executable (como un .exe, pero multiplataforma).
- **Centralina**: el númberu xeneral (91 248 90 00) que deriva la to llamada al departamentu.
- **010**: teléfonu d'información y atención ciudadana del Conceyu de Leganés.
- **Fonte**: páxina oficial de leganes.org d'onde se tomó cada datu; úsala pa verificar.

¿entrugues? Revisa'l `README.md` completu y los exercicios de rriba: con
`--buscar 010` y `--buscar Alcalde` yá ficiste la metá del trabayu. 🙂
