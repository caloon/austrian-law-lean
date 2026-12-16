import AustrianLawLean.Grundlagen.Wertung

/-!
# Unmöglichkeit, Wegfall des Gegenstandes und Leistung eines Dritten (§§ 878, 880, 880a ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 878 (`NOR12018601`), § 880 (`NOR12018603`), § 880a (`NOR12018604`).

Zitate:
* **§ 878 ABGB:** „Was geradezu unmöglich ist, kann nicht Gegenstand eines gültigen Vertrages werden. Ist Mögliches und Unmögliches zugleich bedungen, so bleibt der Vertrag in ersterem Teile gültig, wenn anders aus dem Vertrage nicht hervorgeht, daß kein Punkt von dem anderen abgesondert werden könne. Wer bei Abschließung des Vertrages die Unmöglichkeit kannte oder kennen mußte, hat dem anderen Teile, falls von diesem nicht dasselbe gilt, den Schaden zu ersetzen, den er durch das Vertrauen auf die Gültigkeit des Vertrages erlitten hat.“
* **§ 880 ABGB:** „Wird der Gegenstand, worüber ein Vertrag geschlossen worden, vor dessen Uebergabe dem Verkehre entzogen; so ist es eben so viel, als wenn man den Vertrag nicht geschlossen hätte.“
* **§ 880a ABGB:** „Hat jemand einem andern eine Leistung eines Dritten versprochen, so gilt dies als Zusage seiner Verwendung bei dem Dritten; ist er aber für den Erfolg eingestanden, so haftet er für volle Genugtuung, wenn die Leistung des Dritten ausbleibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §878"` (115 Treffer, die ersten zehn mit Text gelesen), `"ABGB §880"` (9 Treffer, alle gelesen), `"ABGB §880a"` (204 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 878, OGH RS0016374** (`ECLI:AT:OGH0002:1975:RS0016374`, 50 Entscheidungen, zuletzt 2025): »Bei Schadenersatzverpflichtungen aus dem vorvertraglichen Schuldverhältnis (culpa in contrahendo) ist der Vertrauensschaden (negatives Vertragsinteresse) zu ersetzen.« Das passt zur Rechtsfolge des Satzes 3; das Modell führt den Schaden als Eingabe.
* **§ 878, OGH RS0049409** (`ECLI:AT:OGH0002:1975:RS0049409`, 29 Entscheidungen, zuletzt 2025): Aus den §§ 248, 866, 869, 874, 878 Satz 3, 932 Abs 1 letzter Satz werde das Bestehen vorvertraglicher Verpflichtungen abgeleitet. **RS0014885** (`ECLI:AT:OGH0002:1975:RS0014885`, 50 Entscheidungen): Mögliche Geschäftspartner träten schon mit der Kontaktaufnahme in ein vorvertragliches Schuldverhältnis. **RS0013988**, **RS0016402**, **RS0016410** (je gelesen): Abbruch der Vorverhandlungen, Pflichten gegen jedermann, Grenze der Schutzpflicht. Nicht modelliert.
* **§ 878, OGH RS0016423** (`ECLI:AT:OGH0002:1985:RS0016423`, 41 Entscheidungen, zuletzt 2026): Eine Verurteilung zur Leistung setze »eine ernst zu nehmende, irgendwie ins Gewicht fallende Chance« voraus, dass die Leistung später erbracht werden kann. **RS0106431**: Eine unvertretbare Handlung, die zu erbringen dem Verpflichteten unmöglich ist, sei unerzwingbar. Zur nachträglichen und zur subjektiven Unmöglichkeit nicht modelliert (§ 878 spricht nur von der Unmöglichkeit bei Vertragsabschluss).
* **§ 878, OGH RS0016407, RS0050949** (je gelesen): Schutzpflicht des Geschäftsinhabers (RS0016407), Regelungsbefugnis der Kollektivvertragsparteien (RS0050949). Nicht modelliert.
* **§ 880, OGH RS0016928** (`ECLI:AT:OGH0002:1973:RS0016928`, 8 Entscheidungen, zuletzt 2022): Der korrespondierende § 880 gedenke »ausdrücklich nur der Außerverkehrssetzung der geschuldeten Sache, ist aber über diesen engen Wortlaut hinaus auf alle Fälle einer nach dem Vertragsabschluss eintretenden Unerlaubtheit der Leistung anzuwenden.« Weiter: Auch die dem Vertragsabschluss nachfolgende Versagung einer erforderlichen behördlichen Genehmigung mache die Leistung nachträglich unerlaubt und damit rechtlich unmöglich. Siehe Spannungen.
* **§ 880, OGH RS0016930** (`ECLI:AT:OGH0002:1973:RS0016930`, 3 Entscheidungen, zuletzt 2009): Stehe der Erfüllung ein rechtliches Hindernis entgegen, dessen Dauer nicht annähernd abzusehen ist, so könne »am Vorliegen einer dauernden Unmöglichkeit im Sinne der §§ 880, 1447 ABGB nicht gezweifelt werden«. **RS0011210** (`ECLI:AT:OGH0002:1973:RS0011210`, 17 Entscheidungen, zuletzt 2025): Grundsätze bei Doppelveräußerung und Doppelvermietung (relative Leistungsunmöglichkeit). **RS0016926, RS0018172, RS0113071, RS0109028, RS0011394, RS0012201** (je gelesen). Nicht modelliert.
* **§ 880a, OGH RS0084880** (`ECLI:AT:OGH0002:1995:RS0084880`, 11 Entscheidungen, zuletzt 2026): »Verträge zu Lasten Dritter sind jedenfalls dem Dritten gegenüber unwirksam.« Das Modell trifft dazu keine Aussage.
* **§ 880a, OGH RS0016992** (`ECLI:AT:OGH0002:1977:RS0016992`, 43 Entscheidungen, zuletzt 2026): Bei einer abstrakten Bankgarantie sei der Garantievertrag vom Bestand der gesicherten Hauptschuld grundsätzlich unabhängig. **RS0018623** (`ECLI:AT:OGH0002:1991:RS0018623`, 6 Entscheidungen, zuletzt 2026): Die Zusage einer Garantie für einen bestimmten Zeitraum könne ohne besondere Umstände nicht dahin verstanden werden, dass eine zusätzliche Haftung für alle Folgen eines Mangels übernommen wird. Die Haftung für den Erfolg („eingestanden“) wird im Modell als Wertung genommen. **RS0018027, RS0005092, RS0107385, RS0017042, RS0017997, RS0018006, RS0005081** (je gelesen): Bankgarantie, Rechtsmissbrauch beim Abruf, einstweilige Verfügung. Nicht modelliert.

