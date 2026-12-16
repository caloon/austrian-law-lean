import AustrianLawLean.UStG.Steuersatz

/-!
# Vorsteuerabzug bei Reisekosten, nach Durchschnittssätzen und Erleichterungen bei der Aufteilung (§§ 13, 14, 15 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, UStG 1994 (Gesetzesnummer `10004873`): § 13 (`NOR40205148`), § 14 (`NOR40269913`), § 15 (`NOR12053214`).

Zitate:
* **§ 13 UStG 1994:**
  * § 13 Abs 1 Satz 1: „Für eine im Inland ausschließlich durch den Betrieb veranlaßte Reise kann der Unternehmer – unbeschadet der sonstigen Voraussetzungen für den Vorsteuerabzug nach § 12 die auf die Mehraufwendungen für Verpflegung entfallende abziehbare Vorsteuer nur aus den nach den einkommensteuerrechtlichen Vorschriften für die Gewinnermittlung festgesetzten Pauschbeträgen errechnen.“
  * § 13 Abs 1 Satz 2: „Bei Aufwendungen für Nächtigung (einschließlich Frühstück) kann die abziehbare Vorsteuer entweder aus den für die Gewinnermittlung festgesetzten Pauschbeträgen errechnet oder in tatsächlicher Höhe durch eine Rechnung nachgewiesen werden.“
  * § 13 Abs 1 Satz 3: „Aus den Pauschbeträgen ist die abziehbare Vorsteuer unter Anwendung des Steuersatzes nach § 10 Abs. 2 herauszurechnen.“
  * § 13 Abs 2 Satz 1: „Die Bestimmungen des Abs. 1 gelten sinngemäß, soweit ein Unternehmer einem Arbeitnehmer, dessen Einkünfte dem Steuerabzug vom Arbeitslohn im Inland unterliegen, aus Anlass einer Dienstreise im Inland oder einer Tätigkeit im Sinne des § 3 Abs. 1 Z 16b des Einkommensteuergesetzes 1988 im Inland die Mehraufwendungen für Verpflegung sowie die Aufwendungen für Nächtigung (einschließlich Frühstück) erstattet oder soweit der Unternehmer diese Aufwendungen unmittelbar selbst trägt.“
  * § 13 Abs 2 Satz 2: „Sowohl im Falle der Erstattung der Mehraufwendungen für Verpflegung an den Arbeitnehmer als auch im Falle der unmittelbaren Verrechnung der Aufwendungen für die Verpflegung an den Unternehmer kann die abziehbare Vorsteuer nur aus den Tagesgeldern, die nach den einkommensteuerrechtlichen Vorschriften nicht zu den Einkünften aus nichtselbständiger Arbeit gehören oder gemäß § 3 Abs. 1 Z 16b des Einkommensteuergesetzes 1988 steuerfrei sind, ermittelt werden.“
  * § 13 Abs 2 Satz 3: „Bei den Aufwendungen für Nächtigung (einschließlich Frühstück) kann die abziehbare Vorsteuer entweder aus den Nächtigungsgeldern, die nach den einkommensteuerrechtlichen Vorschriften nicht zu den Einkünften aus nichtselbständiger Arbeit gehören, errechnet oder in tatsächlicher Höhe durch eine Rechnung nachgewiesen werden.“
  * § 13 Abs 2 Satz 4: „Werden für Nächtigung (einschließlich Frühstück) die tatsächlichen Aufwendungen nachgewiesen, so können die Rechnungen auch auf den Namen der Person lauten, von der die Reise ausgeführt worden ist.“
  * § 13 Abs 3 Satz 1: „Unternehmer, die nicht der inländischen Einkommensbesteuerung unterliegen oder deren Arbeitnehmer im Inland nicht unter den Steuerabzug vom Arbeitslohn fallen, können aus Anlaß einer Geschäfts- oder Dienstreise nur jene Vorsteuerbeträge abziehen, die in einer Rechnung (§ 11) an sie gesondert ausgewiesen werden.“
  * § 13 Abs 3 Satz 2: „Im Falle der Mehraufwendungen für Verpflegung darf ein Vorsteuerabzug jedoch höchstens von den nach Abs. 1 und 2 als Tagesgeld festgesetzten Pauschbeträgen ermittelt werden.“
  * § 13 Abs 4 Satz 1: „Die nach den vorstehenden Absätzen errechneten Vorsteuerbeträge können nur abgezogen werden, wenn über die Reise ein Beleg ausgestellt wird, welcher über Zeit, Ziel und Zweck der Reise, die Person, von der die Reise ausgeführt worden ist, und über den Betrag Aufschluß gibt, aus dem die Vorsteuer errechnet wird.“
  * § 13 Abs 4 Satz 2: „Die Verpflichtung zur Ausstellung eines eigenen Beleges für Zwecke des Vorsteuerabzuges entfällt, wenn die erwähnten Angaben bereits aus den für die Erhebung der Einkommensteuer (Lohnsteuer) erforderlichen Unterlagen hervorgehen.“
