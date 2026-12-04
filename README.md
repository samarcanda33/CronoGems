# CronoGems .:

Control horari personal en HH:MM. Inclou una calculadora setmanal, un calendari anual amb festius i marques (AP, VAC, +FLEX, COMPENSA FLEX, +EXTRA, COMPENSA EXTRA, MALALTIA) i comptadors amb saldo inicial i saldo actual.

Tota l'app és un sol fitxer: `CronoGems.html`. Les dades es desen en un fitxer `.json` al teu OneDrive.

## Instal·lar-la com una app (Windows)

1. **Descarrega-ho tot.** A GitHub, prem el botó verd **Code** i tria **Download ZIP**.
2. **Desa-ho al OneDrive.** Obre el ZIP i copia aquests tres fitxers a una carpeta del OneDrive, per exemple `OneDrive\CronoGems`:
   - `CronoGems.html` (l'app)
   - `CronoGems.ico` (la icona)
   - `INSTAL-LAR CronoGems.bat` i `Crear-acces-directe.ps1` (l'instal·lador)
3. **Fes-hi doble clic a `INSTAL-LAR CronoGems.bat`.** Et crea l'accés directe **CronoGems** a l'escriptori i al menú Inici, amb la icona del rellotge de sorra. L'app s'obre en una finestra pròpia, sense pestanyes ni barra d'adreces. Si Windows mostra un avís blau, prem **Més informació → Executa igualment**.
4. **Opcional:** obre CronoGems, fes clic dret a la icona de la barra de tasques i tria **Ancora a la barra de tasques**.
5. Clic dret a la carpeta del OneDrive i tria **«Mantén sempre en aquest dispositiu»**, perquè s'obri encara que no hi hagi connexió.

Si et canvien l'ordinador, torna a fer doble clic a l'instal·lador des del OneDrive.

### Si a la feina no et deixen executar l'instal·lador

Pots crear l'accés directe a mà:

1. Clic dret a l'escriptori → **Nou → Drecera**.
2. A «Escriu la ubicació de l'element», enganxa aquesta línia canviant el camí pel de la teva carpeta (fes servir barres `/`):
   `"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --app="file:///C:/Users/EL_TEU_USUARI/OneDrive/CronoGems/CronoGems.html"`
3. Posa-li de nom **CronoGems** i prem **Finalitza**.
4. Clic dret a la drecera → **Propietats → Canvia la icona… → Navega** i tria `CronoGems.ico` de la carpeta del OneDrive.

## On es desen les dades

La primera vegada que l'obris, a dalt hi veuràs una barra:

- **Crear fitxer de dades.** Desa `cronogems-dades.json` a la mateixa carpeta del OneDrive. A partir d'aquí, cada canvi es desa automàticament en aquest fitxer.
- **Obrir fitxer existent.** Fes-ho servir en un ordinador nou: tries el `cronogems-dades.json` que ja tens al OneDrive i ho recuperes tot.
- Cada vegada que obris l'app, el navegador et demanarà permís per tornar a fer servir el fitxer: prem **«Obrir les meves dades»**.
- Els botons **Exportar** i **Importar** serveixen per fer còpies de seguretat a mà.

Com que les dades són al OneDrive, si et canvien l'ordinador només has d'instal·lar el OneDrive, crear l'accés directe i prémer «Obrir fitxer existent».

## Regles de càlcul

- Tot el temps es compta en minuts enters i es mostra en HH:MM, sense decimals.
- **Jornada ordinària:** cada dia val 7:30 (37:30 a la setmana). **Jornada intensiva:** cada dia val 7:00 (35:00 a la setmana). Cada dia es pot canviar a mà.
- **Teletreball:** compta el que val el dia i mai no dona hores de més.
- **Calendari:** els dies valen 7:00 a l'estiu (de l'1/6 al 30/9), per Nadal (del 15/12 al 10/1) i per Setmana Santa. La resta de l'any valen 7:30.
- **Hores extra:** 1:00 feta en dia laborable es compensa amb 1:30. En festiu o cap de setmana, amb 1:45.
- **+FLEX:** s'ha de gastar en 4 mesos, i com a molt tard el 15/01 de l'any següent.
- **Vacances:** 23 dies, dels quals com a màxim 7 poden ser solts. Un dia solt és un dia de vacances que no forma part d'un bloc de 5 dies laborables seguits o més.
