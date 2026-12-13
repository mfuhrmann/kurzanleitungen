#!/usr/bin/env bash
# KSR-Build: prüft jede Panel-Seite auf Überlauf und druckt die HTML-Datei als PDF.
#
#   build.sh [-c] [-n] datei.html [weitere.html ...]
#
#   -c   nur prüfen, kein PDF erzeugen
#   -n   PDF in Lesereihenfolge (nicht ausgeschossen, nur für Bildschirm)
#
# Variante <body class="a4hoch">: A4 hoch, 2 Spalten je Seite, nie ausgeschossen.
# Drucken: beidseitig, Wenden an der LANGEN Kante.
#
# Das PDF landet neben der HTML-Datei (gleicher Name, .pdf), ausgeschossen
# für beidseitigen Druck: je 4 Seiten => vorne [4|1], hinten [2|3].
# Nur 2 Seiten => 1 Blatt einseitig [1|2], ohne Umstellung.
# Drucken: beidseitig, Wenden an der KURZEN Kante. Danach falten oder schneiden.
# Exit-Code 1, wenn Text auf einer Seite abgeschnitten würde.
set -euo pipefail

check_only=0; impose=1
while [[ ${1:-} == -[cn] ]]; do
  case $1 in -c) check_only=1 ;; -n) impose=0 ;; esac; shift