## Spannungen

* § 878 Satz 1 spricht von dem, „was geradezu unmöglich ist“; die Abgrenzung der Unmöglichkeit (physisch, rechtlich, subjektiv) ist im Modell die Wertung `geradezuUnmoeglich`. Die gelesenen Rechtssätze äußern sich nicht zur anfänglichen Unmöglichkeit nach Satz 1; zur nachträglichen siehe § 880.
* § 878 Satz 3: Der Wortlaut sagt „kannte oder kennen mußte“ und „falls von diesem nicht dasselbe gilt“; das Modell führt beides als Tatsachen. Die Rechtsprechung spricht von negativem Vertragsinteresse (RS0016374); die Höhe des Schadens ist nicht modelliert.

### § 880: nachträgliche Unerlaubtheit
**Art:** Ergänzung

**Wortlaut:** § 880 „Wird der Gegenstand, worüber ein Vertrag geschlossen worden, vor dessen Uebergabe dem Verkehre entzogen; so ist es eben so viel, als wenn man den Vertrag nicht geschlossen hätte.“ (`NOR12018603`)

**Rechtsprechung:** OGH RS0016928: »… ist aber über diesen engen Wortlaut hinaus auf alle Fälle einer nach dem Vertragsabschluss eintretenden Unerlaubtheit der Leistung anzuwenden.«

