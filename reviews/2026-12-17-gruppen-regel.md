# Gruppen-Tabelle: Regel als Zusatzzeile (17. 12. 2026)

Auf `gesetze/gruppen.html` war die letzte Spalte „Regel“ sehr lang und schmal. Die Regel steht jetzt in einer Zusatzzeile
(`tr.zusatz`, eine Zelle über die ganze Breite) unter jeder Gruppe, ohne JavaScript lesbar, am Telefon am Ende jedes Eintrags.

* `web/src/pages/gesetze/gruppen.astro`: Spalte entfernt, Zusatzzeile je Gruppe, Einleitungstext.
* `web/src/scripts/tabelle.ts`: Zusatzzeilen gehören zur Zeile davor; sie wandern beim Ordnen mit und verschwinden beim Filtern mit ihr.
* `site/style.css`: Gestaltung der Zusatzzeile (nur vorhandene Variablen); `.stapel tr[hidden]` blendet gefilterte Zeilen auch in der
  gestapelten Ansicht aus (vorher überschrieb `display: block` das `hidden`).
* `AGENTS.md` 3c: ein Satz zur Zusatzzeile.

Review (Hauptagent, Diff und Screenshot): in Ordnung. Der Textfilter der Spalte „Gruppe“ durchsucht die Regel nicht mehr; vertretbar.

## Gate (17. 12. 2026)

Alle Spalten 0; Negativkontrollen übersprungen (kein Prüfcode geändert).
