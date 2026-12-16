import AustrianLawLean.AVG.Fristen

/-!
# Zustellung im Ausland und Zustellung ausländischer Dokumente im Inland (§§ 11, 12 ZustG)

Fassung: RIS, geltende Fassung am 14. Dezember 2026, CC BY 4.0. Zustellgesetz (ZustG, BGBl. Nr. 200/1982, Gesetzesnummer `10005522`): § 11 (`NOR40192230`) in der Fassung BGBl. I Nr. 40/2017 (seit 1. 3. 2014), § 12
(`NOR40096027`) in der Fassung BGBl. I Nr. 5/2008 (seit 1. 1. 2008).

Zitate:
* **§ 11 Abs 1 ZustG:** „Zustellungen im Ausland sind nach den bestehenden internationalen Vereinbarungen oder allenfalls auf dem Weg, den die Gesetze oder sonstigen Rechtsvorschriften des Staates, in dem zugestellt werden
  soll, oder die internationale Übung zulassen, erforderlichenfalls unter Mitwirkung der österreichischen Vertretungsbehörden, vorzunehmen.“
* **§ 11 Abs 2 ZustG:** „Zur Vornahme von Zustellungen an Ausländer oder internationale Organisationen, denen völkerrechtliche Privilegien und Immunitäten zustehen, ist unabhängig von ihrem Aufenthaltsort oder Sitz die
  Vermittlung des Bundesministeriums für Europa, Integration und Äußeres in Anspruch zu nehmen.“
* **§ 11 Abs 3 ZustG:** „Zustellungen an Personen, die nach den Vorschriften des Bundesverfassungsgesetzes über Kooperation und Solidarität bei der Entsendung von Einheiten und Einzelpersonen in das Ausland (KSE-BVG),
  BGBl. I Nr. 38/1997, in das Ausland entsendet wurden, sind im Wege des zuständigen Bundesministers, sofern aber diese Personen anlässlich ihrer Entsendung zu einer Einheit oder zu mehreren Einheiten zusammengefasst
  wurden, im Wege des Vorgesetzten der Einheit vorzunehmen.“
* **§ 12 Abs 1 ZustG:** „Zustellungen von Dokumenten ausländischer Behörden im Inland sind nach den bestehenden internationalen Vereinbarungen, mangels solcher nach diesem Bundesgesetz vorzunehmen. Einem Ersuchen um
  Einhaltung einer bestimmten davon abweichenden Vorgangsweise kann jedoch entsprochen werden, wenn eine solche Zustellung mit den Grundwertungen der österreichischen Rechtsordnung vereinbar ist.“
* **§ 12 Abs 2 ZustG:** „Die Zustellung eines ausländischen, fremdsprachigen Dokuments, dem keine, im gerichtlichen Verfahren keine beglaubigte, deutschsprachige Übersetzung angeschlossen ist, ist nur zulässig, wenn der
  Empfänger zu dessen Annahme bereit ist; dies ist anzunehmen, wenn er nicht binnen drei Tagen gegenüber der Behörde, die das Dokument zugestellt hat, erklärt, daß er zur Annahme nicht bereit ist; diese Frist beginnt mit
  der Zustellung zu laufen und kann nicht verlängert werden.“
* **§ 12 Abs 3 ZustG:** „Ist die Erklärung gemäß Abs. 2 verspätet oder unzulässig, so ist sie zurückzuweisen; sonst hat die Behörde zu beurkunden, daß die Zustellung des fremdsprachigen Dokuments mangels
  Annahmebereitschaft des Empfängers als nicht bewirkt anzusehen ist.“
* **§ 12 Abs 4 ZustG:** „Für die Zustellung von Dokumenten ausländischer Behörden in Verwaltungssachen gelten, falls in Staatsverträgen nicht anderes bestimmt ist, außerdem die folgenden Bestimmungen: 1. Dokumente werden nur
  zugestellt, wenn gewährleistet ist, dass auch der ersuchende Staat einem gleichartigen österreichischen Ersuchen entsprechen würde. Das Vorliegen von Gegenseitigkeit kann durch Staatsverträge, die nicht unter Art. 50
  B-VG fallen, festgestellt werden. 2. Im Übrigen sind das Europäische Übereinkommen über die Zustellung von Schriftstücken in Verwaltungssachen im Ausland, BGBl. Nr. 67/1983, und die von der Republik Österreich gemäß
  diesem Abkommen abgegebenen Erklärungen sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 14. 12. 2026: `ris.py judikatur "ZustG §12" --gericht Vwgh` (1 Treffer, mit Text gelesen). Zu § 11 wurde nicht gesondert abgefragt (der eine Treffer nennt auch § 11 Abs 1).
* **VwGH 87/16/0110 (19. 5. 1988; ECLI:AT:VWGH:1988:1987160110.X03), zur Fassung des Gesetzes von 1982 (der damalige Wortlaut von § 11 Abs 1 und § 12 Abs 2 wurde nicht mit dem heutigen verglichen):** Die Zustellung einer
  Strafverfügung ohne Übersetzung an einen Empfänger, der die deutsche Sprache nicht beherrscht, im Ausland unter Verwendung eines internationalen Rückscheins verstoße gegen § 11 Abs 1 ZustG und vermöge »auch im Hinblick
  auf die Unvollständigkeit des Schriftstückes iSd § 7 ZustG eine Heilung dieses Zustellmangels nicht zu bewirken«. Das betrifft die Zustellung im Ausland und ist hier nicht modelliert.
  Zur Annahmebereitschaft nach § 12 Abs 2 und zur Dreitagesfrist fand sich keine Entscheidung.

## Spannungen

* **Wie wird die Dreitagesfrist gezählt (§ 12 Abs 2)?** Der Wortlaut sagt, die Frist beginne „mit der Zustellung zu laufen“. Ob der Tag der Zustellung mitzählt (die Frist endet dann am zweiten Tag danach) oder nicht (am dritten
  Tag danach, wie nach § 32 Abs 1 AVG der Tag des Ereignisses nicht mitgerechnet wird), sagt das ZustG nicht; anders als in § 17 Abs 3 Satz 2 (‚Der Lauf dieser Frist beginnt mit dem Tag …‘) steht dort kein Hinweis. Eine
  Entscheidung dazu wurde nicht gefunden. Das Modell führt beide Zählungen (`Zaehlung`) und zeigt, dass sie sich nur für eine Erklärung genau am dritten Tag danach unterscheiden (`zaehlungen_weichen_ab_gdw`). Entschieden ist die
  Frage dadurch nicht. Ob für Gerichte (§ 1 ZustG: auch Gerichte) ein anderes Fristrecht (etwa ZPO) gilt, ist nicht geprüft.

## Befunde

* **Annahmebereitschaft wird unterstellt (`ohne_erklaerung_angenommen`):** Ein fremdsprachiges ausländisches Dokument ohne Übersetzung darf zugestellt werden, solange der Empfänger nicht rechtzeitig erklärt, nicht zur Annahme
  bereit zu sein; ohne Erklärung gilt die Bereitschaft als gegeben.
* **Rechtzeitige Erklärung (`rechtzeitig_nicht_bewirkt`, `verspaetet_zurueckzuweisen`, `grenze_dritter_tag`, `grenze_vierter_tag`):** Erklärt er sich rechtzeitig, ist die Zustellung als nicht bewirkt zu beurkunden; eine
  verspätete Erklärung ist zurückzuweisen. In der Zählung ‚Tag der Zustellung zählt nicht mit‘ ist der dritte Tag danach noch rechtzeitig, der vierte nicht.
* **Ohne Einschränkung (`mit_uebersetzung_unbeschraenkt`):** Mit Übersetzung oder bei deutschsprachigem Dokument greift Abs 2 nicht.
* **Unzulässige Erklärung (`unzulaessige_erklaerung_zurueckzuweisen`):** Eine unzulässige Erklärung ist in jedem Fall zurückzuweisen, auch wenn sie rechtzeitig ist.

**Annahmen:** (1) Was eine „unzulässige“ Erklärung ist (Abs 3), sagt der Text nicht; das Modell nimmt es als Tatsache des Falles (`erklaerungZulaessig`). (2) Dass die Frist ‚nicht verlängert werden kann‘, drückt das Modell
dadurch aus, dass der letzte Tag nur von der Zustellung und der Zählung abhängt. (3) Ob die gerichtliche Beglaubigung der Übersetzung vorliegt, ist im Feld `uebersetzungAngeschlossen` zusammengefasst (im gerichtlichen Verfahren
nur eine beglaubigte).

