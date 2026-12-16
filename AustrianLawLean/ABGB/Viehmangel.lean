import AustrianLawLean.Grundlagen.Wertung

/-!
# Viehmängel: Vermutung, Obliegenheiten, Beweislast und gerichtlicher Verkauf (§§ 925, 926, 927, 932a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 925 (`NOR12018650`), § 926 (`NOR12018651`), § 927 (`NOR12018652`), § 932a (`NOR12018658`). Die in § 925 genannte Verordnung ist nicht Teil dieses Modells; ihre Inhalte sind Eingaben.

Zitate:
* **§ 925 ABGB:** „Durch Verordnung wird bestimmt, inwiefern die Vermutung eintritt, daß ein Tier schon vor der Übergabe krank gewesen ist, wenn innerhalb bestimmter Fristen gewisse Krankheiten und Mängel hervorkommen.“
* **§ 926 ABGB:** „Von der rechtlichen Vermutung, daß der Mangel schon vor der Übergabe des Tieres vorhanden war, kann aber der Übernehmer nur dann Gebrauch machen, wenn dem Übergeber oder in dessen Abwesenheit dem Gemeindevorsteher sogleich von dem bemerkten Fehler Nachricht gibt oder das Tier durch einen Sachverständigen untersuchen läßt oder die gerichtliche Beweisaufnahme zur Sicherung des Beweises beantragt.“
* **§ 927 ABGB:** „Vernachlässigt der Übernehmer diese Vorsicht, so liegt ihm der Beweis ob, daß das Tier schon vor der Übergabe mangelhaft war. Immer steht aber auch dem Übergeber der Beweis offen, daß der gerügte Mangel erst nach der Übergabe eingetreten sei.“
* **§ 932a ABGB:** „Während des Rechtsstreites über die Aufhebung des Vertrages wegen eines Viehmangels hat das Gericht auf Antrag einer der Parteien, sobald die Besichtigung nicht mehr erforderlich ist, durch einstweilige Verfügung den gerichtlichen Verkauf des Tieres und die gerichtliche Hinterlegung des Erlöses anzuordnen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §925"` (6 Treffer, alle gelesen), `"ABGB §926"` (0 Treffer), `"ABGB §927"` (1 Treffer, gelesen), `"ABGB §932a"` (5 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu diesen Vorschriften sind alt und klein; mehrere haben einen einzigen Beleg.
* **§ 925, OGH RS0008910** (`ECLI:AT:OGH0002:1982:RS0008910`, 6 Entscheidungen, zuletzt 2017): Auch Ausnahmevorschriften, wie die zu § 925 ergangene Verordnung, dürften analog angewendet werden, wenn die Voraussetzungen für den Ähnlichkeitsschluss gegeben sind, insbesondere der Rahmen der engeren Ratio der Ausnahmeregel eingehalten wird; im entschiedenen Fall keine Anwendung auf verdorbenes Fleisch. Das Modell führt die Verordnung als Eingabe (`inVerordnung`) und lässt die Analogie außerhalb.
* **§ 925, OGH RS0122194** (`ECLI:AT:OGH0002:2007:RS0122194`, 1 Entscheidung, 2007): Ob bei einer nicht unter § 925 fallenden Krankheit eines Sportpferds die Vermutung nach § 924 zweiter Satz eingreift, sei nach dem konkreten Zeitpunkt des Hervorkommens und der Art und Wurzel der Erkrankung zu beurteilen. Der Satz betrifft § 924 und wird nicht modelliert.
* **§ 925, OGH RS0024172, RS0024011, RS0018573, RS0024013** (je gelesen): Trächtigkeit einer Kuh als Viehmangel mit Beginn der Gewährleistungsfrist bei sicherem Erkennen (RS0024172, `ECLI:AT:OGH0002:1935:RS0024172`, 5 Entscheidungen, zuletzt 2021), Euterfehler (RS0024011), Viren bei Kälbern (RS0018573), Beweislast bei Dämpfigkeit eines Pferdes (RS0024013, ohne Wortlaut im Rechtssatz; zugleich der einzige Treffer zu § 927). Nicht modelliert.
* **§ 932a, OGH RS0024230** (`ECLI:AT:OGH0002:1958:RS0024230`, 1 Entscheidung, 1958): Einstweilige Verfügung im Viehmängelprozess durch Verkauf des Tieres, Hinweis zum Gesetzeswortlaut »Sobald die Besichtigung nicht mehr erforderlich ist«. Der Rechtssatz enthält keine weitere Aussage zu dieser Wendung; das Modell führt sie als Wertung (`besichtigungErforderlich`).
* **§ 932a, OGH RS0024233** (`ECLI:AT:OGH0002:1930:RS0024233`, 1 Entscheidung, 1930): »Das Recht auf einstweilige Verfügung durch gerichtlichen Verkauf des Tieres und gerichtliche Hinterlegung des Erlöses ist nicht auf die Viehmängelklagen der §§ 925, 926 ABGB beschränkt.« Welche anderen Klagen gemeint sind, sagt der Rechtssatz nicht; das Modell fragt nur nach dem Rechtsstreit über die Aufhebung wegen eines Viehmangels.
* **§ 932a, OGH RS0018727** (`ECLI:AT:OGH0002:1978:RS0018727`, 1 Entscheidung, 1978) und **RS0024226** (`ECLI:AT:OGH0002:1962:RS0024226`, 1 Entscheidung, 1962): zum Begriff des Viehs: Reit- und Springpferde seien zum Unterschied von Zug- und Lastpferden nicht als übliches Zubehör einer Landwirtschaft und Gegenstand des Viehhandels im landläufigen Sinn anzusehen; Chinchilla sei kein Vieh. Das Modell führt das Vieh als Wertung (`istVieh`). **RS0025991** (`ECLI:AT:OGH0002:1923:RS0025991`, 1 Entscheidung, 1923): Zur Anwendung des § 932a, ohne Wortlaut. Nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung. Wortlautfragen, nicht als Spannung geführt:
* § 926 verlangt, dass der Übernehmer „sogleich“ von dem bemerkten Fehler Nachricht gibt; ob „sogleich“ auch für die Untersuchung und den Antrag auf Beweisaufnahme gilt, sagt der Satz nicht (die Wendung steht vor der ersten Alternative). Das Modell führt beide Lesarten (`LesartSogleich`, `lesarten_sogleich_weichen_nur_ab`); eine Rechtsprechung dazu gibt es nach der Abfrage nicht (0 Treffer zu § 926).
* § 926 beginnt mit „kann … nur dann Gebrauch machen, wenn dem Übergeber … Nachricht gibt“; die Satzstellung ist unvollständig (das Subjekt fehlt). Das Modell liest sie als Vorschrift über die Obliegenheiten des Übernehmers (Annahme 3).
* § 927 sagt „diese Vorsicht“; das Modell versteht darunter die drei Alternativen des § 926 (Annahme 4).

