import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsrecht nach dem Anknüpfungstag: Rechtsgeschäft, Antrag, Klage, Ehepakt und Urteil (Schlussbestimmungen von BGBl. I Nr. 30/1997, 120/2005, 75/2009 und 135/2009)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Schluss- und Übergangsbestimmungen von vier Änderungsgesetzen (die Dokumente heißen im RIS „Art. …“ und gehören zum ABGB, stehen aber im Änderungsgesetz): BGBl. I Nr. 30/1997 Art. 6 § 2 (`NOR12160365`), BGBl. I Nr. 120/2005 Art. 32 (`NOR40070134`), BGBl. I Nr. 75/2009 Art. 18 § 1 (`NOR40109553`), Art. 18 § 3 (`NOR40108843`) und Art. 18 § 4 (`NOR40109554`), BGBl. I Nr. 135/2009 Art. 79 (`NOR40112852`). Das allgemeine Rückwirkungsverbot (§ 5 ABGB) und die Rechnung mit Inkrafttreten und Sachverhalt stehen in `EinleitungGeltung`; dieses Modul rechnet nur, was die Schlussbestimmungen selbst an einem Anknüpfungstag festmachen.

Zitate:
* **Art. 6 § 2 (BGBl. I Nr. 30/1997):** „(1) § 469a ABGB in der Fassung dieses Bundesgesetzes gilt unter der Voraussetzung, daß der Antrag auf Eintragung des der Hypothek im Rang nachfolgenden oder ihr gleichrangigen Rechts nach dem 31. Dezember 1997 beim Grundbuchsgericht eingelangt ist. (2) Auf Anträge auf Anmerkung der Löschungsverpflichtung nach § 469a ABGB in der geltenden Fassung, die vor dem 1. Jänner 1998 beim Grundbuchsgericht einlangen, ist § 469a ABGB in der geltenden Fassung anzuwenden. (3) Anmerkungen der Löschungsverpflichtung nach § 469a ABGB in der geltenden Fassung kommt weiterhin die in der angeführten Bestimmung vorgesehene Rechtswirkung zu.“
* **Art. 32 (BGBl. I Nr. 120/2005):** „Soweit in diesem Bundesgesetz keine besonderen Regelungen getroffen werden, gilt: (1) § 367, § 368, § 456, § 460a, §§ 466a bis 466e, § 905, § 905a, § 905b, § 906, § 1019, § 1029, § 1063a, § 1063b, § 1082, § 1170b, § 1333, § 1335, § 1336 und § 1396a ABGB in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, sind auf nach dem 31. Dezember 2006 abgeschlossene Rechtsgeschäfte anzuwenden. Auf davor abgeschlossene Rechtsgeschäfte sind die bisher geltenden Bestimmungen weiter anzuwenden. (2) (Anm.: betrifft die Jurisdiktionsnorm)“
* **Art. 18 § 1 (BGBl. I Nr. 75/2009):** „Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter.“
* **Art. 18 § 3 (BGBl. I Nr. 75/2009):** „§ 181 ABGB, § 95 AußStrG, die §§ 82, 87, 97 und 98 EheG sowie § 460 ZPO sind in der Fassung dieses Bundesgesetzes anzuwenden, wenn der verfahrenseinleitende Antrag oder die Klage nach dem 31. Dezember 2009 bei Gericht eingebracht wird.“
* **Art. 18 § 4 (BGBl. I Nr. 75/2009):** „Auf vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden.“
* **Art. 79 (BGBl. I Nr. 135/2009):** „(1) Art. 2 (Änderung des Allgemeinen Bürgerlichen Gesetzbuchs), Art. 3 (Änderung des Ehegesetzes), Art. 4 (Änderung des Fortpflanzungsmedizingesetzes), Art. 6 (Änderung der Jurisdiktionsnorm), Art. 7 (Änderung des Strafgesetzbuches), Art. 27 (Änderung des Einkommensteuergesetzes 1988), Art. 28 (Änderung des Körperschaftsteuergesetzes 1988), Art. 29 (Änderung des Umsatzsteuergesetzes 1994), Art. 30 (Änderung des Bewertungsgesetzes 1955), Art. 31 (Änderung des Gebührengesetzes 1957), Art. 33 (Änderung der Bundesabgabenordnung), Art. 34 (Änderung des Alkoholsteuergesetzes), Art. 61 (Änderung des Ärztegesetzes 1998), Art. 62 (Änderung des Gehaltskassengesetzes 2002), Art. 63 (Änderung des Apothekengesetzes), Art. 72 (Änderung des Studienförderungsgesetzes), Art. 76 (Änderung des Entwicklungshelfergesetzes), Art. 77 (Änderung des Bundesgesetzes über Aufgaben und Organisation des auswärtigen Dienstes – Statut) und Art. 78 (Bundesgesetz über die Einräumung von Privilegien und Immunitäten an internationale Organisationen) treten mit 1. Jänner 2010 in Kraft. (2) Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist. Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme oder Erneuerung des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1 und 61 StGB vorzugehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text: `ris.py judikatur "ABGB Art. …"` für alle Dokumente des Pakets (35), jeweils 0 Treffer (das RIS ordnet die Schlussbestimmungen der Änderungsgesetze keinem ABGB-Paragraphen als Norm zu). Stichproben mit Suchworten (`ris.py judikatur --suchworte`, 10 Treffer je Seite): „Löschungsverpflichtung“ (10 Treffer) und „Amtsvormundschaft“ (8 Treffer) gelesen, „Entmündigung Sachwalter“ (3 Treffer), „Handelsrechts-Änderungsgesetz“ (3 Treffer) und „Mitvormundschaft“ (0 Treffer) nur gezählt. Die gelesenen Rechtssätze betreffen die geänderten Paragraphen (etwa RS0107990 zu § 469a, zur Antragslegitimation für die Löschung), nicht die Übergangsbestimmungen; es wird keiner übernommen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* BGBl. I Nr. 30/1997 Art. 6 § 2 Abs 1 und Abs 2 betreffen verschiedene Anträge: Abs 1 den Antrag auf Eintragung des nachfolgenden oder gleichrangigen Rechts, Abs 2 den Antrag auf Anmerkung der Löschungsverpflichtung. Beide Stichtage fallen auf dieselbe Grenze (Abs 1 „nach dem 31. Dezember 1997“, Abs 2 „vor dem 1. Jänner 1998“); es gibt weder eine Lücke noch eine Überschneidung (`stichtag1997_ohne_luecke`). Abs 1 sagt „gilt unter der Voraussetzung“; das Modell liest das als Ausschluss, wenn der Antrag früher eingelangt ist (`.neuGiltNicht`), und sagt nicht, welche Fassung stattdessen gilt.
* BGBl. I Nr. 120/2005 Art. 32 gilt nur, „soweit in diesem Bundesgesetz keine besonderen Regelungen getroffen werden“. Ob und welche Sonderregel eines anderen Artikels des Änderungsgesetzes die allgemeine Stichtagsregel für einen der genannten Paragraphen verdrängt, rechnet das Modell nicht; das Ergebnis von `rechtsgeschaeft2005` gilt unter diesem Vorbehalt.
* BGBl. I Nr. 120/2005 Art. 32 Abs 1 knüpft an das „abgeschlossene“ Rechtsgeschäft an. Der Wortlaut sagt nicht, wie ein mehrstufiges Geschäft (Angebot, Annahme, Genehmigung) oder ein Dauerschuldverhältnis mit späterer Änderung behandelt wird; das Modell nimmt den Tag des Abschlusses als Eingabe.
* BGBl. I Nr. 75/2009 Art. 18 § 3 sagt „nach dem 31. Dezember 2009 bei Gericht eingebracht“; das Modell nimmt den Tag des Einbringens (nicht des Einlangens oder der Zustellung). § 4 sagt „vor dem Inkrafttreten dieses Bundesgesetzes“ und nennt das Datum nicht; das Modell nimmt es als Eingabe (das RIS führt für die Dokumente Art. 18 § 1, § 3 und § 4 den 1. Jänner 2010 als Inkrafttretensdatum).
* BGBl. I Nr. 135/2009 Art. 79 Abs 2 Satz 2 zählt die Aufhebungsgründe auf. Ob die Aufzählung abschließend ist, sagt der Wortlaut nicht; das Modell lässt andere Gründe offen (`.ungeregelt`). Satz 2 verweist für das weitere Vorgehen auf §§ 1 und 61 des Strafgesetzbuches; das Modell rechnet das nicht, es gibt nur den Ausgang `.verweisAnderesGesetz`.

