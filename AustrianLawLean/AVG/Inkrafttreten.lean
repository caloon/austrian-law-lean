import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum


/-!
# Inkrafttreten (§ 82 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 82 (`NOR40280803`).

Zitate:
* **§ 82 AVG:**
  * § 82 Abs 1: „§ 78 Abs. 2 in der Fassung des Bundesgesetzes BGBl. Nr. 866/1992 tritt mit 1. Jänner 1993 in Kraft.“
  * § 82 Abs 2: „§ 18 Abs. 3 fünfter bis neunter Satz, § 18 Abs. 4 zweiter Satz, § 38a, § 39a Abs. 1 zweiter Satz, § 47, § 51a, § 52 Abs. 2 bis 4, § 53a Abs. 1, § 63 Abs. 5, § 64a Abs. 1, § 67c Abs. 3 sowie die Neubezeichnung der Abs. 4 und 5, § 67d Abs. 2, § 67g, § 67h samt Überschrift, § 68 Abs. 2, § 70 Abs. 3, § 71 Abs. 6, § 73 Abs. 1 und 3, § 76 Abs. 1 zweiter und dritter Satz, § 76 Abs. 5, § 76a, die Überschrift vor § 79b, die Neubezeichnung des § 79b Abs. 1 sowie die Überschrift vor § 80 in der Fassung des Bundesgesetzes BGBl. Nr. 471/1995 treten mit 1. Juli 1995 in Kraft.“
  * § 82 Abs 3 Satz 1: „§ 79a in der Fassung des Bundesgesetzes BGBl. Nr. 471/1995 tritt mit 1. Jänner 1996 in Kraft.“
  * § 82 Abs 3 Satz 2: „Verordnungen auf Grund des § 79a in der Fassung des Bundesgesetzes BGBl. Nr. 471/1995 können bereits ab dem auf seine Kundmachung folgenden Tag erlassen werden; sie dürfen jedoch frühestens mit dem 1. Jänner 1996 in Kraft gesetzt werden.“
  * § 82 Abs 4 Satz 1: „§ 63 Abs. 5 in der Fassung des Bundesgesetzes BGBl. Nr. 471/1995 gilt für Bescheide, die nach dem 30. Juni 1995 erlassen werden.“
  * § 82 Abs 4 Satz 2: „§ 67c Abs. 3 in der Fassung des Bundesgesetzes BGBl. Nr. 471/1995 gilt für Verwaltungsakte, die nach dem 30. Juni 1995 gesetzt werden.“
  * § 82 Abs 6 Satz 1: „Die §§ 3 Z 3, 10 Abs. 1, 13 samt Überschrift, 14 samt Überschrift, 18 Abs. 3 und 4, 20, 34 Abs. 2, 35, 36 Abs. 2, 37 zweiter Satz, 39 Abs. 2 und 3, 41 Abs. 1, 42, 43, 44, 44a bis 44g samt Überschrift, 51a bis 51d samt Überschrift, 53a samt Überschrift, 53b samt Überschrift, 56, 59 Abs. 1 erster und zweiter Satz, 61 Abs. 1 zweiter Satz, 61a, 63 Abs. 2, 64a, 66 Abs. 1 und 2, 67a samt Überschrift, 67b samt Überschrift, der neu bezeichnete § 67c Abs. 3, § 67d samt Überschrift, die Überschrift zu § 67e, die Überschrift zu § 67f, die §§ 67g samt Überschrift, 69 Abs. 2, 71 Abs. 1 Z 2, 71 Abs. 6 zweiter Satz, 73, 76 Abs. 1 erster Satz und 76a in der Fassung des Bundesgesetzes BGBl. I Nr. 158/1998 treten mit 1. Jänner 1999 in Kraft.“
  * § 82 Abs 6 Satz 2: „Die §§ 61 Abs. 5, 67c Abs. 3 und 5, 67f Abs. 3, 67h samt Überschrift sowie die Telekopie-Verordnung, BGBl. Nr. 110/1991, treten mit Ablauf des 31. Dezember 1998 außer Kraft.“
  * § 82 Abs 7 Satz 1: „Alle in Vorschriften des Bundes und der Länder enthaltenen Bestimmungen, die von den §§ 13 Abs. 3 bis 8, 14, 18 Abs. 3 und 4, 37 zweiter Satz, 39 Abs. 2 und 3, 42, 43, 44, 44a bis 44g, 59 Abs. 1 erster und zweiter Satz, 61 Abs. 1 zweiter Satz, 63 Abs. 2, 64a, 66 Abs. 1 und 2, 69 Abs. 2, 71 Abs. 1 Z 2, 73 Abs. 2 und 3 und 76 Abs. 1 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 158/1998 abweichen, treten mit Ablauf des 31. Dezember 1998 außer Kraft.“
  * § 82 Abs 7 Satz 2: „Dies gilt nicht, wenn diese Bestimmungen nach dem 30. Juni 1998 kundgemacht worden sind.“
  * § 82 Abs 8: „In am 1. Jänner 1999 anhängigen Verfahren gilt § 44f mit der Maßgabe, daß die Behörde ein Schriftstück an mehr als 100 Personen auch dann durch Edikt zustellen kann, wenn diese persönlich verständigt worden sind, daß die Kundmachungen und Zustellungen im Verfahren künftig durch Edikt vorgenommen werden können.“
  * § 82 Abs 9: „§ 78 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 29/2000 tritt mit 1. Juni 2000 in Kraft.“
  * § 82 Abs 10: „§ 13 Abs. 5, § 16 Abs. 2 letzter Satz, § 18 Abs. 3 letzter Satz, § 34 Abs. 2, § 35, § 51b Z 1 letzter Satz und Z 2 zweiter Satz, § 53a Abs. 2 erster und letzter Satz, § 67d, § 76 Abs. 4 und § 79a Abs. 4 Z 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 137/2001 treten mit 1. Jänner 2002 in Kraft.“
  * § 82 Abs 11 Satz 1: „Für den Übergang zu der durch das Verwaltungsreformgesetz 2001, BGBl. I Nr. 65/2002, geschaffenen Rechtslage gilt:“
  * § 82 Abs 11 Z 1 Satz 1: „§ 13 Abs. 4a und 9, § 14 Abs. 8, § 17 Abs. 1 letzter Satz, § 39 Abs. 2a, § 40 Abs. 1 letzter Satz, § 58a, § 67a Abs. 1, § 73 Abs. 1 letzter Satz in der Fassung des Verwaltungsreformgesetzes 2001 treten mit 1. Jänner 2002, jedoch nicht vor dem der Kundmachung des genannten Bundesgesetzes folgenden Tag, in Kraft.“
  * § 82 Abs 11 Z 1 Satz 2: „Die §§ 39 Abs. 2a, 40 Abs. 1 letzter Satz, 58a und 73 Abs. 1 letzter Satz in der Fassung des Verwaltungsreformgesetzes 2001 sind auf Verfahren, die zum In-Kraft-Tretens-Zeitpunkt anhängig sind, nicht anzuwenden.“
  * § 82 Abs 11 Z 2 Satz 1: „§ 67h in der Fassung des Verwaltungsreformgesetzes 2001 tritt mit 1. Juli 2002, jedoch nicht vor dem vierten der Kundmachung des genannten Gesetzes folgenden Monatsersten, in Kraft.“
  * § 82 Abs 11 Z 2 Satz 2: „Er ist auf Verfahren, die zum In-Kraft-Tretens-Zeitpunkt anhängig sind, nicht anzuwenden.“
  * § 82 Abs 11 Z 3: „§ 36 Abs. 2 in der Fassung des Verwaltungsreformgesetzes 2001 tritt mit dem der Kundmachung des genannten Bundesgesetzes folgenden Monatsersten, spätestens jedoch mit 1. November 2002 in Kraft.“
  * § 82 Abs 12 Satz 1: „§ 78 Abs. 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2002 tritt mit 1. Jänner 2003 in Kraft.“
  * § 82 Abs 12 Satz 2: „§ 67a Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2002 tritt mit 1. Jänner 2003 in Kraft, ist jedoch auf in diesem Zeitpunkt beim unabhängigen Verwaltungssenat im Land anhängige Verfahren nicht anzuwenden.“
  * § 82 Abs 13 Satz 1: „§ 13 Abs. 1, 4 und 5, § 14 Abs. 2 Z 3 und Abs. 5 erster Satz, § 16 Abs. 1 und 2, § 17 Abs. 1 letzter Satz, § 18 samt Überschrift, § 33 Abs. 3 sowie § 42 Abs. 1 erster Satz, in der Fassung des Bundesgesetzes BGBl. I Nr. 10/2004, treten mit 1. März 2004 in Kraft.“
  * § 82 Abs 13 Satz 2: „Zugleich treten § 13 Abs. 9 sowie § 14 Abs. 8, in der zu diesem Zeitpunkt geltenden Fassung, außer Kraft; § 13 Abs. 4a tritt mit Ablauf des 30. Juni 2004 außer Kraft.“
  * § 82 Abs 13a Satz 1: „In der Fassung des Bundesgesetzes BGBl. I Nr. 4/2008 treten in Kraft:“
  * § 82 Abs 13a Z 1: „§ 36 mit Ablauf des Tages der Kundmachung dieses Bundesgesetzes;“
  * § 82 Abs 13a Z 2: „§ 67a, § 67c Abs. 1 und § 67h Abs. 1 mit 1. Juli 2008.“
  * § 82 Abs 14: „§ 2, § 7 Abs. 1, § 10 Abs. 1, § 11, § 13 Abs. 1 bis 6, § 14 Abs. 2 Z 2, Abs. 3 erster Satz, Abs. 5 und Abs. 7 erster und zweiter Satz, § 16 samt Überschrift, § 17 Abs. 1, § 18 samt Überschrift, § 19 Abs. 3, § 33 Abs. 3, der 7. Abschnitt des I. Teiles, § 39a Abs. 1 erster Satz, § 42 Abs. 1 erster Satz, § 44b Abs. 2, § 44e Abs. 3 dritter Satz, § 48 Z 3, § 49 Abs. 1, § 67h Abs. 2, § 74 Abs. 2, § 77 Abs. 2 und 3, § 78 Abs. 3 und 5, § 78a, § 80a samt Überschrift und § 82a in der Fassung des Bundesgesetzes BGBl. I Nr. 5/2008 treten mit 1. Jänner 2008 in Kraft.“
  * § 82 Abs 15 Satz 1: „Mit Ablauf des 31. Dezember 2007 treten außer Kraft:“
  * § 82 Abs 15 Z 1: „§ 14 Abs. 2 Z 3;“
  * § 82 Abs 15 Z 2: „das AVG-Übergangsrecht 1991, Anlage 2 zur Kundmachung BGBl. Nr. 51/1991;“
  * § 82 Abs 15 Z 3: „§ 2 Abs. 3 der Bundesverwaltungsabgabenverordnung 1983, BGBl. Nr. 24.“
  * § 82 Abs 16: „§ 13 Abs. 5 letzter Satz tritt mit Ablauf des 31. Dezember 2010 außer Kraft.“
  * § 82 Abs 17: „§ 10 Abs. 4 sowie § 36a Abs. 1 Z 4 bis 6 und Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 135/2009 treten mit 1. Jänner 2010 in Kraft.“
  * § 82 Abs 18: „§ 44a Abs. 3 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, tritt mit 1. Jänner 2011 in Kraft.“
  * § 82 Abs 19: „§ 3 Z 2, § 10 Abs. 4, § 13 Abs. 5, § 38a Abs. 1, § 41 Abs. 1, § 61a Z 3 und 4, § 81 samt Überschrift und § 82 Abs. 6 erster Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2011 treten mit 1. Jänner 2012 in Kraft.“
  * § 82 Abs 20 Satz 1: „In der Fassung des Bundesgesetzes BGBl. I Nr. 33/2013 treten in Kraft:“
  * § 82 Abs 20 Z 1: „§ 33 Abs. 1 und 2, § 38 zweiter Satz, § 41 Abs. 1 zweiter Satz, § 42 Abs. 1a und § 69 Abs. 1 Z 3 in der Fassung der Z 28 mit Ablauf des Monats der Kundmachung dieses Bundesgesetzes; gleichzeitig treten § 42 Abs. 1 letzter Satz, § 44a Abs. 3 dritter Satz und § 82a außer Kraft;“
  * § 82 Abs 20 Z 2 Satz 1: „§ 2, § 17 Abs. 4, § 19 Abs. 4, § 44e Abs. 2, § 53 Abs. 2, § 53a Abs. 2 erster Satz und Abs. 3, § 53b letzter Satz, § 61 Abs. 1 und 4, § 63 Abs. 1 und 2, § 64, die Abschnittsbezeichnung … 2. Abschnitt: … , § 68 Abs. 2 und 3, § 69 Abs. 1 Z 3 und 4 in der Fassung der Z 29, § 69 Abs. 4, die Abschnittsbezeichnung … 3. Abschnitt: … , § 73 Abs. 2 und 3 und § 78 Abs. 4 mit 1. Jänner 2014; gleichzeitig treten § 19 Abs. 1 zweiter Satz, die §§ 51a bis 51d samt Überschrift, § 53a Abs. 4, § 61a, der 2. Abschnitt des IV.“
  * § 82 Abs 20 Z 2 Satz 2: „Teiles samt Überschrift, § 70 Abs. 3, § 71 Abs. 6 zweiter Satz, § 72 Abs. 4, § 76a und § 79a samt Überschrift außer Kraft.“
  * § 82 Abs 21: „§ 53a Abs. 1 und § 53b in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2013 treten mit Ablauf des Monats der Kundmachung dieses Bundesgesetzes in Kraft.“
  * § 82 Abs 22: „§ 13 Abs. 8, § 36a Abs. 2 und 3, § 39 Abs. 2a bis 5, § 40 Abs. 1, § 41 Abs. 2, § 51a samt Überschrift, § 58a und § 73 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 57/2018 treten mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 82 Abs 23: „§ 7 Abs. 1 Z 1, § 10 Abs. 1, § 11 und § 49 Abs. 1 Z 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018 treten mit 1. August 2018 in Kraft.“
  * § 82 Abs 24: „§ 21, § 33 Abs. 3, § 41 Abs. 2, § 43a, § 44, § 71 Abs. 1 Z 1 und Abs. 2 und § 78a Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 88/2023 treten mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes in Kraft.“
  * § 82 Abs 25: „§ 55a samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 157/2024 tritt mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes in Kraft.“
  * § 82 Abs 26: „§ 48 Z 3, die Überschrift zu § 53 und § 53 Abs. 3 in der Fassung des Informationsfreiheits-Anpassungsgesetzes, BGBl. I Nr. 50/2025, treten mit 1. September 2025 in Kraft.“
  * § 82 Abs 27 Satz 1: „Für das Inkrafttreten der durch das Bundesgesetz BGBl. I Nr. 82/2025 geschaffenen Rechtslage und den Übergang zu dieser gilt Folgendes:“
  * § 82 Abs 27 Z 1 Satz 1: „§ 39a Abs. 1, § 44a Abs. 1, § 44b Abs. 1 und 3, § 44d Abs. 3, § 44e Abs. 3, § 44f Abs. 1 letzter Satz und Abs. 2 erster Satz, § 44g zweiter und dritter Satz, § 52 Abs. 2, die Absatzbezeichnung des § 52 Abs. 3 und § 76 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2025 treten mit 1. Jänner 2026 in Kraft.“
  * § 82 Abs 27 Z 1 Satz 2: „Gleichzeitig tritt § 44a Abs. 3 letzter Satz außer Kraft.“
  * § 82 Abs 27 Z 1 Satz 3: „Diese Rechtslage ist auf zum genannten Zeitpunkt anhängige Verfahren nicht anzuwenden, wenn bereits eine Kundmachung des Antrages oder der Anträge gemäß § 44a Abs. 1 erfolgt ist.“
  * § 82 Abs 27 Z 2 Satz 1: „Die Verfügbarkeit der Verlautbarung im Rechtsinformationssystem des Bundes gemäß § 41 Abs. 1 Z 1, § 44a Abs. 3 erster Satz, § 44c Abs. 1, § 44d Abs. 1 und § 44f Abs. 1 zweiter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2025 ist vom Bundeskanzler im Bundesgesetzblatt I kundzumachen.“
  * § 82 Abs 27 Z 2 Satz 2: „Mit dem Ablauf des Tages dieser Kundmachung treten § 41 Abs. 1, § 44a Abs. 2 Z 4 und Abs. 3 erster Satz, § 44c Abs. 1, § 44d Abs. 1 und § 44f Abs. 1 zweiter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2025 in Kraft.“
  * § 82 Abs 27 Z 2 Satz 3: „Gleichzeitig tritt § 44g erster Satz außer Kraft.“
  * § 82 Abs 27 Z 2 Satz 4: „Diese Rechtslage ist auf zum genannten Zeitpunkt anhängige Verfahren nicht anzuwenden, wenn bereits eine Kundmachung des Antrages oder der Anträge gemäß § 44a Abs. 1 in einer vor diesem Zeitpunkt maßgeblichen Fassung erfolgt ist.“
  * § 82 Abs 28: „§ 44f Abs. 1 zweiter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 82/2025 tritt zum in § 82 Abs. 27 Z 2 zweiter Satz angegebenen Zeitpunkt mit der Maßgabe in Kraft, dass die Wortfolge … gemäß § 44a Abs. 3 zu verlautbaren, daß … durch die Wortfolge … im Rechtsinformationssystem des Bundes zu verlautbaren, dass … ersetzt wird.“
  * § 82 Abs 29: „§ 13 Abs. 1 bis 2a und 5, § 13a, § 14 Abs. 5, § 16 Abs. 3, § 18 Abs. 4, § 18a samt Überschrift, § 56, § 57 Abs. 2, § 57a, § 57b, § 62 Abs. 4 und § 68 Abs. 1, 2a und 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 86/2026 treten mit Ablauf des Tages der Kundmachung des genannten Bundesgesetzes in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 82 (0 Treffer). Nicht abgefragt: VwGH und VfGH. „0 Treffer“ heißt nicht „keine Rechtsprechung“; für die Übergangsbestimmungen führt das RIS Rechtsprechung oft unter dem Änderungsgesetz statt unter „AVG § 82“. Das Modell enthält keinen Rechtsprechungssatz.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* „Mit Ablauf des Tages der Kundmachung“ (Abs 13a Z 1, 22, 24, 25, 27 Z 2, 29) und „mit Ablauf des Monats der Kundmachung“ (Abs 20 Z 1, 21) nennen kein Datum; der Tag der Kundmachung steht nicht im Text von § 82 (er ergibt sich aus dem Bundesgesetzblatt, das in diesem Paket nicht gelesen wurde). Das Modell nimmt ihn als Parameter und rechnet: wirksam ab dem darauffolgenden Tag (`ersterTagNachAblaufDesTages`) beziehungsweise ab dem Ersten des Folgemonats (`ersterTagNachAblaufDesMonats`).