## Befunde

* **§ 925: Die Vermutung, dass das Tier schon vor der Übergabe krank war, tritt nur ein, soweit die Verordnung die Krankheit oder den Mangel nennt und er innerhalb der bestimmten Frist hervorkommt (`vermutung_gdw`, `vermutung_ohne_verordnung`, `vermutung_frist`).**
* **§ 926: Der Übernehmer kann die Vermutung nur nutzen, wenn er sogleich Nachricht gibt (dem Übergeber, in dessen Abwesenheit dem Gemeindevorsteher) oder untersuchen lässt oder die gerichtliche Beweisaufnahme beantragt (`nachricht_genuegt`, `abwesenheit_gemeindevorsteher`, `ohne_vorsicht_nicht_nutzbar`, `lesarten_sogleich_weichen_nur_ab`, `sogleich_beispiele`).**
* **§ 927: Vernachlässigt der Übernehmer die Vorsicht, trifft ihn die Beweislast für den Mangel vor der Übergabe; dem Übergeber steht der Gegenbeweis immer offen (`beweislast_uebernehmer`, `gegenbeweis_immer`, `beweislast_ohne_vorsicht`).**
* **§ 932a: Im Rechtsstreit über die Aufhebung wegen eines Viehmangels hat das Gericht auf Antrag den gerichtlichen Verkauf und die Hinterlegung des Erlöses anzuordnen, sobald die Besichtigung nicht mehr erforderlich ist; sonst trifft die Norm keine Anordnung (`anordnung_voraussetzungen`, `besichtigung_erforderlich_noch_nicht`, `ohne_antrag_nicht_erfasst`, `kein_vieh_nicht_erfasst`, `anordnung_beispiele`).**