## Befunde

* **Rechtsgeschäfte (BGBl. I Nr. 120/2005 Art. 32 Abs 1; `stichtag2005_grenze`, `paragraphen2005_alle_gleich`, `ausserhalb_liste_ungeregelt`, `beispiel_rechtsgeschaeft2005`):** Für die genannten Paragraphen gilt die neue Fassung für Rechtsgeschäfte ab dem 1. Jänner 2007 (abgeschlossen „nach dem 31. Dezember 2006“) und das bisherige Recht für frühere; für nicht genannte Paragraphen sagt Art. 32 nichts.
* **Löschungsverpflichtung (BGBl. I Nr. 30/1997 Art. 6 § 2; `stichtag1997_grenze`, `stichtag1997_ohne_luecke`, `anmerkung_wirkung_bleibt`):** Antrag am 31. Dezember 1997: bisherige Fassung (Abs 2) beziehungsweise die neue gilt nicht (Abs 1); Antrag am 1. Jänner 1998: die neue Fassung. Bestehende Anmerkungen behalten ihre Wirkung (Abs 3).
* **Verfahren und Ehepakte (BGBl. I Nr. 75/2009 Art. 18 §§ 3, 4; `verfahren2009_grenze`, `verfahren2009_nur_genannte`, `ehepakt2009_grenze`):** Die sieben genannten Vorschriften gelten in der neuen Fassung, wenn der Antrag oder die Klage ab dem 1. Jänner 2010 eingebracht wird; vor dem Inkrafttreten geschlossene Ehepakte bleiben beim bisherigen Recht.
* **Strafbestimmungen (BGBl. I Nr. 135/2009 Art. 79 Abs 2; `strafurteil2009_grenze`, `strafurteil2009_aufhebung_verweist`, `strafurteil2009_beispiele`):** Die geänderten Strafbestimmungen gelten nicht, wenn das Urteil erster Instanz vor dem Inkrafttreten gefällt wurde; nach einer Aufhebung aus einem der genannten Gründe wird nach §§ 1 und 61 StGB vorgegangen.