done
if [[ $# -eq 0 ]]; then
  sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
  exit 2
fi

CHROME=${CHROME:-}
if [[ -z $CHROME ]]; then
  for c in chromium-browser chromium google-chrome google-chrome-stable; do
    if command -v "$c" >/dev/null; then CHROME=$c; break; fi
  done
fi
[[ -n $CHROME ]] || { echo "Kein Chromium/Chrome gefunden (Variable CHROME setzen)." >&2; exit 2; }

# Misst je Panel den freien Platz bis zur Fußzeile bzw. zum unteren Innenrand (in mm).
read -r -d '' CHECK_JS <<'EOF' || true
<script>
addEventListener('load', () => {
  const mm = 96 / 25.4, out = [];
  const sh = document.querySelector('.sheet');
  const w = sh ? sh.getBoundingClientRect().width : 0;
  if (sh && Math.abs(w - 297 * mm) > 2 && Math.abs(w - 210 * mm) > 2) {
    document.body.setAttribute('data-ksr-report', 'NOCSS'); return;
  }
  document.querySelectorAll('.sheet').forEach((s, si) => {
    s.querySelectorAll(':scope > .panel').forEach((p, pi) => {
      const pr = p.getBoundingClientRect();
      let bottom = pr.top;
      p.querySelectorAll(':scope > *:not(.foot)').forEach(e => {
        bottom = Math.max(bottom, e.getBoundingClientRect().bottom);
      });
      const foot = p.querySelector(':scope > .foot');
      const limit = foot ? foot.getBoundingClientRect().top - 1 * mm
                         : pr.bottom - parseFloat(getComputedStyle(p).paddingBottom);
      out.push((out.length + 1) + '=' + ((limit - bottom) / mm).toFixed(1));
    });
  });
  document.body.setAttribute('data-ksr-report', out.join(' '));
});
</script>
EOF

# Ausschießen: alle Panels in Lesereihenfolge (Seite 1, 2, 3 …) einsammeln und je
# 4 Seiten auf 2 Blätter verteilen: vorne [4|1], hinten [2|3]. Auf ein Vielfaches
# von 4 wird mit leeren Seiten aufgefüllt.
read -r -d '' IMPOSE_JS <<'EOF' || true
<script>
(() => {
  const old = [...document.querySelectorAll('.sheet')];
  const ps = [...document.querySelectorAll('.sheet > .panel')];
  if (ps.length <= 2) return;  // 1 Blatt, einseitig: nichts umzustellen
  if (document.body.classList.contains('a4hoch')) return;  // A4 hoch: Lesereihenfolge
  while (ps.length % 4) { const e = document.createElement('div'); e.className = 'panel'; ps.push(e); }
  const anchor = old[0], made = [];
  const sheet = (a, b) => {
    const s = document.createElement('div'); s.className = 'sheet'; s.append(a, b);
    anchor.parentNode.insertBefore(s, anchor); made.push(s);
  };
  for (let i = 0; i < ps.length; i += 4) { sheet(ps[i + 3], ps[i]); sheet(ps[i + 1], ps[i + 2]); }
  old.forEach(s => s.remove());
  made[made.length - 1].style.pageBreakAfter = 'auto';
})();
</script>
EOF

# Kopie der HTML-Datei mit <base> (damit ksr.css relativ gefunden wird) und
# zusätzlichem Skript vor </body>. Ohne awk-sub(), damit "&" im JS nicht ersetzt wird.
inject() { # $1 = HTML-Datei, $2 = Skript, $3 = Ziel
  local dir; dir=$(dirname "$1")
  JS="$2" BASE="<base href=\"file://$dir/\">" awk '
    !b && (i = index($0, "<head>")) { $0 = substr($0, 1, i + 5) ENVIRON["BASE"] substr($0, i + 6); b = 1 }
    (i = index($0, "</body>"))     { $0 = substr($0, 1, i - 1) ENVIRON["JS"] substr($0, i) }
    { print }' "$1" > "$3"
}

status=0
for src in "$@"; do
  [[ -f $src ]] || { echo "Nicht gefunden: $src" >&2; status=2; continue; }
  abs=$(realpath "$src")
  dir=$(dirname "$abs")
  pdf="${abs%.html}.pdf"
  echo "== $src"

  tmp=$(mktemp --suffix=.html)
  trap 'rm -f "$tmp"' EXIT
  inject "$abs" "$CHECK_JS" "$tmp"

  report=$("$CHROME" --headless --disable-gpu --dump-dom "file://$tmp" 2>/dev/null \
           | grep -o 'data-ksr-report="[^"]*"' | cut -d'"' -f2 || true)
  rm -f "$tmp"
  if [[ -z $report ]]; then
    echo "   Prüfung fehlgeschlagen (keine .sheet/.panel gefunden?)" >&2
    status=1
  elif [[ $report == NOCSS ]]; then
    echo "   ksr.css nicht geladen – stimmt der Pfad im <link>?" >&2
    status=1
  else
    for r in $report; do
      seite=${r%%=*}; frei=${r#*=}
      if [[ $frei == -* ]]; then
        printf '   Seite %2s  ÜBERLAUF %6s mm  <-- Text wird abgeschnitten!\n' "$seite" "${frei#-}"
        status=1
      else
        printf '   Seite %2s  frei     %6s mm\n' "$seite" "$frei"
      fi
    done
  fi

  if [[ $check_only -eq 0 ]]; then
    tmp=$(mktemp --suffix=.html)
    if [[ $impose -eq 1 ]]; then inject "$abs" "$IMPOSE_JS" "$tmp"; else inject "$abs" "" "$tmp"; fi
    "$CHROME" --headless --disable-gpu --no-pdf-header-footer \
      --print-to-pdf="$pdf" "file://$tmp" 2>/dev/null
    rm -f "$tmp"
    if grep -q '<body[^>]*class="[^"]*a4hoch' "$abs"; then
      n=$(grep -c 'class="sheet"' "$abs")
      if [[ $n -le 1 ]]; then echo "   -> ${pdf#"$PWD"/}  (A4 hoch, 1 Seite)"
      else echo "   -> ${pdf#"$PWD"/}  (A4 hoch, $n Seiten: beidseitig, Wenden an der langen Kante)"; fi
    elif [[ $impose -eq 1 && $(grep -c 'class="panel"' "$abs") -le 2 ]]; then
      echo "   -> ${pdf#"$PWD"/}  (1 Blatt, einseitig drucken)"
    elif [[ $impose -eq 1 ]]; then
      echo "   -> ${pdf#"$PWD"/}  (ausgeschossen: beidseitig, Wenden an der kurzen Kante)"
    else
      echo "   -> ${pdf#"$PWD"/}  (Lesereihenfolge)"
    fi
  fi
done
exit $status