**Annahmen:** (1) Ob die Krankheit oder der Mangel in der Verordnung genannt ist, ob er innerhalb der Frist hervorkam, ob Nachricht gegeben, untersucht oder die Beweisaufnahme beantragt wurde und sogleich, ob die Besichtigung noch erforderlich ist, ob es sich um Vieh handelt und ob ein Rechtsstreit über die Aufhebung wegen Viehmangels läuft, sind Wertungen (`ja`, `nein`, `offen`). (2) Ob der Übergeber abwesend war, und ob ein Antrag gestellt ist, sind Eingaben. (3) Die Satzstellung des § 926 (fehlendes Subjekt) wird als Obliegenheit des Übernehmers gelesen. (4) „diese Vorsicht“ in § 927 sind die drei Alternativen des § 926. (5) Die Nutzbarkeit der Vermutung nach § 926 wird nur aus den genannten Handlungen gerechnet; weitere Voraussetzungen (etwa die Verordnung) sind getrennt (§ 925). (6) `nichtErfasst` heißt nur: Die Norm trifft keine Anordnung.

## Nicht modelliert

* § 925: Inhalt und Fristen der Verordnung, die analoge Anwendung (RS0008910), die Vermutung nach § 924 (RS0122194), Einzelfälle von Viehmängeln (RS0024172, RS0024011, RS0018573).
* § 926: Der Beweis der Nachricht, die Eignung des Sachverständigen, die Voraussetzungen der gerichtlichen Beweisaufnahme.
* § 927: Die Beweislast im Einzelfall (RS0024013, ohne Wortlaut), die Beweiswürdigung.
* § 932a: Das Verfahren der einstweiligen Verfügung, die Verwertung und Hinterlegung, die Einzelfälle zum Begriff Vieh (RS0018727, RS0024226), das Verhältnis zu anderen Klagen (RS0024233, RS0025991).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 925, 926, 927, 932a ABGB, OGH RS0008910, RS0024233, RS0018727 | `vermutung_gdw`, `lesarten_sogleich_weichen_nur_ab`, `beweislast_ohne_vorsicht`, `anordnung_voraussetzungen`

namespace AustrianLawLean.ABGB.Viehmangel

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Vermutung (§ 925 ABGB) -/

/-- § 925: Die Vermutung, dass das Tier schon vor der Übergabe krank war, tritt ein, wenn die Krankheit oder der Mangel in der Verordnung genannt ist (`inVerordnung`) und innerhalb der bestimmten Frist hervorkommt (`innerhalbFrist`). -/
def vermutung925 (inVerordnung innerhalbFrist : Wertung) : Wertung := inVerordnung.und innerhalbFrist

/-! ## Obliegenheiten des Übernehmers (§ 926 ABGB) -/

/-- Lesart zu „sogleich“ in § 926: nur bei der Nachricht oder bei allen Alternativen. -/
inductive LesartSogleich where
  | nurNachricht
  | alleAlternativen
  deriving DecidableEq, Repr

/-- Die Handlungen des Übernehmers. -/
structure Vorsicht where
  /-- Nachricht an den Übergeber, in dessen Abwesenheit an den Gemeindevorsteher. -/
  nachricht : Wertung
  /-- Untersuchung durch einen Sachverständigen. -/
  untersuchung : Wertung
  /-- Antrag auf gerichtliche Beweisaufnahme zur Sicherung des Beweises. -/
  beweisaufnahme : Wertung
  /-- Das geschah sogleich. -/
  sogleich : Wertung
  deriving DecidableEq, Repr

/-- Die Nachricht: bei Anwesenheit des Übergebers an ihn, in dessen Abwesenheit an den Gemeindevorsteher. -/
def nachrichtGenuegt (uebergeberAbwesend : Bool) (anUebergeber anGemeindevorsteher : Wertung) : Wertung :=
  if uebergeberAbwesend then anGemeindevorsteher else anUebergeber

/-- § 926: Kann der Übernehmer von der Vermutung Gebrauch machen? Nur, wenn er sogleich Nachricht gibt oder untersucht oder die Beweisaufnahme beantragt. -/
def vermutungNutzbar926 (l : LesartSogleich) (v : Vorsicht) : Wertung :=
  match l with
  | .nurNachricht => (v.nachricht.und v.sogleich).oder (v.untersuchung.oder v.beweisaufnahme)
  | .alleAlternativen => (v.nachricht.oder (v.untersuchung.oder v.beweisaufnahme)).und v.sogleich