**Annahmen:** Die Tage (Abschluss, Einlangen, Einbringen, Urteil, Schließung des Ehepakts) sind Tatsachen und Eingaben ohne Voreinstellung. Die Stichtage stehen im Text („nach dem 31. Dezember 2006“, „nach dem 31. Dezember 1997“, „nach dem 31. Dezember 2009“); das Inkrafttretensdatum 1. Jänner 2010 in den Beispielen stammt aus dem RIS-Metadatum der Dokumente, nicht aus den zitierten Sätzen. „Nach dem 31. Dezember …“ heißt streng später, „vor dem 1. Jänner …“ streng früher.

## Nicht modelliert

* @nicht-modelliert art32@NOR40070134/abs2: betrifft die Jurisdiktionsnorm (Anmerkung im RIS), nicht das ABGB.
* @nicht-modelliert art18p1/t1: Formulierungsregel („Bei allen personenbezogenen Bezeichnungen gilt die gewählte Form für beide Geschlechter“), keine Rechtsfolge mit Zeitbezug; nur zitiert.
* @nicht-modelliert art79/abs1: Inkrafttretensbestimmung mit einer Liste von Artikeln des Änderungsgesetzes (nur ein Datum, der 1. Jänner 2010, und Verweise); nur zitiert.
* Die Rechtsfolgen der angewandten Fassungen selbst (was § 469a in der neuen Fassung, § 181 ABGB oder die Strafbestimmungen sagen) stehen in den Modulen zu diesen Paragraphen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsvorschriften zu Rechtsgeschäft 2005, Löschungsverpflichtung 1997, Verfahren und Ehepakte 2009, Strafurteile 2009 (BGBl. I Nr. 30/1997, 120/2005, 75/2009, 135/2009; Schlussbestimmungen, Stichtage mit `Datum`) | `stichtag2005_grenze`, `paragraphen2005_alle_gleich`, `ausserhalb_liste_ungeregelt`, `beispiel_rechtsgeschaeft2005`, `stichtag1997_grenze`, `stichtag1997_ohne_luecke`