* „Mit Ablauf des 31. Dezember 2007 treten außer Kraft“ (Abs 15) und ähnliche Fassungen: Die Bestimmung gilt noch am 31. Dezember, nicht mehr am 1. Jänner; das Modell prüft beide Seiten (`ausserKraft_grenzen`).
* Abs 13 Satz 2 („Zugleich treten § 13 Abs. 9 sowie § 14 Abs. 8 … außer Kraft“) lässt für diese beiden Bestimmungen das Datum des Satzes 1 (1. März 2004) gelten; das Modell führt beide Termine: für § 13 Abs 9 und § 14 Abs 8 den letzten Geltungstag 29. Februar 2004 (`abs13/satz2/zugleich`), für § 13 Abs 4a den 30. Juni 2004 (`abs13/satz2`). Ebenso steht das gleichzeitige Außerkrafttreten nach Abs 20 Z 2 zum 1. Jänner 2014 als letzter Geltungstag 31. Dezember 2013 (`abs20/z2/gleichzeitig`); das gleichzeitige Außerkrafttreten nach Abs 20 Z 1 hängt am Kundmachungsmonat und steht nicht in der Tabelle.
* Abs 11 Z 2 Satz 1 spricht vom vierten der Kundmachung folgenden Monatsersten; das Modell liest das als den Ersten des vierten Monats nach dem Monat der Kundmachung (`monatsersterNach`), auch wenn die Kundmachung am Ersten eines Monats erfolgt.
* Abs 7 Satz 2 („Dies gilt nicht, wenn diese Bestimmungen nach dem 30. Juni 1998 kundgemacht worden sind“) bezieht sich auf die Bestimmungen, die nach Satz 1 sonst außer Kraft träten; das Modell liest es so.