/-- **Befund (§ 925):** Die Vermutung tritt genau dann (feststehend) ein, wenn die Verordnung den Fall nennt und die Frist eingehalten ist. -/
theorem vermutung_gdw (a b : Wertung) : vermutung925 a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [vermutung925, Wertung.und]

/-- **Befund (§ 925):** Nennt die Verordnung die Krankheit oder den Mangel nicht, tritt die Vermutung nach § 925 nicht ein. -/
theorem vermutung_ohne_verordnung (b : Wertung) : vermutung925 .nein b = .nein := by
  simp [vermutung925, Wertung.und]

/-- **Befund (§ 925):** Kommt der Mangel erst nach der Frist hervor, tritt sie nicht ein. -/
theorem vermutung_frist (a : Wertung) : vermutung925 a .nein = .nein := by
  cases a <;> simp [vermutung925, Wertung.und]

/-- **Befund (§ 926):** Die Nachricht an den Übergeber, in dessen Abwesenheit an den Gemeindevorsteher, genügt; ohne Abwesenheit zählt nur die Nachricht an den Übergeber. -/
theorem abwesenheit_gemeindevorsteher :
    nachrichtGenuegt true .nein .ja = .ja ∧ nachrichtGenuegt false .nein .ja = .nein ∧ nachrichtGenuegt false .ja .nein = .ja := by
  decide

/-- **Befund (§ 926):** Sogleich Nachricht gibt dem Übernehmer die Vermutung (in beiden Lesarten, auch mit offenen weiteren Handlungen). -/
theorem nachricht_genuegt (l : LesartSogleich) (u b : Wertung) :
    vermutungNutzbar926 l ⟨.ja, u, b, .ja⟩ = .ja := by
  cases l <;> cases u <;> cases b <;> simp [vermutungNutzbar926, Wertung.und, Wertung.oder]

/-- **Befund (§ 926):** Hat der Übernehmer nichts davon getan, kann er von der Vermutung nicht Gebrauch machen, gleich wie „sogleich“ steht. -/
theorem ohne_vorsicht_nicht_nutzbar (l : LesartSogleich) (s : Wertung) :
    vermutungNutzbar926 l ⟨.nein, .nein, .nein, s⟩ = .nein := by
  cases l <;> cases s <;> simp [vermutungNutzbar926, Wertung.und, Wertung.oder]

/-- **Befund (Lesarten zu § 926 „sogleich“):** Die Lesarten weichen nur ab, wenn Untersuchung oder Antrag auf Beweisaufnahme nicht ausgeschlossen sind. -/
theorem lesarten_sogleich_weichen_nur_ab (v : Vorsicht)
    (h : vermutungNutzbar926 .nurNachricht v ≠ vermutungNutzbar926 .alleAlternativen v) :
    v.untersuchung ≠ .nein ∨ v.beweisaufnahme ≠ .nein := by
  obtain ⟨a, b, c, d⟩ := v
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [vermutungNutzbar926, Wertung.und, Wertung.oder]

/-- Beispiele (Wortlautfrage): Untersuchung ohne „sogleich“: nur Nachricht-Lesart ja, alle-Alternativen-Lesart nein; sogleich: beide ja. -/
theorem sogleich_beispiele :
    vermutungNutzbar926 .nurNachricht ⟨.nein, .ja, .nein, .nein⟩ = .ja ∧ vermutungNutzbar926 .alleAlternativen ⟨.nein, .ja, .nein, .nein⟩ = .nein ∧
    vermutungNutzbar926 .nurNachricht ⟨.nein, .ja, .nein, .ja⟩ = .ja ∧ vermutungNutzbar926 .alleAlternativen ⟨.nein, .ja, .nein, .ja⟩ = .ja := by
  decide

/-! ## Beweislast (§ 927 ABGB) -/

/-- Beweislast des Übernehmers: Vernachlässigt er die Vorsicht (`vorsichtGewahrt` ist `nein`), liegt ihm der Beweis ob, dass das Tier schon vor der Übergabe mangelhaft war. -/
def beweislastUebernehmer927 (vorsichtGewahrt : Wertung) : Wertung := vorsichtGewahrt.nicht