namespace AustrianLawLean.ABGB.UebergangAnknuepfung

open AustrianLawLean.Grundlagen

/-- Welche Fassung eine Übergangsvorschrift für einen Fall anordnet. -/
inductive Anwendung where
  /-- Die neue Fassung ist ausdrücklich anzuwenden. -/
  | neu
  /-- Die bisher geltenden Bestimmungen sind ausdrücklich weiter anzuwenden. -/
  | bisherig
  /-- Die neue Fassung gilt ausdrücklich nicht; welche Fassung stattdessen gilt, sagt die Vorschrift nicht. -/
  | neuGiltNicht
  /-- Das Bestehende bleibt ausdrücklich unberührt (Rechtslage, Entscheidung, Vertrag oder Verhältnis, das vorher entstanden ist). -/
  | bleibtUnberuehrt
  /-- Nach den Bestimmungen eines anderen Gesetzes ist vorzugehen (Verweisung, die das Modell nicht auflöst). -/
  | verweisAnderesGesetz
  /-- Die Vorschrift sagt für diesen Fall nichts; es bleibt bei der allgemeinen Regel (§ 5 ABGB, siehe `EinleitungGeltung`). Das ist weder „bisheriges Recht“ noch „neues Recht“ als Ergebnis dieser Vorschrift. -/
  | ungeregelt
  deriving DecidableEq, Repr

/-- „nach dem `tag`“: Der Anknüpfungstag liegt streng nach dem genannten Tag. -/
def nach (tag anknuepfung : Datum) : Bool := Datum.lt tag anknuepfung

/-- „vor dem `tag`“: Der Anknüpfungstag liegt streng vor dem genannten Tag. -/
def vor (anknuepfung tag : Datum) : Bool := Datum.lt anknuepfung tag

/-! ## BGBl. I Nr. 120/2005 Art. 32: Rechtsgeschäfte nach dem 31. Dezember 2006 -/

/-- Die Paragraphen des ABGB, die Art. 32 Abs 1 Satz 1 nennt (Nummern ohne „§“; „§§ 466a bis 466e“ einzeln aufgezählt). -/
def paragraphen2005 : List String :=
  ["367", "368", "456", "460a", "466a", "466b", "466c", "466d", "466e", "905", "905a", "905b", "906", "1019", "1029",
   "1063a", "1063b", "1082", "1170b", "1333", "1335", "1336", "1396a"]

/-- Der letzte Tag der alten Rechtslage nach Art. 32 Abs 1: der 31. Dezember 2006. -/
def letzterTag2006 : Datum := ⟨2006, 12, 31⟩

/-- BGBl. I Nr. 120/2005 Art. 32 Abs 1:
    @key art32@NOR40070134/t1/satz1
    @key art32@NOR40070134/abs1/satz1-2
    Die genannten Paragraphen in der neuen Fassung sind auf nach dem 31. Dezember 2006 abgeschlossene Rechtsgeschäfte anzuwenden (Satz 1), auf davor abgeschlossene die bisher geltenden Bestimmungen (Satz 2). Für Paragraphen, die der Satz nicht nennt, sagt Art. 32 nichts (`.ungeregelt`). Vorbehalt: Das Ergebnis gilt nur, soweit das Änderungsgesetz „keine besonderen Regelungen“ trifft (Eingangssatz); eine solche Sonderregel in anderen Artikeln kann es verdrängen. Das Modell prüft die anderen Artikel nicht und rechnet die allgemeine Regel (siehe die Spannungen im Kopf). -/
