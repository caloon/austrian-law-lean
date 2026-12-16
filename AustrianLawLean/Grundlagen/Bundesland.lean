/-!
# Bundesländer

Art 2 Abs 2 B-VG (<https://www.ris.bka.gv.at/eli/bgbl/1930/1/A2/NOR40094592>, RIS, CC BY 4.0):
„Der Bundesstaat wird gebildet aus den selbständigen Ländern: Burgenland, Kärnten, Niederösterreich,
Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg, Wien.“

Hier sind sie ein Aufzählungstyp, damit Fragen einen Kontext haben können: Viele Regeln (etwa der
Jugendschutz) sind Landesrecht und je Land verschieden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle-Zeile: | [`Grundlagen/`](AustrianLawLean/Grundlagen) | Art 2 Abs 2 B-VG, §§ 902, 903 ABGB, OGH RS0103987 | Bundesland, Uhrzeit, Datum (gemeinsamer Kalendertyp mit Tageszählung und Monatsfristen: `toTag_lt`, `toTag_folgetag`, `plusMonate_klemmt`, `ofTag_toTag`, `toTag_ofTag`, `monatsfrist_laenge`, `jahresfrist_laenge`, `plusMonate_mono`, `monate_laenge`, `zwei_jahre_laenge`), Lebensalter (`schaltjahr_29_februar`, `geburtstag_zivil_vs_jgg`), Jugendschutz-Grundbegriffe |

namespace AustrianLawLean.Grundlagen

/-- Die neun Länder (Art 2 Abs 2 B-VG). -/
inductive Bundesland
  | burgenland
  | kaernten
  | niederoesterreich
  | oberoesterreich
  | salzburg
  | steiermark
  | tirol
  | vorarlberg
  | wien
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen
