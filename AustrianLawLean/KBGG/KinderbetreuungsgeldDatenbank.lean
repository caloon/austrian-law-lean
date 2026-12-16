import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kinderbetreuungsgeld-Datenbank: Daten, Übermittlung, Verarbeitung, Löschung (§§ 36 bis 37b KBGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, KBGG (Gesetzesnummer `20001474`): § 36 (`NOR40210512`), § 37 (`NOR40210513`), § 37a (`NOR40210514`), § 37b (`NOR40210515`).

Zitate:
* **§ 36 KBGG:**
  * § 36 Abs 1: „Für die Verarbeitung der für die Wahrnehmung der nach diesem Bundesgesetz übertragenen Aufgaben erforderlichen personenbezogenen Daten wird eine Datenbank (Kinderbetreuungsgeld-Datenbank) eingerichtet.“
  * § 36 Abs 2 Satz 1: „Als erforderliche personenbezogene Daten im Sinne des Abs. 1 gelten insbesondere folgende Daten der antragstellenden Person, des zweiten Elternteiles, des Partners, der Kinder und sonstiger relevanter Personen:“
  * § 36 Abs 2 Z 1: „Namen, Titel, Anschrift, Telefonnummer und E-Mail-Adresse;“
  * § 36 Abs 2 Z 2: „Geburtsdatum und Sozialversicherungsnummer;“
  * § 36 Abs 2 Z 3: „Staatsangehörigkeit samt aufenthaltsrechtlichem Status bei nichtösterreichischer Staatsangehörigkeit;“
  * § 36 Abs 2 Z 4: „Familienstand und Geschlecht;“
  * § 36 Abs 2 Z 5: „Beruf bzw. Tätigkeit;“
  * § 36 Abs 2 Z 6: „Firmenbuchnummern, Namen und Anschrift des Dienstgebers;“
  * § 36 Abs 2 Z 7: „Anspruchs- und Berechnungsgrundlagen;“
  * § 36 Abs 2 Z 8: „Art, Umfang und Stand der Verfahren;“
  * § 36 Abs 2 Z 9: „Bescheide;“
  * § 36 Abs 2 Z 10: „Bankverbindung und Kontonummer;“
  * § 36 Abs 2 Z 11: „Vertreter, Zahlungsempfänger sowie die Art und Dauer der Vollmacht;“
  * § 36 Abs 2 Z 12: „Zahlungsbeträge.“
  * § 36 Abs 3: „Die Österreichische Gesundheitskasse in ihrer Funktion als Kompetenzzentrum (§ 25 Abs. 3) ist Verantwortliche gemäß Art. 4 Z 7 der Verordnung (EU) Nr. 679/2016 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 27.04.2016 S. 1 (DSGVO).“
  * § 36 Abs 4: „Umsetzungskosten im Sinne des Abs. 1 sowie Kosten für die laufende Wartung und Entwicklung trägt der Familienlastenausgleichsfonds.“
* **§ 37 KBGG:**
  * § 37 Abs 1: „Die Krankenversicherungsträger sind verpflichtet, alle erforderlichen personenbezogenen Daten (§ 36 Abs. 2) elektronisch an die Datenbank zu übermitteln.“
  * § 37 Abs 2: „Die Österreichische Gesundheitskasse in ihrer Funktion als Kompetenzzentrum und Verbindungsstelle (§ 25 Abs. 3) ist verpflichtet, alle erforderlichen personenbezogenen Daten (§ 36 Abs. 2) elektronisch an die Datenbank zu übermitteln.“
  * § 37 Abs 3: „Der Dachverband der Sozialversicherungsträger hat alle ihm zur Verfügung stehenden und für die Wahrnehmung der den Krankenversicherungsträgern und der Österreichischen Gesundheitskasse in ihrer Funktion als Kompetenzzentrum sowie als Verbindungsstelle (§ 25 Abs. 3) nach diesem Bundesgesetz übertragenen Aufgaben erforderlichen personenbezogenen Daten (§ 36 Abs. 2) elektronisch an die Datenbank zu übermitteln.“
  * § 37 Abs 4 Satz 1: „Die Abgabenbehörden haben alle für die Wahrnehmung der den Krankenversicherungsträgern und der Österreichischen Gesundheitskasse als Kompetenzzentrum sowie als Verbindungsstelle (§ 25 Abs. 3) nach diesem Bundesgesetz übertragenen Aufgaben erforderlichen personenbezogenen Daten (§ 36 Abs. 2) elektronisch an die Datenbank zu übermitteln.“
  * § 37 Abs 4 Satz 2: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem Bundeskanzler Art und Weise des Verfahrens der elektronischen Übermittlung durch Verordnung festzulegen.“
* **§ 37a KBGG:**
  * § 37a Abs 1: „Die Krankenversicherungsträger sind berechtigt, alle erforderlichen personenbezogenen Daten (§ 36 Abs. 2) der Datenbank zu verarbeiten.“
  * § 37a Abs 2: „Die Österreichischen Gesundheitskasse in ihrer Funktion als Kompetenzzentrum und Verbindungsstelle (§ 25 Abs. 3) ist berechtigt, alle erforderlichen personenbezogenen Daten (§ 36 Abs. 2) aus der Datenbank zu verarbeiten.“
  * § 37a Abs 3: „Die Österreichischen Gesundheitskasse in ihrer Funktion als Kompetenzzentrum (§ 25 Abs. 3) hat dem Bundeskanzler Daten zur automatisierten Besorgung der Statistik zu übermitteln.“
  * § 37a Abs 4 Satz 1: „Die Österreichischen Gesundheitskasse in ihrer Funktion als Verbindungsstelle (§ 25 Abs. 3) hat dem Bundeskanzler folgende Daten zur jährlichen Weiterleitung an die Europäische Kommission zu übermitteln:“
  * § 37a Abs 4 Z 1: „Anzahl aller Bezieher, Anzahl aller Kinder, für die Leistungen bezogen wurden und die Gesamtsumme der diesbezüglichen Auszahlungen,“
  * § 37a Abs 4 Z 2: „Anzahl der Bezieher und Anzahl der Kinder, für die Leistungen bezogen wurden mit Wohnort in einem anderen Mitgliedstaat, und die Gesamtsumme der diesbezüglichen Auszahlungen, aufgeschlüsselt nach Wohnort der Kinder sowie vorrangiger und nachrangiger Zuständigkeit Österreichs nach den Bestimmungen der Verordnung (EG) Nr. 883/2004, jeweils bezogen auf das von der Europäischen Kommission abgefragte Jahr.“
* **§ 37b KBGG:**
  * § 37b: „Die Österreichischen Gesundheitskasse in ihrer Funktion als Kompetenzzentrum (§ 25 Abs. 3) hat die personenbezogenen Daten (§ 36 Abs. 2) in der Datenbank zu löschen, sobald diese nicht mehr benötigt werden, frühestens jedoch 7 Jahre nach Ablauf des Kalenderjahres, in welchem eine Leistung nach diesem Bundesgesetz zuletzt bezogen worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text: § 36, § 37, § 37a, § 37b (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist). Nicht abgefragt: VwGH, VfGH und die Datenschutzbehörde. Das Modell stützt sich auf den Wortlaut.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 36 Abs 2 nennt die Datenarten nur „insbesondere“; der Katalog ist nicht abschließend. Ob andere Datenarten zulässig sind, entscheidet nicht diese Bestimmung, sondern die Datenschutzregeln (nicht modelliert).
* § 37a Abs 2 und 3 sprechen von der Österreichischen Gesundheitskasse „in ihrer Funktion als Kompetenzzentrum und Verbindungsstelle“ beziehungsweise „als Kompetenzzentrum“. Das Modell fasst beide als eine Stelle zusammen; ob die Funktionen für die Rechtslage einen Unterschied machen, sagt der Text nicht.
* § 37b verlangt die Löschung „sobald diese nicht mehr benötigt werden, frühestens jedoch 7 Jahre nach Ablauf des Kalenderjahres“; ob Daten, die über die 7 Jahre hinaus benötigt werden, ohne Obergrenze bleiben dürfen, sagt der Text nicht (Wertung „benötigt“).
* § 37a Abs 1 spricht von der Berechtigung, Daten „der Datenbank zu verarbeiten“ (ohne „in“ oder „aus“); das Modell liest es als Verarbeitung in der Datenbank.

## Befunde

* **Datenkatalog (§ 36 Abs 2; katalog_zwoelf):** zwölf Datenarten, nicht abschließend.
* **Verantwortliche und Kosten (§ 36 Abs 3, 4; verantwortliche_und_kosten):** Die Österreichische Gesundheitskasse ist Verantwortliche, der Familienlastenausgleichsfonds trägt Umsetzung, Wartung und Entwicklung.
* **Übermittlung und Verarbeitung (§§ 37, 37a; rechtslage_beispiele):** Vier Stellen sind zur Übermittlung verpflichtet, zwei zur Verarbeitung berechtigt, eine zur Weitergabe an den Bundeskanzler verpflichtet; für alle anderen Paarungen gibt der Text nichts her.
* **Löschung (§ 37b; loeschung_grenzen):** frühestens am 1. Jänner des achten Jahres nach der letzten Leistung, danach nur, wenn die Daten nicht mehr benötigt werden.

**Annahmen:** (1) Die Rechtslage der Stellen folgt dem Wortlaut; was dort nicht genannt wird, ist `nichtGeregelt`. (2) Die Frist des § 37b rechnet vom Ablauf des 31. Dezember des Jahres der letzten Leistung; sieben Jahre danach endet mit Ablauf des 31. Dezember des siebten Folgejahres, die Löschung ist ab dem folgenden 1. Jänner zulässig. (3) „Nicht mehr benötigt“ ist eine Wertung. (4) Der Datenschutz im Übrigen (DSGVO, Datenschutzgesetz) ist nicht Gegenstand.

## Mutationstest

`python3 tools/mutiere.py` (43 Mutanten, 40 übersetzbar, 40 getötet, 0 überlebt, 3 nicht übersetzbar). Keine Überlebenden. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p36/abs1: Einrichtung einer Datenbank (Organisationsnorm): keine Voraussetzung, Frist oder Ausnahme, die an einem Fall zu prüfen wäre; Zweck und Datenarten stehen in Abs 2.
* @nicht-modelliert p37/abs4/satz2: Verordnungsermächtigung (Bundesminister für Finanzen im Einvernehmen mit dem Bundeskanzler) zur Art und Weise der elektronischen Übermittlung; die Verordnung selbst ist nicht Teil des Gesetzes.
* @nicht-modelliert p37a/abs4/z1: Aufzählung der Statistikdaten für die Europäische Kommission (Anzahlen und Gesamtsumme der Auszahlungen); Berichtsinhalt ohne Voraussetzung oder Rechenregel, nur zitiert.
* @nicht-modelliert p37a/abs4/z2: Aufzählung der Statistikdaten bei Wohnort in einem anderen Mitgliedstaat, aufgeschlüsselt nach Zuständigkeit nach der Verordnung (EG) Nr. 883/2004; Berichtsinhalt, nur zitiert.
* Die DSGVO und das Datenschutzgesetz, die Einzelheiten der elektronischen Übermittlung und die Inhalte der Datenbank im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 36, 37, 37a, 37b KBGG | `katalog_zwoelf`, `rechtslage_beispiele`, `loeschung_grenzen`

namespace AustrianLawLean.KBGG.KinderbetreuungsgeldDatenbank

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Daten (§ 36) -/

/-- Die Arten von Daten, die § 36 Abs 2 „insbesondere“ nennt (Z 1 bis 12). -/
inductive Datenart where
  /-- Z 1: Namen, Titel, Anschrift, Telefonnummer und E-Mail-Adresse. -/
  | namenUndKontakt
  /-- Z 2: Geburtsdatum und Sozialversicherungsnummer. -/
  | geburtsdatumUndSozialversicherungsnummer
  /-- Z 3: Staatsangehörigkeit samt aufenthaltsrechtlichem Status bei nichtösterreichischer Staatsangehörigkeit. -/
  | staatsangehoerigkeitUndAufenthaltsstatus
  /-- Z 4: Familienstand und Geschlecht. -/
  | familienstandUndGeschlecht
  /-- Z 5: Beruf bzw. Tätigkeit. -/
  | berufOderTaetigkeit
  /-- Z 6: Firmenbuchnummern, Namen und Anschrift des Dienstgebers. -/
  | dienstgeber
  /-- Z 7: Anspruchs- und Berechnungsgrundlagen. -/
  | anspruchsUndBerechnungsgrundlagen
  /-- Z 8: Art, Umfang und Stand der Verfahren. -/
  | verfahren
  /-- Z 9: Bescheide. -/
  | bescheide
  /-- Z 10: Bankverbindung und Kontonummer. -/
  | bankverbindung
  /-- Z 11: Vertreter, Zahlungsempfänger sowie Art und Dauer der Vollmacht. -/
  | vertreterUndVollmacht
  /-- Z 12: Zahlungsbeträge. -/
  | zahlungsbetraege
  deriving DecidableEq, Repr

/-- Die zwölf Datenarten des § 36 Abs 2 in der Reihenfolge der Ziffern. Der Katalog gilt für die antragstellende Person, den zweiten
    Elternteil, den Partner, die Kinder und sonstige relevante Personen (Satz 1) und ist wegen „insbesondere“ nicht abschließend.
    @key p36/abs2/satz1
    @key p36/abs2/z1
    @key p36/abs2/z2
    @key p36/abs2/z3
    @key p36/abs2/z4
    @key p36/abs2/z5
    @key p36/abs2/z6
    @key p36/abs2/z7
    @key p36/abs2/z8
    @key p36/abs2/z9
    @key p36/abs2/z10
    @key p36/abs2/z11
    @key p36/abs2/z12 -/
def katalog : List Datenart :=
  [.namenUndKontakt, .geburtsdatumUndSozialversicherungsnummer, .staatsangehoerigkeitUndAufenthaltsstatus, .familienstandUndGeschlecht,
   .berufOderTaetigkeit, .dienstgeber, .anspruchsUndBerechnungsgrundlagen, .verfahren, .bescheide, .bankverbindung,
   .vertreterUndVollmacht, .zahlungsbetraege]

/-- Befund: Zwölf Datenarten, keine doppelt. -/
theorem katalog_zwoelf : katalog.length = 12 ∧ katalog.Nodup := by decide

/-- Eine Stelle, die mit der Datenbank zu tun hat. -/
inductive Stelle where
  | krankenversicherungstraeger
  | oesterreichischeGesundheitskasse
  | dachverband
  | abgabenbehoerde
  | bundeskanzler
  | familienlastenausgleichsfonds
  deriving DecidableEq, Repr

/-- § 36 Abs 3 KBGG: Die Österreichische Gesundheitskasse in ihrer Funktion als Kompetenzzentrum ist Verantwortliche nach Art 4 Z 7 DSGVO.
    @key p36/abs3 -/
def verantwortliche : Stelle := .oesterreichischeGesundheitskasse

/-- Die Arten von Kosten des Abs 4. -/
inductive Kostenart where
  | umsetzung
  | laufendeWartung
  | laufendeEntwicklung
  | sonstige
  deriving DecidableEq, Repr

/-- § 36 Abs 4 KBGG: Umsetzungskosten sowie Kosten für die laufende Wartung und Entwicklung trägt der Familienlastenausgleichsfonds.
    `none`: Abs 4 sagt über andere Kosten nichts.
    @key p36/abs4 -/
def kostentraeger : Kostenart → Option Stelle
  | .umsetzung => some .familienlastenausgleichsfonds
  | .laufendeWartung => some .familienlastenausgleichsfonds
  | .laufendeEntwicklung => some .familienlastenausgleichsfonds
  | .sonstige => none

/-- Befund: Die Verantwortliche und die Kostenträger. -/
theorem verantwortliche_und_kosten :
    verantwortliche = .oesterreichischeGesundheitskasse ∧ kostentraeger .umsetzung = some .familienlastenausgleichsfonds ∧
    kostentraeger .laufendeWartung = some .familienlastenausgleichsfonds ∧ kostentraeger .laufendeEntwicklung = some .familienlastenausgleichsfonds ∧
    kostentraeger .sonstige = none := by decide

/-! ## Übermittlung und Verarbeitung (§§ 37, 37a) -/

/-- Was eine Stelle mit der Datenbank tut. -/
inductive Taetigkeit where
  /-- Personenbezogene Daten (§ 36 Abs 2) elektronisch an die Datenbank übermitteln (§ 37). -/
  | anDatenbankUebermitteln
  /-- Personenbezogene Daten in der Datenbank beziehungsweise aus der Datenbank verarbeiten (§ 37a Abs 1 und 2). -/
  | inDatenbankVerarbeiten
  /-- Daten aus der Datenbank an den Bundeskanzler übermitteln, für die Statistik und zur Weiterleitung an die Europäische Kommission
      (§ 37a Abs 3 und 4). -/
  | anBundeskanzlerUebermitteln
  deriving DecidableEq, Repr

/-- Die Rechtslage einer Stelle in einer Tätigkeit. -/
inductive Rechtslage where
  | verpflichtet
  | berechtigt
  /-- Die Bestimmung nennt die Stelle für diese Tätigkeit nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- §§ 37 und 37a KBGG: Die Krankenversicherungsträger, die Österreichische Gesundheitskasse (Kompetenzzentrum und Verbindungsstelle),
    der Dachverband der Sozialversicherungsträger und die Abgabenbehörden sind verpflichtet, alle erforderlichen Daten elektronisch an die
    Datenbank zu übermitteln (§ 37 Abs 1 bis 4 Satz 1). Die Krankenversicherungsträger und die Österreichische Gesundheitskasse sind
    berechtigt, die erforderlichen Daten in der Datenbank beziehungsweise aus ihr zu verarbeiten (§ 37a Abs 1 und 2). Die Österreichische
    Gesundheitskasse hat dem Bundeskanzler Daten für die Statistik und zur Weiterleitung an die Kommission zu übermitteln (§ 37a Abs 3 und 4).
    Wen die Bestimmungen nicht nennen, für den sagen sie nichts (`nichtGeregelt`), nicht „verboten“.
    @key p37/abs1
    @key p37/abs2
    @key p37/abs3
    @key p37/abs4/satz1
    @key p37a/abs1
    @key p37a/abs2
    @key p37a/abs3
    @key p37a/abs4/satz1 -/
def rechtslage : Stelle → Taetigkeit → Rechtslage
  | .krankenversicherungstraeger, .anDatenbankUebermitteln => .verpflichtet
  | .oesterreichischeGesundheitskasse, .anDatenbankUebermitteln => .verpflichtet
  | .dachverband, .anDatenbankUebermitteln => .verpflichtet
  | .abgabenbehoerde, .anDatenbankUebermitteln => .verpflichtet
  | .krankenversicherungstraeger, .inDatenbankVerarbeiten => .berechtigt
  | .oesterreichischeGesundheitskasse, .inDatenbankVerarbeiten => .berechtigt
  | .oesterreichischeGesundheitskasse, .anBundeskanzlerUebermitteln => .verpflichtet
  | _, _ => .nichtGeregelt

/-- Befund: Die Beispiele der Verteilung; der Dachverband darf nach den §§ 37 und 37a nur übermitteln, nicht verarbeiten (der Text nennt
    ihn dort nicht), und der Bundeskanzler erhält Daten, ohne dass ihn die Bestimmung zu etwas verpflichtet. -/
theorem rechtslage_beispiele :
    rechtslage .krankenversicherungstraeger .anDatenbankUebermitteln = .verpflichtet ∧
    rechtslage .abgabenbehoerde .anDatenbankUebermitteln = .verpflichtet ∧
    rechtslage .dachverband .anDatenbankUebermitteln = .verpflichtet ∧
    rechtslage .oesterreichischeGesundheitskasse .anDatenbankUebermitteln = .verpflichtet ∧
    rechtslage .krankenversicherungstraeger .inDatenbankVerarbeiten = .berechtigt ∧
    rechtslage .oesterreichischeGesundheitskasse .inDatenbankVerarbeiten = .berechtigt ∧
    rechtslage .dachverband .inDatenbankVerarbeiten = .nichtGeregelt ∧
    rechtslage .abgabenbehoerde .inDatenbankVerarbeiten = .nichtGeregelt ∧
    rechtslage .oesterreichischeGesundheitskasse .anBundeskanzlerUebermitteln = .verpflichtet ∧
    rechtslage .krankenversicherungstraeger .anBundeskanzlerUebermitteln = .nichtGeregelt ∧
    rechtslage .bundeskanzler .anDatenbankUebermitteln = .nichtGeregelt := by decide

/-! ## Löschung (§ 37b) -/

/-- Ergebnis der Prüfung zur Löschung. -/
inductive Loeschung where
  /-- Die Daten sind zu löschen. -/
  | zuLoeschen
  /-- Die Mindestfrist von 7 Jahren ist noch nicht abgelaufen. -/
  | nochNichtZulaessig
  /-- Die Frist ist abgelaufen, die Daten werden aber noch benötigt. -/
  | nochBenoetigt
  /-- Die Frist ist abgelaufen; ob die Daten noch benötigt werden, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Der erste Tag, an dem die Löschung nach § 37b zulässig ist: der 1. Jänner des achten Jahres nach dem Jahr der letzten Leistung
    (7 Jahre nach Ablauf des Kalenderjahres, in dem eine Leistung zuletzt bezogen wurde). -/
def fruehestesLoeschdatum (letzteLeistungJahr : Nat) : Datum := ⟨letzteLeistungJahr + 8, 1, 1⟩

/-- § 37b KBGG: Die Österreichische Gesundheitskasse hat die Daten zu löschen, sobald sie nicht mehr benötigt werden (Wertung), frühestens
    jedoch 7 Jahre nach Ablauf des Kalenderjahres, in dem eine Leistung zuletzt bezogen wurde.
    @key p37b/t1 -/
def loeschung (letzteLeistungJahr : Nat) (heute : Datum) (benoetigt : Wertung) : Loeschung :=
  if Datum.le (fruehestesLoeschdatum letzteLeistungJahr) heute = false then .nochNichtZulaessig
  else
    match benoetigt with
    | .nein => .zuLoeschen
    | .ja => .nochBenoetigt
    | .offen => .offen

/-- Befund: Letzte Leistung im Jahr 2020: Am 31. Dezember 2027 ist die Löschung noch nicht zulässig, am 1. Jänner 2028 zulässig (beidseitiger
    Grenzfall); die Bedürfnis-Wertung wirkt erst danach, und ein feststehendes „noch nicht zulässig“ schlägt sie. -/
theorem loeschung_grenzen :
    loeschung 2020 ⟨2027, 12, 31⟩ .nein = .nochNichtZulaessig ∧ loeschung 2020 ⟨2027, 12, 31⟩ .offen = .nochNichtZulaessig ∧
    loeschung 2020 ⟨2028, 1, 1⟩ .nein = .zuLoeschen ∧ loeschung 2020 ⟨2028, 1, 1⟩ .ja = .nochBenoetigt ∧
    loeschung 2020 ⟨2028, 1, 1⟩ .offen = .offen ∧ loeschung 2020 ⟨2030, 6, 1⟩ .nein = .zuLoeschen := by decide

/-- Befund: Das früheste Löschdatum ist der 1. Jänner des achten Jahres danach. -/
theorem loeschdatum_beispiel :
    fruehestesLoeschdatum 2020 = ⟨2028, 1, 1⟩ ∧ fruehestesLoeschdatum 1999 = ⟨2007, 1, 1⟩ := by decide

end AustrianLawLean.KBGG.KinderbetreuungsgeldDatenbank