def rechtsgeschaeft2005 (paragraph : String) (abgeschlossen : Datum) : Anwendung :=
  if paragraph ∈ paragraphen2005 then
    (if nach letzterTag2006 abgeschlossen then .neu else .bisherig)
  else .ungeregelt

/-- **Befund (Art. 32 Abs 1, Grenze):** Ein am 31. Dezember 2006 abgeschlossenes Rechtsgeschäft fällt unter das bisherige Recht, ein am 1. Jänner 2007 abgeschlossenes unter die neue Fassung; ebenso am Anfang und am Ende der Liste (§ 367, § 1396a). -/
theorem stichtag2005_grenze :
    rechtsgeschaeft2005 "367" ⟨2006, 12, 31⟩ = .bisherig ∧ rechtsgeschaeft2005 "367" ⟨2007, 1, 1⟩ = .neu ∧
    rechtsgeschaeft2005 "1396a" ⟨2006, 12, 31⟩ = .bisherig ∧ rechtsgeschaeft2005 "1396a" ⟨2007, 1, 1⟩ = .neu := by
  decide

/-- **Befund (Art. 32 Abs 1):** Der Stichtag hängt nicht vom Paragraphen ab: Zwei genannte Paragraphen werden für jedes Datum gleich behandelt. -/
theorem paragraphen2005_alle_gleich (p q : String) (hp : p ∈ paragraphen2005) (hq : q ∈ paragraphen2005) (d : Datum) :
    rechtsgeschaeft2005 p d = rechtsgeschaeft2005 q d := by
  simp [rechtsgeschaeft2005, hp, hq]

/-- **Befund (Art. 32 Abs 1, Umkehrschluss ausgeschlossen):** Ein nicht genannter Paragraph (etwa § 1 oder § 879) ist für jedes Datum `.ungeregelt`, nie „bisheriges Recht“. -/
theorem ausserhalb_liste_ungeregelt (p : String) (hp : p ∉ paragraphen2005) (d : Datum) :
    rechtsgeschaeft2005 p d = .ungeregelt := by
  simp [rechtsgeschaeft2005, hp]

/-- Nicht-Leerheit: alle drei Ausgänge werden erreicht: `.neu` (§ 905a, abgeschlossen 15. März 2007), `.bisherig` (§ 1019, abgeschlossen 3. Mai 2006), `.ungeregelt` (§ 879). -/
theorem beispiel_rechtsgeschaeft2005 :
    rechtsgeschaeft2005 "905a" ⟨2007, 3, 15⟩ = .neu ∧ rechtsgeschaeft2005 "1019" ⟨2006, 5, 3⟩ = .bisherig ∧
    rechtsgeschaeft2005 "879" ⟨2007, 3, 15⟩ = .ungeregelt := by
  decide

/-! ## BGBl. I Nr. 30/1997 Art. 6 § 2: Löschungsverpflichtung nach § 469a -/

/-- Der letzte Tag vor der neuen Rechtslage nach Art. 6 § 2 Abs 1: der 31. Dezember 1997. -/
def letzterTag1997 : Datum := ⟨1997, 12, 31⟩

/-- Der erste Tag der neuen Rechtslage nach Art. 6 § 2 Abs 2 („vor dem 1. Jänner 1998“): der 1. Jänner 1998. -/
def erster1998 : Datum := ⟨1998, 1, 1⟩

/-- BGBl. I Nr. 30/1997 Art. 6 § 2 Abs 1:
    @key art6p2/abs1
    § 469a ABGB in der neuen Fassung gilt „unter der Voraussetzung“, dass der Antrag auf Eintragung des im Rang nachfolgenden oder gleichrangigen Rechts nach dem 31. Dezember 1997 beim Grundbuchsgericht eingelangt ist. Ist er früher eingelangt, gilt die neue Fassung nicht (`.neuGiltNicht`). -/