**Modell:** Der Wortlaut nennt nur die Entziehung des Gegenstandes aus dem Verkehr; die Rechtsprechung dehnt ihn auf jede nachträgliche Unerlaubtheit aus, etwa die Versagung einer behördlichen Genehmigung. Beide Lesarten sind als `LesartEntzug` geführt (`lesarten_entzug_weichen_nur_ab`, `entzug_beispiele`).

## Befunde

* **§ 878 Satz 1 und 2: Ist ausschließlich Unmögliches bedungen, ist der Vertrag ungültig (`nur_unmoegliches_ungueltig`); ist Mögliches und Unmögliches bedungen, bleibt der mögliche Teil gültig, sofern der Vertrag nicht untrennbar ist (`teilgueltig_gdw`); ist nichts Unmögliches bedungen, ist der Vertrag nicht betroffen, gleich wie die übrigen Wertungen stehen (`nichts_unmoegliches_nicht_betroffen`).**
* **§ 878 Satz 3: Die Pflicht zum Ersatz des Vertrauensschadens trifft die Partei genau dann, wenn sie die Unmöglichkeit kannte oder kennen musste und die andere nicht (`ersatz_gdw`); kannten oder mussten beide sie kennen, ersetzt keine der anderen etwas (`beide_kennen_kein_ersatz`); alle Ausgänge in `vertrauensschaden_beispiele`.**
* **§ 880: Wurde der Gegenstand vor der Übergabe dem Verkehr entzogen, gilt der Vertrag als nicht geschlossen, in beiden Lesarten (`wieNichtGeschlossen_bei_entzug`); nach der Übergabe trifft § 880 keine Aussage, was nicht „Vertrag gilt“ heißt (`nach_uebergabe_nicht_erfasst`); die Lesarten weichen nur bei nachträglicher Unerlaubtheit ohne Verkehrsentzug vor der Übergabe ab (`lesarten_entzug_weichen_nur_ab`, `entzug_beispiele`).**
* **§ 880a: Volle Genugtuung wird geschuldet genau dann, wenn eine Leistung eines Dritten versprochen wurde, der Versprechende für den Erfolg eingestanden ist und die Leistung ausbleibt (`genugtuung_gdw`); wird die Leistung erbracht, bleibt es bei der Zusage der Verwendung, auch wenn offen ist, ob er eingestanden ist (`leistung_erbracht_nur_verwendung`); alle Ausgänge in `pflicht880a_beispiele`.**

**Annahmen:** (1) Ob Mögliches und Unmögliches bedungen ist, ob die Parteien die Unmöglichkeit kannten oder kennen mussten, ob der Gegenstand dem Verkehr entzogen wurde, ob die Übergabe stattgefunden hat und ob die Leistung des Dritten ausbleibt, sind Tatsachen und Eingaben. (2) „Geradezu unmöglich“, Untrennbarkeit und „für den Erfolg eingestanden“ sind Wertungen (`ja`, `nein`, `offen`). (3) Der Vertrauensschaden wird in Cent als Eingabe genommen. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 878: Abgrenzung physischer, rechtlicher und subjektiver Unmöglichkeit, Höhe und Voraussetzungen des Vertrauensschadens im Einzelnen (RS0016374), vorvertragliche Pflichten (RS0049409, RS0014885, RS0013988), Erzwingbarkeit (RS0016423, RS0106431).
* § 880: Doppelveräußerung (RS0011210), Dauer des Hindernisses (RS0016930), Rückabwicklung nach Wegfall (siehe § 877 in `ListFurcht`).
* § 880a: Wann der Versprechende „für den Erfolg eingestanden“ ist, Bankgarantie (RS0016992, RS0018027), Verträge zu Lasten Dritter (RS0084880).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 878, 880, 880a ABGB, OGH RS0016928, RS0016374 | `teilgueltig_gdw`, `ersatz_gdw`, `lesarten_entzug_weichen_nur_ab`, `genugtuung_gdw`

namespace AustrianLawLean.ABGB.Unmoeglichkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Unmöglichkeit des Vertragsgegenstandes (§ 878 ABGB) -/

/-- Die Lage eines Vertrages, der Unmögliches enthalten kann (§ 878 Satz 1 und 2). Keine Voreinstellungen. -/
structure Vertrag where
  /-- Der Vertrag bedingt etwas, das „geradezu unmöglich“ ist (Wertung). -/
  geradezuUnmoeglich : Wertung
  /-- Der Vertrag bedingt zugleich etwas Mögliches. -/
  auchMoeglichesBedungen : Bool
  /-- Aus dem Vertrag geht hervor, dass kein Punkt von dem anderen abgesondert werden könne (Wertung). -/
  untrennbar : Wertung
  deriving DecidableEq, Repr

/-- Gültigkeit nach § 878 Satz 1 und 2. -/
inductive Geltung where
  /-- Das Unmögliche liegt nicht vor: § 878 steht der Gültigkeit nicht entgegen. -/
  | nichtBetroffen
  /-- Der ganze Vertrag kann nicht Gegenstand eines gültigen Vertrages sein. -/
  | ungueltig
  /-- Nur der mögliche Teil bleibt gültig (Satz 2). -/
  | nurMoeglicherTeilGueltig
  /-- Es hängt an offenen Wertungen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 878 Satz 1 und 2: Was geradezu unmöglich ist, kann nicht Gegenstand eines gültigen Vertrages werden. Ist Mögliches und
    Unmögliches zugleich bedungen, bleibt der Vertrag im möglichen Teil gültig, wenn nicht hervorgeht, dass kein Punkt vom anderen
    abgesondert werden könne. Steht fest, dass nichts Unmögliches bedungen ist, ist der Vertrag nicht betroffen (vor allen anderen
    offenen Wertungen). -/
def Vertrag.geltung (v : Vertrag) : Geltung :=
  match v.geradezuUnmoeglich with
  | .nein => .nichtBetroffen
  | .ja =>
    if !v.auchMoeglichesBedungen then .ungueltig
    else match v.untrennbar with
      | .ja => .ungueltig
      | .nein => .nurMoeglicherTeilGueltig
      | .offen => .offen
  | .offen => .offen

/-- **Befund (§ 878 Satz 1):** Ist ausschließlich Unmögliches bedungen, ist der Vertrag ungültig. -/
theorem nur_unmoegliches_ungueltig (u : Wertung) (hu : u = ja) : (Vertrag.mk u false .offen).geltung = .ungueltig := by
  subst hu; decide

/-- **Befund (§ 878 Satz 2):** Ist Mögliches und Unmögliches bedungen, bleibt der mögliche Teil gültig, sofern der Vertrag nicht
    untrennbar ist; ist er untrennbar, ist alles ungültig. -/
theorem teilgueltig_gdw :
    (Vertrag.mk .ja true .nein).geltung = .nurMoeglicherTeilGueltig ∧ (Vertrag.mk .ja true .ja).geltung = .ungueltig ∧
    (Vertrag.mk .ja true .offen).geltung = .offen := by
  decide

/-- **Befund (§ 878):** Ist nichts Unmögliches bedungen, ist der Vertrag nicht betroffen, gleich wie die anderen Angaben stehen. -/
theorem nichts_unmoegliches_nicht_betroffen (m : Bool) (u : Wertung) : (Vertrag.mk .nein m u).geltung = .nichtBetroffen := by
  simp [Vertrag.geltung]