* **§ 14 UStG 1994:**
  * § 14 Abs 1 Satz 1: „Unternehmer können die abziehbaren Vorsteuerbeträge wahlweise nach folgenden Durchschnittssätzen ermitteln:“
  * § 14 Abs 1 Z 1 Satz 1: „Unternehmer, bei denen die Voraussetzungen gemäß § 17 Abs. 2 Z 1 und 2 des Einkommensteuergesetzes 1988 für die Ermittlung der Betriebsausgaben mit einem Durchschnittssatz vorliegen, können die abziehbaren Vorsteuer beträge mit einem Durchschnittssatz von 1,8% des Gesamtumsatzes aus Tätigkeiten im Sinne des § 22 und § 23 des Einkommensteuergesetzes 1988 mit Ausnahme der Umsätze aus Hilfsgeschäften, höchstens jedoch mit einer abziehbaren Vorsteuer von 7 560 Euro, berechnen.“
  * § 14 Abs 1 Z 1 Satz 2: „Abweichend davon beträgt die abziehbare Vorsteuer für den Veranlagungszeitraum 2025 höchstens 5 760 Euro.“
  * § 14 Abs 1 Z 1 Satz 3: „Eine Ermittlung der abziehbaren Vorsteuer beträge mit dem Durchschnittssatz ist gesondert für jeden Betrieb möglich.“
  * § 14 Abs 1 Z 1 Satz 4: „Mit diesem Durchschnittssatz werden sämtliche Vorsteuern abgegolten, ausgenommen“
  * § 14 Abs 1 Z 1 lit a Satz 1: „Vorsteuerbeträge für Lieferungen von Wirtschaftsgütern des Anlagevermögens, die der Abnutzung unterliegen und deren Anschaffungskosten 1 100 Euro übersteigen, sowie für die Lieferung von Grundstücken des Anlagevermögens.“
  * § 14 Abs 1 Z 1 lit a Satz 2: „Diese Ausnahme gilt sinngemäß für die entrichtete Einfuhrumsatzsteuer für Einfuhren, die diesen Lieferungen entsprechen;“
  * § 14 Abs 1 Z 1 lit b: „Vorsteuerbeträge für sonstige Leistungen im Zusammenhang mit der Herstellung von abnutzbaren Wirtschaftsgütern des Anlagevermögens, deren Herstellungskosten 1 100 Euro übersteigen;“
  * § 14 Abs 1 Z 1 lit c Satz 1: „Vorsteuerbeträge für Lieferungen von Waren, Rohstoffen, Halberzeugnissen, Hilfsstoffen und Zutaten, die nach ihrer Art und ihrem betrieblichen Zweck in ein Wareneingangsbuch (§ 128 der Bundesabgabenordnung) einzutragen sind oder einzutragen wären, sowie Vorsteuerbeträge für Fremdlöhne, soweit diese unmittelbar in Leistungen eingehen, die den Betriebsgegenstand bilden.“
  * § 14 Abs 1 Z 1 lit c Satz 2: „Diese Ausnahme gilt sinngemäß für die entrichtete Einfuhrumsatzsteuer für Einfuhren, die diesen Lieferungen entsprechen.“
  * § 14 Abs 1 Z 1 Schlussteil: „Diese Vorsteuerbeträge sind bei Vorliegen der Voraussetzungen des § 12 zusätzlich abziehbar.“
  * § 14 Abs 1 Z 2 Satz 1: „Der Bundesminister für Finanzen kann weiters mit Verordnung für die Ermittlung der abziehbaren Vorsteuerbeträge Durchschnittssätze für Gruppen von Unternehmern aufstellen.“
  * § 14 Abs 1 Z 2 Satz 2: „Die Durchschnittssätze sind auf Grund von Erfahrungen über die wirtschaftlichen Verhältnisse bei der jeweiligen Gruppe von Unternehmern festzusetzen.“
  * § 14 Abs 2 Satz 1: „In der Verordnung gemäß Abs. 1 Z 2 werden bestimmt:“
  * § 14 Abs 2 Z 1: „Die Gruppe von Betrieben, für welche Durchschnittssätze anwendbar sind;“
  * § 14 Abs 2 Z 2 Satz 1: „die für die Ermittlung der Durchschnittssätze jeweils maßgebenden Merkmale.“
  * § 14 Abs 2 Z 2 Satz 2: „Als solche kommen insbesondere Art und Höhe der an den Betrieb ausgeführten Umsätze in Betracht;“
  * § 14 Abs 2 Z 3: „der Umfang, in dem Unternehmern, deren Vorsteuer nach diesen Durchschnittssätzen zu ermitteln ist, Erleichterungen in der Führung von Aufzeichnungen gewährt werden.“
  * § 14 Abs 3: „Die Durchschnittssätze gemäß Abs. 1 Z 2 müssen zu einer Vorsteuer führen, die nicht wesentlich von dem Betrag abweicht, der sich ohne Anwendung der Durchschnittssätze ergeben würde.“
  * § 14 Abs 4 Satz 1: „Unternehmer, bei denen die Voraussetzungen für eine Ermittlung des Vorsteuerabzuges nach Durchschnittssätzen gegeben sind, können bis zur Rechtskraft des Bescheides gegenüber dem Finanzamt schriftlich erklären, daß sie ihre abziehbaren Vorsteuerbeträge nach Durchschnittssätzen ermitteln.“
  * § 14 Abs 4 Satz 2: „Sowohl die Erklärung, die Vorsteuerbeträge nach Abs. 1 Z 1, als auch die Erklärung, die Vorsteuerbeträge nach Abs. 1 Z 2 zu ermitteln, bindet den Unternehmer mindestens für zwei Kalenderjahre.“
  * § 14 Abs 5 Satz 1: „Die Erklärung gemäß Abs. 4 kann nur mit Wirkung vom Beginn eines Kalenderjahres an widerrufen werden.“
  * § 14 Abs 5 Satz 2: „Der Widerruf ist bis zur Rechtskraft des dieses Kalenderjahr betreffenden Bescheides gegenüber dem Finanzamt schriftlich zu erklären.“
  * § 14 Abs 5 Satz 3: „Mit dem Widerruf kann der Unternehmer erklären,“
  * § 14 Abs 5 lit a Satz 1: „die Durchschnittssätze anstelle nach Abs. 1 Z 1 nach Abs. 1 Z 2 oder umgekehrt zu ermitteln.“
  * § 14 Abs 5 lit a Satz 2: „Diese Erklärung bindet den Unternehmer wieder für mindestens zwei Kalenderjahre;“
  * § 14 Abs 5 lit b Satz 1: „die Vorsteuerbeträge nach den allgemeinen Vorschriften zu ermitteln.“
  * § 14 Abs 5 lit b Satz 2: „Eine erneute Ermittlung des Vorsteuerabzuges nach Durchschnittssätzen ist frühestens nach Ablauf von fünf Kalenderjahren zulässig.“
