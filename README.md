# CronoGems .:

Control horari personal en HH:MM. Inclou una calculadora setmanal, un calendari anual amb festius i marques (AP, VAC, +FLEX, COMPENSA FLEX, +EXTRA, COMPENSA EXTRA, MALALTIA) i comptadors amb saldo inicial i saldo actual.

Tota l'app és un sol fitxer: `index.html`. No cal instal·lar res.

## Com tenir-la al OneDrive amb un accés directe (Windows)

1. **Descarrega `index.html`.** A GitHub, obre el fitxer `index.html` i prem el botó de descàrrega (la fletxa avall, «Download raw file»).
2. **Desa-la al OneDrive.** Crea una carpeta, per exemple `OneDrive\CronoGems`, i hi deixes el fitxer. Si vols, pots canviar-li el nom a `CronoGems.html`.
3. **Fes que sempre estigui disponible.** Clic dret a la carpeta `CronoGems` i tria **«Mantén sempre en aquest dispositiu»**. Així s'obre encara que no hi hagi connexió. Ocupa menys d'1 MB.
4. **Crea l'accés directe.** Clic dret al fitxer, **Mostra més opcions → Envia a → Escriptori (crea un accés directe)**. Pots canviar el nom de l'accés directe a «CronoGems .:».
5. **Obre-la amb Edge o Chrome.** Si s'obre amb un altre navegador: clic dret al fitxer, **Obre amb → Microsoft Edge**, i marca que ho faci sempre.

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
