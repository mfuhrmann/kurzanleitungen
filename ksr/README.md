# KSR – Kurzspielregel-Generator

Gemeinsames Layout und Build-Skript für deutsche Kurzspielregeln (KSR) zu Brettspielen.
**A4 quer, 2 A5-Seiten pro Blatt** zum Falten oder Schneiden. Schwarz-weiß und druckfreundlich.

**Variante A4 hoch:** `<body class="a4hoch">` macht aus jedem `.sheet` eine A4-Seite im Hochformat,
seine 2 Panels werden zu 2 Spalten. Kein Ausschießen, nichts zu falten oder zu drehen.
Drucken: beidseitig, **Wenden an der langen Kante**. Erstes Beispiel: `../moytura/moytura_ksr.html`.
Die Überlauf-Prüfung zählt dann Spalten statt Seiten.

## Dateien

| Datei | Zweck |
|---|---|
| `ksr.css` | Gemeinsames Stylesheet (Layout und Bausteine) |
| `template.html` | Gerüst für eine neue KSR: 1 Blatt, 2 Seiten, alle Bausteine als Beispiel |
| `build.sh` | Prüft auf Überlauf und erzeugt das PDF (Headless Chromium) |

## Verwendet in

- `../littlesoldier/little_soldiers_ksr.html` (Standardschrift 7,6 pt)
- `../startrek/star_trek_captains_chair_ksr_2_spieler.html` und `…_solo.html` (8,4 pt)
- `../abomination/abomination_ksr.html` (8,2 pt)
- weitere: siehe `../README.md`

## Neue KSR anlegen

1. Spielordner neben `ksr/` anlegen (`kurzanleitungen/<spiel>/`) und `template.html` dorthin kopieren.
2. Inhalt ausfüllen. Jedes `.sheet` enthält genau 2 `.panel` (= A5-Seiten), **in Lesereihenfolge**
   (Seite 1, 2, 3, 4 …). Die Druckreihenfolge erzeugt `build.sh` (siehe „Drucken“).
3. Bauen:
   ```sh
   ../ksr/build.sh datei.html      # PDF erzeugen und prüfen
   ../ksr/build.sh -c datei.html   # nur prüfen
   ../ksr/build.sh -n datei.html   # PDF in Lesereihenfolge (Bildschirm, nicht zum Drucken)
   ```

## Drucken (beidseitig)

Das PDF wird **ausgeschossen**: je 4 Seiten kommen auf ein A4-Blatt, vorne `[4 | 1]`, hinten `[2 | 3]`.
Fehlende Seiten bis zum nächsten Vielfachen von 4 werden leer aufgefüllt.

- Drucker: **beidseitig, Wenden an der kurzen Kante**, 100 % / tatsächliche Größe.
- **Falten** in der Mitte ⇒ Heftchen mit den Seiten 1–2–3–4 (bei 8 Seiten: 2 Heftchen, gestapelt).
- **Schneiden** an der gestrichelten Linie ⇒ Karten 1/2 und 3/4.

Ohne Ausschießen (vorne `[1 | 2]`, hinten `[3 | 4]`) passt keine Duplex-Einstellung:
Wenden an der kurzen Kante legt Seite 4 hinter Seite 1, Wenden an der langen Kante stellt die Rückseite auf den Kopf.

Die KSR bindet das CSS **relativ** ein: `<link rel="stylesheet" href="../ksr/ksr.css">`.
Spielordner müssen also neben diesem Ordner liegen (`~/projects/kurzanleitungen/<spiel>/…`).
Fehlt das CSS, meldet `build.sh` das.

## Überlauf-Prüfung

Panels haben `overflow: hidden`. Zu viel Text würde im PDF also **stillschweigend abgeschnitten**.
`build.sh` misst deshalb vorher je Seite den freien Platz bis zur Fußzeile:

```
== startrek/star_trek_captains_chair_ksr_solo.html
   Seite  1  frei       70.9 mm
   Seite  4  frei       10.0 mm
   ...
```

Bei Überlauf steht `ÜBERLAUF … mm <-- Text wird abgeschnitten!` da, und der Exit-Code ist 1.
Das PDF wird trotzdem erzeugt.

## Schriftgröße pro Spiel

Ist viel Platz frei, kann man die Schrift vergrößern. Dazu nach dem `<link>` einfügen:

```html
<style>:root { --ksr-fs: 8.4pt; --ksr-lh: 1.25; --ksr-fs-head: 9.2pt; --ksr-fs-h2: 9.2pt; --ksr-fs-h3: 8.6pt; }</style>
```

Standard: `--ksr-fs: 7.6pt; --ksr-lh: 1.22; --ksr-fs-head: 8.6pt; --ksr-fs-h2: 8.4pt; --ksr-fs-h3: 7.8pt`.

## Bausteine

| Klasse / Element | Aussehen |
|---|---|
| `.head` | Graue Kopfleiste oben auf jeder Seite („KSR (Seite x von y)“) |
| `h2` / `h3` | Kursive Zwischenüberschrift mit Linie / kleine Überschrift |
| `.box`, `.box.grey` | Kasten mit Rahmen, optional grau hinterlegt (z. B. Zugphasen) |
| `ul.dia` / `ul.arr` | Liste mit ♦ bzw. ➡ |
| `ol type="a"` | Unterschritte a), b), … |
| `table`, `th`, `td.k` | Tabelle. `.k` = fette Begriffsspalte ohne Umbruch |
| `.two` | Zwei Spalten nebeneinander |
| `.flow` | Monospace-Block für ASCII-Diagramme |
| `.note` | Kursiver Hinweis |
| `.foot` | Fußzeile mit Quellenangabe (meist nur auf Seite 1) |

## Voraussetzungen

Chromium oder Chrome (`chromium-browser`, `chromium`, `google-chrome`, sonst über die Variable `CHROME=`),
dazu die Schriften Liberation Sans/Mono.