* **§ 15 UStG 1994:**
  * § 15 Abs 1 Satz 1: „Bewirkt der Unternehmer Umsätze von Geldforderungen, die nach § 6 Abs. 1 Z 8 steuerfrei sind und bei denen mit der Vereinnahmung des Entgeltes zugleich das Entgelt für einen anderen, zum Vorsteuerabzug berechtigenden Umsatz des Unternehmers vereinnahmt wird, so müssen diese Umsätze bei der Aufteilung der Vorsteuerbeträge nach § 12 Abs. 5 in den Umsatzschlüssel nicht einbezogen werden.“
  * § 15 Abs 1 Satz 2: „Bei der Aufteilung der Vorsteuerbeträge nach § 12 Abs. 5 Z 2 sind in diesen Fällen nur jene Vorsteuerbeträge nicht abziehbar, die diesen Umsätzen ausschließlich zuzurechnen sind.“
  * § 15 Abs 2: „Die Erleichterung nach Abs. 1 gilt ferner für die nach § 6 Abs. 1 Z 8 steuerfreien verzinslichen Einlagen bei Kreditinstituten sowie für Lieferungen von gesetzlichen Zahlungsmitteln und inländischen amtlichen Wertzeichen, wenn diese Umsätze nur als Hilfsgeschäfte getätigt werden.“
  * § 15 Abs 3: „Bei der Aufteilung der Vorsteuerbeträge nach § 12 Abs. 5 Z 2 gilt die Erleichterung nach Abs. 1 auch für steuerfreie Umsätze nach § 6 Abs. 1 Z 9 lit. a, wenn sie vom Unternehmer nur als Hilfsgeschäfte bewirkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zum Vorsteuerabzug im Allgemeinen (§ 12) siehe `UStG.Vorsteuer`; die Rechnung (§ 11) regelt `UStG.Rechnung`; die Steuersätze (§ 10) `UStG.Steuersatz`.
Hier wird nichts davon neu modelliert, sondern nur an `Steuersatz.steuerAusBrutto` angeknüpft.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 über den Zwischenspeicher: OGH/Justiz „UStG 1994 §13“, „§14“ und „§15“, jeweils 0 Treffer. Das heißt nur, dass unter
diesen Normen im RIS (Justiz) nichts verzeichnet ist; ob Rechtsprechung die Bestimmungen anders zitiert, ist nicht geprüft. VwGH und VfGH
nicht abgefragt.

## Spannungen

Keine belegte Spannung. Offene Wortlautfragen:

**Wortlautfragen:**
* § 14 Abs 5 lit b Satz 2 („frühestens nach Ablauf von fünf Kalenderjahren“) sagt nicht, ab welchem Jahr die fünf Kalenderjahre zählen. Das Modell zählt ab dem Kalenderjahr, in dem der Widerruf wirkt (`erneutZulaessig`); eine andere Zählung (ab dem Jahr der Erklärung) ließe das Modell nicht zu.
* § 14 Abs 4 Satz 2 („mindestens für zwei Kalenderjahre“) nennt keinen Beginn; das Modell zählt ab dem Kalenderjahr der Erklärung (`widerrufZulaessig`).
* § 13 Abs 1 Satz 3 verlangt die Herausrechnung der Vorsteuer „unter Anwendung des Steuersatzes nach § 10 Abs. 2“; das Modell nimmt den dort genannten Satz von 10 % (`reisesatz`) und rechnet ihn aus dem Bruttobetrag heraus.

## Befunde

* **Verpflegung: Nur aus den Pauschbeträgen, Nächtigung wahlweise (`verpflegung_nur_pauschal`, `naechtigung_wahl`):** Die Vorsteuer aus dem Tagesgeld ergibt sich nur aus dem Pauschbetrag; für die Nächtigung kann der Unternehmer zwischen Pauschbetrag und Rechnung wählen.
* **Ohne Beleg kein Abzug (`ohne_beleg_kein_abzug`)** nach den Absätzen 1 bis 3.
* **Durchschnittssatz 1,8 %, höchstens 7 560 Euro, für 2025 höchstens 5 760 Euro (`hoechstbetrag_grenzen`, `hoechstbetrag_2025`).**
* **Anlagevermögen über 1 100 Euro Anschaffungskosten und Grundstücke sind zusätzlich abziehbar (`zusaetzlich_grenzen`), kleine Anschaffungen sind abgegolten.**
* **Bindung und Widerruf (`widerruf_nach_zwei_jahren`, `erneut_nach_fuenf_jahren`):** Der Widerruf wirkt frühestens nach zwei Kalenderjahren, ein erneuter Durchschnittssatz frühestens fünf Kalenderjahre nach Wirksamkeit des Widerrufs.
* **Aufteilung (§ 15): Die Erleichterung für Geldforderungen setzt voraus, dass zugleich das Entgelt eines anderen, zum Vorsteuerabzug berechtigenden Umsatzes vereinnahmt wird (`erleichterung_beispiele`);** bei Aufteilung nach § 12 Abs 5 Z 2 sind nur ausschließlich zuzurechnende Vorsteuern nicht abziehbar (`nichtAbziehbar_nur_ausschliessliche`).