/-- Dem Übergeber steht der Beweis offen, dass der Mangel erst nach der Übergabe eingetreten ist: immer. -/
def gegenbeweisOffen927 (_vorsichtGewahrt : Wertung) : Bool := true

/-- **Befund (§ 927 Satz 1):** Wer die Vorsicht vernachlässigt, trägt die Beweislast; wer sie wahrt, nicht (aus § 927). -/
theorem beweislast_uebernehmer :
    beweislastUebernehmer927 .nein = .ja ∧ beweislastUebernehmer927 .ja = .nein ∧ beweislastUebernehmer927 .offen = .offen := by
  decide

/-- **Befund (§ 927 Satz 2):** Der Gegenbeweis steht dem Übergeber immer offen. -/
theorem gegenbeweis_immer (w : Wertung) : gegenbeweisOffen927 w = true := rfl

/-- **Befund (§§ 926, 927):** Ohne jede Vorsicht (Nachricht, Untersuchung, Beweisaufnahme) trägt der Übernehmer die Beweislast, in beiden Lesarten. -/
theorem beweislast_ohne_vorsicht (l : LesartSogleich) (s : Wertung) :
    beweislastUebernehmer927 (vermutungNutzbar926 l ⟨.nein, .nein, .nein, s⟩) = .ja := by
  cases l <;> cases s <;> simp [vermutungNutzbar926, beweislastUebernehmer927, Wertung.und, Wertung.oder, Wertung.nicht]

/-! ## Gerichtlicher Verkauf (§ 932a ABGB) -/

/-- Ergebnis zu § 932a. -/
inductive Anordnung where
  /-- Das Gericht hat den gerichtlichen Verkauf und die Hinterlegung des Erlöses durch einstweilige Verfügung anzuordnen. -/
  | anzuordnen
  /-- § 932a trifft keine Anordnung. -/
  | nichtErfasst
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 932a: Im Rechtsstreit über die Aufhebung des Vertrages wegen eines Viehmangels (`streitUeberAufhebung`, `istVieh`) hat das Gericht auf Antrag (`antrag`), sobald die Besichtigung nicht mehr erforderlich ist (`besichtigungErforderlich`), den gerichtlichen Verkauf und die Hinterlegung des Erlöses anzuordnen. -/
def anordnung932a (streitUeberAufhebung istVieh : Wertung) (antrag : Bool) (besichtigungErforderlich : Wertung) : Anordnung :=
  if !antrag then .nichtErfasst
  else
    match (streitUeberAufhebung.und istVieh).und besichtigungErforderlich.nicht with
    | .ja => .anzuordnen
    | .nein => .nichtErfasst
    | .offen => .offen

/-- **Befund (§ 932a):** Mit Rechtsstreit über die Aufhebung wegen Viehmangels, Antrag und nicht mehr erforderlicher Besichtigung ist der Verkauf anzuordnen. -/
theorem anordnung_voraussetzungen : anordnung932a .ja .ja true .nein = .anzuordnen := by decide

/-- **Befund (§ 932a):** Solange die Besichtigung erforderlich ist, ist nichts anzuordnen. -/
theorem besichtigung_erforderlich_noch_nicht : anordnung932a .ja .ja true .ja = .nichtErfasst := by decide

/-- **Befund (§ 932a):** Ohne Antrag einer Partei trifft § 932a keine Anordnung. -/
theorem ohne_antrag_nicht_erfasst (s v b : Wertung) : anordnung932a s v false b = .nichtErfasst := by
  simp [anordnung932a]

/-- **Befund (§ 932a):** Steht fest, dass es kein Vieh ist (RS0018727, RS0024226), trifft § 932a keine Anordnung. -/
theorem kein_vieh_nicht_erfasst (s : Wertung) (a : Bool) (b : Wertung) : anordnung932a s .nein a b = .nichtErfasst := by
  cases s <;> cases a <;> cases b <;> simp [anordnung932a, Wertung.und, Wertung.nicht]

/-- Beispiele: Ist die Besichtigung noch offen, ist die Anordnung offen; ist der Streit offen, ebenso. -/
theorem anordnung_beispiele :
    anordnung932a .ja .ja true .offen = .offen ∧ anordnung932a .offen .ja true .nein = .offen := by
  decide

end AustrianLawLean.ABGB.Viehmangel
