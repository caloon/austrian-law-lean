import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Inkrafttreten und Übergang des KSchG (§§ 38 bis 42, Art. 2, Art. 4 § 2, Art. 32 KSchG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`): § 38 (`NOR12031519`), § 39 (`NOR12031520`), § 40 (`NOR12031521`), § 41 (`NOR12031522`), § 42 (`NOR40050352`),
Art. 2 (`NOR12160237`), Art. 4 § 2 (`NOR12160238`), Art. 32 (`NOR12160359`). Die drei Artikel sind Übergangsbestimmungen aus BGBl. Nr. 456/1984, BGBl. Nr. 481/1985 und BGBl. I Nr. 140/1997.
Die Übergangsbestimmungen der Richtlinienumsetzungen und die übrigen Anmerkungsartikel stehen in `KSchG.Anmerkungsartikel`.

Zitate:
* **§ 38 KSchG:**
  * § 38: „Dieses Bundesgesetz tritt mit dem 1. Oktober 1979 in Kraft.“
* **§ 39 KSchG:**
  * § 39 Abs 1: „Dieses Bundesgesetz ist auf Verträge, die vor seinem Inkrafttreten geschlossen worden sind, nicht anzuwenden.“
  * § 39 Abs 2 Satz 1: „Anzuwenden sind,“
  * § 39 Abs 2 Z 1: „die Z 1 bis 9 des § 36, wenn die Tagsatzung, bei der oder auf Grund deren das Versäumungsurteil gefällt worden ist, nach dem 30. September 1979 abgehalten wird;“
  * § 39 Abs 2 Z 2: „die Z 10 bis 14 des § 36, wenn die Entscheidung nach dem 30. September 1979 gefällt wird;“
  * § 39 Abs 2 Z 3: „die Z 15 und – soweit sie die Aufhebung des Wortes … seine … verfügt – die Z 19 des § 36 auf alle Verfahren, in denen die mündliche Verhandlung nach dem 30. September 1979 geschlossen wird;“
  * § 39 Abs 2 Z 4: „die Z 16 bis 18 und – soweit sie die Einwendungsfrist betrifft – die Z 19 des § 36 in allen Fällen, in denen die Einwendungsfrist nach dem 30. September 1979 zu laufen beginnt;“
  * § 39 Abs 2 Z 5 Satz 1: „der § 37“
  * § 39 Abs 2 Z 5 lit a: „in allen Fällen, in denen ein Widerspruch gegen ein Versäumungsurteil erhoben worden ist;“
  * § 39 Abs 2 Z 5 lit b: „soweit er die Exekution zur Sicherstellung auf Grund von Zahlungsaufträgen betrifft, wenn die Frist zur Erhebung von Einwendungen gegen den Zahlungsauftrag nach dem 30. September 1979 zu laufen beginnt.“
* **§ 40 KSchG:**
  * § 40 Abs 1 Satz 1: „Mit dem Inkrafttreten dieses Bundesgesetzes tritt das Bundesgesetz vom 15. November 1961, BGBl. Nr. 279, über das Abzahlungsgeschäft (Ratengesetz) außer Kraft.“
  * § 40 Abs 1 Satz 2: „Es ist jedoch – mit Ausnahme der §§ 12 und 15 Abs. 1 Z 12 – auf Abzahlungsgeschäfte, die vorher geschlossen worden sind, weiterhin anzuwenden.“
  * § 40 Abs 2: „Das Gesetz vom 30. Juni 1878, RGBl. Nr. 90, enthaltend einige Bestimmungen über die Veräußerung von Staats- und anderen Losen oder deren Gewinsthoffnung, und das Gesetz vom 25. November 1933, deutsches RGBl. I Seite 1011, über Preisnachlässe (Rabattgesetz), in der Fassung der Verordnung vom 16. Feber 1940, deutsches RGBl. I Seite 399, bleiben unberührt.“
* **§ 41 KSchG:**
  * § 41 Satz 1: „Mit dem Inkrafttreten dieses Bundesgesetzes tritt der Art. 8 Z 6 der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich vom 24. Dezember 1938, deutsches RGBl. 1 Seite 1999, zuletzt geändert durch das Bundesgesetz BGBl. Nr. 91/1976, außer Kraft.“
  * § 41 Satz 2: „Diese Bestimmung ist jedoch auf Handelsgeschäfte, die vor diesem Zeitpunkt geschlossen worden sind, weiterhin anzuwenden.“
* **§ 42 KSchG:**
  * § 42: „Mit der Vollziehung dieses Bundesgesetzes sind hinsichtlich des § 27b Abs. 2 der Bundesminister für Finanzen, hinsichtlich des § 32 der Bundesminister für soziale Sicherheit, Generationen und Konsumentenschutz im Einvernehmen mit dem Bundesminister für Justiz und im übrigen der Bundesminister für Justiz betraut.“
* **Art. 2 KSchG (BGBl. Nr. 456/1984):**
  * Art 2 Z 1: „Dieses Bundesgesetz tritt mit 1. Jänner 1985 in Kraft.“
  * Art 2 Z 2: „Dieses Bundesgesetz ist auf Verträge, die vor seinem Inkrafttreten geschlossen worden sind, nicht anzuwenden.“
  * Art 2 Z 3: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“
* **Art. 4 § 2 KSchG (BGBl. Nr. 481/1985):**
  * Art 4 § 2 Abs 1 Satz 1: „Die Art. I und II sind nur anzuwenden, wenn das Scheidungsverfahren nach dem Inkrafttreten dieses Bundesgesetzes eingeleitet worden ist.“
  * Art 4 § 2 Abs 1 Satz 2: „Der Art. III ist nur auf Verträge anzuwenden, die nach dem Inkrafttreten dieses Bundesgesetzes geschlossen werden.“
* **Art. 32 KSchG (BGBl. I Nr. 140/1997):**
  * Art 32 Z 8 Satz 1: „Die Art. VI Z 1 bis 9 lit. a (§§ 7a, 27a, 28, 29, 32, 42 bis 44 und 49 Abs. 1 JN), 10 bis 12 (§§ 51, 52 und 56 JN) und 14 (§ 104 JN), VII Z 1 und 2 (§§ 27 und 29 ZPO), 11 bis 18 (§§ 182, 230, 230a, 239, 240, 243, 260 und 261 ZPO), 24 und 25 (§§ 448 und 451 ZPO), 29, 31 und 32 (§§ 471, 475 und 477 ZPO), 35 (§ 501 ZPO), 44 und 45 (§§ 517 und 518 ZPO) und 49 (§ 550 ZPO), VIII Z 1 bis 3 (§§ 38, 54b und 66 EO), XIII (§ 15b VersVG), XV Z 1 (§ 2 GEG 1962), XVIII (§ 1 des Bundesgesetzes über die Bestimmung der Kosten, die einem durch die Bezirksverwaltungsbehörde vertretenen Minderjährigen in gerichtlichen Verfahren zu ersetzen sind), XXIII (§ 14 KSchG), XXVI Z 1, 3 und 4 (§§ 9, 38 und 44 ASGG – soweit sich dessen Abs. 1 nicht auf den § 508 ZPO bezieht), XXVII Z 2 (§ 32 UVG 1985) und XXVIII (§§ 19 und 22 RpflG) sind auf Verfahren anzuwenden, in denen die Klagen oder verfahrenseinleitenden Anträge bei Gericht nach dem 31. Dezember 1997 angebracht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul prüft, ob das KSchG (oder eine Änderung) auf einen Vertrag, ein Verfahren oder ein Abzahlungsgeschäft anzuwenden ist, nach dem Abschluss beziehungsweise dem Stichtag des Verfahrensereignisses, und
führt die Zuständigkeit für die Vollziehung nach § 42 an. Das Gesetz knüpft an den Abschluss des Vertrags an; spätere Handlungen und die Dauer des Schuldverhältnisses ändern daran nichts (RS0128856, RS0052430).

## Rechtsprechung

Abfragen am 15. 12. 2026 (`tools/paket_vorbereiten.py`, RIS Justiz, mit Text): § 38, § 40, § 41, § 42: je 0 Treffer; § 39: 5 Treffer. 0 Treffer heißt nur, dass das RIS unter „KSchG §…“ nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft.
Art. 2, Art. 4 § 2 und Art. 32: nicht abgefragt (Übergangsbestimmungen aus Änderungsgesetzen; Rechtsprechung dazu ist nicht abgefragt (vermutlich unter dem jeweiligen Änderungsgesetz, nicht unter „KSchG Art. …“; das ist eine Vermutung, nicht geprüft); von Hand zu suchen unter
„BGBl. Nr. 456/1984“, „BGBl. Nr. 481/1985“ und „BGBl. I Nr. 140/1997“). VwGH und VfGH: nicht abgefragt. Alle fünf abgerufenen Rechtssätze zu § 39 wurden gelesen und behalten.
* **OGH RS0128856** (`ECLI:AT:OGH0002:2013:RS0128856`): »§ 39 KSchG nimmt alle Altverträge explizit und einheitlich vom Anwendungsbereich des KSchG aus.« Die intertemporale Anknüpfung gilt »nach dem Datum ihres Abschlusses« für Ziel- und Dauerschuldverhältnisse, bestätigt die Zweifelsregel des § 5 ABGB (keine Rückwirkung).
  Das Modell: `dauerschuldverhaeltnis_unerheblich`.
* **OGH RS0052430** (`ECLI:AT:OGH0002:1984:RS0052430`): »Sind sowohl die Kreditverträge wie auch das Kontokorrentverhältnis schon vor Inkrafttreten des KSchG zustande gekommen, ist das Gesetz auf diese Rechtsverhältnisse nicht anzuwenden, auch wenn die Saldofeststellungen ab dem 01.10.1979 während des zeitlichen Geltungsbereiches dieses Gesetzes erfolgten.«
  Das Modell: `spaetere_handlung_unerheblich`.
* **OGH RS0046868** (`ECLI:AT:OGH0002:1981:RS0046868`): »Auch für ein schon bestehendes Vertragsverhältnis kann eine unzulässige Gerichtsstandvereinbarung nach dem Inkrafttreten des KSchG nicht mehr wirksam geschlossen werden.«
  Das ist kein Gegenstück zu § 39 Abs 1: Eine nach dem Stichtag geschlossene Vereinbarung ist selbst ein Rechtsgeschäft nach dem Stichtag (`spaetere_vereinbarung_erfasst`).
* **OGH RS0044990** (`ECLI:AT:OGH0002:1982:RS0044990`): »Die Aufhebung der Eventualmaxime des § 562 ZPO durch § 36 Z 15 KSchG gilt gemäß § 39 Abs 2 Z 3 KSchG für alle Verfahren, in denen die mündliche Verhandlung nach dem 30.09.1979 geschlossen wurde.«
  Bestätigt Z 3 (`anwendbarVerfahrensregel`).
* **OGH RS0044723** (`ECLI:AT:OGH0002:1979:RS0044723`): »Keine Berücksichtigung der Aufhebung des § 555 ZPO für den Fall der Einwendungsfrist bei Anlaufbeginn vor dem 1.10.1979.« Das ist der Umkehrschluss zu Z 4 für die Einwendungsfrist; das Modell führt ihn als `nein` bei
  `Anknuepfung.einwendungsfristBeginn` (`einwendungsfrist_vor_stichtag_nein`), bei den anderen Verfahrensereignissen bleibt es beim Wortlaut (`offen`).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen** (nicht als Spannung geführt):
* § 39 Abs 1 und Art. 2 Z 2 sprechen von Verträgen, die „vor seinem Inkrafttreten geschlossen worden sind“. Ein Vertrag, der am Tag des Inkrafttretens geschlossen wird, ist nicht davor geschlossen (Annahme 1: Inkrafttreten mit Beginn des Tages).
* § 39 Abs 2 sagt, welche Bestimmungen „anzuwenden sind“, wenn das Ereignis nach dem 30. September 1979 liegt. Was bei einem früheren Ereignis gilt, sagt der Wortlaut nicht; nur für die Einwendungsfrist belegt es RS0044723.
* § 40 Abs 1 Satz 2 nimmt „mit Ausnahme der §§ 12 und 15 Abs. 1 Z 12“ aus, ohne zu sagen, wessen Paragraphen gemeint sind; das Modell übernimmt die Ausnahme als Eingabe (`ausgenommen`) und entscheidet nicht, ob die Paragraphen des Ratengesetzes gemeint sind.
* Art. 4 § 2 nennt „Art. I, II und III“ des Änderungsgesetzes BGBl. Nr. 481/1985, dessen Inhalt hier nicht Teil des Dokuments ist, und kein Datum des Inkrafttretens; das Modell nimmt das Datum als Eingabe.

## Befunde

* **Anknüpfung an den Abschluss: Verträge vor dem 1. Oktober 1979 sind ausgenommen, ab diesem Tag erfasst (`grenzfall_stichtag`); Dauer des Schuldverhältnisses und spätere Handlungen sind unerheblich (`dauerschuldverhaeltnis_unerheblich`, `spaetere_handlung_unerheblich`).**
* **Verfahrensregeln (§ 39 Abs 2): Stichtag ist der 30. September 1979; ein Ereignis am 1. Oktober 1979 ist „nach dem 30. September“ (`anwendbarVerfahrensregel`, `paragraph37_anwendbar`).**
* **Außerkrafttreten (§§ 40, 41): Die alten Vorschriften bleiben nur auf davor geschlossene Geschäfte anwendbar, nicht auf die ausgenommenen Paragraphen (`ratengesetz_grenzfall`, `handelsgeschaeft_grenzfall`).**
* **Vollziehung (§ 42): Finanzen für § 27b Abs 2, Soziales und Konsumentenschutz im Einvernehmen mit Justiz für § 32, sonst Justiz (`vollziehung_beispiele`).**
* **Klagen nach Art. 32 Z 8: Die genannten Änderungen gelten für Klagen, die nach dem 31. Dezember 1997 angebracht werden, also ab 1. Jänner 1998 (`klage_grenzfall`).**
* **Nicht-Leerheit:** `grenzfall_stichtag`, `paragraph37_anwendbar` und `anwendbarVerfahrensregel_beispiele` erreichen alle Ausgänge.

**Annahmen:** (1) Inkrafttreten wirkt mit Beginn des genannten Tages; „nach dem Inkrafttreten“ heißt am Tag des Inkrafttretens oder später. (2) „Nach dem 30. September 1979“ heißt ab 1. Oktober 1979. Beide Annahmen stimmen für gültige Daten überein (`nachStichtag_eq_nachInkrafttreten`). (3) „Nach dem 31. Dezember 1997“
heißt ab 1. Jänner 1998. (4) Die Ressortbezeichnungen sind die im Gesetz genannten (Stand der Bezeichnung bei Kundmachung); die heutige Zuständigkeit nach dem Bundesministeriengesetz ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert p40/abs2: Das Gesetz über Staats- und andere Lose (RGBl. Nr. 90/1878) und das Rabattgesetz bleiben unberührt: Bestandsregel für Gesetze, die hier nicht gelesen sind.
* @nicht-modelliert art32/t1/satz1: Anmerkung des RIS (Z 2 Außerkrafttreten und Z 3 bis 7 Übergangsrecht anderer Artikel der Sammelnovelle BGBl. I Nr. 140/1997), kein Normtext des KSchG.
* @nicht-modelliert art32/z8/satz2: Anmerkung des RIS (Z 9 bis 20 Übergangsrecht zu anderen Artikeln der Sammelnovelle), kein Normtext des KSchG.
* Der Inhalt der in Art. 32 Z 8 genannten Änderungen von JN, ZPO, EO und anderen Gesetzen; der Wortlaut des § 36 KSchG (Änderungen der ZPO und anderer Gesetze von 1979) und des Ratengesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 42, Art. 2, Art. 4 § 2, Art. 32 KSchG (Inkrafttreten, Altverträge, Verfahrensstichtage, Vollziehung), OGH RS0128856, RS0052430, RS0046868, RS0044990, RS0044723 | `grenzfall_stichtag`, `dauerschuldverhaeltnis_unerheblich`, `spaetere_handlung_unerheblich`, `einwendungsfrist_vor_stichtag_nein`, `ratengesetz_grenzfall`, `klage_grenzfall`

namespace AustrianLawLean.KSchG.Uebergangsrecht

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Inkrafttreten und Altverträge (§ 38, § 39 Abs 1, Art. 2 Z 1 und 2) -/

/-- @key p38/t1

    § 38: Das Bundesgesetz tritt mit dem 1. Oktober 1979 in Kraft. -/
def inkrafttretenKSchG : Datum := ⟨1979, 10, 1⟩

/-- Nach dem Inkrafttreten: ab dem Tag des Inkrafttretens (Annahme 1). Auch § 39 Abs 1 (und Art. 2 Z 2 für den dortigen Stichtag): Das Gesetz ist auf Verträge anzuwenden, die nicht vor dem Inkrafttreten geschlossen worden sind. -/
def nachInkrafttreten (inkrafttreten ereignis : Datum) : Bool := Datum.le inkrafttreten ereignis

/-- @key p39/abs1

    Ein Vertrag mit den Merkmalen, die für die Anwendbarkeit unerheblich sind (RS0128856, RS0052430). Alle Felder sind Pflichtfelder. -/
structure Vertrag where
  /-- Tag des Vertragsabschlusses. -/
  abschluss : Datum
  /-- Dauerschuldverhältnis (RS0128856: unerheblich). -/
  dauerschuldverhaeltnis : Bool
  /-- Tag einer späteren Handlung, etwa einer Saldofeststellung (RS0052430: unerheblich). -/
  spaetereHandlung : Option Datum

/-- @key p39/abs1

    § 39 Abs 1: Ist das KSchG auf den Vertrag anzuwenden? Nur nach dem Abschluss entscheidet. -/
def kschgAnwendbar (v : Vertrag) : Bool := nachInkrafttreten inkrafttretenKSchG v.abschluss

/-- Grenzfall (§ 38, § 39 Abs 1, beidseitig): Am 30. September 1979 geschlossen: nicht anzuwenden; am 1. Oktober 1979: anzuwenden. -/
theorem grenzfall_stichtag :
    kschgAnwendbar ⟨⟨1979, 9, 30⟩, false, none⟩ = false ∧ kschgAnwendbar ⟨⟨1979, 10, 1⟩, false, none⟩ = true := by
  decide

/-- Rechtsprechungssatz (RS0128856): Ob der Vertrag ein Dauerschuldverhältnis ist, ist unerheblich. Das ist eine **Dokumentation der Rechtsprechung, kein Test**: Das Feld kommt im Code nicht vor, der Satz gilt per Konstruktion (`rfl`). -/
theorem dauerschuldverhaeltnis_unerheblich (v : Vertrag) :
    kschgAnwendbar { v with dauerschuldverhaeltnis := true } = kschgAnwendbar { v with dauerschuldverhaeltnis := false } := rfl

/-- Rechtsprechungssatz (RS0052430): Eine spätere Handlung (Saldofeststellung) ändert die Anwendbarkeit nicht. Das ist eine **Dokumentation der Rechtsprechung, kein Test**: Das Feld kommt im Code nicht vor, der Satz gilt per Konstruktion (`rfl`). -/
theorem spaetere_handlung_unerheblich (v : Vertrag) (d : Option Datum) :
    kschgAnwendbar { v with spaetereHandlung := d } = kschgAnwendbar v := rfl

/-- Rechtsprechungssatz (RS0046868): Eine nach dem Inkrafttreten geschlossene Vereinbarung ist erfasst, auch wenn der Grundvertrag älter ist. -/
theorem spaetere_vereinbarung_erfasst (vereinbarung : Datum) (h : Datum.le inkrafttretenKSchG vereinbarung = true) :
    nachInkrafttreten inkrafttretenKSchG vereinbarung = true := h

/-- @key art2/z1, art2/z2

    Art. 2 Z 1 und 2 (BGBl. Nr. 456/1984): Inkrafttreten am 1. Jänner 1985; nicht anzuwenden auf davor geschlossene Verträge. -/
def inkrafttretenArt2 : Datum := ⟨1985, 1, 1⟩

/-- @key art2/z2

    Art. 2 Z 2 (BGBl. Nr. 456/1984): Anwendbar auf Verträge ab dem 1. Jänner 1985. -/
def anwendbarArt2 (abschluss : Datum) : Bool := nachInkrafttreten inkrafttretenArt2 abschluss

/-- Grenzfall (Art. 2 Z 1 und 2, beidseitig): Am 31. Dezember 1984 geschlossen: nicht anzuwenden; am 1. Jänner 1985 und danach: anzuwenden. -/
theorem art2_grenzfall : anwendbarArt2 ⟨1984, 12, 31⟩ = false ∧ anwendbarArt2 ⟨1985, 1, 1⟩ = true ∧ anwendbarArt2 ⟨1985, 1, 2⟩ = true := by
  decide

/-! ## Verfahrensregeln (§ 39 Abs 2) -/

/-- Die Anknüpfungen der Verfahrensregeln des § 39 Abs 2 Z 1 bis 4 (Änderungen durch § 36 KSchG). -/
inductive Anknuepfung where
  /-- @key p39/abs2/satz1, p39/abs2/z1

      Z 1: Die Tagsatzung, bei der oder auf Grund deren das Versäumungsurteil gefällt worden ist (Z 1 bis 9 des § 36). -/
  | versaeumungsurteilTagsatzung
  /-- @key p39/abs2/z2

      Z 2: Die Entscheidung wird gefällt (Z 10 bis 14 des § 36). -/
  | entscheidungGefaellt
  /-- @key p39/abs2/z3

      Z 3: Die mündliche Verhandlung wird geschlossen (Z 15 und, soweit sie die Aufhebung des Wortes „seine“ verfügt, Z 19 des § 36). -/
  | muendlicheVerhandlungGeschlossen
  /-- @key p39/abs2/z4

      Z 4: Die Einwendungsfrist beginnt zu laufen (Z 16 bis 18 und, soweit sie die Einwendungsfrist betrifft, Z 19 des § 36). -/
  | einwendungsfristBeginn
  deriving DecidableEq, Repr

/-- § 39 Abs 2: Der Stichtag: der 30. September 1979 („nach dem 30. September 1979“ heißt ab dem 1. Oktober, Annahme 2). -/
def stichtagVerfahren : Datum := ⟨1979, 9, 30⟩

/-- Liegt das Ereignis nach dem 30. September 1979? -/
def nachStichtag (ereignis : Datum) : Bool := Datum.lt stichtagVerfahren ereignis

/-- Befund (§ 38, § 39 Abs 2, Annahmen 1 und 2): Für gültige Daten ist „nach dem 30. September 1979“ (§ 39 Abs 2) dasselbe wie „ab dem 1. Oktober 1979“ (§ 38, § 39 Abs 1): `nachStichtag` und `nachInkrafttreten inkrafttretenKSchG` stimmen überein.
    Die beiden Annahmen widersprechen einander also nicht. -/
theorem nachStichtag_eq_nachInkrafttreten (e : Datum) (h : e.gueltig = true) :
    nachStichtag e = nachInkrafttreten inkrafttretenKSchG e := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  have h9 : e.monat = 9 → e.tag ≤ 30 := by
    intro hm
    rw [hm] at h4
    simpa [Datum.tageImMonat] using h4
  simp only [nachStichtag, nachInkrafttreten, stichtagVerfahren, inkrafttretenKSchG]
  rw [Bool.eq_iff_iff]
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq]
  simp only [decide_eq_true_eq]
  omega

/-- @key p39/abs2/satz1, p39/abs2/z1, p39/abs2/z2, p39/abs2/z3, p39/abs2/z4

    § 39 Abs 2 Z 1 bis 4: Anzuwenden ist die geänderte Verfahrensregel, wenn das Ereignis nach dem 30. September 1979 liegt (`ja`). Liegt es davor, sagt der Wortlaut nichts (`offen`); nur für die Einwendungsfrist
    belegt RS0044723, dass die Aufhebung nicht gilt (`nein`). -/
def anwendbarVerfahrensregel (a : Anknuepfung) (ereignis : Datum) : Wertung :=
  if nachStichtag ereignis then .ja
  else match a with
    | .einwendungsfristBeginn => .nein
    | _ => .offen

/-- @key p39/abs2/z5/satz1, p39/abs2/z5/lita, p39/abs2/z5/litb

    § 39 Abs 2 Z 5: § 37 ist anzuwenden, in allen Fällen, in denen ein Widerspruch gegen ein Versäumungsurteil erhoben worden ist (lit a) (`ja`), und soweit er die Exekution zur Sicherstellung auf Grund von Zahlungsaufträgen betrifft,
    wenn die Frist zur Erhebung von Einwendungen gegen den Zahlungsauftrag nach dem 30. September 1979 zu laufen beginnt (lit b; `zahlungsauftragFristbeginn`: `none`, wenn es um keine solche Exekution geht). Sonst sagt der Text nichts (`offen`). -/
def paragraph37Anwendbar (widerspruchErhoben : Bool) (zahlungsauftragFristbeginn : Option Datum) : Wertung :=
  if widerspruchErhoben then .ja
  else match zahlungsauftragFristbeginn with
    | some d => if nachStichtag d then .ja else .offen
    | none => .offen

/-- Rechtsprechungssatz (RS0044723): Bei Anlaufbeginn der Einwendungsfrist vor dem 1. Oktober 1979 gilt die Aufhebung nicht. -/
theorem einwendungsfrist_vor_stichtag_nein :
    anwendbarVerfahrensregel .einwendungsfristBeginn ⟨1979, 9, 30⟩ = .nein ∧ anwendbarVerfahrensregel .einwendungsfristBeginn ⟨1979, 10, 1⟩ = .ja := by
  decide

/-- Beispiele (§ 39 Abs 2, alle Ausgänge, beidseitig): Mündliche Verhandlung am 1. Oktober 1979 geschlossen: ja. Am 30. September 1979: offen. Einwendungsfrist am 30. September 1979: nein. -/
theorem anwendbarVerfahrensregel_beispiele :
    anwendbarVerfahrensregel .muendlicheVerhandlungGeschlossen ⟨1979, 10, 1⟩ = .ja ∧
    anwendbarVerfahrensregel .muendlicheVerhandlungGeschlossen ⟨1979, 9, 30⟩ = .offen ∧
    anwendbarVerfahrensregel .einwendungsfristBeginn ⟨1979, 9, 30⟩ = .nein := by
  decide

/-- Beispiele (§ 39 Abs 2 Z 5, beidseitig): Widerspruch erhoben: ja. Ohne Widerspruch, Frist ab 1. Oktober 1979: ja; ab 30. September 1979: offen; keine solche Exekution: offen. -/
theorem paragraph37_anwendbar :
    paragraph37Anwendbar true none = .ja ∧ paragraph37Anwendbar false (some ⟨1979, 10, 1⟩) = .ja ∧
    paragraph37Anwendbar false (some ⟨1979, 9, 30⟩) = .offen ∧ paragraph37Anwendbar false none = .offen := by
  decide

/-! ## Außerkrafttreten und weitere Anwendung alter Vorschriften (§§ 40, 41) -/

/-- @key p40/abs1/satz1, p40/abs1/satz2

    § 40 Abs 1: Das Ratengesetz tritt außer Kraft (Satz 1), ist aber – mit Ausnahme der genannten Bestimmungen (`ausgenommen`, siehe Wortlautfragen) – auf Abzahlungsgeschäfte weiterhin anzuwenden, die vorher geschlossen worden sind (Satz 2).
    `true`: das Ratengesetz ist (noch) anzuwenden; `false`: es ist außer Kraft. -/
def ratengesetzAnzuwenden (abschluss : Datum) (ausgenommen : Bool) : Bool :=
  Datum.lt abschluss inkrafttretenKSchG && !ausgenommen

/-- @key p41/t1/satz1, p41/t1/satz2

    § 41: Art. 8 Z 6 der Vierten Verordnung zur Einführung handelsrechtlicher Vorschriften im Lande Österreich tritt außer Kraft (Satz 1), ist aber auf Handelsgeschäfte weiterhin anzuwenden, die vor diesem Zeitpunkt geschlossen worden sind (Satz 2).
    `true`: die Verordnungsbestimmung ist (noch) anzuwenden. -/
def handelsrechtlicheVorschriftAnzuwenden (abschluss : Datum) : Bool := Datum.lt abschluss inkrafttretenKSchG

/-- Grenzfälle (§ 40 Abs 1, § 41, beidseitig): Abzahlungsgeschäft vom 30. September 1979: Ratengesetz weiter anzuwenden, vom 1. Oktober 1979 nicht; die ausgenommenen Bestimmungen auch beim älteren Geschäft nicht. -/
theorem ratengesetz_grenzfall :
    ratengesetzAnzuwenden ⟨1979, 9, 30⟩ false = true ∧ ratengesetzAnzuwenden ⟨1979, 10, 1⟩ false = false ∧ ratengesetzAnzuwenden ⟨1979, 9, 30⟩ true = false := by
  decide

/-- Grenzfälle (§ 41, beidseitig): Handelsgeschäft vom 30. September 1979: Art. 8 Z 6 weiter anzuwenden, vom 1. Oktober 1979 nicht. -/
theorem handelsgeschaeft_grenzfall :
    handelsrechtlicheVorschriftAnzuwenden ⟨1979, 9, 30⟩ = true ∧ handelsrechtlicheVorschriftAnzuwenden ⟨1979, 10, 1⟩ = false := by
  decide

/-! ## Vollziehung (§ 42, Art. 2 Z 3) -/

/-- Das Ressort, das mit der Vollziehung betraut ist, nach den Bezeichnungen des Gesetzes. -/
inductive Ressort where
  /-- Der Bundesminister für Finanzen. -/
  | finanzen
  /-- Der Bundesminister für soziale Sicherheit, Generationen und Konsumentenschutz im Einvernehmen mit dem Bundesminister für Justiz. -/
  | sozialesKonsumentenschutzImEinvernehmenMitJustiz
  /-- Der Bundesminister für Justiz. -/
  | justiz
  deriving DecidableEq, Repr

/-- Die Gegenstände der Vollziehung des § 42. -/
inductive Gegenstand where
  | paragraph27bAbs2
  | paragraph32
  | uebrigeBestimmungen
  deriving DecidableEq, Repr

/-- @key p42/t1

    § 42: Die Vollziehung hinsichtlich des § 27b Abs 2: Finanzen; des § 32: Soziales und Konsumentenschutz im Einvernehmen mit Justiz; im Übrigen: Justiz. -/
def vollziehung : Gegenstand → Ressort
  | .paragraph27bAbs2 => .finanzen
  | .paragraph32 => .sozialesKonsumentenschutzImEinvernehmenMitJustiz
  | .uebrigeBestimmungen => .justiz

/-- @key art2/z3

    Art. 2 Z 3 (BGBl. Nr. 456/1984): Mit der Vollziehung ist der Bundesminister für Justiz betraut. -/
def vollziehungArt2 : Ressort := .justiz

/-- Befund (§ 42): Die drei Zuständigkeiten sind verschieden. -/
theorem vollziehung_beispiele :
    vollziehung .paragraph27bAbs2 = .finanzen ∧ vollziehung .paragraph32 = .sozialesKonsumentenschutzImEinvernehmenMitJustiz ∧
    vollziehung .uebrigeBestimmungen = .justiz ∧ vollziehungArt2 = vollziehung .uebrigeBestimmungen := by
  decide

/-! ## Art. 4 § 2 (BGBl. Nr. 481/1985) und Art. 32 (BGBl. I Nr. 140/1997) -/

/-- @key art4p2/abs1/satz1

    Art. 4 § 2 Abs 1 Satz 1: Die Art. I und II sind nur anzuwenden, wenn das Scheidungsverfahren nach dem Inkrafttreten eingeleitet worden ist. `inkrafttreten` ist Eingabe (Wortlautfrage). -/
def artIUndIIAnwendbar (inkrafttreten scheidungsverfahrenEingeleitet : Datum) : Bool := nachInkrafttreten inkrafttreten scheidungsverfahrenEingeleitet

/-- @key art4p2/abs1/satz2

    Art. 4 § 2 Abs 1 Satz 2: Der Art. III ist nur auf Verträge anzuwenden, die nach dem Inkrafttreten geschlossen werden. `inkrafttreten` ist Eingabe. -/
def artIIIAnwendbar (inkrafttreten vertragGeschlossen : Datum) : Bool := nachInkrafttreten inkrafttreten vertragGeschlossen

/-- Grenzfall (Art. 4 § 2 Abs 1, beidseitig; beliebiges Beispieldatum 1. 1. 2000 als Inkrafttreten): Das Scheidungsverfahren am Vortag eingeleitet: nicht anzuwenden, am Tag selbst: anzuwenden; ebenso bei Verträgen. -/
theorem art4p2_grenzfall :
    artIUndIIAnwendbar ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = false ∧ artIUndIIAnwendbar ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = true ∧
    artIIIAnwendbar ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = false ∧ artIIIAnwendbar ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = true := by
  decide

/-- @key art32/z8/satz1

    Art. 32 Z 8 Satz 1 (BGBl. I Nr. 140/1997): Die aufgezählten Änderungen (darunter Art. XXIII, § 14 KSchG) sind auf Verfahren anzuwenden, in denen die Klagen oder verfahrenseinleitenden Anträge bei Gericht nach dem 31. Dezember 1997 angebracht werden
    (Annahme 3: ab dem 1. Jänner 1998). Das ist die Tatsache „Klage nach dem Stichtag“; für Klagen davor sagt Z 8 nichts (kein Schluss auf Nichtanwendung). -/
def klageNachStichtag1997 (klageAngebracht : Datum) : Bool := Datum.lt ⟨1997, 12, 31⟩ klageAngebracht

/-- Grenzfall (Art. 32 Z 8, beidseitig): Klage am 31. Dezember 1997: nicht; am 1. Jänner 1998: ja. -/
theorem klage_grenzfall : klageNachStichtag1997 ⟨1997, 12, 31⟩ = false ∧ klageNachStichtag1997 ⟨1998, 1, 1⟩ = true := by
  decide

end AustrianLawLean.KSchG.Uebergangsrecht