def eintragungsantrag1997 (eingelangt : Datum) : Anwendung :=
  if nach letzterTag1997 eingelangt then .neu else .neuGiltNicht

/-- BGBl. I Nr. 30/1997 Art. 6 § 2 Abs 2:
    @key art6p2/abs2
    Auf Anträge auf Anmerkung der Löschungsverpflichtung, die vor dem 1. Jänner 1998 beim Grundbuchsgericht einlangen, ist § 469a in der bisherigen Fassung anzuwenden. Für spätere Anträge sagt Abs 2 nichts (`.ungeregelt`). -/
def anmerkungsantrag1997 (eingelangt : Datum) : Anwendung :=
  if vor eingelangt erster1998 then .bisherig else .ungeregelt

/-- BGBl. I Nr. 30/1997 Art. 6 § 2 Abs 3:
    @key art6p2/abs3
    Anmerkungen der Löschungsverpflichtung nach der bisherigen Fassung kommt weiterhin die dort vorgesehene Rechtswirkung zu (`.bisherig`). Für andere Anmerkungen sagt Abs 3 nichts (`.ungeregelt`). -/
def anmerkungWirkung (nachBisherigerFassungAngemerkt : Bool) : Anwendung :=
  if nachBisherigerFassungAngemerkt then .bisherig else .ungeregelt

/-- **Befund (Art. 6 § 2 Abs 1 und 2, Grenze):** Ein Antrag am 31. Dezember 1997 fällt unter die bisherige Fassung (Anmerkung) beziehungsweise bekommt die neue nicht (Eintragung), ein Antrag am 1. Jänner 1998 unter die neue Fassung (Eintragung); für den Anmerkungsantrag ab diesem Tag sagt Abs 2 nichts. -/
theorem stichtag1997_grenze :
    eintragungsantrag1997 ⟨1997, 12, 31⟩ = .neuGiltNicht ∧ eintragungsantrag1997 ⟨1998, 1, 1⟩ = .neu ∧
    anmerkungsantrag1997 ⟨1997, 12, 31⟩ = .bisherig ∧ anmerkungsantrag1997 ⟨1998, 1, 1⟩ = .ungeregelt := by
  decide