/-- § 878 Satz 3: Wer bei Abschließung des Vertrages die Unmöglichkeit kannte oder kennen musste, hat dem anderen Teil, falls von diesem
    nicht dasselbe gilt, den Vertrauensschaden zu ersetzen. `kennenMussenA` und `kennenMussenB`: Die Partei kannte oder musste die
    Unmöglichkeit kennen. Ergebnis: Betrag in Cent, den A dem B ersetzen muss. -/
def vertrauensschadenCent (kennenMussenA kennenMussenB : Bool) (schadenBCent : Nat) : Nat :=
  if kennenMussenA && !kennenMussenB then schadenBCent else 0

/-- **Befund (§ 878 Satz 3):** Die Pflicht trifft A genau dann, wenn A die Unmöglichkeit kannte oder kennen musste und B nicht (und
    der Schaden nicht null ist). -/
theorem ersatz_gdw (a b : Bool) (s : Nat) (hs : 0 < s) : 0 < vertrauensschadenCent a b s ↔ a = true ∧ b = false := by
  cases a <;> cases b <;> simp [vertrauensschadenCent, hs]

/-- **Befund (§ 878 Satz 3):** Kannten oder mussten beide die Unmöglichkeit kennen, ersetzt keiner dem anderen etwas. -/
theorem beide_kennen_kein_ersatz (s : Nat) : vertrauensschadenCent true true s = 0 := by
  simp [vertrauensschadenCent]

/-- Beispiele (alle Ausgänge). -/
theorem vertrauensschaden_beispiele :
    vertrauensschadenCent true false 500 = 500 ∧ vertrauensschadenCent true true 500 = 0 ∧
    vertrauensschadenCent false true 500 = 0 ∧ vertrauensschadenCent false false 500 = 0 := by
  decide

/-! ## Nachträglicher Wegfall des Gegenstandes (§ 880 ABGB) -/

/-- Wirkung nach § 880. -/
inductive Wirkung880 where
  /-- „so ist es eben so viel, als wenn man den Vertrag nicht geschlossen hätte“. -/
  | wieNichtGeschlossen
  /-- § 880 trifft keine Aussage (Gegenstand nicht dem Verkehr entzogen oder bereits übergeben). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Wie weit § 880 reicht. Der Wortlaut nennt nur die Entziehung des Gegenstandes „dem Verkehre“. -/
inductive LesartEntzug where
  /-- Nur die Entziehung des Gegenstandes aus dem Verkehr. -/
  | nurVerkehrsentzug
  /-- Auch jede andere nach dem Vertragsabschluss eintretende Unerlaubtheit der Leistung (RS0016928). -/
  | auchNachtraeglicheUnerlaubtheit
  deriving DecidableEq, Repr

/-- § 880: Wird der Gegenstand vor der Übergabe dem Verkehr entzogen, gilt der Vertrag als nicht geschlossen. Nach der weiteren Lesart auch,
    wenn die Leistung nach Vertragsabschluss und vor der Übergabe auf andere Weise unerlaubt wird (etwa durch Versagung einer erforderlichen
    behördlichen Genehmigung). -/
def wirkung880 (l : LesartEntzug) (demVerkehrEntzogen nachtraeglichUnerlaubt vorUebergabe : Bool) : Wirkung880 :=
  if vorUebergabe && (demVerkehrEntzogen || (l == .auchNachtraeglicheUnerlaubtheit && nachtraeglichUnerlaubt)) then .wieNichtGeschlossen
  else .nichtErfasst

/-- **Befund (§ 880):** Der Vertrag gilt als nicht geschlossen, wenn der Gegenstand vor der Übergabe dem Verkehr entzogen wurde, in beiden Lesarten. -/
theorem wieNichtGeschlossen_bei_entzug (l : LesartEntzug) (n : Bool) : wirkung880 l true n true = .wieNichtGeschlossen := by
  simp [wirkung880]

