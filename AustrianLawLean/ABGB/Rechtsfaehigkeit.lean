import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechtsfähigkeit: Ungeborene, Lebendgeburt, Gesellschaften, Staatsbürger, Fremde, Gesandte und Religion (§§ 22, 23, 26, 27, 28, 33, 38, 39 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 22 (`NOR12017712`), § 23 (`NOR12017713`), § 26 (`NOR12017716`), § 27 (`NOR12017717`), § 28 (`NOR12017718`), § 33 (`NOR12017723`), § 38 (`NOR12017728`), § 39 (`NOR12017729`). Die Geschäftsfähigkeit (§ 21 und folgende) steht in `Geschaeftsfaehigkeit`, die Deliktsfähigkeit in `Deliktsunfaehigkeit`, der Erwerb der Staatsbürgerschaft im StbG (Module unter `StbG`).

Zitate:
* **§ 22 ABGB:** „Selbst ungeborne Kinder haben von dem Zeitpuncte ihrer Empfängniß an, einen Anspruch auf den Schutz der Gesetze. In so weit es um ihre und nicht um die Rechte eines Dritten zu thun ist, werden sie als Geborne angesehen; ein todtgebornes Kind aber wird in Rücksicht auf die ihm für den Lebensfall vorbehaltenen Rechte so betrachtet, als wäre es nie empfangen worden.“
* **§ 23 ABGB:** „In zweifelhaftem Falle, ob ein Kind lebendig oder todt geboren worden sey, wird das Erstere vermuthet. Wer das Gegentheil behauptet, muß es beweisen.“
* **§ 26 ABGB:** „Die Rechte der Mitglieder einer erlaubten Gesellschaft unter sich werden durch den Vertrag oder Zweck und die besondern für dieselben bestehenden Vorschriften bestimmt. Im Verhältnisse gegen Andere genießen erlaubte Gesellschaften in der Regel gleiche Rechte mit den einzelnen Personen. Unerlaubte Gesellschaften haben als solche keine Rechte, weder gegen die Mitglieder, noch gegen Andere, und sie sind unfähig, Rechte zu erwerben. Unerlaubte Gesellschaften sind aber diejenigen, welche durch die politischen Gesetze ins besondere verbothen werden, oder offenbar der Sicherheit, öffentlichen Ordnung oder den guten Sitten widerstreiten.“
* **§ 27 ABGB:** „In wie fern Gemeinden in Rücksicht ihrer Rechte unter einer besonderen Vorsorge der öffentlichen Verwaltung stehen, ist in den politischen Gesetzen enthalten.“
* **§ 28 ABGB:** „Den vollen Genuß der bürgerlichen Rechte erwirbt man durch die Staatsbürgerschaft. Die Staatsbürgerschaft in diesen Erbstaaten ist Kindern eines Oesterreichischen Staatsbürgers durch die Geburt eigen.“
* **§ 33 ABGB:** „Den Fremden kommen überhaupt gleiche bürgerliche Rechte und Verbindlichkeiten mit den Eingebornen zu, wenn nicht zu dem Genusse dieser Rechte ausdrücklich die Eigenschaft eines Staatsbürgers erfordert wird. Auch müssen die Fremden, um gleiches Recht mit den Eingebornen zu genießen, in zweifelhaften Fällen beweisen, daß der Staat, dem sie angehören, die hierländigen Staatsbürger in Rücksicht des Rechtes, wovon die Frage ist, ebenfalls wie die seinigen behandle.“
* **§ 38 ABGB:** „Die Gesandten, die öffentlichen Geschäftsträger und die in ihren Diensten stehenden Personen genießen die in dem Völkerrechte und in den öffentlichen Verträgen gegründeten Befreyungen.“
* **§ 39 ABGB:** „Die Verschiedenheit der Religion hat auf die Privat-Rechte keinen Einfluß, außer in so fern dieses bey einigen Gegenständen durch die Gesetze ins besondere angeordnet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 22 (11 Treffer, die ersten zehn gelesen), § 23 (0 Treffer), § 26 (131 Treffer, die ersten zehn gelesen), § 27 (5 Treffer, alle gelesen), § 28 (0), § 33 (71 Treffer, die ersten zehn gelesen), § 38 (2 Treffer, beide gelesen), § 39 (0). Nicht abgefragt: die übrigen Treffer zu §§ 22, 26 und 33, VwGH und VfGH.
* **§ 22, OGH RS0106730** (`ECLI:AT:OGH0002:1996:RS0106730`): »§ 22 zweiter Satz ABGB verleiht dem nasciturus jedoch insofern eine bedingte und beschränkte Rechtsfähigkeit, als sie von der Lebendgeburt abhängig ist und der nasciturus nur so weit rechtsfähig ist, als es um seine Rechte geht.« Der erste Satz enthalte nur ein Programm, das andere Normen ausführen. Das Modell führt dafür den Ausgang ‚vorbehaltlich der Lebendgeburt‘.
* **§ 22, OGH RS0106731** (`ECLI:AT:OGH0002:1996:RS0106731`): Als Empfängnis im Sinn des § 22 sei »die Vereinigung von Ei und Samenzelle anzusehen.« Der Wortlaut sagt nur „Empfängniß“; das Modell führt die Empfängnis als Tatsache.
* **§ 22, OGH RS0106732** (`ECLI:AT:OGH0002:1996:RS0106732`): »Kommt die Leibesfrucht tot zur Welt, gilt sie als nicht empfangen. Mit der Zeugung ausgelöste Rechtswirkungen erlöschen nicht erst mit dem Zeitpunkt der Totgeburt, sondern rückwirkend auf den Zeugungszeitpunkt.« Gleiches gelte für eine Fehlgeburt. Das stimmt mit dem Wortlaut („als wäre es nie empfangen worden“) überein.
* **§ 22, weitere gelesene Rechtssätze:** RS0114632 (Erbanfall des Gezeugten unter der Bedingung der Lebendgeburt), RS0131682 (keine Pfandrechtseinverleibung zugunsten ungezeugter Nachkommenschaft), RS0106727 (kein Kurator für Embryo nach Implantierung ohne Schwangerschaft), RS0009089 und RS0009092 (Schadenersatz für vorgeburtliche Schädigung), RS0009090 (Abfindungsvergleich vor der Geburt): nicht modelliert. RS0130679 nennt „ABGB 2005 §22 Abs1 Z3“ und betrifft die ärztliche Sorgfaltspflicht bei magistralen Arzneien; es gehört nicht zu § 22 ABGB.
* **§ 26, OGH RS0008985** (`ECLI:AT:OGH0002:1991:RS0008985`): »Auch juristischen Personen kommt das Recht auf Ehre zu.« **RS0108020**: Die Wohnungseigentümergemeinschaft besitze Quasirechtspersönlichkeit nur in Angelegenheiten der Verwaltung der Liegenschaft. **RS0009119**: Ein aufgelöster Verein verliere seine Rechtspersönlichkeit erst mit der Liquidation des Vereinsvermögens. Nicht modelliert.
* **§ 26, weitere gelesene Rechtssätze:** RS0110647 (Vereinsaustritt), RS0009172 (Wissenszurechnung bei juristischen Personen), RS0009113 (Haftung für leitende Personen), RS0090640, RS0090635, RS0090633 (Geldbuße nach UWG), RS0009126 (Erklärung des zuständigen Organs): nicht modelliert.
* **§ 27, OGH RS0009184, RS0009186:** Verpflichtungen öffentlich-rechtlicher Körperschaften im Privatrecht, Veräußerung durch den Gemeindevorsteher. RS0011174, RS0104551 und RS0029295 betreffen nach ihren Normenketten andere Fragen (Übergabe nach § 427, Arbeitsrecht) und sind nicht verwertet. Nicht modelliert.
* **§ 33, OGH RS0009195, RS0009230, RS0009223, RS0009201:** Anwendung ausländischen Verfahrens- und Sachrechts durch österreichische Gerichte. **RS0009244, RS0009159**: Parteifähigkeit und Rechtsfähigkeit ausländischer juristischer Personen nach dem Recht des Sitzes. **RS0009222, RS0009229**: Mehrstaater (effektive Staatsangehörigkeit). **RS0009236**: Recht des Tatortes bei unerlaubter Handlung. **RS0005874**: Anerkennung einer ausländischen Adoption. Sie betreffen nach ihrem Inhalt Kollisions- und Verfahrensrecht; nicht modelliert, keiner der gelesenen betrifft Satz 2 (Gegenseitigkeit) ausdrücklich.
* **§ 38, OGH RS0009407** (`ECLI:AT:OGH0002:1971:RS0009407`): »Die betreffende Person muß auf Grund des Völkerrechts Anspruch auf Gewährung der diplomatischen Immunität haben. Es genügt nicht, daß solche Vorrechte mitunter oder vielleicht in der Mehrzahl gewährt werden, vielmehr muß ein Völkerrechtssatz bestehen, wonach sie einen Anspruch darauf haben.« **RS0009406**: Der private Hausangestellte eines Botschaftsrates genieße (damals) keine Freiheit von der inländischen Jurisdiktion.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 22 sagt „werden sie als Geborne angesehen“ und „Schutz der Gesetze“ ab der Empfängnis; RS0106730 versteht den ersten Satz als bloßes Programm und den zweiten als bedingte und beschränkte Rechtsfähigkeit. Das Modell führt nur den zweiten Satz (`stellung22`), mit dem Ausgang ‚vorbehaltlich der Lebendgeburt‘ vor der Geburt.
* § 22 sagt „Empfängniß“, ohne sie zu bestimmen; RS0106731 setzt sie mit der Vereinigung von Ei und Samenzelle gleich. Das Modell nimmt die Empfängnis als gegebene Tatsache.
* § 23 sagt „In zweifelhaftem Falle“; wann ein Fall zweifelhaft ist, sagt der Wortlaut nicht (0 Treffer zu § 23). Das Modell führt es als Eingabe (`geburt23`).
* § 26 sagt „in der Regel gleiche Rechte“; die Ausnahmen nennt der Wortlaut nicht. Das Modell führt das Ergebnis „ja“ als „in der Regel“ (`genussRechte26` ist ein Wertungsausgang, kein Anspruch im Einzelfall) und „offen“, wenn die Erlaubtheit offen ist.
* § 26 sagt „offenbar der Sicherheit, öffentlichen Ordnung oder den guten Sitten widerstreiten“; das ist eine Wertung (`Wertung`), nicht eine Tatsache.
* § 28 sagt „Kindern eines Oesterreichischen Staatsbürgers“; die Voraussetzungen des Erwerbs durch Abstammung stehen im StbG, das hier nicht gelesen wurde. § 28 ist nur zitiert.
* § 33 Satz 1 sagt „überhaupt gleiche bürgerliche Rechte“, Satz 2 verlangt den Gegenseitigkeitsbeweis „in zweifelhaften Fällen“; wann ein Fall zweifelhaft ist, sagt der Wortlaut nicht. Das Modell führt es als Eingabe (`gleichgestellt33`). Eine Verdrängung durch Unionsrecht oder Staatsverträge wurde nicht geprüft.
* § 38 verweist auf „in dem Völkerrechte und in den öffentlichen Verträgen gegründeten Befreyungen“; die Befreiungen selbst stehen nicht im ABGB. RS0009407 verlangt einen Völkerrechtssatz und lässt die bloße Übung nicht genügen. Das Modell gibt das als `immunitaet38` wieder.

## Befunde

* **§ 22: Wer empfangen ist, wird in seinen eigenen Rechten als Geborener angesehen, vor der Geburt vorbehaltlich der Lebendgeburt (`stellung22_lebend`, `stellung22_vorbehalt`); wird das Kind tot geboren, gilt es als nie empfangen (`stellung22_totgeboren`); bei Rechten eines Dritten trifft § 22 keine Aussage (`stellung22_dritter_keine_aussage`).**
* **§ 23: Im Zweifel wird Lebendgeburt vermutet, gelingt der Beweis des Gegenteils, gilt Totgeburt (`geburt23_vermutung`, `geburt23_gegenbeweis`); ohne Zweifel trifft § 23 keine Aussage (`geburt23_ohne_zweifel`).**
* **§ 26: Eine verbotene Gesellschaft ist unerlaubt, auch wenn offen ist, ob sie offenbar der Ordnung widerstreitet (`unerlaubt26_verboten`); eine Gesellschaft genießt in der Regel gleiche Rechte genau dann, wenn sie erlaubt ist (`rechte26_gdw`).**
* **§ 33: Fremde sind gleichgestellt, wenn die Staatsbürgerschaft nicht ausdrücklich erfordert wird und, in zweifelhaften Fällen, die Gegenseitigkeit bewiesen ist (`gleichgestellt33_gdw`, `gleichgestellt33_zweifel_ohne_beweis`).**
* **§ 38: Befreiungen genießt nur, wer auf Grund des Völkerrechts darauf einen Anspruch hat; übliche Gewährung genügt nicht (`immunitaet38_voelkerrecht_genuegt`, `immunitaet38_uebung_genuegt_nicht`).**
* **§ 39: Die Religion hat nur dort Einfluss auf die Privatrechte, wo ein Gesetz ihn besonders anordnet (`religionEinfluss39_gdw`).**

**Annahmen:** (1) Tatsachen (empfangen, Geburtsausgang, Zweifel, Beweis, Verbot, Gegenseitigkeit, Anspruch nach Völkerrecht) sind Eingaben ohne Voreinstellung. (2) „Offenbar widerstreitend“ (§ 26) ist eine Wertung (`ja`, `nein`, `offen`). (3) ‚Wird als Geborener angesehen‘ heißt im Modell nur: Die Rechtsstellung nach § 22; was die Rechte des Ungeborenen im Einzelnen sind, bestimmen andere Normen. (4) Eine Aussage „trifft keine Aussage“ heißt nur: Die Vorschrift selbst sagt dazu nichts; andere Normen bleiben unberührt.

## Nicht modelliert

* § 22 Satz 1 (Schutz der Gesetze ab der Empfängnis): Programmsatz; Ausführung durch andere Normen (RS0106730), Schadenersatz bei vorgeburtlicher Schädigung (RS0009089, RS0009092), Erbfähigkeit (RS0114632), Kurator (RS0106727, RS0009090).
* § 26 Satz 1 (Rechte der Mitglieder unter sich): Verweis auf Vertrag, Zweck und Sondervorschriften; nur zitiert. Das Vereinsrecht, die Gesellschaften und die juristischen Personen stehen in den eigenen Modulen (VerG, GmbHG, AktG, ...). Ehre der juristischen Person (RS0008985), Wissenszurechnung (RS0009172), Haftung (RS0009113).
* § 27: Verweis auf die politischen Gesetze über Gemeinden; nur zitiert (RS0009184, RS0009186).
* § 28: Erwerb der Staatsbürgerschaft durch Geburt: nur zitiert, siehe StbG; „Erbstaaten“ ist der Sprachgebrauch von 1811.
* § 33: Anwendung ausländischen Rechts (RS0009195 und weitere), Parteifähigkeit ausländischer juristischer Personen (RS0009244), Mehrstaater (RS0009222). Die Gegenseitigkeit im Einzelfall (welcher Staat behandelt Österreicher wie die eigenen) ist eine Tatsache.
* § 38: Inhalt der Befreiungen und der Kreis der „in ihren Diensten stehenden Personen“ (RS0009406): im Völkerrecht, nicht im ABGB.
* § 23, § 28, § 39: keine Rechtsprechung gefunden (0 Treffer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23, 26, 27, 28, 33, 38, 39 ABGB, OGH RS0106730, RS0114632, RS0131682, RS0009089 | `stellung22_lebend`, `geburt23_gegenbeweis`, `gleichgestellt33_gdw`, `immunitaet38_uebung_genuegt_nicht`

namespace AustrianLawLean.ABGB.Rechtsfaehigkeit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ungeborene Kinder und Lebendgeburt (§§ 22, 23 ABGB) -/

/-- Der Stand der Geburt. -/
inductive Geburt where
  /-- Das Kind wurde noch nicht geboren. -/
  | nochNichtGeboren
  /-- Das Kind wurde lebend geboren. -/
  | lebendGeboren
  /-- Das Kind wurde tot geboren. -/
  | totGeboren
  deriving DecidableEq, Repr

/-- Die Rechtsstellung nach § 22. -/
inductive Stellung22 where
  /-- Das Kind wird als Geborenes angesehen (es ist lebend geboren). -/
  | alsGeborenesAngesehen
  /-- Das Kind wird als Geborenes angesehen, vorbehaltlich der Lebendgeburt (RS0106730). -/
  | vorbehaltlichLebendgeburt
  /-- Das Kind wird so betrachtet, als wäre es nie empfangen worden. -/
  | alsNieEmpfangen
  /-- § 22 trifft keine Aussage (nicht empfangen oder Rechte eines Dritten). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 22 Satz 2: Soweit es um die Rechte des Kindes und nicht um die eines Dritten geht, werden ungeborene Kinder als Geborene angesehen; ein totgeborenes
    Kind wird so betrachtet, als wäre es nie empfangen worden. Vor der Geburt gilt das vorbehaltlich der Lebendgeburt. -/
def stellung22 (empfangen eigeneRechte : Bool) (g : Geburt) : Stellung22 :=
  if !empfangen || !eigeneRechte then .keineAussage
  else match g with
    | .lebendGeboren => .alsGeborenesAngesehen
    | .nochNichtGeboren => .vorbehaltlichLebendgeburt
    | .totGeboren => .alsNieEmpfangen

/-- **Befund (§ 22):** Ein lebend geborenes Kind wird in seinen Rechten als Geborenes angesehen. -/
theorem stellung22_lebend : stellung22 true true .lebendGeboren = .alsGeborenesAngesehen := rfl

/-- **Befund (§ 22):** Vor der Geburt gilt die Stellung vorbehaltlich der Lebendgeburt. -/
theorem stellung22_vorbehalt : stellung22 true true .nochNichtGeboren = .vorbehaltlichLebendgeburt := rfl

/-- **Befund (§ 22):** Ein totgeborenes Kind wird in seinen Rechten so betrachtet, als wäre es nie empfangen worden. -/
theorem stellung22_totgeboren : stellung22 true true .totGeboren = .alsNieEmpfangen := rfl

/-- **Befund (§ 22):** Geht es um die Rechte eines Dritten oder ist das Kind nicht empfangen, trifft § 22 keine Aussage. -/
theorem stellung22_dritter_keine_aussage (e r : Bool) (g : Geburt)
    (h : e = false ∨ r = false) : stellung22 e r g = .keineAussage := by
  cases e <;> cases r <;> cases g <;> simp_all [stellung22]

/-- § 23: In zweifelhaftem Fall, ob ein Kind lebendig oder tot geboren wurde, wird das Erstere vermutet; wer das Gegenteil behauptet, muss es beweisen.
    `some true`: lebend geboren, `some false`: tot geboren, `none`: § 23 trifft keine Aussage (kein Zweifel). -/
def geburt23 (zweifelhaft gegenteilBewiesen : Bool) : Option Bool :=
  if zweifelhaft then some (!gegenteilBewiesen) else none

/-- **Befund (§ 23 Satz 1):** Im Zweifel ohne Beweis des Gegenteils gilt das Kind als lebend geboren. -/
theorem geburt23_vermutung : geburt23 true false = some true := rfl

/-- **Befund (§ 23 Satz 2):** Gelingt der Beweis des Gegenteils, gilt es als tot geboren. -/
theorem geburt23_gegenbeweis : geburt23 true true = some false := rfl

/-- **Befund (§ 23):** Ohne Zweifel trifft § 23 keine Aussage, gleich wie der Beweis steht. -/
theorem geburt23_ohne_zweifel (b : Bool) : geburt23 false b = none := rfl

/-! ## Erlaubte und unerlaubte Gesellschaften (§ 26 ABGB) -/

/-- § 26 Satz 4: Unerlaubt sind Gesellschaften, die durch die politischen Gesetze verboten werden oder offenbar der Sicherheit, der öffentlichen Ordnung
    oder den guten Sitten widerstreiten. -/
def unerlaubt26 (verboten : Bool) (offenbarWiderstreitend : Wertung) : Wertung :=
  oder (ofBool verboten) offenbarWiderstreitend

/-- § 26 Satz 2 und 3: Erlaubte Gesellschaften genießen im Verhältnis gegen Andere in der Regel gleiche Rechte mit den einzelnen Personen, unerlaubte
    haben als solche keine Rechte. `ja` heißt „in der Regel gleiche Rechte“, `nein` „keine Rechte“. -/
def genussRechte26 (verboten : Bool) (offenbarWiderstreitend : Wertung) : Wertung :=
  nicht (unerlaubt26 verboten offenbarWiderstreitend)

/-- **Befund (§ 26 Satz 4):** Eine verbotene Gesellschaft ist unerlaubt, auch wenn offen ist, ob sie offenbar der Ordnung widerstreitet. -/
theorem unerlaubt26_verboten (w : Wertung) : unerlaubt26 true w = ja := by
  cases w <;> rfl

/-- **Befund (§ 26):** Die Gesellschaft genießt in der Regel gleiche Rechte genau dann, wenn sie erlaubt ist: nicht verboten und nicht offenbar widerstreitend. -/
theorem rechte26_gdw (v : Bool) (w : Wertung) :
    genussRechte26 v w = ja ↔ v = false ∧ w = nein := by
  cases v <;> cases w <;> decide

/-- Beispiele (alle Ausgänge): Erlaubt, verboten, widerstreitend, offen. -/
theorem gesellschaft26_beispiele :
    genussRechte26 false nein = ja ∧ genussRechte26 true nein = nein ∧
    genussRechte26 false ja = nein ∧ genussRechte26 false offen = offen := by
  decide

/-! ## Fremde, Gesandte und Religion (§§ 33, 38, 39 ABGB) -/

/-- § 33: Fremde haben gleiche bürgerliche Rechte mit den Eingeborenen, wenn nicht ausdrücklich die Eigenschaft eines Staatsbürgers erfordert wird;
    in zweifelhaften Fällen müssen sie beweisen, dass ihr Staat die inländischen Staatsbürger in Rücksicht des Rechts ebenso behandelt. -/
def gleichgestellt33 (staatsbuergerAusdruecklichErfordert gegenseitigkeitZweifelhaft gegenseitigkeitBewiesen : Bool) : Bool :=
  !staatsbuergerAusdruecklichErfordert && (!gegenseitigkeitZweifelhaft || gegenseitigkeitBewiesen)

/-- **Befund (§ 33):** Gleichgestellt genau dann, wenn die Staatsbürgerschaft nicht ausdrücklich erfordert wird und die Gegenseitigkeit nicht zweifelhaft oder bewiesen ist. -/
theorem gleichgestellt33_gdw (s z b : Bool) :
    gleichgestellt33 s z b = true ↔ s = false ∧ (z = false ∨ b = true) := by
  cases s <;> cases z <;> cases b <;> simp [gleichgestellt33]

/-- **Befund (§ 33 Satz 2):** Im zweifelhaften Fall ohne Beweis der Gegenseitigkeit sind Fremde nicht gleichgestellt; mit Beweis schon. -/
theorem gleichgestellt33_zweifel_ohne_beweis :
    gleichgestellt33 false true false = false ∧ gleichgestellt33 false true true = true ∧
    gleichgestellt33 false false false = true ∧ gleichgestellt33 true false true = false := by
  decide

/-- § 38 und RS0009407: Gesandte, öffentliche Geschäftsträger und ihre Dienstleute genießen die im Völkerrecht und in öffentlichen Verträgen gegründeten
    Befreiungen; erforderlich ist ein Anspruch auf Grund des Völkerrechts, die bloße Übung (auch die mehrheitliche) genügt nicht. -/
def immunitaet38 (anspruchAufGrundVoelkerrecht _uebung : Bool) : Bool := anspruchAufGrundVoelkerrecht

/-- **Befund (§ 38):** Der Anspruch auf Grund des Völkerrechts genügt, gleich wie die Übung ist. -/
theorem immunitaet38_voelkerrecht_genuegt (u : Bool) : immunitaet38 true u = true := rfl

/-- **Befund (RS0009407):** Die bloße Übung genügt nicht, wenn kein Völkerrechtssatz besteht. -/
theorem immunitaet38_uebung_genuegt_nicht : immunitaet38 false true = false := rfl

/-- § 39: Die Verschiedenheit der Religion hat auf die Privatrechte keinen Einfluss, außer soweit ein Gesetz dies bei einigen Gegenständen besonders anordnet. -/
def religionEinfluss39 (gesetzlichBesondersAngeordnet : Bool) : Bool := gesetzlichBesondersAngeordnet

/-- **Befund (§ 39):** Einfluss der Religion auf Privatrechte genau dann, wenn das Gesetz ihn besonders anordnet. -/
theorem religionEinfluss39_gdw (a : Bool) : religionEinfluss39 a = true ↔ a = true := Iff.rfl

end AustrianLawLean.ABGB.Rechtsfaehigkeit