/-- **Befund (Art. 6 § 2, keine Lücke):** Für jedes gültige Datum gilt genau eines: Der Antrag liegt „nach dem 31. Dezember 1997“ (Abs 1) oder „vor dem 1. Jänner 1998“ (Abs 2). -/
theorem stichtag1997_ohne_luecke (d : Datum) (h : d.gueltig = true) :
    nach letzterTag1997 d = !(vor d erster1998) := by
  have h1 : letzterTag1997.gueltig = true := by decide
  have h2 : erster1998.gueltig = true := by decide
  have a := Datum.lt_iff_schluessel letzterTag1997 d h1 h
  have b := Datum.lt_iff_schluessel d erster1998 h h2
  have h31 := Datum.tag_le_31 d h
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨h1', h2'⟩, h3'⟩, _⟩ := h
  rw [Bool.eq_iff_iff]
  simp only [nach, vor, Bool.not_eq_true']
  rw [← Bool.not_eq_true, b, a]
  simp only [Datum.schluessel, letzterTag1997, erster1998]
  rcases Nat.lt_or_ge d.jahr 1998 with hj | hj <;> omega

/-- **Befund (Art. 6 § 2 Abs 3):** Eine nach bisherigem Recht eingetragene Anmerkung behält ihre Wirkung (`.bisherig`); eine andere sagt Abs 3 nichts. -/
theorem anmerkung_wirkung_bleibt :
    anmerkungWirkung true = .bisherig ∧ anmerkungWirkung false = .ungeregelt := by
  decide

/-! ## BGBl. I Nr. 75/2009 Art. 18 §§ 3, 4: Verfahren und Ehepakte -/

/-- Der letzte Tag der alten Rechtslage nach Art. 18 § 3: der 31. Dezember 2009. -/
def letzterTag2009 : Datum := ⟨2009, 12, 31⟩

/-- Die Vorschriften, die Art. 18 § 3 nennt. -/
def verfahrensnormen2009 : List String :=
  ["ABGB § 181", "AußStrG § 95", "EheG § 82", "EheG § 87", "EheG § 97", "EheG § 98", "ZPO § 460"]

/-- BGBl. I Nr. 75/2009 Art. 18 § 3:
    @key art18p3@NOR40108843/t1
    Die genannten Vorschriften sind in der neuen Fassung anzuwenden, wenn der verfahrenseinleitende Antrag oder die Klage nach dem 31. Dezember 2009 bei Gericht eingebracht wird. Für frühere Verfahren und für nicht genannte Vorschriften sagt § 3 nichts (`.ungeregelt`). -/
def verfahren2009 (norm : String) (eingebracht : Datum) : Anwendung :=
  if norm ∈ verfahrensnormen2009 ∧ nach letzterTag2009 eingebracht then .neu else .ungeregelt

/-- BGBl. I Nr. 75/2009 Art. 18 § 4:
    @key art18p4@NOR40109554/t1
    Auf vor dem Inkrafttreten geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden (`.bisherig`); für später geschlossene sagt § 4 nichts (`.ungeregelt`). Das Inkrafttreten ist Eingabe (die Dokumente tragen im RIS den 1. Jänner 2010). -/
def ehepakt2009 (inkraft geschlossen : Datum) : Anwendung :=
  if vor geschlossen inkraft then .bisherig else .ungeregelt

/-- **Befund (Art. 18 § 3, Grenze):** Eine Klage am 31. Dezember 2009 bekommt die neue Fassung nicht ausdrücklich, eine am 1. Jänner 2010 schon (§ 181 ABGB). -/
theorem verfahren2009_grenze :
    verfahren2009 "ABGB § 181" ⟨2009, 12, 31⟩ = .ungeregelt ∧ verfahren2009 "ABGB § 181" ⟨2010, 1, 1⟩ = .neu := by
  decide

/-- **Befund (Art. 18 § 3, Umkehrschluss ausgeschlossen):** Eine nicht genannte Vorschrift (etwa § 183 ABGB) bleibt auch nach dem Stichtag `.ungeregelt`. -/
theorem verfahren2009_nur_genannte (n : String) (hn : n ∉ verfahrensnormen2009) (d : Datum) :
    verfahren2009 n d = .ungeregelt := by
  simp [verfahren2009, hn]

/-- **Befund (Art. 32 Abs 1, Liste vollständig):** Jeder der 23 genannten Paragraphen (auch die in der Mitte der Liste, etwa § 906 und § 1170b) fällt bei Abschluss am 1. Jänner 2007 unter die neue Fassung. -/
theorem paragraphen2005_vollstaendig :
    paragraphen2005.length = 23 ∧
    (["367", "368", "456", "460a", "466a", "466b", "466c", "466d", "466e", "905", "905a", "905b", "906", "1019", "1029",
      "1063a", "1063b", "1082", "1170b", "1333", "1335", "1336", "1396a"].all
        fun p => rechtsgeschaeft2005 p ⟨2007, 1, 1⟩ == .neu) = true := by
  decide

/-- **Befund (Art. 18 §§ 3, 4, Liste vollständig):** Alle sieben genannten Verfahrensvorschriften fallen bei Einbringen am 1. Jänner 2010 unter die neue Fassung. -/
theorem verfahrensnormen2009_vollstaendig :
    verfahrensnormen2009.length = 7 ∧
    (["ABGB § 181", "AußStrG § 95", "EheG § 82", "EheG § 87", "EheG § 97", "EheG § 98", "ZPO § 460"].all
        fun n => verfahren2009 n ⟨2010, 1, 1⟩ == .neu) = true := by
  decide

/-- **Befund (Stichtage):** Die Stichtage dieses Moduls sind gültige Kalendertage. -/
theorem stichtage_gueltig :
    letzterTag2006.gueltig = true ∧ letzterTag1997.gueltig = true ∧ erster1998.gueltig = true ∧
    letzterTag2009.gueltig = true := by
  decide

/-- **Befund (Art. 18 § 4, Grenze):** Ein Ehepakt am 31. Dezember 2009 bleibt beim bisherigen Recht, einer am 1. Jänner 2010 nicht ausdrücklich. -/
theorem ehepakt2009_grenze :
    ehepakt2009 ⟨2010, 1, 1⟩ ⟨2009, 12, 31⟩ = .bisherig ∧ ehepakt2009 ⟨2010, 1, 1⟩ ⟨2010, 1, 1⟩ = .ungeregelt := by
  decide

/-! ## BGBl. I Nr. 135/2009 Art. 79 Abs 2: Strafbestimmungen und Urteil erster Instanz -/

/-- Die Gründe, aus denen ein Urteil nach Art. 79 Abs 2 Satz 2 aufgehoben worden sein kann, und „sonstige“ (nicht genannte). -/
inductive Aufhebungsgrund where
  | nichtigkeitsbeschwerde
  | berufung
  | wiederaufnahme
  | erneuerung
  | einspruch
  /-- Ein Grund, den der Wortlaut nicht nennt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- BGBl. I Nr. 135/2009 Art. 79 Abs 2:
    @key art79/abs2/satz1-2
    Die geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist (Satz 1: `.neuGiltNicht`). Nach Aufhebung des Urteils aus einem genannten Grund ist nach §§ 1 und 61 StGB vorzugehen (Satz 2: `.verweisAnderesGesetz`). Ohne Urteil erster Instanz, bei einem Urteil ab dem Inkrafttreten und bei einem nicht genannten Aufhebungsgrund sagt Abs 2 nichts (`.ungeregelt`). -/
def strafurteil2009 (inkraft : Datum) (urteilErsterInstanz : Option Datum) (aufgehobenWegen : Option Aufhebungsgrund) :
    Anwendung :=
  match urteilErsterInstanz with
  | none => .ungeregelt
  | some u =>
    if vor u inkraft then
      (match aufgehobenWegen with
       | none => .neuGiltNicht
       | some .sonstiger => .ungeregelt
       | some _ => .verweisAnderesGesetz)
    else .ungeregelt

/-- **Befund (Art. 79 Abs 2 Satz 1, Grenze):** Ein Urteil erster Instanz am 31. Dezember 2009 schließt die neuen Strafbestimmungen aus (Inkrafttreten 1. Jänner 2010), eines am 1. Jänner 2010 nicht. -/
theorem strafurteil2009_grenze :
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 12, 31⟩) none = .neuGiltNicht ∧
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2010, 1, 1⟩) none = .ungeregelt := by
  decide

/-- **Befund (Art. 79 Abs 2 Satz 2):** Nach Aufhebung aus jedem genannten Grund verweist die Vorschrift auf das StGB, gleich welcher; bei einem nicht genannten Grund sagt sie nichts. -/
theorem strafurteil2009_aufhebung_verweist (g : Aufhebungsgrund) (hg : g ≠ .sonstiger) :
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 6, 1⟩) (some g) = .verweisAnderesGesetz ∧
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 6, 1⟩) (some .sonstiger) = .ungeregelt := by
  cases g <;> simp_all [strafurteil2009, vor, Datum.lt]

/-- Nicht-Leerheit: Jeder der vier Ausgänge, die die Funktion erreicht, kommt vor. -/
theorem strafurteil2009_beispiele :
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 6, 1⟩) none = .neuGiltNicht ∧
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 6, 1⟩) (some .berufung) = .verweisAnderesGesetz ∧
    strafurteil2009 ⟨2010, 1, 1⟩ (some ⟨2009, 6, 1⟩) (some .sonstiger) = .ungeregelt ∧
    strafurteil2009 ⟨2010, 1, 1⟩ none none = .ungeregelt := by
  decide

end AustrianLawLean.ABGB.UebergangAnknuepfung
