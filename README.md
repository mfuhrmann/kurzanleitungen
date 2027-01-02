# Kurzanleitungen

Deutsche Kurzspielregeln (KSR) zu Brettspielen, A4 quer mit 2 A5-Seiten pro Blatt.

| Ordner | Inhalt | Am Tisch getestet |
|---|---|---|
| `skill/` | Submodule [kurzanleitung-skill](https://github.com/mfuhrmann/kurzanleitung-skill): Claude-Code-Skill, der die KSRs erstellt | |
| `ksr/` | Symlink auf `skill/assets/`: gemeinsames CSS, Vorlage, `build.sh` (Details in `ksr/README.md`) | |
| `7-wonders-duel/` | 7 Wonders Duel + Pantheon | ✓ Dez. 2026 |
| `abomination/` | Abomination: The Heir of Frankenstein | |
| `age-of-galaxy/` | Age of Galaxy | |
| `among-cultists/` | Among Cultists | |
| `beer-bread/` | Beer & Bread (2 Seiten) | ✓ Dez. 2026 |
| `blood-rage/` | Blood Rage (Grundspiel) | |
| `carnival-of-monsters/` | Carnival of Monsters (2 Seiten) | |
| `cena/` | Céna (2 Seiten, EN) | |
| `clank/` | Clank! A Deck-Building Adventure | |
| `codenames/` | Codenames (2 Seiten) | |
| `colt-express/` | Colt Express + Postkutsche & Pferde + 10 Jahre | |
| `die-drachenzaehne/` | Die Drachenzähne (2 Seiten, für Erstspiel) | |
| `el-dorado/` | Wettlauf nach El Dorado + Höhlen-Variante (2 Seiten) | |
| `el-grande/` | El Grande | |
| `eter/` | Eter | |
| `falsche-schlangen/` | Falsche Schlangen (2 Seiten) | |
| `faraway/` | Faraway + Völker der Tiefe (2 Seiten) | |
| `fischen/` | Fischen (2 Seiten) | |
| `ghost-lift/` | Ghost Lift (2 Seiten) | |
| `gnomen-parlament/` | Gnomen-Parlament + Fortgeschrittene (für Erstspiel) | |
| `harmonies/` | Harmonies + Naturgeister + Solo (2 Seiten) | |
| `hellapagos/` | Hellapagos + They're No Longer Alone (2 Seiten) | |
| `icecool/` | ICECOOL + ICECOOL2 + Kombinationen | |
| `inheritors/` | Inheritors (4 Seiten, EN) | ✓ Dez. 2026 |
| `jekyll-hyde/` | Jekyll & Hyde vs Scotland Yard (2 Seiten, 1 Blatt einseitig) | |
| `keep-the-heroes-out/` | Keep the Heroes Out! | |
| `king-of-tokyo/` | King of Tokyo (2 Seiten) | |
| `kitchen-rush/` | Kitchen Rush (überarb. Ausgabe), Regeln aller 8 Szenarien | |
| `littlesoldier/` | Little Soldiers | ✓ Dez. 2026 |
| `lone-wolves/` | Lone Wolves (2 Seiten) | |
| `lost-lights/` | Lost Lights (2 Seiten) | |
| `magic-maze/` | Magic Maze | |
| `moon-colony-bloodbath/` | Moon Colony Bloodbath | |
| `moytura/` | Moytura (Grundspiel, EN) | |
| `organ-attack/` | Organ Attack! (2 Seiten, für Erstspiel) | ✓ Dez. 2026 |
| `pandemic/` | Pandemie (Neuauflage 2013, 7 Rollen) | |
| `quicksand/` | Quicksand mit Level-Tabelle (2 Seiten) | |
| `rivals/` | Rivals (ohne Drohnenmodus) | |
| `rove/` | R.O.V.E. + Faszinierende Flora + Belastungsprobe (2 Seiten) | ✓ Jan. 2027 |
| `skull-king/` | Skull King (Ravensburger-Ausgabe) | |
| `sky-team/` | Sky Team + Flug-Logbuch-Module | |
| `so-kleever/` | So Kleever! (2 Seiten) | |
| `stadt-der-spione/` | Stadt der Spione: Estoril 1942 | |
| `star-realms/` | Star Realms (2 Seiten) | |
| `startrek/` | Star Trek: Captain's Chair, 2 Spieler und Solo, Referenzblatt (Begriffe) | |
| `tax-the-rich/` | Tax the Rich | |
| `tenby/` | Tenby (Hauptregel + Optionen + Solo) | |
| `tin-realm/` | Tin Realm (2 Seiten) | |
| `too-many-bones/` | Too Many Bones | |
| `troublezrun/` | Troublezrun! Die Rache des Jellynators (2 Seiten) | ✓ Dez. 2026 |
| `under-falling-skies/` | Under Falling Skies | |
| `wer-wars/` | Wer war’s? (Ausgabe 2025, 2 Seiten) | |
| `yami/` | Yami (2 Seiten, EN) + Vorlesetexte (Intro und Missionen, deutsch) | ✓ Dez. 2026 |

„Am Tisch getestet“: in einer echten Partie benutzt und danach nach den offenen Fragen überarbeitet.
Alle KSRs sind außerdem gegen die Regelhefte geprüft.

Jeder Spielordner enthält nur die KSR (`.html` = Quelle, `.pdf` = Druckdatei).
Die Original-Regelhefte liegen in `../erklaerbaer/regelwerke/`.

Klonen mit Submodule, sonst fehlen CSS und `build.sh`:

```sh
git clone --recurse-submodules https://github.com/mfuhrmann/kurzanleitungen.git
```

(nachträglich: `git submodule update --init`)

Alle PDFs neu bauen:

```sh
ksr/build.sh */*_ksr*.html
```

Drucken: beidseitig, **Wenden an der kurzen Kante**, 100 %. Danach falten oder schneiden.

## Weitere Kurzspielregeln

Viele gute Kurzspielregeln (meist eine A4-Seite) gibt es bei
[hall9000.de](https://www.hall9000.de/php/ksr_index.php), darunter auch zu
7 Wonders Duel (+ Pantheon), Beer & Bread, Carnival of Monsters, Clank!,
Codenames, El Dorado, El Grande, Faraway, Fischen, Harmonies, Hellapagos,
Jekyll vs Hyde, King of Tokyo, Pandemie, Sky Team und Stadt der Spione.