## Befunde

* **Feste Termine (`termine_beispiele`, `ausserKraft_grenzen`):** Der erste Tag der Wirkung ist ab dem genannten Tag gegeben (am Vortag noch nicht); bei Außerkrafttreten mit Ablauf eines Tages gilt die Bestimmung an diesem Tag noch, am nächsten nicht mehr.
* **Relative Termine (`ablauf_des_tages_beispiele`, `ablauf_des_monats_beispiele`):** Mit Ablauf des Kundmachungstags wirkt die Bestimmung ab dem Folgetag; mit Ablauf des Monats ab dem Ersten des Folgemonats (Jahreswechsel eingeschlossen).
* **Abs 11 (`inKraftZ_beispiele`):** Z 1 frühestens am Tag nach der Kundmachung; Z 2 nicht vor dem vierten Monatsersten nach der Kundmachung; Z 3 mit dem folgenden Monatsersten, spätestens am 1. November 2002.
* **Abs 4 und 7 (`stichtag_bescheid_beispiele`, `abs7_beispiele`):** Neue Fassung nur für Bescheide nach dem 30. Juni 1995; abweichende Bestimmungen treten nach Ablauf des 31. Dezember 1998 außer Kraft, außer sie wurden nach dem 30. Juni 1998 kundgemacht.
* **Anhängige Verfahren (`anzuwenden_beispiele`):** Die genannten Fassungen gelten nicht für zum Stichtag anhängige Verfahren.
* **Abs 8 (`edikt_beispiele`):** In den am 1. Jänner 1999 anhängigen Verfahren darf bei mehr als 100 Personen auch dann durch Edikt zugestellt werden, wenn persönlich verständigt wurde.