**Annahmen:** Beträge in Cent, Sätze in Promille. Die Pauschbeträge (Tagesgeld, Nächtigungsgeld) sind Eingaben aus dem Einkommensteuerrecht (nicht modelliert). Der Umsatzschlüssel in `schluesselPromille` ist eine vereinfachende Darstellung des Verhältnisses nach § 12 Abs 5 Z 1, das nicht Gegenstand dieses Moduls ist.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 83 Mutanten, 70 gültig, 70 getötet, 0 überlebt, 13 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keine.
* Definitionen ohne gültigen Mutanten: `reisesatz` (nur ein Wert) und `naechtigungVorsteuer`; `reisesatz` wurde von Hand von `.zehn` auf `.dreizehn` mutiert und von `reise_beispiele` getötet.

## Nicht modelliert

* @nicht-modelliert p13/abs2/satz4: Rechnungen auf den Namen der reisenden Person: Formvorschrift zur Rechnung (§ 11), kein Rechenschritt; die Rechnung ist Eingabe.
* @nicht-modelliert p13/abs4/satz2: Entfall des eigenen Beleges, wenn die Angaben aus Unterlagen für Einkommensteuer oder Lohnsteuer hervorgehen: Ersatz für `belegVorhanden`, der als Eingabe das Vorhandensein ausdrückt.
* @nicht-modelliert p14/abs1/z2: Verordnungsermächtigung für Durchschnittssätze für Gruppen von Unternehmern; keine Verordnung im Modell.
* @nicht-modelliert p14/abs2: Inhalt der Verordnung nach Abs 1 Z 2 (Betriebsgruppen, Merkmale, Aufzeichnungserleichterungen): Verordnungsinhalt ohne Rechenschritt.
* @nicht-modelliert p14/abs3: Anforderung an die Verordnung, nicht wesentlich vom tatsächlichen Betrag abzuweichen: Vorgabe an den Verordnungsgeber.
* @nicht-modelliert p14/abs4/satz1: Die Erklärung gegenüber dem Finanzamt (schriftlich, bis zur Rechtskraft des Bescheides) ist Verfahrensrecht ohne Rechenschritt.
* @nicht-modelliert p14/abs5/satz2: Frist für den schriftlichen Widerruf (bis zur Rechtskraft des Bescheides): Verfahrensrecht.
* @nicht-modelliert p14/abs5/satz3: Einleitung der Wahlmöglichkeiten lit a und b (abgebildet in `widerrufZulaessig` und `erneutZulaessig`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 15 UStG 1994 | `verpflegung_nur_pauschal`, `naechtigung_wahl`, `verpflegung_gedeckelt`, `ohne_beleg_kein_abzug`, `hoechstbetrag_grenzen`

namespace AustrianLawLean.UStG.VorsteuerPauschalen

open AustrianLawLean.UStG.Steuersatz

/-! ## Reisekosten (§ 13) -/

/-- Der Steuersatz, aus dem die Vorsteuer aus den Pauschbeträgen herauszurechnen ist (§ 13 Abs 1 Satz 3: „Steuersatzes nach § 10 Abs. 2“, 10 %). -/
def reisesatz : Satz := .zehn

/-- Wie der Unternehmer die Vorsteuer für die Nächtigung nachweist (§ 13 Abs 1 Satz 2 und Abs 2 Satz 3). -/
inductive Naechtigung where
  /-- aus dem Pauschbetrag (Nächtigungsgeld) errechnet -/
  | pauschal
  /-- in tatsächlicher Höhe durch eine Rechnung nachgewiesen -/
  | tatsaechlich
  deriving DecidableEq, Repr

/-- Eine Reise mit den Angaben des § 13. -/
structure Reise where
  /-- Abs 1: Die Reise findet im Inland statt und ist ausschließlich durch den Betrieb veranlasst. -/
  inlandUndBetrieblich : Bool
  /-- Abs 3 Satz 1, erste Bedingung: Der Unternehmer unterliegt der inländischen Einkommensbesteuerung. -/
  inlaendischeEinkommensbesteuerung : Bool
  /-- Abs 3 Satz 1, zweite Bedingung: Die Arbeitnehmer des Unternehmers fallen im Inland unter den Steuerabzug vom Arbeitslohn. -/
  arbeitnehmerMitInlaendischemSteuerabzug : Bool
  /-- Pauschbetrag für Verpflegung (Tagesgeld) in Cent, brutto -/
  tagesgeldCent : Nat
  /-- Vorsteuer aus einer Rechnung für Verpflegung in Cent (nur für Abs 3 bedeutsam) -/
  verpflegungRechnungVorsteuerCent : Nat
  /-- Nächtigungsgeld in Cent, brutto -/
  naechtigungsgeldCent : Nat
  /-- Wahl bei der Nächtigung -/
  naechtigungWahl : Naechtigung
  /-- in einer Rechnung gesondert ausgewiesene Vorsteuer für Nächtigung (einschließlich Frühstück) in Cent -/
  naechtigungRechnungVorsteuerCent : Nat
  /-- Abs 4 Satz 1: Es wurde ein Beleg über Zeit, Ziel und Zweck der Reise, die Person und den Betrag ausgestellt (oder Satz 2: die Angaben ergeben
      sich aus den Unterlagen für Einkommensteuer oder Lohnsteuer). -/
  belegVorhanden : Bool

/-- Abs 3 Satz 1: Die Sonderregel gilt für Unternehmer, die nicht der inländischen Einkommensbesteuerung unterliegen **oder** deren Arbeitnehmer im Inland nicht unter den Steuerabzug
    vom Arbeitslohn fallen. Eine der beiden Bedingungen genügt. -/
def Reise.abs3Greift (r : Reise) : Bool := !r.inlaendischeEinkommensbesteuerung || !r.arbeitnehmerMitInlaendischemSteuerabzug

/-- Abs 1 Satz 1 und 3, Abs 3 Satz 2: Vorsteuer aus der Verpflegung: nur aus dem Pauschbetrag herausgerechnet; bei Unternehmern ohne
    inländische Einkommensbesteuerung höchstens aus dem Pauschbetrag, sonst aus der Rechnung.
    @key p13/abs1/satz1, p13/abs1/satz3, p13/abs2/satz1, p13/abs2/satz2, p13/abs3/satz2 -/
def verpflegungVorsteuer (r : Reise) : Nat :=
  if r.abs3Greift then min r.verpflegungRechnungVorsteuerCent (steuerAusBrutto reisesatz r.tagesgeldCent)
  else steuerAusBrutto reisesatz r.tagesgeldCent

/-- Abs 1 Satz 2, Abs 2 Satz 3, Abs 3 Satz 1: Vorsteuer aus der Nächtigung: wahlweise aus dem Pauschbetrag oder aus der Rechnung;
    bei Unternehmern ohne inländische Einkommensbesteuerung nur aus der Rechnung.
    @key p13/abs1/satz2, p13/abs2/satz3, p13/abs3/satz1 -/
def naechtigungVorsteuer (r : Reise) : Nat :=
  if r.abs3Greift then r.naechtigungRechnungVorsteuerCent
  else
    (match r.naechtigungWahl with
     | .pauschal => steuerAusBrutto reisesatz r.naechtigungsgeldCent
     | .tatsaechlich => r.naechtigungRechnungVorsteuerCent)

/-- Abs 4 Satz 1 und 2: Die errechneten Vorsteuerbeträge können nur bei vorhandenem Beleg abgezogen werden. `none`: keine Aussage
    für Reisen, die nicht im Inland stattfinden oder nicht ausschließlich betrieblich veranlasst sind (Abs 1).
    @key p13/abs4/satz1 -/
def reiseVorsteuer (r : Reise) : Option Nat :=
  if r.inlandUndBetrieblich then some (if r.belegVorhanden then verpflegungVorsteuer r + naechtigungVorsteuer r else 0) else none

/-- Beispiel: Inlandsreise mit Tagesgeld 30,00 Euro und Nächtigungsgeld 17,00 Euro, inländisch einkommensteuerpflichtig, mit Beleg. -/
def beispielReise : Reise where
  inlandUndBetrieblich := true
  inlaendischeEinkommensbesteuerung := true
  arbeitnehmerMitInlaendischemSteuerabzug := true
  tagesgeldCent := 3000
  verpflegungRechnungVorsteuerCent := 500
  naechtigungsgeldCent := 1700
  naechtigungWahl := .pauschal
  naechtigungRechnungVorsteuerCent := 3000
  belegVorhanden := true

/-- **Satz (Abs 1 Satz 1):** Bei inländischer Einkommensbesteuerung hängt die Verpflegungsvorsteuer nur vom Pauschbetrag ab, nicht von einer Rechnung. -/
theorem verpflegung_nur_pauschal (r : Reise) (h : r.abs3Greift = false) (v : Nat) :
    verpflegungVorsteuer { r with verpflegungRechnungVorsteuerCent := v } = verpflegungVorsteuer r := by
  obtain ⟨h1, h2⟩ : r.inlaendischeEinkommensbesteuerung = true ∧ r.arbeitnehmerMitInlaendischemSteuerabzug = true := by
    simpa [Reise.abs3Greift] using h
  simp [verpflegungVorsteuer, Reise.abs3Greift, h1, h2]

/-- **Satz (Abs 1 Satz 2):** Bei der Nächtigung zählt je nach Wahl der Pauschbetrag oder die Rechnung. -/
theorem naechtigung_wahl (r : Reise) (h : r.abs3Greift = false) :
    naechtigungVorsteuer { r with naechtigungWahl := .pauschal } = steuerAusBrutto reisesatz r.naechtigungsgeldCent ∧
    naechtigungVorsteuer { r with naechtigungWahl := .tatsaechlich } = r.naechtigungRechnungVorsteuerCent := by
  obtain ⟨h1, h2⟩ : r.inlaendischeEinkommensbesteuerung = true ∧ r.arbeitnehmerMitInlaendischemSteuerabzug = true := by
    simpa [Reise.abs3Greift] using h
  simp [naechtigungVorsteuer, Reise.abs3Greift, h1, h2]

/-- **Satz (Abs 3 Satz 2):** Ohne inländische Einkommensbesteuerung wird die Verpflegungsvorsteuer durch den Pauschbetrag gedeckelt. -/
theorem verpflegung_gedeckelt (r : Reise) (h : r.abs3Greift = true) :
    verpflegungVorsteuer r ≤ steuerAusBrutto reisesatz r.tagesgeldCent := by
  simp [verpflegungVorsteuer, h]
  exact Nat.min_le_right _ _

/-- **Satz (Abs 4):** Ohne Beleg gibt es bei einer Inlandsreise keinen Vorsteuerabzug. -/
theorem ohne_beleg_kein_abzug (r : Reise) (h1 : r.inlandUndBetrieblich = true) (h2 : r.belegVorhanden = false) :
    reiseVorsteuer r = some 0 := by
  simp [reiseVorsteuer, h1, h2]

/-- Nicht-Leerheit: Pauschal 30 Euro brutto zu 10 % sind 2,73 Euro Vorsteuer (abgerundetes Entgelt 27,27 Euro), Nächtigung pauschal 1,55 Euro,
    tatsächlich 30,00 Euro; ohne Einkommensbesteuerung nur nach Rechnung; Auslandsreisen ohne Aussage. -/
theorem reise_beispiele :
    reiseVorsteuer beispielReise = some (273 + 155) ∧
    reiseVorsteuer { beispielReise with naechtigungWahl := .tatsaechlich } = some (273 + 3000) ∧
    reiseVorsteuer { beispielReise with inlaendischeEinkommensbesteuerung := false } = some (273 + 3000) ∧
    reiseVorsteuer { beispielReise with arbeitnehmerMitInlaendischemSteuerabzug := false } = some (273 + 3000) ∧
    reiseVorsteuer { beispielReise with arbeitnehmerMitInlaendischemSteuerabzug := false, naechtigungWahl := .pauschal } = some (273 + 3000) ∧
    reiseVorsteuer { beispielReise with belegVorhanden := false } = some 0 ∧
    reiseVorsteuer { beispielReise with inlandUndBetrieblich := false } = none := by decide

/-! ## Durchschnittssätze (§ 14) -/

/-- Durchschnittssatz in Promille: 1,8 % des Gesamtumsatzes (§ 14 Abs 1 Z 1 Satz 1). -/
def durchschnittssatzPromille : Nat := 18

/-- Höchstbetrag der abziehbaren Vorsteuer in Cent: 7 560 Euro (Satz 1); für den Veranlagungszeitraum 2025 abweichend 5 760 Euro (Satz 2). Der Text nennt für frühere Jahre
    keinen Wert: vor 2025 `none`.
    @key p14/abs1/z1/satz2 -/
def hoechstbetragCent (jahr : Nat) : Option Nat := if jahr < 2025 then none else if jahr = 2025 then some 576000 else some 756000

/-- § 14 Abs 1 Z 1 Satz 1: Durchschnittssatz von 1,8 % des Gesamtumsatzes aus Tätigkeiten nach § 22 und § 23 EStG 1988 ohne Umsätze aus
    Hilfsgeschäften, höchstens der Höchstbetrag.
    @key p14/abs1/satz1, p14/abs1/z1/satz1 -/
def pauschaleVorsteuer (jahr gesamtumsatzCent hilfsgeschaefteCent : Nat) : Option Nat :=
  (hoechstbetragCent jahr).map (fun h => min ((gesamtumsatzCent - hilfsgeschaefteCent) * durchschnittssatzPromille / 1000) h)

/-- **Satz (Grenzen):** Der Höchstbetrag wird bei 420 000 Euro Umsatz (7 560 Euro) genau erreicht; ein Cent mehr ändert nichts; für 2025
    gilt 5 760 Euro bei 320 000 Euro Umsatz. -/
theorem hoechstbetrag_grenzen :
    pauschaleVorsteuer 2026 42000000 0 = some 756000 ∧ pauschaleVorsteuer 2026 42000100 0 = some 756000 ∧
    pauschaleVorsteuer 2026 41999999 0 = some 755999 ∧ pauschaleVorsteuer 2026 0 0 = some 0 ∧ pauschaleVorsteuer 2024 42000000 0 = none := by decide

/-- **Satz (2025):** Für das Jahr 2025 ist der Höchstbetrag niedriger. -/
theorem hoechstbetrag_2025 :
    pauschaleVorsteuer 2025 42000000 0 = some 576000 ∧ pauschaleVorsteuer 2025 32000000 0 = some 576000 ∧
    pauschaleVorsteuer 2025 31999999 0 = some 575999 := by decide

/-- **Satz:** Hilfsgeschäfte zählen nicht zum Gesamtumsatz. -/
theorem hilfsgeschaefte_zaehlen_nicht (j u : Nat) (h : 2025 ≤ j) : pauschaleVorsteuer j u u = some 0 := by
  have : ¬ j < 2025 := by omega
  by_cases h2 : j = 2025 <;> simp [pauschaleVorsteuer, hoechstbetragCent, this, h2]

/-- Schwellenbetrag in Cent für Anlagevermögen: 1 100 Euro (§ 14 Abs 1 Z 1 lit a und b: „1 100 Euro übersteigen“). -/
def anlagenGrenzeCent : Nat := 110000

/-- Art eines Bezugs, für den der Durchschnittssatz gilt. -/
inductive Bezugsart where
  /-- lit a Satz 1: Lieferung eines abnutzbaren Wirtschaftsgutes des Anlagevermögens mit Anschaffungskosten in Cent -/
  | abnutzbareAnlage (anschaffungskostenCent : Nat)
  /-- lit a Satz 1: Lieferung von Grundstücken des Anlagevermögens -/
  | grundstueckAnlage
  /-- lit b: sonstige Leistung im Zusammenhang mit der Herstellung eines abnutzbaren Wirtschaftsgutes des Anlagevermögens mit
      Herstellungskosten in Cent -/
  | herstellungAnlage (herstellungskostenCent : Nat)
  /-- lit c: Waren, Rohstoffe, Halberzeugnisse, Hilfsstoffe, Zutaten und Fremdlöhne -/
  | warenFremdloehne
  /-- jeder andere Bezug -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Z 1 Satz 4, lit a bis c und Schlussteil: Mit dem Durchschnittssatz werden sämtliche Vorsteuern abgegolten, ausgenommen die der
    lit a bis c; diese sind bei Vorliegen der Voraussetzungen des § 12 zusätzlich abziehbar (`true`). `false`: durch den Durchschnittssatz
    abgegolten. Die Einfuhrumsatzsteuer für entsprechende Einfuhren ist sinngemäß ebenso zu behandeln (lit a Satz 2, lit c Satz 2).
    @key p14/abs1/z1/satz4, p14/abs1/z1/lita, p14/abs1/z1/litb, p14/abs1/z1/litc, p14/abs1/z1/s1 -/
def zusaetzlichAbziehbar : Bezugsart → Bool
  | .abnutzbareAnlage k => decide (anlagenGrenzeCent < k)
  | .grundstueckAnlage => true
  | .herstellungAnlage k => decide (anlagenGrenzeCent < k)
  | .warenFremdloehne => true
  | .sonstiger => false

/-- **Satz (Grenzen):** 1 100 Euro Anschaffungs- oder Herstellungskosten sind noch abgegolten, 1 100,01 Euro zusätzlich abziehbar. -/
theorem zusaetzlich_grenzen :
    zusaetzlichAbziehbar (.abnutzbareAnlage 110000) = false ∧ zusaetzlichAbziehbar (.abnutzbareAnlage 110001) = true ∧
    zusaetzlichAbziehbar (.herstellungAnlage 110000) = false ∧ zusaetzlichAbziehbar (.herstellungAnlage 110001) = true := by decide

/-- Nicht-Leerheit: Grundstücke und Waren zusätzlich, alles andere abgegolten. -/
theorem zusaetzlich_beispiele :
    zusaetzlichAbziehbar .grundstueckAnlage = true ∧ zusaetzlichAbziehbar .warenFremdloehne = true ∧ zusaetzlichAbziehbar .sonstiger = false := by decide

/-- § 14 Abs 1 Z 1 Satz 3: Die Ermittlung mit dem Durchschnittssatz ist gesondert für jeden Betrieb möglich; die Voraussetzungen nach
    § 17 Abs 2 Z 1 und 2 EStG 1988 gelten für den jeweiligen Betrieb.
    @key p14/abs1/z1/satz3 -/
def durchschnittssatzFuerBetrieb (voraussetzungenEStG17 : Bool) (jahr gesamtumsatzCent hilfsgeschaefteCent : Nat) : Option Nat :=
  if voraussetzungenEStG17 then pauschaleVorsteuer jahr gesamtumsatzCent hilfsgeschaefteCent else none

/-- § 14 Abs 4 Satz 2 und Abs 5 Satz 1: Die Erklärung bindet mindestens für zwei Kalenderjahre; der Widerruf kann nur mit Wirkung vom Beginn
    eines Kalenderjahres an erfolgen. Ob ein Widerruf mit Wirkung ab `wirkungsjahr` zulässig ist, wenn die Erklärung für `erklaerungsjahr` galt.
    @key p14/abs4/satz2, p14/abs5/satz1 -/
def widerrufZulaessig (erklaerungsjahr wirkungsjahr : Nat) (wirkungAmJahresbeginn : Bool) : Bool :=
  wirkungAmJahresbeginn && decide (erklaerungsjahr + 2 ≤ wirkungsjahr)

/-- § 14 Abs 5 lit a Satz 2: Der Wechsel zwischen Z 1 und Z 2 bindet wieder für mindestens zwei Kalenderjahre.
    @key p14/abs5/lita -/
def wechselZulaessig (erklaerungsjahr wirkungsjahr : Nat) (wirkungAmJahresbeginn : Bool) : Bool :=
  widerrufZulaessig erklaerungsjahr wirkungsjahr wirkungAmJahresbeginn

/-- § 14 Abs 5 lit b Satz 2: Nach dem Widerruf zugunsten der allgemeinen Vorschriften ist eine erneute Ermittlung nach Durchschnittssätzen frühestens
    nach Ablauf von fünf Kalenderjahren zulässig (Zählung ab dem Kalenderjahr, in dem der Widerruf wirkt).
    @key p14/abs5/litb -/
def erneutZulaessig (widerrufWirkungsjahr jahr : Nat) : Bool := decide (widerrufWirkungsjahr + 5 ≤ jahr)

/-- **Satz (Grenzen):** Mit einer Erklärung für 2026 ist ein Widerruf mit Wirkung ab 2027 nicht, ab 2028 zulässig; nie ohne Wirkung zum
    Jahresbeginn. -/
theorem widerruf_nach_zwei_jahren :
    widerrufZulaessig 2026 2027 true = false ∧ widerrufZulaessig 2026 2028 true = true ∧ widerrufZulaessig 2026 2028 false = false := by decide

/-- **Satz (Grenzen):** Nach Wirksamkeit des Widerrufs 2028 ist die erneute Ermittlung ab 2033 zulässig, 2032 nicht. -/
theorem erneut_nach_fuenf_jahren : erneutZulaessig 2028 2032 = false ∧ erneutZulaessig 2028 2033 = true := by decide

/-- Nicht-Leerheit: Voraussetzungen des § 17 EStG 1988 erfüllt oder nicht; Wechsel. -/
theorem durchschnitt_beispiele :
    durchschnittssatzFuerBetrieb true 2026 10000000 0 = some 180000 ∧ durchschnittssatzFuerBetrieb false 2026 10000000 0 = none ∧
    wechselZulaessig 2026 2028 true = true ∧ wechselZulaessig 2026 2027 true = false := by decide

/-! ## Erleichterungen bei der Aufteilung (§ 15) -/

/-- Welche steuerfreien Umsätze für die Erleichterung in Frage kommen. -/
inductive Erleichterungsumsatz where
  /-- Abs 1: Umsätze von Geldforderungen nach § 6 Abs 1 Z 8, bei deren Vereinnahmung zugleich das Entgelt eines anderen, zum Vorsteuerabzug
      berechtigenden Umsatzes vereinnahmt wird -/
  | geldforderungMitSammelentgelt
  /-- Abs 2: verzinsliche Einlagen bei Kreditinstituten -/
  | verzinslicheEinlage
  /-- Abs 2: Lieferungen gesetzlicher Zahlungsmittel und inländischer amtlicher Wertzeichen -/
  | zahlungsmittelWertzeichen
  /-- Abs 3: steuerfreie Umsätze nach § 6 Abs 1 Z 9 lit a (Grundstücke) -/
  | grundstueckslieferung
  deriving DecidableEq, Repr

/-- § 15 Abs 1 bis 3: Gilt die Erleichterung (Umsatz muss nicht in den Umsatzschlüssel einbezogen werden)? Abs 1: Geldforderungen mit zugleich
    vereinnahmtem Entgelt eines anderen Umsatzes; Abs 2: Einlagen und Lieferungen von Zahlungsmitteln und Wertzeichen, wenn sie nur als
    Hilfsgeschäfte getätigt werden; Abs 3: Grundstücksumsätze als Hilfsgeschäfte, nur bei Aufteilung nach § 12 Abs 5 Z 2.
    @key p15/abs1/satz1, p15/abs2, p15/abs3 -/
def erleichterung (u : Erleichterungsumsatz) (zugleichEntgeltAndererUmsatz nurHilfsgeschaeft aufteilungNachZ2 : Bool) : Bool :=
  match u with
  | .geldforderungMitSammelentgelt => zugleichEntgeltAndererUmsatz
  | .verzinslicheEinlage => nurHilfsgeschaeft
  | .zahlungsmittelWertzeichen => nurHilfsgeschaeft
  | .grundstueckslieferung => nurHilfsgeschaeft && aufteilungNachZ2

/-- Nicht-Leerheit: jede Umsatzart mit und ohne ihre Voraussetzung. -/
theorem erleichterung_beispiele :
    erleichterung .geldforderungMitSammelentgelt true false false = true ∧ erleichterung .geldforderungMitSammelentgelt false true true = false ∧
    erleichterung .verzinslicheEinlage false true false = true ∧ erleichterung .verzinslicheEinlage false false true = false ∧
    erleichterung .zahlungsmittelWertzeichen false true false = true ∧ erleichterung .zahlungsmittelWertzeichen true false true = false ∧
    erleichterung .grundstueckslieferung false true true = true ∧ erleichterung .grundstueckslieferung false true false = false ∧
    erleichterung .grundstueckslieferung false false true = false := by decide

/-- Die Umsätze des Unternehmers in Cent für die Darstellung des Umsatzschlüssels (vereinfacht nach dem Verhältnis nach § 12 Abs 5 Z 1). -/
structure Umsaetze where
  /-- zum Vorsteuerabzug berechtigende Umsätze -/
  abzugsberechtigt : Nat
  /-- den Vorsteuerabzug ausschließende Umsätze -/
  ausschliessend : Nat
  /-- Umsätze, für die die Erleichterung nach Abs 1 bis 3 gilt -/
  erleichtert : Nat

/-- Abs 1 Satz 1: Der Anteil der abzugsberechtigten Umsätze in Promille; die erleichterten Umsätze werden nur einbezogen, wenn der Unternehmer sie einbezieht
    („müssen … nicht einbezogen werden“).
    @key p15/abs1/satz1 -/
def schluesselPromille (u : Umsaetze) (erleichterteEinbeziehen : Bool) : Option Nat :=
  let nenner := u.abzugsberechtigt + u.ausschliessend + (if erleichterteEinbeziehen then u.erleichtert else 0)
  if nenner = 0 then none else some (u.abzugsberechtigt * 1000 / nenner)

/-- **Satz:** Wer die erleichterten Umsätze nicht einbezieht (Abs 1: sie brauchen nicht einbezogen zu werden), erhält einen mindestens ebenso hohen Anteil abziehbarer Vorsteuer wie jemand, der sie einbezieht. -/
theorem nicht_einbeziehen_nie_schlechter (u : Umsaetze) (a b : Nat)
    (ha : schluesselPromille u true = some a) (hb : schluesselPromille u false = some b) : a ≤ b := by
  unfold schluesselPromille at ha hb
  simp only [ite_true, ite_false, Bool.false_eq_true, Nat.add_zero] at ha hb
  by_cases h1 : u.abzugsberechtigt + u.ausschliessend = 0
  · simp [h1] at hb
  · have h0 : ¬ (u.abzugsberechtigt + u.ausschliessend + u.erleichtert = 0) := by omega
    simp only [h0, h1, ite_false, Option.some.injEq] at ha hb
    subst ha; subst hb
    exact Nat.div_le_div_left (by omega) (by omega)

/-- Nicht-Leerheit: 600 abzugsberechtigt, 200 ausschließend, 200 erleichtert: mit Einbeziehung 600 Promille, ohne 750 Promille; ohne jeden Umsatz gibt es keinen Schlüssel. -/
theorem schluessel_beispiel :
    schluesselPromille ⟨600, 200, 200⟩ true = some 600 ∧ schluesselPromille ⟨600, 200, 200⟩ false = some 750 ∧
    schluesselPromille ⟨0, 0, 0⟩ true = none ∧ schluesselPromille ⟨1, 0, 0⟩ true = some 1000 ∧ schluesselPromille ⟨1, 2, 0⟩ false = some 333 := by decide

/-- § 15 Abs 1 Satz 2: Bei der Aufteilung nach § 12 Abs 5 Z 2 sind in diesen Fällen nur jene Vorsteuerbeträge nicht abziehbar, die diesen Umsätzen
    ausschließlich zuzurechnen sind. Die Liste enthält je Vorsteuer den Betrag in Cent und ob er den Umsätzen ausschließlich zuzurechnen ist.
    @key p15/abs1/satz2 -/
def nichtAbziehbar (vorsteuern : List (Nat × Bool)) : Nat :=
  (vorsteuern.filter (fun p => p.2)).foldl (fun a p => a + p.1) 0

/-- **Satz:** Nicht ausschließlich zuzurechnende Vorsteuern sind abziehbar. -/
theorem nichtAbziehbar_nur_ausschliessliche :
    nichtAbziehbar [(100, true), (50, false), (30, true)] = 130 ∧ nichtAbziehbar [(50, false)] = 0 ∧ nichtAbziehbar [] = 0 := by decide

end AustrianLawLean.UStG.VorsteuerPauschalen