/-- **Befund (§ 880, Grenze):** Nach der Übergabe trifft § 880 keine Aussage („nicht erfasst“ ist kein „Vertrag gilt“). -/
theorem nach_uebergabe_nicht_erfasst (l : LesartEntzug) (e n : Bool) : wirkung880 l e n false = .nichtErfasst := by
  simp [wirkung880]

/-- **Befund (Lesarten zu § 880):** Die Lesarten weichen nur ab bei nachträglicher Unerlaubtheit ohne Verkehrsentzug vor der Übergabe. -/
theorem lesarten_entzug_weichen_nur_ab (e n u : Bool) (h : wirkung880 .nurVerkehrsentzug e n u ≠ wirkung880 .auchNachtraeglicheUnerlaubtheit e n u) :
    e = false ∧ n = true ∧ u = true := by
  cases e <;> cases n <;> cases u <;> simp_all [wirkung880]

/-- Beispiele (Nicht-Leerheit): Versagung der Genehmigung vor der Übergabe wirkt nur in der weiteren Lesart. -/
theorem entzug_beispiele :
    wirkung880 .nurVerkehrsentzug false true true = .nichtErfasst ∧ wirkung880 .auchNachtraeglicheUnerlaubtheit false true true = .wieNichtGeschlossen ∧
    wirkung880 .nurVerkehrsentzug true false true = .wieNichtGeschlossen := by
  decide

/-! ## Leistung eines Dritten (§ 880a ABGB) -/

/-- Pflicht des Versprechenden nach § 880a. -/
inductive Pflicht880a where
  /-- Zusage der Verwendung bei dem Dritten. -/
  | verwendungBeimDritten
  /-- Haftung für volle Genugtuung, weil er für den Erfolg eingestanden ist und die Leistung des Dritten ausbleibt. -/
  | volleGenugtuung
  /-- § 880a trifft keine Aussage (keine Leistung eines Dritten versprochen). -/
  | nichtErfasst
  /-- Ob er für den Erfolg eingestanden ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 880a: Wer eine Leistung eines Dritten versprochen hat, sagt damit nur die Verwendung bei dem Dritten zu; ist er aber für den Erfolg
    eingestanden, haftet er für volle Genugtuung, wenn die Leistung des Dritten ausbleibt. -/
def pflicht880a (leistungDritterVersprochen : Bool) (fuerErfolgEingestanden : Wertung) (leistungBleibtAus : Bool) : Pflicht880a :=
  if !leistungDritterVersprochen then .nichtErfasst
  else match fuerErfolgEingestanden with
    | .nein => .verwendungBeimDritten
    | .ja => if leistungBleibtAus then .volleGenugtuung else .verwendungBeimDritten
    | .offen => if leistungBleibtAus then .offen else .verwendungBeimDritten

/-- **Befund (§ 880a):** Volle Genugtuung wird geschuldet genau dann, wenn eine Leistung eines Dritten versprochen wurde, der Versprechende
    für den Erfolg eingestanden ist und die Leistung ausbleibt. -/
theorem genugtuung_gdw (v : Bool) (e : Wertung) (a : Bool) :
    pflicht880a v e a = .volleGenugtuung ↔ v = true ∧ e = .ja ∧ a = true := by
  cases v <;> cases e <;> cases a <;> simp [pflicht880a]

/-- **Befund (§ 880a):** Bleibt die Leistung nicht aus, ist offen, ob er eingestanden ist, ohne Bedeutung (feststehend schlägt offen). -/
theorem leistung_erbracht_nur_verwendung (e : Wertung) : pflicht880a true e false = .verwendungBeimDritten := by
  cases e <;> simp [pflicht880a]

/-- Beispiele (alle Ausgänge). -/
theorem pflicht880a_beispiele :
    pflicht880a true .nein true = .verwendungBeimDritten ∧ pflicht880a true .ja true = .volleGenugtuung ∧
    pflicht880a true .offen true = .offen ∧ pflicht880a false .ja true = .nichtErfasst := by
  decide

end AustrianLawLean.ABGB.Unmoeglichkeit