**Annahmen:**
* „Mit Ablauf des Tages“ und „mit Ablauf des Monats“ werden als Wirksamkeit ab dem folgenden Tag beziehungsweise Monatsersten gelesen (die übliche Lesart; eine Rechtsprechungsstelle dazu wurde nicht abgefragt).
* Die Tabelle `termine` führt nur Termine mit festem, im Text genanntem Datum; das Kundmachungsdatum der Novellen ist ein Parameter.
* Welche Verfahren „anhängig“ sind und ob eine Bestimmung von der Übergangsregel erfasst ist, sind Tatsachen des Aufrufers.

## Nicht modelliert

* @nicht-modelliert p82/abs4/satz3: Anmerkung des RIS zum aufgehobenen Abs 5 (BGBl. I Nr. 137/2001), kein geltender Normtext. Nur zitiert.
* @nicht-modelliert p82/abs27/z2/satz1: Pflicht des Bundeskanzlers, die Verfügbarkeit der Verlautbarung im Rechtsinformationssystem im Bundesgesetzblatt kundzumachen (Organisationspflicht); die Rechtsfolge der Kundmachung steht in Satz 2 und ist modelliert (`ersterTagNachAblaufDesTages`).
* @nicht-modelliert p82/abs28: Textersetzung („Wortfolge … durch die Wortfolge … ersetzt“) für das Inkrafttreten von § 44f Abs 1 zweiter Satz; die Änderung betrifft den Wortlaut einer Bestimmung aus einem anderen Paket und ist keine Rechenregel. Nur zitiert.
* Der Inhalt der geänderten Bestimmungen im Einzelnen (nur das Inkrafttreten wird erfasst), die Fassungsgeschichte der Paragraphen, die Geltung des AVG-Übergangsrechts 1991 und der Bundesverwaltungsabgabenverordnung, die Kundmachungstage selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 82 AVG (Inkrafttreten und Außerkrafttreten, Termine der Novellen) | `termine_beispiele`, `ausserKraft_grenzen`, `ablauf_des_tages_beispiele`

