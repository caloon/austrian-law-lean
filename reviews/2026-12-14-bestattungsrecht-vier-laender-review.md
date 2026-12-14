# Review: PR #1015 (caterpillr, Landesbestattungsgesetze Steiermark, Oberösterreich, Kärnten, Burgenland)

Stand 14. 12. 2026. Autor: vertrauter Committer (caterpillr). Der PR bringt zwei eigene Reviews mit (`reviews/2026-12-14-bestattungsrecht-vier-laender-pr-a.md`, `-pr-b.md`, dazu `reviews/2026-12-13-bestattungsrecht-vier-laender.md`). Dies ist die unabhängige Prüfung durch die Projektleitung. Inoffiziell, keine Rechtsauskunft.

## Was der PR enthält

Sechs neue Module zu den Bestattungsfristen und der Rangfolge der Angehörigen: `StmkLBG/Fristen` (§ 23 StLBG: 14 Tage, Todestag nach § 902 Abs 1 ABGB nicht mitgezählt, als Lesart gekennzeichnet), `StmkLBG/Angehoerige` (§ 17 Abs 1), `OoeLBG/Fristen` (§ 15 Abs 1: nach 48 und vor 96 Stunden, mit Kühlung vor zehn Tagen), `KtnBStG/Fristen` (§ 14 Abs 1: nicht vor 36 Stunden, keine Obergrenze), `KtnBStG/Angehoerige` (§ 14 Abs 2 bis 4), `BgldLBG/Fristen` (§ 19 Abs 1: frühestens 24 Stunden und längstens acht Tage nach der Totenbeschau), `Fragen/BestattungLaender` (zehn Fragen), fünf Normen mit Hash in `stand.json` (nach #912), Einträge in `site/module.md`, eine Zeile in `site/build.py`, eine entbehrliche Zeile in `tools/umfang_karte.py`.

## Prüfung

- **Wortlaut:** Zitate in den Köpfen laufen durch `tools/zitate.py` (nach Angabe des Autors alle gefunden); stichprobenhaft selbst gegen das RIS gelesen: Oö. LBG § 15 Abs 1 und K-BStG § 14 stimmen wörtlich mit den Zitaten überein (Fassung vom 14. 12. 2026).
- **Lesarten:** Die Stundenzählung und die Anwendung von § 902 ABGB auf eine Landesfrist sind im Kopf als Lesart gekennzeichnet, nicht als Gesetz ausgegeben; Ausnahmen (Universitätsinstitut, Bewilligung, Feinreihung der Angehörigen, minderjährige Angehörige, Bestimmungsrecht nach § 13 Abs 5 K-BStG) stehen unter „Nicht modelliert“.
- **Entfernte Zeile in `tools/umfang_karte.py`:** Das Rechteck `s` wurde angelegt, aber nie in das SVG gehängt; das Zoomen läuft über das Rechteck `c`. Die Entfernung ändert das Verhalten nicht.
- **Gate, alle Exitcode 0** (nach Merge mit dem aktuellen `main`): build `--wfail` (3079 Jobs), Quellen (Hash-Ratchet und Richtlinien-Gate), Axiome, RIS-, Richtlinien-, Verweise- und HTTP-Tests, Snapshots, Links, Kernlogik, Seitengröße, Dot, Negativkontrollen (25).
- **Mutationstests auf Kopien, beide abgelehnt:** Obergrenze 97 statt 96 Stunden in `OoeLBG/Fristen` (`decide` schlägt an der Stunde 96 fehl); Untergrenze 47 statt 48 Stunden (Beweise brechen).

## Offene Punkte, Issue-Kandidaten, CORRECTIONS.md-Kandidat

Keine neuen. Wien und die übrigen Länder fehlen (so im PR angekündigt).