## Nicht modelliert

* § 11: Auf welchem Weg im Ausland zugestellt wird (Staatsverträge, Recht des Zustellstaats, österreichische Vertretungsbehörden), die Vermittlung des Bundesministeriums für Europa, Integration und Äußeres (Abs 2) und die
  Zustellung an entsandte Personen im Wege des Bundesministers oder des Vorgesetzten der Einheit (Abs 3): Das sind Regeln darüber, wer zustellt, keine Rechenregeln; sie hängen an Staatsverträgen, die hier nicht gelesen wurden.
  Ob und wann solche Zustellungen wirksam werden, regelt § 11 nicht.
* § 12 Abs 1 und 4: Staatsverträge, Gegenseitigkeit (Abs 4 Z 1; sie ist eine Tatsache oder Feststellung durch Staatsvertrag) und das Europäische Übereinkommen über die Zustellung von Schriftstücken in Verwaltungssachen
  im Ausland, BGBl. Nr. 67/1983, sind nicht gelesen und nicht modelliert. Ob eine abweichende Vorgangsweise mit den Grundwertungen der österreichischen Rechtsordnung vereinbar ist (Abs 1 Satz 2), ist ein unbestimmter
  Rechtsbegriff.
* Die Beurkundung, dass die Zustellung als nicht bewirkt anzusehen ist, ist nur als Ergebnis (`nichtBewirktZuBeurkunden`), nicht ihre Form.
* Wer „Behörde, die das Dokument zugestellt hat“ ist, und wie die Erklärung zugeht (Postlauf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 ZustG (Zustellung ausländischer Dokumente im Inland, Annahmeerklärung binnen drei Tagen) | `mit_uebersetzung_unbeschraenkt`, `zaehlungen_weichen_ab_gdw`, `grenze_dritter_tag`, `grenze_vierter_tag`

namespace AustrianLawLean.ZustG.Ausland

open AustrianLawLean.AVG.Fristen

/-! ## Fremdsprachige ausländische Dokumente ohne Übersetzung (§ 12 Abs 2 und 3) -/

/-- Die Lesarten der Dreitagesfrist (siehe Spannungen im Dateikopf). -/
inductive Zaehlung where
  /-- Der Tag der Zustellung zählt nicht mit: Die Frist endet am dritten Tag nach der Zustellung. -/
  | zustelltagNichtMitgezaehlt
  /-- Der Tag der Zustellung zählt mit: Die Frist endet am zweiten Tag nach der Zustellung. -/
  | zustelltagMitgezaehlt
  deriving DecidableEq, Repr

/-- § 12 Abs 2 ZustG: Der letzte Tag der Frist von drei Tagen, innerhalb der der Empfänger erklären kann, dass er zur
    Annahme nicht bereit ist. Die Frist hängt nur von der Zustellung und der Zählung ab (sie kann nicht verlängert
    werden), und Wochenende oder Feiertag verschieben sie im Modell nicht (der Text enthält keine Verschiebung;
    nicht geprüft). -/
def letzterTag (z : Zaehlung) (zustellung : Tag) : Tag :=
  match z with
  | .zustelltagNichtMitgezaehlt => zustellung + 3
  | .zustelltagMitgezaehlt => zustellung + 2

/-- Der Sachverhalt der Zustellung eines ausländischen Dokuments. Alle Felder sind Tatsachen des Falles (keine
    Voreinstellungen). -/
structure Dokument where
  /-- Das Dokument ist fremdsprachig (nicht deutschsprachig). -/
  fremdsprachig : Bool
  /-- Eine deutschsprachige Übersetzung ist angeschlossen (im gerichtlichen Verfahren: eine beglaubigte). -/
  uebersetzungAngeschlossen : Bool
  /-- Tag der Zustellung (Beginn der Frist). -/
  zustellung : Tag
  /-- Der Tag, an dem der Empfänger gegenüber der Behörde erklärt hat, zur Annahme nicht bereit zu sein; `none`, wenn
      keine Erklärung abgegeben wurde. -/
  erklaerung : Option Tag
  /-- Die Erklärung ist (außer ihrer Rechtzeitigkeit) zulässig (Abs 3). -/
  erklaerungZulaessig : Bool
  deriving DecidableEq, Repr

/-- Die Folge für die Zustellung. -/
inductive Folge where
  /-- Abs 2 greift nicht: Das Dokument ist deutschsprachig oder es ist eine Übersetzung angeschlossen. -/
  | ohneEinschraenkung
  /-- Annahmebereitschaft ist anzunehmen (keine Erklärung): Die Zustellung ist zulässig. -/
  | annahmebereitschaftAngenommen
  /-- Die Erklärung ist verspätet oder unzulässig und zurückzuweisen (Abs 3 erster Halbsatz). -/
  | erklaerungZurueckzuweisen
  /-- Die Erklärung war rechtzeitig und zulässig: Zu beurkunden, dass die Zustellung als nicht bewirkt anzusehen ist
      (Abs 3 zweiter Halbsatz). -/
  | nichtBewirktZuBeurkunden
  deriving DecidableEq, Repr

/-- § 12 Abs 2 und 3 ZustG: Folge für die Zustellung eines ausländischen Dokuments, je nach Zählung der Frist. -/
def folge (z : Zaehlung) (d : Dokument) : Folge :=
  if d.fremdsprachig = true ∧ d.uebersetzungAngeschlossen = false then
    match d.erklaerung with
    | none => .annahmebereitschaftAngenommen
    | some e =>
      if e ≤ letzterTag z d.zustellung ∧ d.erklaerungZulaessig = true then .nichtBewirktZuBeurkunden
      else .erklaerungZurueckzuweisen
  else .ohneEinschraenkung

/-- Befund (§ 12 Abs 2): Mit Übersetzung oder bei deutschsprachigem Dokument greift Abs 2 nicht. -/
theorem mit_uebersetzung_unbeschraenkt (z : Zaehlung) (d : Dokument)
    (h : d.fremdsprachig = false ∨ d.uebersetzungAngeschlossen = true) : folge z d = .ohneEinschraenkung := by
  rcases h with h | h <;> simp [folge, h]

/-- Befund (§ 12 Abs 2): Ohne Erklärung ist Annahmebereitschaft anzunehmen. -/
theorem ohne_erklaerung_angenommen (z : Zaehlung) (d : Dokument) (hf : d.fremdsprachig = true)
    (hu : d.uebersetzungAngeschlossen = false) (he : d.erklaerung = none) :
    folge z d = .annahmebereitschaftAngenommen := by
  simp [folge, hf, hu, he]

/-- Befund (§ 12 Abs 3): Eine rechtzeitige und zulässige Erklärung führt dazu, dass die Zustellung als nicht bewirkt
    zu beurkunden ist. -/
theorem rechtzeitig_nicht_bewirkt (z : Zaehlung) (d : Dokument) (e : Tag) (hf : d.fremdsprachig = true)
    (hu : d.uebersetzungAngeschlossen = false) (he : d.erklaerung = some e)
    (ht : e ≤ letzterTag z d.zustellung) (hz : d.erklaerungZulaessig = true) :
    folge z d = .nichtBewirktZuBeurkunden := by
  simp [folge, hf, hu, he, ht, hz]

/-- Befund (§ 12 Abs 3): Eine verspätete Erklärung ist zurückzuweisen. -/
theorem verspaetet_zurueckzuweisen (z : Zaehlung) (d : Dokument) (e : Tag) (hf : d.fremdsprachig = true)
    (hu : d.uebersetzungAngeschlossen = false) (he : d.erklaerung = some e)
    (ht : letzterTag z d.zustellung < e) : folge z d = .erklaerungZurueckzuweisen := by
  have : ¬ e ≤ letzterTag z d.zustellung := Nat.not_le.mpr ht
  simp [folge, hf, hu, he, this]

/-- Befund (§ 12 Abs 3): Eine unzulässige Erklärung ist zurückzuweisen, auch wenn sie rechtzeitig ist. -/
theorem unzulaessige_erklaerung_zurueckzuweisen (z : Zaehlung) (d : Dokument) (e : Tag)
    (hf : d.fremdsprachig = true) (hu : d.uebersetzungAngeschlossen = false) (he : d.erklaerung = some e)
    (hz : d.erklaerungZulaessig = false) : folge z d = .erklaerungZurueckzuweisen := by
  simp [folge, hf, hu, he, hz]

/-- Befund (Lesarten): Für eine Erklärung eines Dokuments, das Abs 2 unterliegt, führen beide Zählungen zum selben
    Ergebnis genau dann, wenn die Erklärung nicht genau am dritten Tag nach der Zustellung liegt; die Zählung mit dem
    Zustelltag nimmt diesen Tag nicht mehr als rechtzeitig. -/
theorem zaehlungen_weichen_ab_gdw (d : Dokument) (e : Nat) (hf : d.fremdsprachig = true)
    (hu : d.uebersetzungAngeschlossen = false) (he : d.erklaerung = some e)
    (hz : d.erklaerungZulaessig = true) :
    folge .zustelltagNichtMitgezaehlt d ≠ folge .zustelltagMitgezaehlt d ↔ e = d.zustellung + 3 := by
  have hz3 : letzterTag .zustelltagNichtMitgezaehlt d.zustellung = d.zustellung + 3 := rfl
  have hz2 : letzterTag .zustelltagMitgezaehlt d.zustellung = d.zustellung + 2 := rfl
  simp only [folge, hf, hu, he, hz, hz3, hz2]
  by_cases h1 : e ≤ d.zustellung + 3 <;> by_cases h2 : e ≤ d.zustellung + 2 <;> simp [h1, h2] <;> omega

/-- Beispiel (Grenzen beidseitig): Ein fremdsprachiges Dokument ohne Übersetzung wird am Montag 7. Dezember 2026
    zugestellt. Zählung ohne den Zustelltag: eine Erklärung am Donnerstag 10. Dezember (dritter Tag danach) ist
    rechtzeitig, am Freitag 11. Dezember verspätet; in der Zählung mit dem Zustelltag ist schon der 10. Dezember
    verspätet und der 9. Dezember (Mittwoch) rechtzeitig. -/
theorem grenze_dritter_tag :
    let d : Tag → Dokument := fun e => { fremdsprachig := true, uebersetzungAngeschlossen := false,
                                         zustellung := tagNr 2026 12 7, erklaerung := some e,
                                         erklaerungZulaessig := true }
    folge .zustelltagNichtMitgezaehlt (d (tagNr 2026 12 10)) = .nichtBewirktZuBeurkunden ∧
    folge .zustelltagMitgezaehlt (d (tagNr 2026 12 10)) = .erklaerungZurueckzuweisen ∧
    folge .zustelltagMitgezaehlt (d (tagNr 2026 12 9)) = .nichtBewirktZuBeurkunden := by
  decide

/-- Beispiel (Grenze): Am vierten Tag nach der Zustellung (Freitag 11. Dezember 2026) ist die Erklärung in beiden
    Zählungen verspätet; mit Übersetzung oder ohne Erklärung gibt es keine Zurückweisung (alle Ausgänge). -/
theorem grenze_vierter_tag :
    let d : Dokument := { fremdsprachig := true, uebersetzungAngeschlossen := false,
                          zustellung := tagNr 2026 12 7, erklaerung := some (tagNr 2026 12 11),
                          erklaerungZulaessig := true }
    folge .zustelltagNichtMitgezaehlt d = .erklaerungZurueckzuweisen ∧
    folge .zustelltagMitgezaehlt d = .erklaerungZurueckzuweisen ∧
    folge .zustelltagNichtMitgezaehlt { d with erklaerung := none } = .annahmebereitschaftAngenommen ∧
    folge .zustelltagNichtMitgezaehlt { d with uebersetzungAngeschlossen := true } = .ohneEinschraenkung ∧
    folge .zustelltagNichtMitgezaehlt { d with erklaerungZulaessig := false, erklaerung := some (tagNr 2026 12 8) }
      = .erklaerungZurueckzuweisen := by
  decide

end AustrianLawLean.ZustG.Ausland