namespace AustrianLawLean.AVG.Inkrafttreten

open AustrianLawLean.Grundlagen (Datum)

/-! ## Feste Termine -/

/-- Ein im Text genannter fester Termin: der erste Tag der Wirkung (Inkrafttreten) oder der letzte Tag der Geltung (Außerkrafttreten „mit Ablauf“ eines Tages). -/
structure Termin where
  /-- Der Schlüssel der Stelle in § 82, zum Beispiel `abs1`. -/
  stelle : String
  /-- Der erste Tag, an dem die Bestimmung gilt (`none`: kein Inkrafttretensdatum). -/
  ersterTag : Option Datum
  /-- Der letzte Tag, an dem die betroffene Bestimmung noch gilt (`none`: kein Außerkrafttreten). -/
  letzterTag : Option Datum
  deriving DecidableEq, Repr

/-- Die festen Termine des § 82 AVG.
    @key p82/abs1
    @key p82/abs2
    @key p82/abs3/satz1
    @key p82/abs6
    @key p82/abs9
    @key p82/abs10
    @key p82/abs12/satz1
    @key p82/abs13
    @key p82/abs13a/z2
    @key p82/abs14
    @key p82/abs15
    @key p82/abs16
    @key p82/abs17
    @key p82/abs18
    @key p82/abs19
    @key p82/abs20/z2
    @key p82/abs23
    @key p82/abs26
    @key p82/abs27/z1/satz1
    @key p82/abs27/z1/satz2 -/
def termine : List Termin :=
  [ ⟨"abs1", some ⟨1993, 1, 1⟩, none⟩, ⟨"abs2", some ⟨1995, 7, 1⟩, none⟩, ⟨"abs3/satz1", some ⟨1996, 1, 1⟩, none⟩,
    ⟨"abs6/satz1", some ⟨1999, 1, 1⟩, none⟩, ⟨"abs6/satz2", none, some ⟨1998, 12, 31⟩⟩, ⟨"abs9", some ⟨2000, 6, 1⟩, none⟩,
    ⟨"abs10", some ⟨2002, 1, 1⟩, none⟩, ⟨"abs12/satz1", some ⟨2003, 1, 1⟩, none⟩, ⟨"abs13/satz1", some ⟨2004, 3, 1⟩, none⟩,
    ⟨"abs13/satz2", none, some ⟨2004, 6, 30⟩⟩, ⟨"abs13/satz2/zugleich", none, some ⟨2004, 2, 29⟩⟩, ⟨"abs13a/z2", some ⟨2008, 7, 1⟩, none⟩, ⟨"abs14", some ⟨2008, 1, 1⟩, none⟩,
    ⟨"abs15", none, some ⟨2007, 12, 31⟩⟩, ⟨"abs16", none, some ⟨2010, 12, 31⟩⟩, ⟨"abs17", some ⟨2010, 1, 1⟩, none⟩,
    ⟨"abs18", some ⟨2011, 1, 1⟩, none⟩, ⟨"abs19", some ⟨2012, 1, 1⟩, none⟩, ⟨"abs20/z2", some ⟨2014, 1, 1⟩, none⟩, ⟨"abs20/z2/gleichzeitig", none, some ⟨2013, 12, 31⟩⟩,
    ⟨"abs23", some ⟨2018, 8, 1⟩, none⟩, ⟨"abs26", some ⟨2025, 9, 1⟩, none⟩, ⟨"abs27/z1/satz1", some ⟨2026, 1, 1⟩, none⟩,
    ⟨"abs27/z1/satz2", none, some ⟨2025, 12, 31⟩⟩ ]

/-- Der Termin zu einer Stelle, falls die Tabelle ihn führt. -/
def termin (stelle : String) : Option Termin := termine.find? (fun t => t.stelle == stelle)

/-- Ist die Bestimmung am Stichtag in Kraft getreten? `none`: der Termin der Stelle nennt kein Inkrafttretensdatum. -/
def inKraftGetreten (t : Termin) (stichtag : Datum) : Option Bool := t.ersterTag.map (fun e => Datum.le e stichtag)

/-- Ist die Bestimmung am Stichtag schon außer Kraft getreten (der letzte Geltungstag liegt davor)? `none`: kein Außerkrafttreten. -/
def ausserKraftGetreten (t : Termin) (stichtag : Datum) : Option Bool := t.letzterTag.map (fun l => Datum.lt l stichtag)

