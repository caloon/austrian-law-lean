import AustrianLawLean.Grundlagen.Datum

/-!
# Anmerkungsartikel zum ABGB: Übergangsbestimmungen, Streitbeilegung, Umsetzungs- und Notifikationshinweise

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`). Das RIS führt unter dem ABGB 46 Anmerkungsartikel von Novellen auf, die selbst keine Paragraphen des ABGB sind, sondern bei einzelnen Paragraphen als Anmerkung („Anm.: aus BGBl. …, zu § …“) stehen. Dieses Paket deckt die ersten elf ab (bis Art. 4 § 2); die übrigen 35 gehören nicht zu diesem Paket (Folgepaket). Die elf:

| Dokument | Kundmachung | Inhalt |
|---|---|---|
| Art. 5 (`NOR40018135`) | BGBl. I Nr. 48/2001 | Umsetzungshinweis (Verbrauchsgüterkauf-Richtlinie 1999/44/EG) |
| Art. 8 (`NOR40034180`) | BGBl. I Nr. 118/2002 | Umsetzungshinweis (Zahlungsverzugs-Richtlinie 2000/35/EG) |
| Art. 9 (`NOR40148654`) | BGBl. I Nr. 50/2013 | Umsetzungshinweis (Richtlinien 2011/7/EU und 2011/90/EU) |
| Art. 3 (`NOR40277960`) | BGBl. I Nr. 40/2026 | Umsetzungshinweis (Richtlinie (EU) 2024/1346) |
| Art. 4 (`NOR40237223`) | BGBl. I Nr. 175/2021 | Umsetzungshinweis (Richtlinien (EU) 2019/770 und 2019/771) |
| Art. 12 (`NOR40229399`) | BGBl. I Nr. 148/2020 | Notifikation (Richtlinie (EU) 2015/1535) |
| Art. 15 (`NOR40181496`) | BGBl. I Nr. 43/2016 | Umsetzungshinweis (Richtlinie 2014/56/EU) |
| Art. 2 (`NOR40065249`) | BGBl. I Nr. 51/2005 | Übergangsbestimmungen (Zessionsverbote, Pfandleihergewerbe) |
| Art. 3 (`NOR12160115`) | BGBl. Nr. 656/1989 | Schluss- und Übergangsbestimmungen (Erbrechtsänderung) |
| Art. 3 (`NOR40045310`) | BGBl. I Nr. 91/2003 | Außergerichtliche Streitbeilegung (Baumschatten, § 364 Abs. 3) |
| Art. 4 § 2 (`NOR40052795`) | BGBl. I Nr. 58/2004 | Inkrafttreten und Anwendung (zu § 180a) |

Die sieben Umsetzungs- und Notifikationshinweise sagen nur, welche Richtlinie mit dem Bundesgesetz umgesetzt oder notifiziert wurde; sie enthalten keine Regel für Rechtssubjekte und werden nur zitiert (siehe „Nicht modelliert“). Modelliert sind die vier Artikel mit Übergangs- und Verfahrensregeln. Die Paragraphen, zu denen die Artikel stehen (§ 180a, § 364 Abs. 3, § 1396a), sind nicht Teil dieses Pakets; das Modul `ABGB.Nachbarrecht` behandelt § 364.

Zitate:
* **Art. 4 § 2 (BGBl. I Nr. 58/2004), Absatz 1 und 2:** „(1) Artikel I Z 21, Artikel II und Artikel III treten mit 1. Juli 2004 in Kraft. (2) Artikel I Z 21 und Artikel II sind anzuwenden, wenn die Sache nach dem 30. Juni 2004 anhängig wurde. Sonst sind in diesen Fällen die bisher geltenden Bestimmungen weiter anzuwenden.“
* **Art. III Z 1 (BGBl. Nr. 656/1989):** „Dieses Bundesgesetz tritt mit dem 1. Jänner 1991 in Kraft. Es ist anzuwenden, wenn der Erblasser nach dem Inkrafttreten dieses Bundesgesetzes gestorben ist.“ Z 2 hebt § 45 des Generalsanitätsnormativums vom 2. Jänner 1770 und § 71 des Hofdekrets vom 30. Juni 1837 (Pestpolizeiordnung) auf; Z 3 betraut den Bundesminister für Justiz und den Bundesminister für Finanzen mit der Vollziehung.
* **Art. 2 Z 1 (BGBl. I Nr. 51/2005):** „Artikel 1 dieses Bundesgesetzes tritt mit 1. Juni 2005 in Kraft. Zessionsverbote, die vor diesem Zeitpunkt vereinbart worden sind, bleiben zwischen dem Schuldner und dem Gläubiger weiter verbindlich. Sie stehen aber der Wirksamkeit der Abtretung einer nachher entstandenen Forderung nicht entgegen. Auf solche Abtretungen sind die Bestimmungen des § 1396a Abs. 1 letzter Halbsatz, Abs. 2 und Abs. 3 ABGB anzuwenden.“ **Z 2:** § 4 Abs. 4 des Gesetzes vom 23. März 1885, RGBl. Nr. 48/1885, in der Fassung des Art. 16 der Kundmachung des Reichsstatthalters in Österreich (GBlÖ Nr. 86/1939) „ist nicht mehr anzuwenden, wenn eine Sache vom Inhaber eines Pfandleihergewerbes nach dem 31. Mai 2005 übernommen wurde.“
* **Art. III Z 1 (BGBl. I Nr. 91/2003):** „Ein Nachbar hat vor der Einbringung einer Klage im Zusammenhang mit dem Entzug von Licht oder Luft durch fremde Bäume oder Pflanzen (§ 364 Abs. 3 ABGB) zur gütlichen Einigung eine Schlichtungsstelle zu befassen, einen Antrag nach § 433 Abs. 1 ZPO zu stellen oder – sofern der Eigentümer der Bäume oder Pflanzen damit einverstanden ist – den Streit einem Mediator zu unterbreiten. Die Klage ist nur zulässig, wenn nicht längstens innerhalb von drei Monaten ab Einleitung des Schlichtungsverfahrens, ab Einlangen des Antrags bei Gericht oder ab Beginn der Mediation eine gütliche Einigung erzielt worden ist.“ **Z 2:** „Als Schlichtungsstelle im Sinn der Z 1 kommt nur eine von einer Notariatskammer, einer Rechtsanwaltskammer oder einer sonstigen Körperschaft öffentlichen Rechts eingerichtete Schlichtungsstelle, als Mediator nur ein Mediator im Sinn des Zivilrechts-Mediations-Gesetzes, BGBl. I Nr. 29/2003, in der jeweils geltenden Fassung, in Betracht.“ **Z 3:** „Sofern die Beteiligten nichts anderes vereinbaren, hat die Kosten der Schlichtung, des gerichtlichen Vergleichs oder der Mediation zunächst der Nachbar zu tragen, der die gütliche Einigung angestrebt hat. Wenn keine gütliche Einigung erzielt werden kann, sind diese Kosten im Rechtsstreit wie vorprozessuale Kosten zu behandeln.“ **Z 4:** „Der Kläger hat der Klage eine Bestätigung der Schlichtungsstelle, des Gerichts oder des Mediators darüber anzuschließen, dass keine gütliche Einigung erzielt werden konnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt. Die Artikel sind im RIS als Anmerkungsartikel geführt und haben keine eigene Fundstelle in der Judikatur; die Rechtsprechung zu den zugehörigen Paragraphen (§ 180a, § 364, § 1396a, § 932 und anderen) gehört zu den Paketen, in denen diese Paragraphen behandelt sind. Keine Rechtssätze gelesen.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung gelesen wurde.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Art. 4 § 2 Absatz 1 „treten mit 1. Juli 2004 in Kraft“: Für Zeitpunkte vor dem 1. Juli 2004 sagt der Wortlaut nichts über die Geltung (`none`); der Absatz sagt nur, dass sie ab dem 1. Juli 2004 gilt. Absatz 2 „nach dem 30. Juni 2004 anhängig wurde“ und „Sonst … weiter anzuwenden“ ist mit „sonst“ vollständig: Das Modell führt beide Richtungen (neues Recht genau dann, wenn die Sache nach dem 30. Juni 2004 anhängig wurde). Das Modell führt nicht, wann eine Sache „anhängig“ wird.
* Art. III Z 1 (1989) „wenn der Erblasser nach dem Inkrafttreten … gestorben ist“: Dass das Bundesgesetz beim Tod nach dem 1. Jänner 1991 anzuwenden ist, sagt der Wortlaut. Das Gesetz tritt „mit dem 1. Jänner 1991“ in Kraft, also mit Beginn dieses Tages; ein Tod an diesem Tag liegt daher nach dem Inkrafttreten (Auslegung aus dem Wortlaut „mit dem“, wie bei `inKraft2004` mit dem Tag selbst; keine Fundstelle der Literatur oder Rechtsprechung gelesen). Zum Tod vor dem Inkrafttreten sagt der Wortlaut nichts (`none`, kein Umkehrschluss: nicht anzuwenden).
* Art. 2 Z 1 (2005) „vor diesem Zeitpunkt vereinbart“, „nachher entstandenen Forderung“: „Vor diesem Zeitpunkt“ ist vor dem 1. Juni 2005; „nachher“ ist ab dem 1. Juni 2005 (Tagesbeginn, Auslegung wie bei Art. III Z 1 (1989): „mit 1. Juni 2005 in Kraft“ heißt mit Beginn des Tages; keine Fundstelle gelesen); ein am 1. Juni 2005 selbst vereinbartes Verbot ist nicht „vor diesem Zeitpunkt“ vereinbart (`none`). „Weiter verbindlich“ gilt zwischen Schuldner und Gläubiger; über andere Beteiligte sagt der Satz nichts. Dass auf die Abtretung § 1396a Abs. 1 letzter Halbsatz, 2 und 3 anzuwenden sind, ist nur als Verweisung geführt (Inhalt von § 1396a nicht modelliert).
* Art. 2 Z 2 (2005) „nach dem 31. Mai 2005 übernommen“: Wurde die Sache am oder vor dem 31. Mai 2005 übernommen, sagt der Satz nichts (`none`).
* Art. III Z 1 (2003) „zu befassen … zu stellen … oder … zu unterbreiten“: Der Wortlaut nennt drei Wege; das Modell sagt, ob der tatsächlich beschrittene Weg die Pflicht erfüllt (`some true`; ohne Beschreiten `none`) oder nicht zulässig ist (`some false`: Mediation ohne Einverständnis des Eigentümers; Schlichtungsstelle oder Mediator, die Z 2 nicht nennt). „Zur gütlichen Einigung“ ist das Ziel, keine Voraussetzung der Pflicht. Die Frist von „längstens … drei Monaten ab“ ist als Monatsfrist mit `Datum.plusMonate` gerechnet (Tag der Einleitung nicht mitgezählt, Klemmregel am Monatsende); ob ein Einigungstag am letzten Tag der Frist noch „innerhalb“ liegt, sagt der Wortlaut nicht, das Modell rechnet ihn ein. „Die Klage ist nur zulässig, wenn nicht … eine gütliche Einigung erzielt worden ist“ ist eine notwendige Bedingung: Wurde innerhalb der Frist eine Einigung erzielt, ist die Klage nicht zulässig (`some false`); sonst sagt der Satz nichts über die Zulässigkeit (`none`), denn andere Voraussetzungen (Satz 1, Z 4) bleiben.
* Art. III Z 2 (2003) „kommt nur … in Betracht“: Die genannten Träger kommen in Betracht, genügen allein aber nicht: Ohne tatsächliches Befassen (`befasst`) sagt das Modell nichts (`none`); andere Träger kommen nicht in Betracht (`some false`). Dass das Befassen eines genannten Trägers die Pflicht erfüllt (`some true`), folgt nicht aus Z 2, sondern aus Z 1 Satz 1 („zu befassen“); das ist eine Annahme des Modells.
* Art. III Z 3 (2003) „zunächst der Nachbar“: Wer die Kosten endgültig trägt, sagt der Wortlaut nur über die Behandlung „im Rechtsstreit wie vorprozessuale Kosten“; der Inhalt der Behandlung ist nicht modelliert. Haben die Beteiligten „anderes vereinbart“, sagt der Satz nichts (`none`).
* Art. III Z 4 (2003) „Bestätigung“: Das Modell sagt nur, dass der Kläger sie anzuschließen hat; die Rechtsfolge des Fehlens nennt der Wortlaut nicht.

## Befunde

* **Art. 4 § 2 (2004) (`inkraft_ab_1_juli_2004`, `vor_juli_2004_keine_aussage`, `neues_recht_gdw`, `am_stichtag_bisheriges_recht`, `anderer_teil_keine_aussage`, `abs2_nur_artikel_i_und_ii`):** Neues Recht gilt für Sachen, die nach dem 30. Juni 2004 anhängig wurden, sonst das bisherige; Absatz 2 betrifft nur Art. I Z 21 und Art. II, nicht Art. III.
* **Art. III Z 1 (1989) (`erbrecht_nach_inkrafttreten_anzuwenden`, `am_stichtag_anzuwenden`, `davor_keine_aussage`):** Das Gesetz gilt, wenn der Erblasser ab dem 1. Jänner 1991 gestorben ist.
* **Art. 2 Z 1 (2005) (`altes_zessionsverbot_bleibt`, `nach_stichtag_vereinbart_keine_aussage`, `altes_verbot_steht_abtretung_nicht_entgegen`, `abtretung_vor_stichtag_keine_aussage`, `halbsaetze_anzuwenden`):** Vor dem 1. Juni 2005 vereinbarte Zessionsverbote bleiben zwischen Schuldner und Gläubiger verbindlich, stehen der Abtretung einer nachher entstandenen Forderung aber nicht entgegen.
* **Art. 2 Z 2 (2005) (`pfandleihe_altnorm_nicht_mehr`, `davor_uebernommen_keine_aussage`):** Die Altnorm zum Pfandleihergewerbe gilt für nach dem 31. Mai 2005 übernommene Sachen nicht mehr.
* **Art. III Z 1 bis 4 (2003) (`schlichtung_anderer_traeger_nicht`, `schlichtung_traeger_noetig`, `mediation_braucht_einverstaendnis`, `antrag_zpo_genuegt`, `einigung_in_frist_klage_unzulaessig`, `einigung_nach_frist_keine_aussage`, `ohne_einigung_keine_aussage`, `kosten_zunaechst_anstrebender`, `anders_vereinbart_keine_aussage`, `ohne_einigung_vorprozessuale_kosten`, `bestaetigung_anzuschliessen`):** Vor der Klage wegen Entzugs von Licht oder Luft durch Bäume ist ein Einigungsversuch nötig; die Klage ist nach einer Einigung innerhalb von drei Monaten nicht zulässig.

**Annahmen:** (1) Alle Zeitpunkte sind Kalendertage (`Datum`); die Gültigkeit der Tage wird nicht geprüft. (2) Bei einer Aussage `none` sagt das Modell nichts, kein Umkehrschluss. (3) Die Dauer der Frist von drei Monaten ist als Monatsfrist mit Klemmregel gerechnet. (4) Wer eine Schlichtungsstelle oder einen Mediator nach Z 2 befasst oder den Streit unterbreitet, erfüllt die Pflicht nach Z 1 (`some true`); Z 2 selbst nennt nur eine notwendige Bedingung.

## Nicht modelliert

Die sieben Umsetzungs- und Notifikationshinweise (Art. 5 zu BGBl. I Nr. 48/2001, Art. 8 zu 118/2002, Art. 9 zu 50/2013, Art. 3 zu 40/2026, Art. 4 zu 175/2021, Art. 12 zu 148/2020, Art. 15 zu 43/2016) sagen nur, welche Richtlinie mit dem jeweiligen Bundesgesetz umgesetzt oder notifiziert wurde; sie haben keinen Inhalt für Rechtssubjekte und werden nur zitiert. Ebenso nicht modelliert sind: der Inhalt von Artikel I Z 21, Artikel II und Artikel III des Bundesgesetzes BGBl. I Nr. 58/2004 (nur Datum und Geltungsbereich von Art. 4 § 2); die 35 weiteren Anmerkungsartikel des ABGB (Folgepaket); Art. III Z 2 (1989, Aufhebung des § 45 des Generalsanitätsnormativums und des § 71 der Pestpolizeiordnung) und Z 3 (Vollziehung); Art. 2 Z 2 (2005), soweit er den Inhalt von § 4 Abs. 4 des Gesetzes von 1885 betrifft; der Inhalt von § 1396a Abs. 1 letzter Halbsatz, 2 und 3 ABGB; das Verfahren der Schlichtungsstelle, des gerichtlichen Vergleichs (§ 433 Abs. 1 ZPO) und der Mediation; die Behandlung der Kosten „wie vorprozessuale Kosten“ im Einzelnen; die Rechtsprechung zu allen Artikeln (nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anmerkungsartikel zum ABGB (BGBl. Nr. 656/1989, BGBl. I Nr. 91/2003, 58/2004, 51/2005 und sieben Umsetzungshinweise) | `neues_recht_gdw`, `erbrecht_nach_inkrafttreten_anzuwenden`, `altes_verbot_steht_abtretung_nicht_entgegen`, `pfandleihe_altnorm_nicht_mehr`, `einigung_in_frist_klage_unzulaessig`

namespace AustrianLawLean.ABGB.NovellenartikelUebergang

open AustrianLawLean.Grundlagen

/-! ## Art. 4 § 2 (BGBl. I Nr. 58/2004): Inkrafttreten und Anwendung -/

/-- Das Bundesgesetz BGBl. I Nr. 58/2004 tritt hinsichtlich Artikel I Z 21, Artikel II und Artikel III mit dem 1. Juli 2004 in Kraft (Absatz 1). -/
def inkraftTreten2004 : Datum := ⟨2004, 7, 1⟩

/-- Das Recht, das auf eine Sache anzuwenden ist (Absatz 2). -/
inductive Recht where
  /-- Das Recht in der Fassung des Bundesgesetzes. -/
  | neu
  /-- Die bisher geltenden Bestimmungen. -/
  | bisher
  deriving DecidableEq, Repr

/-- Die Teile des Bundesgesetzes BGBl. I Nr. 58/2004, die Art. 4 § 2 nennt. -/
inductive Teil where
  /-- Artikel I Z 21. -/
  | artIZ21
  /-- Artikel II. -/
  | artII
  /-- Artikel III. -/
  | artIII
  /-- Ein anderer Teil des Bundesgesetzes: Art. 4 § 2 sagt dazu nichts. -/
  | anderer
  deriving DecidableEq, Repr

/-- Art. 4 § 2 Absatz 1: Gilt der Teil des Bundesgesetzes am Tag `tag` (Artikel I Z 21, Artikel II und Artikel III treten mit 1. Juli 2004 in Kraft)? Für diese Teile ab dem 1. Juli 2004 `some true`; für frühere Tage und für andere Teile sagt der Absatz nichts (`none`). -/
def inKraft2004 (t : Teil) (tag : Datum) : Option Bool :=
  match t with
  | .anderer => none
  | _ => if Datum.le inkraftTreten2004 tag then some true else none

/-- **Befund (Art. 4 § 2 Absatz 1):** Ab dem 1. Juli 2004 gelten Artikel I Z 21, II und III. -/
theorem inkraft_ab_1_juli_2004 :
    inKraft2004 .artIZ21 ⟨2004, 7, 1⟩ = some true ∧ inKraft2004 .artII ⟨2005, 1, 1⟩ = some true ∧ inKraft2004 .artIII ⟨2004, 7, 1⟩ = some true := by decide

/-- **Befund (Art. 4 § 2 Absatz 1, Annahme):** Für Zeitpunkte vor dem 1. Juli 2004 sagt der Absatz nichts. -/
theorem vor_juli_2004_keine_aussage : inKraft2004 .artIII ⟨2004, 6, 30⟩ = none ∧ inKraft2004 .artIZ21 ⟨2003, 12, 31⟩ = none := by decide

/-- **Befund (Art. 4 § 2 Absatz 1, Annahme):** Für andere Teile des Bundesgesetzes sagt der Absatz nichts. -/
theorem anderer_teil_keine_aussage (tag : Datum) : inKraft2004 .anderer tag = none := rfl

/-- Art. 4 § 2 Absatz 2: Artikel I Z 21 und Artikel II sind anzuwenden, wenn die Sache nach dem 30. Juni 2004 anhängig wurde (`some neu`); sonst gelten in diesen Fällen die bisher geltenden Bestimmungen (`some bisher`). Für Artikel III und andere Teile sagt der Absatz nichts (`none`). -/
def anzuwendendesRecht (t : Teil) (anhaengigGeworden : Datum) : Option Recht :=
  match t with
  | .artIZ21 | .artII => some (if Datum.lt ⟨2004, 6, 30⟩ anhaengigGeworden then .neu else .bisher)
  | .artIII | .anderer => none

/-- **Befund (Art. 4 § 2 Absatz 2):** Für Artikel I Z 21 und Artikel II gilt das neue Recht genau dann, wenn die Sache nach dem 30. Juni 2004 anhängig wurde („Sonst … die bisher geltenden Bestimmungen“). -/
theorem neues_recht_gdw (t : Teil) (d : Datum) :
    anzuwendendesRecht t d = some .neu ↔ ((t = .artIZ21 ∨ t = .artII) ∧ Datum.lt ⟨2004, 6, 30⟩ d = true) := by
  cases t
  · simp only [anzuwendendesRecht]; split <;> simp_all
  · simp only [anzuwendendesRecht]; split <;> simp_all
  · simp [anzuwendendesRecht]
  · simp [anzuwendendesRecht]

/-- **Befund (Art. 4 § 2 Absatz 2):** Am 30. Juni 2004 anhängig gewordene Sachen unterliegen den bisher geltenden Bestimmungen, ab dem 1. Juli 2004 anhängig gewordene dem neuen Recht. -/
theorem am_stichtag_bisheriges_recht :
    anzuwendendesRecht .artII ⟨2004, 6, 30⟩ = some .bisher ∧ anzuwendendesRecht .artIZ21 ⟨2004, 7, 1⟩ = some .neu ∧ anzuwendendesRecht .artII ⟨2003, 1, 1⟩ = some .bisher := by decide

/-- **Befund (Art. 4 § 2 Absatz 2, Annahme):** Für Artikel III und andere Teile sagt Absatz 2 nichts. -/
theorem abs2_nur_artikel_i_und_ii (d : Datum) : anzuwendendesRecht .artIII d = none ∧ anzuwendendesRecht .anderer d = none := ⟨rfl, rfl⟩

/-! ## Art. III (BGBl. Nr. 656/1989): Inkrafttreten und Anwendung nach dem Tod des Erblassers -/

/-- Das Bundesgesetz BGBl. Nr. 656/1989 tritt mit dem 1. Jänner 1991 in Kraft (Z 1). -/
def inkraftTreten1991 : Datum := ⟨1991, 1, 1⟩

/-- Art. III Z 1 (1989): Ist das Bundesgesetz anzuwenden, wenn der Erblasser am `todestag` gestorben ist? Wenn der Erblasser nach dem Inkrafttreten gestorben ist (am oder nach dem 1. Jänner 1991, weil das Gesetz „mit dem 1. Jänner 1991“ mit Beginn dieses Tages in Kraft tritt): `some true`; sonst sagt die Bestimmung nichts (`none`). -/
def anzuwendenNachTodDesErblassers (todestag : Datum) : Option Bool :=
  if Datum.le inkraftTreten1991 todestag then some true else none

/-- **Befund (Art. III Z 1, 1989):** Ist der Erblasser nach dem Inkrafttreten gestorben, ist das Bundesgesetz anzuwenden. -/
theorem erbrecht_nach_inkrafttreten_anzuwenden :
    anzuwendenNachTodDesErblassers ⟨1991, 1, 2⟩ = some true ∧ anzuwendenNachTodDesErblassers ⟨2000, 6, 15⟩ = some true := by decide

/-- **Befund (Art. III Z 1, 1989, Auslegung):** Auch ein Tod am 1. Jänner 1991 liegt nach dem Inkrafttreten (Tagesbeginn). -/
theorem am_stichtag_anzuwenden : anzuwendenNachTodDesErblassers ⟨1991, 1, 1⟩ = some true := by decide

/-- **Befund (Art. III Z 1, 1989, Annahme):** Für den Tod vor dem Inkrafttreten sagt der Wortlaut nichts (kein Umkehrschluss: nicht anzuwenden). -/
theorem davor_keine_aussage : anzuwendenNachTodDesErblassers ⟨1990, 12, 31⟩ = none := by decide

/-! ## Art. 2 (BGBl. I Nr. 51/2005): Zessionsverbote und Pfandleihergewerbe -/

/-- Artikel 1 des Bundesgesetzes BGBl. I Nr. 51/2005 tritt mit 1. Juni 2005 in Kraft (Z 1). -/
def inkraftTreten2005 : Datum := ⟨2005, 6, 1⟩

/-- Art. 2 Z 1 Satz 2 (2005): Bleibt ein Zessionsverbot zwischen dem Schuldner und dem Gläubiger weiter verbindlich? Wenn es vor dem 1. Juni 2005 vereinbart worden ist: `some true`; sonst sagt der Satz nichts (`none`). -/
def verbotBleibtVerbindlich (vereinbart : Datum) : Option Bool :=
  if Datum.lt vereinbart inkraftTreten2005 then some true else none

/-- **Befund (Art. 2 Z 1 Satz 2, 2005):** Vor dem 1. Juni 2005 vereinbarte Zessionsverbote bleiben zwischen Schuldner und Gläubiger verbindlich. -/
theorem altes_zessionsverbot_bleibt : verbotBleibtVerbindlich ⟨2005, 5, 31⟩ = some true ∧ verbotBleibtVerbindlich ⟨2000, 1, 1⟩ = some true := by decide

/-- **Befund (Art. 2 Z 1 Satz 2, 2005, Annahme):** Für später vereinbarte Verbote sagt der Satz nichts (am 1. Juni 2005 selbst ebenfalls nicht). -/
theorem nach_stichtag_vereinbart_keine_aussage : verbotBleibtVerbindlich ⟨2005, 6, 1⟩ = none ∧ verbotBleibtVerbindlich ⟨2006, 1, 1⟩ = none := by decide

/-- Art. 2 Z 1 Satz 3 (2005): Steht ein Zessionsverbot der Wirksamkeit der Abtretung einer Forderung entgegen? Ein vor dem 1. Juni 2005 vereinbartes Verbot steht der Abtretung einer nachher (ab dem 1. Juni 2005) entstandenen Forderung nicht entgegen (`some false`); sonst sagt der Satz nichts (`none`). -/
def verbotStehtAbtretungEntgegen (vereinbart forderungEntstanden : Datum) : Option Bool :=
  if Datum.lt vereinbart inkraftTreten2005 && Datum.le inkraftTreten2005 forderungEntstanden then some false else none

/-- **Befund (Art. 2 Z 1 Satz 3, 2005):** Das alte Verbot steht der Abtretung einer nachher entstandenen Forderung nicht entgegen. -/
theorem altes_verbot_steht_abtretung_nicht_entgegen : verbotStehtAbtretungEntgegen ⟨2004, 1, 1⟩ ⟨2005, 6, 2⟩ = some false ∧ verbotStehtAbtretungEntgegen ⟨2004, 1, 1⟩ ⟨2005, 6, 1⟩ = some false := by decide

/-- **Befund (Art. 2 Z 1 Satz 3, 2005, Annahme):** Wurde die Forderung vor dem 1. Juni 2005 entstanden, oder das Verbot am 1. Juni 2005 oder später vereinbart, sagt der Satz nichts. -/
theorem abtretung_vor_stichtag_keine_aussage :
    verbotStehtAbtretungEntgegen ⟨2004, 1, 1⟩ ⟨2005, 5, 31⟩ = none ∧
    verbotStehtAbtretungEntgegen ⟨2005, 6, 1⟩ ⟨2005, 6, 2⟩ = none := by decide

/-- Art. 2 Z 1 Satz 4 (2005): Sind auf eine solche Abtretung die Bestimmungen des § 1396a Abs. 1 letzter Halbsatz, Abs. 2 und Abs. 3 ABGB anzuwenden? Bei einem vor dem 1. Juni 2005 vereinbarten Verbot und einer nachher entstandenen Forderung ja (`some true`); sonst `none` (Inhalt von § 1396a nicht modelliert). -/
def halbsaetzeAnzuwenden (vereinbart forderungEntstanden : Datum) : Option Bool :=
  if Datum.lt vereinbart inkraftTreten2005 && Datum.le inkraftTreten2005 forderungEntstanden then some true else none

/-- **Befund (Art. 2 Z 1 Satz 4, 2005):** Auf solche Abtretungen sind § 1396a Abs. 1 letzter Halbsatz, Abs. 2 und 3 anzuwenden. -/
theorem halbsaetze_anzuwenden : halbsaetzeAnzuwenden ⟨2004, 1, 1⟩ ⟨2005, 6, 2⟩ = some true ∧ halbsaetzeAnzuwenden ⟨2004, 1, 1⟩ ⟨2005, 6, 1⟩ = some true ∧ halbsaetzeAnzuwenden ⟨2005, 6, 1⟩ ⟨2005, 6, 2⟩ = none := by decide

/-- Art. 2 Z 2 (2005): Ist § 4 Abs. 4 des Gesetzes vom 23. März 1885 (Pfandleihergewerbe) noch anzuwenden? Wenn die Sache vom Inhaber eines Pfandleihergewerbes nach dem 31. Mai 2005 übernommen wurde, nicht mehr (`some false`); sonst sagt die Bestimmung nichts (`none`). -/
def altnormPfandleiheAnzuwenden (uebernommen : Datum) : Option Bool :=
  if Datum.lt ⟨2005, 5, 31⟩ uebernommen then some false else none

/-- **Befund (Art. 2 Z 2, 2005):** Für ab dem 1. Juni 2005 übernommene Sachen ist die Altnorm nicht mehr anzuwenden. -/
theorem pfandleihe_altnorm_nicht_mehr : altnormPfandleiheAnzuwenden ⟨2005, 6, 1⟩ = some false ∧ altnormPfandleiheAnzuwenden ⟨2010, 1, 1⟩ = some false := by decide

/-- **Befund (Art. 2 Z 2, 2005, Annahme):** Am 31. Mai 2005 oder davor übernommene Sachen: keine Aussage. -/
theorem davor_uebernommen_keine_aussage : altnormPfandleiheAnzuwenden ⟨2005, 5, 31⟩ = none ∧ altnormPfandleiheAnzuwenden ⟨2005, 5, 30⟩ = none := by decide

/-! ## Art. III (BGBl. I Nr. 91/2003): Außergerichtliche Streitbeilegung bei Baumschatten (§ 364 Abs. 3) -/

/-- Wer die Schlichtungsstelle eingerichtet hat (Z 2). -/
inductive Traeger where
  /-- Eine Notariatskammer. -/
  | notariatskammer
  /-- Eine Rechtsanwaltskammer. -/
  | rechtsanwaltskammer
  /-- Eine sonstige Körperschaft öffentlichen Rechts. -/
  | sonstigeKoerperschaft
  /-- Ein anderer Träger. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Wege zur gütlichen Einigung vor der Klage (Z 1 Satz 1). -/
inductive Weg where
  /-- Befassen einer Schlichtungsstelle, die ein bestimmter Träger eingerichtet hat (`befasst`: sie wurde tatsächlich befasst). -/
  | schlichtungsstelle (traeger : Traeger) (befasst : Bool)
  /-- Antrag nach § 433 Abs. 1 ZPO. -/
  | antragNachZpo (gestellt : Bool)
  /-- Mediation: der Eigentümer der Bäume oder Pflanzen ist einverstanden (`einverstanden`), der Mediator ist ein Mediator im Sinn des Zivilrechts-Mediations-Gesetzes (`nachZivMediatG`), der Streit wurde dem Mediator tatsächlich unterbreitet (`unterbreitet`). -/
  | mediation (einverstanden nachZivMediatG unterbreitet : Bool)
  deriving DecidableEq, Repr

/-- Art. III Z 1 und 2 (2003): Erfüllt der gewählte Weg die Pflicht, vor der Klage zur gütlichen Einigung etwas zu unternehmen? Eine Schlichtungsstelle von einem anderen als den in Z 2 genannten Trägern: nein (`some false`); die genannten Träger: ja (`some true`). Ein Antrag nach § 433 Abs. 1 ZPO: ja, wenn gestellt. Mediation: nur, wenn der Eigentümer einverstanden ist und der Mediator im Sinn des Zivilrechts-Mediations-Gesetzes tätig ist (`some true`), sonst nicht (`some false`). Ein nicht gestellter Antrag: keine Aussage (`none`). -/
def wegGenuegt (w : Weg) : Option Bool :=
  match w with
  | .schlichtungsstelle .andere _ => some false
  | .schlichtungsstelle _ befasst => if befasst then some true else none
  | .antragNachZpo gestellt => if gestellt then some true else none
  | .mediation einverstanden nachZivMediatG unterbreitet =>
    if !einverstanden || !nachZivMediatG then some false else if unterbreitet then some true else none

/-- **Befund (Art. III Z 1 und 2, 2003):** Eine Schlichtungsstelle eines anderen als der in Z 2 genannten Träger kommt nicht in Betracht („nur“). -/
theorem schlichtung_anderer_traeger_nicht (b : Bool) : wegGenuegt (.schlichtungsstelle .andere b) = some false := by
  cases b <;> rfl

/-- **Befund (Art. III Z 1 und 2, 2003):** Der genannte Träger allein genügt nicht (Z 2 ist notwendige Bedingung): Erst wenn die Schlichtungsstelle befasst wurde, ist die Pflicht erfüllt; sonst keine Aussage. -/
theorem schlichtung_traeger_noetig :
    wegGenuegt (.schlichtungsstelle .notariatskammer false) = none ∧ wegGenuegt (.schlichtungsstelle .rechtsanwaltskammer false) = none ∧
    wegGenuegt (.schlichtungsstelle .sonstigeKoerperschaft false) = none ∧ wegGenuegt (.schlichtungsstelle .notariatskammer true) = some true := by decide

/-- **Befund (Art. III Z 1 und 2, 2003):** Eine Mediation kommt nur mit Einverständnis des Eigentümers und mit einem Mediator im Sinn des Zivilrechts-Mediations-Gesetzes in Betracht; auch dann genügt sie erst, wenn der Streit unterbreitet wurde. -/
theorem mediation_braucht_einverstaendnis (m u : Bool) :
    wegGenuegt (.mediation true true true) = some true ∧ wegGenuegt (.mediation true true false) = none ∧
    wegGenuegt (.mediation false m u) = some false ∧ wegGenuegt (.mediation m false u) = some false := by
  cases m <;> cases u <;> decide

/-- **Befund (Art. III Z 1, 2003):** Ein gestellter Antrag nach § 433 Abs. 1 ZPO genügt; ein nicht gestellter sagt nichts. -/
theorem antrag_zpo_genuegt : wegGenuegt (.antragNachZpo true) = some true ∧ wegGenuegt (.antragNachZpo false) = none := by decide

/-- Art. III Z 1 Satz 2 (2003): Ist die Klage zulässig? `beginn`: Einleitung des Schlichtungsverfahrens, Einlangen des Antrags bei Gericht oder Beginn der Mediation; `einigung`: Tag der gütlichen Einigung, falls erzielt. Wurde längstens innerhalb von drei Monaten ab `beginn` eine gütliche Einigung erzielt, ist die Klage nicht zulässig (`some false`); sonst sagt der Satz nichts (`none`: die Zulässigkeit hängt auch von Satz 1 und Z 4 ab). -/
def klageZulaessig (beginn : Datum) (einigung : Option Datum) : Option Bool :=
  match einigung with
  | some e => if Datum.le beginn e && Datum.le e (Datum.plusMonate beginn 3) then some false else none
  | none => none

/-- **Befund (Art. III Z 1 Satz 2, 2003):** Wurde innerhalb von drei Monaten ab Beginn eine gütliche Einigung erzielt, ist die Klage nicht zulässig (Beispiel: Beginn 15. 1. 2004, Einigung am 15. 4. 2004). -/
theorem einigung_in_frist_klage_unzulaessig :
    klageZulaessig ⟨2004, 1, 15⟩ (some ⟨2004, 3, 1⟩) = some false ∧ klageZulaessig ⟨2004, 1, 15⟩ (some ⟨2004, 1, 15⟩) = some false ∧ klageZulaessig ⟨2004, 1, 15⟩ (some ⟨2004, 4, 15⟩) = some false := by decide

/-- **Befund (Art. III Z 1 Satz 2, 2003, Annahme):** Erst nach der Dreimonatsfrist erzielte Einigung: der Satz sagt nichts (Beispiel: Einigung am 16. 4. 2004). -/
theorem einigung_nach_frist_keine_aussage : klageZulaessig ⟨2004, 1, 15⟩ (some ⟨2004, 4, 16⟩) = none := by decide

/-- **Befund (Art. III Z 1 Satz 2, 2003, Annahme):** Ohne Einigung sagt der Satz nichts über die Zulässigkeit (notwendige, keine hinreichende Bedingung). -/
theorem ohne_einigung_keine_aussage (b : Datum) : klageZulaessig b none = none := rfl

/-- Art. III Z 3 Satz 1 (2003): Wer trägt die Kosten der Schlichtung, des gerichtlichen Vergleichs oder der Mediation zunächst? Sofern die Beteiligten nichts anderes vereinbaren (`andersVereinbart`), der Nachbar, der die gütliche Einigung angestrebt hat (`anstrebender`, Nummer des Nachbarn; `none`: keiner festgestellt). Haben sie anderes vereinbart, sagt der Satz nichts (`none`). -/
def kostenZunaechst (andersVereinbart : Bool) (anstrebender : Option Nat) : Option Nat :=
  if andersVereinbart then none else anstrebender

/-- **Befund (Art. III Z 3 Satz 1, 2003):** Ohne andere Vereinbarung trägt die Kosten zunächst der Nachbar, der die gütliche Einigung angestrebt hat. -/
theorem kosten_zunaechst_anstrebender : kostenZunaechst false (some 2) = some 2 ∧ kostenZunaechst false (some 1) = some 1 := by decide

/-- **Befund (Art. III Z 3 Satz 1, 2003, Annahme):** Haben die Beteiligten anderes vereinbart oder ist kein Anstrebender festgestellt, sagt der Satz nichts. -/
theorem anders_vereinbart_keine_aussage (a : Option Nat) : kostenZunaechst true a = none ∧ kostenZunaechst false none = none := ⟨rfl, rfl⟩

/-- Art. III Z 3 Satz 2 (2003): Sind die Kosten im Rechtsstreit wie vorprozessuale Kosten zu behandeln? Wenn keine gütliche Einigung erzielt werden kann (`einigungErzielt` falsch): ja (`some true`); sonst sagt der Satz nichts (`none`). -/
def wieVorprozessualeKosten (einigungErzielt : Bool) : Option Bool :=
  if einigungErzielt then none else some true

/-- **Befund (Art. III Z 3 Satz 2, 2003):** Kommt keine gütliche Einigung zustande, sind die Kosten im Rechtsstreit wie vorprozessuale Kosten zu behandeln. -/
theorem ohne_einigung_vorprozessuale_kosten : wieVorprozessualeKosten false = some true ∧ wieVorprozessualeKosten true = none := by decide

/-- Art. III Z 4 (2003): Hat der Kläger der Klage eine Bestätigung der Schlichtungsstelle, des Gerichts oder des Mediators darüber anzuschließen, dass keine gütliche Einigung erzielt werden konnte? Bei einer Klage im Zusammenhang mit dem Entzug von Licht oder Luft durch fremde Bäume oder Pflanzen (`klageWegenLichtLuft`): ja (`some true`); sonst sagt die Bestimmung nichts (`none`). -/
def bestaetigungAnzuschliessen (klageWegenLichtLuft : Bool) : Option Bool :=
  if klageWegenLichtLuft then some true else none

/-- **Befund (Art. III Z 4, 2003):** Bei der Klage wegen Entzugs von Licht oder Luft ist eine Bestätigung über die gescheiterte Einigung anzuschließen. -/
theorem bestaetigung_anzuschliessen : bestaetigungAnzuschliessen true = some true ∧ bestaetigungAnzuschliessen false = none := by decide

end AustrianLawLean.ABGB.NovellenartikelUebergang