/-- **Satz (Tabelle Zeile für Zeile, Datum als JJJJMMTT):** Jede Zeile der Terminliste führt genau den im RIS-Text gelesenen Tag; so bindet jedes Datum der Tabelle. -/
theorem termine_zeilenweise :
    termine.map (fun t => (t.stelle, t.ersterTag.map (fun d => d.jahr * 10000 + d.monat * 100 + d.tag),
        t.letzterTag.map (fun d => d.jahr * 10000 + d.monat * 100 + d.tag))) =
      [ ("abs1", some 19930101, none), ("abs2", some 19950701, none),
        ("abs3/satz1", some 19960101, none), ("abs6/satz1", some 19990101, none),
        ("abs6/satz2", none, some 19981231), ("abs9", some 20000601, none),
        ("abs10", some 20020101, none), ("abs12/satz1", some 20030101, none),
        ("abs13/satz1", some 20040301, none), ("abs13/satz2", none, some 20040630), ("abs13/satz2/zugleich", none, some 20040229),
        ("abs13a/z2", some 20080701, none), ("abs14", some 20080101, none),
        ("abs15", none, some 20071231), ("abs16", none, some 20101231),
        ("abs17", some 20100101, none), ("abs18", some 20110101, none),
        ("abs19", some 20120101, none), ("abs20/z2", some 20140101, none), ("abs20/z2/gleichzeitig", none, some 20131231),
        ("abs23", some 20180801, none), ("abs26", some 20250901, none),
        ("abs27/z1/satz1", some 20260101, none), ("abs27/z1/satz2", none, some 20251231) ] := by
  decide

/-- **Satz (Beispiele, beidseitig):** Abs 1: am 31. 12. 1992 noch nicht, am 1. 1. 1993 in Kraft; Abs 14: am 31. 12. 2007 noch nicht, am 1. 1. 2008 in Kraft;
    ein Termin ohne Inkrafttretensdatum gibt `none`. -/
theorem termine_beispiele :
    (termin "abs1").bind (fun t => inKraftGetreten t ⟨1992, 12, 31⟩) = some false ∧
    (termin "abs1").bind (fun t => inKraftGetreten t ⟨1993, 1, 1⟩) = some true ∧
    (termin "abs14").bind (fun t => inKraftGetreten t ⟨2007, 12, 31⟩) = some false ∧
    (termin "abs14").bind (fun t => inKraftGetreten t ⟨2008, 1, 1⟩) = some true ∧
    (termin "abs15").bind (fun t => inKraftGetreten t ⟨2008, 1, 1⟩) = none := by
  decide

/-- **Satz (Außerkrafttreten mit Ablauf, beidseitig):** Abs 15: Am 31. 12. 2007 gilt die Bestimmung noch, am 1. 1. 2008 nicht mehr; Abs 16: am 31. 12. 2010
    noch, am 1. 1. 2011 nicht mehr; Abs 13 Satz 2: am 30. 6. 2004 noch, am 1. 7. 2004 nicht mehr, gleichzeitig mit Satz 1 am 29. 2. 2004 noch, am 1. 3. 2004 nicht mehr; Abs 20 Z 2: am 31. 12. 2013 noch, am 1. 1. 2014 nicht mehr; ein Termin ohne Außerkrafttreten gibt `none`. -/
theorem ausserKraft_grenzen :
    (termin "abs15").bind (fun t => ausserKraftGetreten t ⟨2007, 12, 31⟩) = some false ∧
    (termin "abs15").bind (fun t => ausserKraftGetreten t ⟨2008, 1, 1⟩) = some true ∧
    (termin "abs16").bind (fun t => ausserKraftGetreten t ⟨2010, 12, 31⟩) = some false ∧
    (termin "abs16").bind (fun t => ausserKraftGetreten t ⟨2011, 1, 1⟩) = some true ∧
    (termin "abs13/satz2").bind (fun t => ausserKraftGetreten t ⟨2004, 6, 30⟩) = some false ∧
    (termin "abs13/satz2").bind (fun t => ausserKraftGetreten t ⟨2004, 7, 1⟩) = some true ∧
    (termin "abs13/satz2/zugleich").bind (fun t => ausserKraftGetreten t ⟨2004, 2, 29⟩) = some false ∧
    (termin "abs13/satz2/zugleich").bind (fun t => ausserKraftGetreten t ⟨2004, 3, 1⟩) = some true ∧
    (termin "abs20/z2/gleichzeitig").bind (fun t => ausserKraftGetreten t ⟨2013, 12, 31⟩) = some false ∧
    (termin "abs20/z2/gleichzeitig").bind (fun t => ausserKraftGetreten t ⟨2014, 1, 1⟩) = some true ∧
    (termin "abs1").bind (fun t => ausserKraftGetreten t ⟨2000, 1, 1⟩) = none := by
  decide

/-! ## Relative Termine -/

/-- „Mit Ablauf des Tages der Kundmachung“: der erste Tag der Wirkung ist der Tag nach der Kundmachung.
    @key p82/abs13a/satz1
    @key p82/abs13a/z1
    @key p82/abs22
    @key p82/abs24
    @key p82/abs25
    @key p82/abs27/satz1
    @key p82/abs27/z2/satz2
    @key p82/abs27/z2/satz3
    @key p82/abs29 -/
def ersterTagNachAblaufDesTages (kundmachung : Datum) : Datum := Datum.folgetag kundmachung

/-- „Mit Ablauf des Monats der Kundmachung“: der erste Tag der Wirkung ist der Erste des folgenden Monats.
    @key p82/abs20/satz1
    @key p82/abs20/z1
    @key p82/abs21 -/
def ersterTagNachAblaufDesMonats (kundmachung : Datum) : Datum := Datum.plusMonate ⟨kundmachung.jahr, kundmachung.monat, 1⟩ 1

/-- **Satz (Beispiele, beidseitig):** Kundmachung am 31. 12. 2025: wirksam ab 1. 1. 2026; am 28. 2. 2026: ab 1. 3. 2026; an einem Schalttag, 29. 2. 2028: ab 1. 3. 2028. -/
theorem ablauf_des_tages_beispiele :
    ersterTagNachAblaufDesTages ⟨2025, 12, 31⟩ = ⟨2026, 1, 1⟩ ∧ ersterTagNachAblaufDesTages ⟨2026, 2, 28⟩ = ⟨2026, 3, 1⟩ ∧
    ersterTagNachAblaufDesTages ⟨2028, 2, 29⟩ = ⟨2028, 3, 1⟩ := by
  decide

/-- **Satz (Beispiele, beidseitig):** Kundmachung am 1. 3. 2026 oder am 31. 3. 2026: ab 1. 4. 2026 (derselbe Tag, der Monat zählt); Kundmachung im Dezember: ab dem 1. Jänner des Folgejahres. -/
theorem ablauf_des_monats_beispiele :
    ersterTagNachAblaufDesMonats ⟨2026, 3, 1⟩ = ⟨2026, 4, 1⟩ ∧ ersterTagNachAblaufDesMonats ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ ∧
    ersterTagNachAblaufDesMonats ⟨2026, 12, 15⟩ = ⟨2027, 1, 1⟩ := by
  decide

/-! ## Abs 3 Satz 2: Verordnungen -/

/-- § 82 Abs 3 Satz 2 AVG: Verordnungen auf Grund des § 79a können bereits ab dem auf die Kundmachung folgenden Tag erlassen werden; sie dürfen jedoch frühestens mit dem
    1. Jänner 1996 in Kraft gesetzt werden. Wahr heißt: Erlassung und Inkraftsetzung sind zulässig.
    @key p82/abs3/satz2 -/
def verordnungZulaessig (kundmachung erlassung inKraftSetzung : Datum) : Bool :=
  Datum.le (Datum.folgetag kundmachung) erlassung && Datum.le ⟨1996, 1, 1⟩ inKraftSetzung

/-- **Satz (Grenzfälle, beidseitig):** Kundmachung am 31. 7. 1995: Erlassung ab 1. 8. 1995 zulässig, am Kundmachungstag nicht; Inkraftsetzung ab 1. 1. 1996 zulässig, am 31. 12. 1995 nicht. -/
theorem verordnung_grenzen :
    verordnungZulaessig ⟨1995, 7, 31⟩ ⟨1995, 8, 1⟩ ⟨1996, 1, 1⟩ = true ∧ verordnungZulaessig ⟨1995, 7, 31⟩ ⟨1995, 7, 31⟩ ⟨1996, 1, 1⟩ = false ∧
    verordnungZulaessig ⟨1995, 7, 31⟩ ⟨1995, 8, 1⟩ ⟨1995, 12, 31⟩ = false := by
  decide

/-! ## Abs 4, Abs 7, Abs 8: Stichtage und Übergang -/

/-- § 82 Abs 4 Satz 1 AVG: § 63 Abs 5 in der Fassung BGBl. Nr. 471/1995 gilt für Bescheide, die nach dem 30. Juni 1995 erlassen werden.
    @key p82/abs4/satz1 -/
def neuAnwendbarBescheid (erlassen : Datum) : Bool := Datum.lt ⟨1995, 6, 30⟩ erlassen

/-- § 82 Abs 4 Satz 2 AVG: § 67c Abs 3 in der Fassung BGBl. Nr. 471/1995 gilt für Verwaltungsakte, die nach dem 30. Juni 1995 gesetzt werden.
    @key p82/abs4/satz2 -/
def neuAnwendbarVerwaltungsakt (gesetzt : Datum) : Bool := Datum.lt ⟨1995, 6, 30⟩ gesetzt

/-- **Satz (Grenzfälle, beidseitig):** Erlassen am 30. 6. 1995: alte Fassung; am 1. 7. 1995: neue. -/
theorem stichtag_bescheid_beispiele :
    neuAnwendbarBescheid ⟨1995, 6, 30⟩ = false ∧ neuAnwendbarBescheid ⟨1995, 7, 1⟩ = true ∧
    neuAnwendbarVerwaltungsakt ⟨1995, 6, 30⟩ = false ∧ neuAnwendbarVerwaltungsakt ⟨1995, 7, 1⟩ = true := by
  decide

/-- § 82 Abs 7 AVG: Alle in Vorschriften des Bundes und der Länder enthaltenen Bestimmungen, die von den genannten Bestimmungen in der Fassung BGBl. I Nr. 158/1998 abweichen
    (`abweichend`), treten mit Ablauf des 31. Dezember 1998 außer Kraft; dies gilt nicht, wenn sie nach dem 30. Juni 1998 kundgemacht worden sind. Wahr heißt: Die Bestimmung
    ist am Stichtag nach Abs 7 außer Kraft getreten.
    @key p82/abs7/satz1
    @key p82/abs7/satz2 -/
def abweichendAusserKraft (abweichend : Bool) (kundgemacht stichtag : Datum) : Bool :=
  abweichend && Datum.le kundgemacht ⟨1998, 6, 30⟩ && Datum.lt ⟨1998, 12, 31⟩ stichtag

/-- **Satz (Grenzfälle, beidseitig):** Kundgemacht am 30. 6. 1998: am 31. 12. 1998 noch in Kraft, am 1. 1. 1999 außer Kraft; kundgemacht am 1. 7. 1998: bleibt auch am 1. 1. 1999 in Kraft;
    eine nicht abweichende Bestimmung bleibt unberührt. -/
theorem abs7_beispiele :
    abweichendAusserKraft true ⟨1998, 6, 30⟩ ⟨1998, 12, 31⟩ = false ∧ abweichendAusserKraft true ⟨1998, 6, 30⟩ ⟨1999, 1, 1⟩ = true ∧
    abweichendAusserKraft true ⟨1998, 7, 1⟩ ⟨1999, 1, 1⟩ = false ∧ abweichendAusserKraft false ⟨1998, 6, 30⟩ ⟨1999, 1, 1⟩ = false := by
  decide

/-- § 82 Abs 8 AVG: In am 1. Jänner 1999 anhängigen Verfahren gilt § 44f mit der Maßgabe, dass die Behörde ein Schriftstück an mehr als 100 Personen auch dann durch Edikt zustellen kann,
    wenn diese persönlich verständigt worden sind, dass die Kundmachungen und Zustellungen künftig durch Edikt vorgenommen werden können. `some true`: die Maßgabe erlaubt die
    Zustellung durch Edikt; `none`: Abs 8 sagt dazu nichts (§ 44f gilt unverändert).
    @key p82/abs8 -/
def ediktAuchBeiVerstaendigung (anhaengigAm1Jaenner1999 : Bool) (personen : Nat) (persoenlichVerstaendigt : Bool) : Option Bool :=
  if anhaengigAm1Jaenner1999 && decide (100 < personen) && persoenlichVerstaendigt then some true else none

/-- **Satz (Grenzfälle, beidseitig):** 101 Personen: ja; genau 100 oder nicht anhängig oder nicht verständigt: nichts. -/
theorem edikt_beispiele :
    ediktAuchBeiVerstaendigung true 101 true = some true ∧ ediktAuchBeiVerstaendigung true 100 true = none ∧
    ediktAuchBeiVerstaendigung false 101 true = none ∧ ediktAuchBeiVerstaendigung true 101 false = none := by
  decide

/-! ## Abs 11 und Abs 12 und Abs 27: Überleitung -/

/-- Das spätere von zwei Daten. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Das frühere von zwei Daten. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-- Der Erste des `n`-ten Monats nach dem Monat des Datums (der `n`-te folgende Monatserste). -/
def monatsersterNach (d : Datum) (n : Nat) : Datum := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ n

/-- § 82 Abs 11 Z 1 Satz 1 AVG: § 13 Abs 4a und 9 und weitere treten mit 1. Jänner 2002 in Kraft, jedoch nicht vor dem der Kundmachung folgenden Tag.
    @key p82/abs11/satz1
    @key p82/abs11/z1/satz1 -/
def inKraftZ1 (kundmachung : Datum) : Datum := spaeter ⟨2002, 1, 1⟩ (Datum.folgetag kundmachung)

/-- § 82 Abs 11 Z 2 Satz 1 AVG: § 67h tritt mit 1. Juli 2002 in Kraft, jedoch nicht vor dem vierten auf die Kundmachung folgenden Monatsersten.
    @key p82/abs11/z2/satz1 -/
def inKraftZ2 (kundmachung : Datum) : Datum := spaeter ⟨2002, 7, 1⟩ (monatsersterNach kundmachung 4)

/-- § 82 Abs 11 Z 3 AVG: § 36 Abs 2 tritt mit dem der Kundmachung folgenden Monatsersten, spätestens jedoch mit 1. November 2002 in Kraft.
    @key p82/abs11/z3 -/
def inKraftZ3 (kundmachung : Datum) : Datum := frueher ⟨2002, 11, 1⟩ (monatsersterNach kundmachung 1)

/-- **Satz (Beispiele, beidseitig):** Kundmachung am 20. 6. 2002: Z 1 am 1. 1. 2002 nicht möglich, also am Tag nach der Kundmachung (21. 6. 2002); bei Kundmachung am 15. 12. 2001 am 1. 1. 2002.
    Z 2 bei Kundmachung am 20. 1. 2002: vierter Monatserster ist der 1. 5. 2002, also gilt der Termin 1. 7. 2002; bei Kundmachung am 20. 3. 2002: vierter Monatserster ist der 1. 7. 2002 (gleichzeitig der Termin), bei Kundmachung am 20. 4. 2002 der 1. 8. 2002. Z 3 bei Kundmachung am
    20. 6. 2002: 1. 7. 2002; bei Kundmachung am 20. 11. 2002 nach dem Termin: 1. 11. 2002 (spätestens). -/
theorem inKraftZ_beispiele :
    inKraftZ1 ⟨2002, 6, 20⟩ = ⟨2002, 6, 21⟩ ∧ inKraftZ1 ⟨2001, 12, 15⟩ = ⟨2002, 1, 1⟩ ∧
    inKraftZ2 ⟨2002, 3, 20⟩ = ⟨2002, 7, 1⟩ ∧ inKraftZ2 ⟨2002, 4, 20⟩ = ⟨2002, 8, 1⟩ ∧ inKraftZ2 ⟨2002, 1, 20⟩ = ⟨2002, 7, 1⟩ ∧
    inKraftZ3 ⟨2002, 6, 20⟩ = ⟨2002, 7, 1⟩ ∧ inKraftZ3 ⟨2002, 11, 20⟩ = ⟨2002, 11, 1⟩ := by
  decide

/-- § 82 Abs 11 Z 1 Satz 2, Abs 11 Z 2 Satz 2 und Abs 12 Satz 2 AVG: Die genannte Fassung ist auf Verfahren, die zum Inkrafttretenszeitpunkt anhängig sind (Abs 12: beim
    unabhängigen Verwaltungssenat im Land anhängig), nicht anzuwenden. Wahr heißt: anzuwenden.
    @key p82/abs11/z1/satz2
    @key p82/abs11/z2/satz2
    @key p82/abs12/satz2 -/
def anzuwenden (anhaengigZumStichtag : Bool) : Bool := !anhaengigZumStichtag

/-- § 82 Abs 27 Z 1 Satz 3 und Z 2 Satz 4 AVG: Die neue Rechtslage ist auf zum Stichtag anhängige Verfahren nicht anzuwenden, wenn bereits eine Kundmachung des Antrages oder der Anträge
    gemäß § 44a Abs 1 erfolgt ist; sonst gilt sie auch für anhängige Verfahren.
    @key p82/abs27/z1/satz3
    @key p82/abs27/z2/satz4 -/
def anzuwendenAbs27 (anhaengig kundmachungDerAntraegeErfolgt : Bool) : Bool := !(anhaengig && kundmachungDerAntraegeErfolgt)

/-- **Satz (Beispiele, alle Ausgänge):** Anhängige Verfahren sind ausgenommen; bei Abs 27 nur, wenn die Kundmachung der Anträge schon erfolgt ist; nicht anhängige Verfahren
    unterliegen der neuen Rechtslage. -/
theorem anzuwenden_beispiele :
    anzuwenden true = false ∧ anzuwenden false = true ∧ anzuwendenAbs27 true true = false ∧ anzuwendenAbs27 true false = true ∧
    anzuwendenAbs27 false true = true ∧ anzuwendenAbs27 false false = true := by
  decide

end AustrianLawLean.AVG.Inkrafttreten
