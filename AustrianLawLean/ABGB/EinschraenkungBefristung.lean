import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ABGB.EinschraenkungBedingungArten

/-!
# Einschränkung des letzten Willens: Befristung, Vorberechtigung und Nachberechtigung (§§ 705 bis 708 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 705 (`NOR40193074`), § 706 (`NOR40172933`), § 707 (`NOR40172934`), § 708 (`NOR40172935`). Dieses Modul importiert `EinschraenkungBedingungArten` (§§ 695 bis 699, Wirkung und Bezug der Bedingung) desselben Pakets. Die Erfüllung der Bedingung (§ 703) steht in `EinschraenkungBedingungErfuellung` (nur im Text erwähnt); das Vermächtnis im Allgemeinen (§ 652, Nachvermächtnis) steht in `ABGB.TestamentVermaechtnis`; die Nacherbschaft (§ 613) gehört nicht zu diesem Paket und ist nicht nachgebildet.

Zitate:
* **§ 705 ABGB** (Überschrift: 2. Befristung): „Ist der Eintritt des Ereignisses, auf das der Verstorbene das zugedachte Recht eingeschränkt hat, gewiss, so geht das zugedachte Recht wie andere unbedingte Rechte auch auf die Erben der bedachten Person über. In einem solchen Fall wird nur die Übergabe bis zum gesetzten Termin aufgeschoben.“
* **§ 706 ABGB:** „Ein unmöglicher Anfangstermin macht die Anordnung ungültig. Ein unmöglicher Endtermin gilt als nicht beigesetzt. Wenn sich der Verstorbene in der Berechnung der Zeit geirrt hat, ist die Befristung nach seinem mutmaßlichen Willen zu bestimmen.“
* **§ 707 ABGB** (Überschrift: Vorberechtigung): „Solange das Recht des Erben wegen einer noch nicht erfüllten Bedingung oder wegen einer Befristung in Schwebe bleibt, gelten zwischen dem gesetzlichen und dem eingesetzten Erben im Hinblick auf den einstweiligen Besitz und Genuss der Verlassenschaft die gleichen Rechte und Pflichten wie bei der Nacherbschaft. Dies gilt sinngemäß für das Verhältnis zwischen dem Erben und dem bedingt oder befristet bedachten Vermächtnisnehmer.“
* **§ 708 ABGB** (Überschrift: Nachberechtigung): „Wer eine Erbschaft oder ein Vermächtnis unter einer verneinenden oder auflösenden Bedingung oder nur auf eine gewisse Zeit erhält, hat gegen den, dem die Erbschaft oder das Vermächtnis bei Eintritt der Bedingung oder des bestimmten Zeitpunktes zufällt, die gleichen Rechte und Pflichten, die einem Vorerben oder Vorvermächtnisnehmer gegen den Nacherben oder Nachvermächtnisnehmer zukommen (§§ 613 und 652).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 705 (6 Treffer, alle gelesen), § 706 (0 Treffer), § 707 (9 Treffer, alle gelesen), § 708 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Viele Rechtssätze stammen aus den Jahren 1954 bis 1996 und nennen Paragraphen der Fassung vor dem Erbrechts-Änderungsgesetz 2015 (§§ 608, 612, 613, 615 und andere); die heute geltenden Entsprechungen sind in diesem Modul nicht geprüft. Rechtssätze im Wortlaut:
* **§ 705, OGH RS0102067** (`ECLI:AT:OGH0002:1996:RS0102067`, 7 Ob 553/95 u. a.; zuletzt 1. 10. 2026, zu §§ 704, 705): »Eine Befristung stellt den gewollten Rechtserfolg nicht in Frage, sondern schiebt ihn nur hinaus oder schränkt ihn zeitlich ein. Die Bedingung stellt den gewollten Rechtserfolg ins Ungewisse. Welche Worte dabei verwendet werden, zum Beispiel Vorwort oder Bindewort der Zeit, ist wenig entscheidend. Maßgeblich für die Klärung der Frage, ob eine Bedingung oder Befristung vorliegt, ist die Erforschung des Zuwendungszweckes, wobei auf die Umstände des Einzelfalles Bedacht zu nehmen ist.« **RS0012689** (`ECLI:AT:OGH0002:1961:RS0012689`, 5 Ob 339/61 u. a.; zuletzt 30. 10. 2025): »Aufschiebend bedingte oder durch Anfangstermin begrenzte (betagte) dingliche Rechte entstehen erst mit dem Eintritt der Bedingung oder des Termins; bis dahin besteht bloß eine Anwartschaft auf die künftige Erwerbung des Rechts.« **RS0012752** (`ECLI:AT:OGH0002:1985:RS0012752`, 3 Ob 530/85; 24. 4. 1985): Sei es der aus dem Besitznachfolgevertrag (Erbübereinkommen) Verpflichteten überlassen gewesen, ob sie zu Lebzeiten den Übergabsvertrag abschließt oder die Liegenschaften erst mit ihrem Tode letztwillig zuwendet, ergebe sich »aus § 705 ABGB die Vererblichkeit des Besitznachfolgerechts.« **RS0012574** (`ECLI:AT:OGH0002:1985:RS0012574`, 3 Ob 530/85; 24. 4. 1985): Zum Anwartschaftsrecht aus einem Erbübereinkommen und zur Auslegung auf Erlöschen; nicht modelliert. **RS0012568** (siehe das Modul `EinschraenkungBedingungErfuellung`, § 703): Wertungsübereinstimmung der §§ 703 und 705 mit § 615 Abs 2 ABGB der alten Fassung; nicht modelliert. **RS0105777** betrifft Verträge mit grundverkehrsbehördlicher Genehmigung; nicht modelliert.
* **§ 707, OGH RS0012754** (`ECLI:AT:OGH0002:1979:RS0012754`, 1 Ob 526/79; 31. 1. 1979): »§ 707 ABGB ist dispositiver Natur und dann anzuwenden, wenn der Erblasser nicht durch letztwillige Verfügung anderweitige Vorsorge getroffen hat.« **RS0006539** (`ECLI:AT:OGH0002:1979:RS0006539`, 1 Ob 526/79; 31. 1. 1979): Der gesetzliche Erbe, der behauptet, dass der Testamentserbe wegen einer Bedingung oder Befristung das Erbe noch nicht antreten dürfe, habe eine Erbserklärung als Vorerbe abzugeben; eine Verweisung auf den Rechtsweg ohne Abgabe und Annahme widersprechender Erbserklärungen sei gesetzwidrig; Verfahrensrecht, nicht modelliert. **RS0041403** (`ECLI:AT:OGH0002:1995:RS0041403`, 1 Ob 630/94 u. a.; zuletzt 28. 7. 2004) und **RS0041417** (`ECLI:AT:OGH0002:1995:RS0041417`, 1 Ob 630/94 u. a.; zuletzt 25. 3. 2003): Zum noch nicht Empfangenen als Erben und zur Einantwortung unter den einer Substitution gleichgestellten Beschränkungen »gemäß § 707 ABGB«; nicht modelliert (Rechtslage vor 2017, § 612 alter Fassung). **RS0007955**, **RS0005997**, **RS0007947**, **RS0008207** und **RS0008150** (je gelesen): quasifideikommissarische Substitution, Streit über Nacherbschaft oder Wunsch nur im Rechtsweg, Grundbuchsfragen; nicht modelliert.
* **§ 706 und § 708:** keine Rechtsprechung im RIS (0 Treffer).

## Spannungen

### § 707: Die Nacherbschaftsregeln gelten nach dem Wortlaut stets, nach der Rechtsprechung nur, wenn der Erblasser nicht anderweitig Vorsorge getroffen hat
**Art:** Einschränkung

**Wortlaut:** § 707 „Solange das Recht des Erben wegen einer noch nicht erfüllten Bedingung oder wegen einer Befristung in Schwebe bleibt, gelten zwischen dem gesetzlichen und dem eingesetzten Erben im Hinblick auf den einstweiligen Besitz und Genuss der Verlassenschaft die gleichen Rechte und Pflichten wie bei der Nacherbschaft.“ (`NOR40172934`)

**Rechtsprechung:** OGH RS0012754 (1 Ob 526/79; 31. 1. 1979): »§ 707 ABGB ist dispositiver Natur und dann anzuwenden, wenn der Erblasser nicht durch letztwillige Verfügung anderweitige Vorsorge getroffen hat.« Der Rechtssatz stammt aus einer Entscheidung vor 2017; ob er zur heutigen Fassung fortgilt, sagt er nicht.

**Modell:** `nacherbschaftsregeln707` hat zwei Lesarten (`Lesart707`): `wortlaut` (im Schwebezustand gelten die Regeln) und `rechtsprechung` (nur wenn der Erblasser nicht anderweitig Vorsorge getroffen hat; sonst keine Aussage, none, weil dann die Anordnung des Erblassers maßgebend ist, die das Modell nicht nachbildet). Sie gehen auseinander, wenn der Schwebezustand besteht und eine anderweitige Vorsorge nicht ausgeschlossen ist (`lesarten_707_weichen_ab_gdw`, `beispiel_707`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 705 „gewiss“: Wer die Gewissheit beurteilt, sagt der Wortlaut nicht; RS0102067 stellt auf die Erforschung des Zuwendungszweckes ab, nicht auf die Worte. Das Modell nimmt „gewiss“ als Wertung (Eingabe). Ist der Eintritt nicht gewiss, ist es eine Bedingung (§ 696, siehe `EinschraenkungBedingungArten`); § 705 sagt dann nichts (none).
* § 705 Satz 1 „geht … wie andere unbedingte Rechte auch auf die Erben der bedachten Person über“: Wann das Recht auf die Erben übergeht (Tod vor dem Termin), sagt der Wortlaut nicht; das Modell fragt nur, ob das Recht vererblich ist, nicht wann.
* § 705 Satz 2 „bis zum gesetzten Termin aufgeschoben“: Ob die Übergabe am Tag des Termins selbst schon verlangt werden kann, sagt der Wortlaut nicht. § 903 Satz 1 ABGB (nicht Teil dieses Pakets: ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang dieses Tages erworben) spricht für den Termintag, regelt aber den Erwerb eines Rechts und nicht die Übergabe; das Modell gibt dafür offen aus. Ein gewisses Ereignis ohne feststehenden Tag (etwa der Tod einer Person) hat im Modell keine Eingabe; `uebergabeVerlangbar` setzt einen Termin als Kalendertag voraus. Nach dem Termin sagt § 705 nicht, dass die Übergabe geschuldet ist (keine Aussage, none); ob sie geschuldet ist, regeln andere Normen.
* § 706 „unmöglicher Anfangstermin“, „unmöglicher Endtermin“: Wann ein Termin unmöglich ist, sagt der Wortlaut nicht; das Modell nimmt die Unmöglichkeit als Wertung (Eingabe).
* § 706 Satz 3 „in der Berechnung der Zeit geirrt“: Das Verhältnis zu den Sätzen 1 und 2 (ein unmöglicher Termin kann auf einem Berechnungsirrtum beruhen) sagt der Wortlaut nicht; das Modell führt die drei Aussagen unabhängig voneinander; sie können für denselben Fall nebeneinander zutreffen (`irrtum_und_unmoeglich_nebeneinander`).
* § 706 „nach seinem mutmaßlichen Willen zu bestimmen“: Wie der mutmaßliche Wille zu ermitteln ist, sagt der Wortlaut nicht (Auslegung); nicht modelliert.
* § 707 „einstweiligen Besitz und Genuss“: Welche Rechte und Pflichten der Nacherbschaft im Einzelnen (§§ 613 ff) gemeint sind, sagt § 707 nicht; das Modell sagt nur, dass sie gelten oder nicht (Wertung).
* § 707 Satz 2 „sinngemäß“: Der Wortlaut sagt nicht, welche Abweichungen sich beim Vermächtnisnehmer ergeben; das Modell unterscheidet nur die Geltungsart (unmittelbar, sinngemäß).
* § 707 „wegen einer noch nicht erfüllten Bedingung“: gemeint ist die aufschiebende Bedingung (die auflösende wirkt nach § 708); der Wortlaut sagt es nicht ausdrücklich; das Modell nimmt den Schwebezustand als Wertung.
* § 708 „verneinenden oder auflösenden Bedingung oder nur auf eine gewisse Zeit“: Ob die verneinende aufschiebende Bedingung (Bedingung, dass ein Ereignis nicht eintritt) unter „verneinend“ fällt, auch wenn sie aufschiebend ist, sagt der Wortlaut nicht; das Modell liest „verneinend“ unabhängig von der Wirkung (jede verneinende Bedingung) und „auflösend“ unabhängig vom Bezug.
* § 708 „gleichen Rechte und Pflichten“: Welche das sind, regeln die §§ 613 und 652 (nicht nachgebildet); das Modell sagt nur, dass sie dem Vorerben oder Vorvermächtnisnehmer entsprechen.

## Befunde

* **Befristung (`gewisses_ereignis_vererblich`, `ungewisses_ereignis_keine_aussage`, `vor_termin_aufgeschoben`, `am_termin_offen`, `nach_termin_keine_aussage`, `ungewiss_keine_aussage_uebergabe`, `beispiel_705`):** Ist der Eintritt gewiss, geht das Recht auf die Erben über und nur die Übergabe wird bis zum Termin aufgeschoben.
* **Unmögliche Termine (`unmoeglicher_anfangstermin_ungueltig`, `unmoeglicher_endtermin_nicht_beigesetzt`, `endtermin_nicht_ungueltig`, `anfangstermin_nicht_nicht_beigesetzt`, `irrtum_mutmasslicher_wille`, `kein_irrtum_keine_aussage`, `irrtum_und_unmoeglich_nebeneinander`, `beispiel_706`):** Ein unmöglicher Anfangstermin macht die Anordnung ungültig, ein unmöglicher Endtermin gilt als nicht beigesetzt; bei einem Irrtum in der Berechnung der Zeit gilt der mutmaßliche Wille.
* **Vorberechtigung (`lesarten_707_weichen_ab_gdw`, `ohne_schwebe_keine_aussage_707`, `art_unmittelbar_beim_erben`, `art_sinngemaess_beim_vermaechtnisnehmer`, `beispiel_707`):** Im Schwebezustand gelten zwischen dem gesetzlichen und dem eingesetzten Erben die Rechte und Pflichten der Nacherbschaft, zwischen Erbe und Vermächtnisnehmer sinngemäß; nach der Rechtsprechung nur, wenn der Erblasser nicht anderweitig Vorsorge getroffen hat (Spannung).
* **Nachberechtigung (`verneinende_bedingung_wie_vorerbe`, `aufloesende_bedingung_wie_vorerbe`, `endtermin_wie_vorerbe`, `aufschiebende_bejahende_keine_aussage`, `anfangstermin_keine_aussage_708`, `vorberechtigter_gleichstellung`, `beispiel_708`):** Wer unter verneinender oder auflösender Bedingung oder auf Zeit erhält, hat die Rechte und Pflichten eines Vorerben oder Vorvermächtnisnehmers; für die aufschiebende bejahende Bedingung und den Anfangstermin trifft § 708 keine Aussage.

**Annahmen:** Rechtliche Merkmale (gewiss, unmöglich, Berechnungsirrtum, Schwebezustand, anderweitige Vorsorge) sind Wertungen (`Wertung`, mit `offen`) und Eingaben ohne Voreinstellung. Termine sind Kalendertage (`Datum`, gültige Daten angenommen). Ergebnisse der Form `Option Wertung` oder `Option Bool` sagen mit `none`, dass die Norm nichts sagt.

## Nicht modelliert

* § 705: die Abgrenzung der Befristung von der Bedingung im Einzelfall (RS0102067), die Anwartschaft vor dem Termin (RS0012689), das Besitznachfolgerecht und das Erbübereinkommen (RS0012752, RS0012574), die Fristberechnung nach §§ 902 f ABGB.
* § 706: die Ermittlung des mutmaßlichen Willens, das Verhältnis des Irrtums zur Unmöglichkeit, die Folgen für den Rest der Verfügung.
* § 707: die einzelnen Rechte und Pflichten des Vorerben (§§ 613 ff, nicht Teil dieses Moduls), die Verfahrensfragen (RS0006539, RS0005997), die Rechtsfragen zur Substitution (RS0007955, RS0007947, RS0008207, RS0008150), die noch nicht gezeugten oder empfangenen Personen (RS0041403, RS0041417).
* § 708: der Inhalt der Rechte und Pflichten des Vorerben und Vorvermächtnisnehmers (§§ 613, 652), der Zeitpunkt des Rückfalls.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 705 bis 708 ABGB, OGH RS0102067, RS0012752, RS0012754 | `am_termin_offen`, `unmoeglicher_anfangstermin_ungueltig`, `lesarten_707_weichen_ab_gdw`, `endtermin_wie_vorerbe`

namespace AustrianLawLean.ABGB.EinschraenkungBefristung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.EinschraenkungBedingungArten (Wirkung Bezug uebernehmen)

/-! ## § 705: Befristung bei gewissem Eintritt -/

/-- § 705 Satz 1 ABGB: Geht das zugedachte Recht wie andere unbedingte Rechte auf die Erben der bedachten Person über? Ist der Eintritt des Ereignisses gewiss, ja (some true); sonst (ungewiss, also eine Bedingung, oder offen) trifft § 705 keine Aussage (none). -/
def vererblich705 (eintrittGewiss : Wertung) : Option Bool :=
  match eintrittGewiss with
  | .ja => some true
  | _ => none

/-- § 705 Satz 2 ABGB: Kann die Übergabe schon verlangt werden? Ist der Eintritt gewiss, wird sie bis zum gesetzten Termin aufgeschoben: vor dem Termin nein (some nein), am Tag des Termins offen (some offen, der Wortlaut sagt nicht, ob „bis zum Termin“ den Termin einschließt), nach dem Termin trifft § 705 keine Aussage (none, aufgeschoben ist die Übergabe dann nicht mehr, ob sie geschuldet ist, regeln andere Normen). Ist der Eintritt nicht gewiss, keine Aussage (none). -/
def uebergabeVerlangbar (eintrittGewiss : Wertung) (termin heute : Datum) : Option Wertung :=
  match eintrittGewiss with
  | .ja => if Datum.lt heute termin then some nein else if Datum.lt termin heute then none else some offen
  | _ => none

/-- **Befund (§ 705 Satz 1):** Ist der Eintritt gewiss, geht das Recht auf die Erben über. -/
theorem gewisses_ereignis_vererblich : vererblich705 ja = some true := rfl

/-- **Befund (§ 705 Satz 1):** Ist der Eintritt nicht gewiss oder offen, trifft § 705 keine Aussage. -/
theorem ungewisses_ereignis_keine_aussage : vererblich705 nein = none ∧ vererblich705 offen = none := ⟨rfl, rfl⟩

/-- **Befund (§ 705 Satz 2):** Vor dem Termin ist die Übergabe aufgeschoben. -/
theorem vor_termin_aufgeschoben (t h : Datum) (hlt : Datum.lt h t = true) : uebergabeVerlangbar ja t h = some nein := by
  simp [uebergabeVerlangbar, hlt]

/-- **Befund (§ 705 Satz 2):** Am Tag des Termins ist offen, ob die Übergabe schon verlangt werden kann. -/
theorem am_termin_offen (t : Datum) : uebergabeVerlangbar ja t t = some offen := by
  simp [uebergabeVerlangbar, Datum.lt]

/-- **Befund (§ 705 Satz 2):** Nach dem Termin trifft § 705 keine Aussage über die Übergabe. -/
theorem nach_termin_keine_aussage (t h : Datum) (hlt : Datum.lt t h = true) : uebergabeVerlangbar ja t h = none := by
  have h' : Datum.lt h t = false := Datum.lt_eq_false_of_le h t (by
    unfold Datum.le Datum.lt at *
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hlt ⊢
    omega)
  simp [uebergabeVerlangbar, hlt, h']

/-- **Befund (§ 705):** Ist der Eintritt nicht gewiss, trifft § 705 auch zur Übergabe keine Aussage. -/
theorem ungewiss_keine_aussage_uebergabe (t h : Datum) : uebergabeVerlangbar nein t h = none ∧ uebergabeVerlangbar offen t h = none := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Ein Vermächtnis soll am 1. 1. 2040 übergeben werden (der Termin ist gewiss). Am 31. 12. 2039 aufgeschoben, am 1. 1. 2040 offen, am 2. 1. 2040 keine Aussage; ist das Ereignis ungewiss, keine Aussage; die Vererblichkeit gilt nur beim gewissen Ereignis. -/
theorem beispiel_705 :
    uebergabeVerlangbar ja ⟨2040, 1, 1⟩ ⟨2039, 12, 31⟩ = some nein ∧ uebergabeVerlangbar ja ⟨2040, 1, 1⟩ ⟨2040, 1, 1⟩ = some offen ∧
    uebergabeVerlangbar ja ⟨2040, 1, 1⟩ ⟨2040, 1, 2⟩ = none ∧ uebergabeVerlangbar nein ⟨2040, 1, 1⟩ ⟨2039, 12, 31⟩ = none ∧
    vererblich705 ja = some true ∧ vererblich705 nein = none := by
  decide

/-! ## § 706: Unmögliche Termine -/

/-- Die Art des Termins (Befristung). -/
inductive Terminart where
  /-- Anfangstermin: das Recht beginnt erst mit ihm. -/
  | anfangstermin
  /-- Endtermin: das Recht endet mit ihm. -/
  | endtermin
  deriving DecidableEq, Repr

/-- § 706 Satz 1 ABGB: Macht der Termin die Anordnung ungültig? Ein unmöglicher Anfangstermin ja; ein Endtermin oder ein nicht unmöglicher Anfangstermin: keine Aussage (none). -/
def ungueltigNach706 (art : Terminart) (unmoeglich : Wertung) : Option Wertung :=
  match art with
  | .anfangstermin => uebernehmen unmoeglich
  | .endtermin => none

/-- § 706 Satz 2 ABGB: Gilt der Termin als nicht beigesetzt? Ein unmöglicher Endtermin ja; ein Anfangstermin oder ein nicht unmöglicher Endtermin: keine Aussage (none). -/
def nichtBeigesetzt706 (art : Terminart) (unmoeglich : Wertung) : Option Wertung :=
  match art with
  | .endtermin => uebernehmen unmoeglich
  | .anfangstermin => none

/-- Der Maßstab für die Bestimmung der Befristung. -/
inductive Massstab where
  /-- Der mutmaßliche Wille des Verstorbenen. -/
  | mutmasslicherWille
  deriving DecidableEq, Repr

/-- § 706 Satz 3 ABGB: Wonach ist die Befristung zu bestimmen? Hat sich der Verstorbene in der Berechnung der Zeit geirrt, nach seinem mutmaßlichen Willen (some); sonst trifft § 706 keine Aussage (none). -/
def massstabBeiIrrtum (irrtumInBerechnungDerZeit : Wertung) : Option Massstab :=
  match irrtumInBerechnungDerZeit with
  | .ja => some .mutmasslicherWille
  | _ => none

/-- **Befund (§ 706 Satz 1):** Ein unmöglicher Anfangstermin macht die Anordnung ungültig. -/
theorem unmoeglicher_anfangstermin_ungueltig : ungueltigNach706 .anfangstermin ja = some ja := rfl

/-- **Befund (§ 706 Satz 2):** Ein unmöglicher Endtermin gilt als nicht beigesetzt. -/
theorem unmoeglicher_endtermin_nicht_beigesetzt : nichtBeigesetzt706 .endtermin ja = some ja := rfl

/-- **Befund (§ 706 Satz 1):** Ein unmöglicher Endtermin macht die Anordnung nicht ungültig (keine Aussage von Satz 1). -/
theorem endtermin_nicht_ungueltig (u : Wertung) : ungueltigNach706 .endtermin u = none := rfl

/-- **Befund (§ 706 Satz 2):** Ein unmöglicher Anfangstermin gilt nicht als nicht beigesetzt (keine Aussage von Satz 2). -/
theorem anfangstermin_nicht_nicht_beigesetzt (u : Wertung) : nichtBeigesetzt706 .anfangstermin u = none := rfl

/-- **Befund (§ 706 Satz 3):** Bei einem Irrtum in der Berechnung der Zeit gilt der mutmaßliche Wille. -/
theorem irrtum_mutmasslicher_wille : massstabBeiIrrtum ja = some .mutmasslicherWille := rfl

/-- **Befund (§ 706 Satz 3):** Ohne (oder bei offenem) Irrtum trifft § 706 Satz 3 keine Aussage. -/
theorem kein_irrtum_keine_aussage : massstabBeiIrrtum nein = none ∧ massstabBeiIrrtum offen = none := ⟨rfl, rfl⟩

/-- **Befund (§ 706):** Dieselbe Anordnung kann einen unmöglichen Anfangstermin haben und auf einem Berechnungsirrtum beruhen; die Sätze 1 und 3 treffen dann nebeneinander zu (der Wortlaut sagt nicht, welcher vorgeht). -/
theorem irrtum_und_unmoeglich_nebeneinander :
    ungueltigNach706 .anfangstermin ja = some ja ∧ massstabBeiIrrtum ja = some .mutmasslicherWille := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Anfangstermin „31. Februar“ (unmöglich): ungültig. Unmöglicher Endtermin: nicht beigesetzt, nicht ungültig. Der Erblasser hat sich in der Zeit geirrt: mutmaßlicher Wille. -/
theorem beispiel_706 :
    ungueltigNach706 .anfangstermin ja = some ja ∧ ungueltigNach706 .endtermin ja = none ∧
    nichtBeigesetzt706 .endtermin ja = some ja ∧ nichtBeigesetzt706 .anfangstermin ja = none ∧
    ungueltigNach706 .anfangstermin offen = some offen ∧ ungueltigNach706 .anfangstermin nein = none ∧
    massstabBeiIrrtum ja = some .mutmasslicherWille ∧ massstabBeiIrrtum nein = none := by
  decide

/-! ## § 707: Vorberechtigung -/

/-- Die Lesarten zu § 707 (siehe Spannung im Dateikopf). -/
inductive Lesart707 where
  /-- Wortlaut: im Schwebezustand gelten die Regeln der Nacherbschaft. -/
  | wortlaut
  /-- RS0012754: § 707 ist dispositiv, die Regeln gelten nur, wenn der Erblasser nicht anderweitig Vorsorge getroffen hat. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Das Verhältnis, für das § 707 gilt. -/
inductive Verhaeltnis where
  /-- Zwischen dem gesetzlichen und dem eingesetzten Erben (Satz 1). -/
  | gesetzlicherUndEingesetzterErbe
  /-- Zwischen dem Erben und dem bedingt oder befristet bedachten Vermächtnisnehmer (Satz 2). -/
  | erbeUndVermaechtnisnehmer
  deriving DecidableEq, Repr

/-- Die Geltungsart der Nacherbschaftsregeln. -/
inductive Geltung where
  /-- Die gleichen Rechte und Pflichten (Satz 1). -/
  | gleiche
  /-- Sinngemäß (Satz 2). -/
  | sinngemaess
  deriving DecidableEq, Repr

/-- § 707 ABGB: Gelten die Regeln der Nacherbschaft für den einstweiligen Besitz und Genuss? Solange das Recht des Erben wegen einer noch nicht erfüllten Bedingung oder einer Befristung schwebt, ja (Wortlaut) beziehungsweise, nach der Rechtsprechung, wenn zudem der Erblasser nicht anderweitig Vorsorge getroffen hat; bei anderweitiger Vorsorge sagt die Rechtsprechung nichts über die Geltung (none, dann gilt die Anordnung des Erblassers). Besteht kein Schwebezustand, keine Aussage (none). -/
def nacherbschaftsregeln707 (l : Lesart707) (schwebt anderweitigeVorsorge : Wertung) : Option Wertung :=
  match l with
  | .wortlaut => uebernehmen schwebt
  | .rechtsprechung => uebernehmen (und schwebt (nicht anderweitigeVorsorge))

/-- § 707 ABGB: Die Geltungsart der Nacherbschaftsregeln: gleiche Rechte und Pflichten zwischen gesetzlichem und eingesetztem Erben, sinngemäß zwischen Erbe und Vermächtnisnehmer. -/
def geltungsart707 : Verhaeltnis → Geltung
  | .gesetzlicherUndEingesetzterErbe => .gleiche
  | .erbeUndVermaechtnisnehmer => .sinngemaess

/-- **Befund (Spannung zu § 707, RS0012754):** Die Lesarten gehen genau dann auseinander, wenn der Schwebezustand sicher besteht und eine anderweitige Vorsorge nicht ausgeschlossen ist, oder wenn er offen ist und die Vorsorge sicher getroffen wurde. -/
theorem lesarten_707_weichen_ab_gdw (s v : Wertung) :
    nacherbschaftsregeln707 .wortlaut s v ≠ nacherbschaftsregeln707 .rechtsprechung s v ↔
      ((s = ja ∧ v ≠ nein) ∨ (s = offen ∧ v = ja)) := by
  cases s <;> cases v <;> simp [nacherbschaftsregeln707, uebernehmen, und, nicht]

/-- **Befund (§ 707):** Besteht kein Schwebezustand, trifft § 707 keine Aussage (beide Lesarten). -/
theorem ohne_schwebe_keine_aussage_707 (l : Lesart707) (v : Wertung) : nacherbschaftsregeln707 l nein v = none := by
  cases l <;> cases v <;> rfl

/-- **Befund (§ 707 Satz 1):** Zwischen dem gesetzlichen und dem eingesetzten Erben gelten die gleichen Rechte und Pflichten. -/
theorem art_unmittelbar_beim_erben : geltungsart707 .gesetzlicherUndEingesetzterErbe = .gleiche := rfl

/-- **Befund (§ 707 Satz 2):** Für den Vermächtnisnehmer gilt es sinngemäß. -/
theorem art_sinngemaess_beim_vermaechtnisnehmer : geltungsart707 .erbeUndVermaechtnisnehmer = .sinngemaess := rfl

/-- Nicht-Leerheit: Das Erbrecht des eingesetzten Erben schwebt wegen einer Bedingung. Wortlaut: die Regeln gelten. Rechtsprechung: sie gelten, wenn der Erblasser nichts anderes angeordnet hat; hat er es, keine Aussage. Kein Schwebezustand: keine Aussage. -/
theorem beispiel_707 :
    nacherbschaftsregeln707 .wortlaut ja nein = some ja ∧ nacherbschaftsregeln707 .rechtsprechung ja nein = some ja ∧
    nacherbschaftsregeln707 .wortlaut ja ja = some ja ∧ nacherbschaftsregeln707 .rechtsprechung ja ja = none ∧
    nacherbschaftsregeln707 .rechtsprechung ja offen = some offen ∧ nacherbschaftsregeln707 .wortlaut nein nein = none := by
  decide

/-! ## § 708: Nachberechtigung -/

/-- Die Einschränkung, unter der eine Erbschaft oder ein Vermächtnis erworben wird. -/
inductive Einschraenkungsform where
  /-- Unter einer Bedingung der angegebenen Wirkung und des angegebenen Bezugs. -/
  | bedingung (w : Wirkung) (b : Bezug)
  /-- Unter einer Befristung der angegebenen Art. -/
  | befristung (art : Terminart)
  deriving DecidableEq, Repr

/-- § 708 ABGB: Hat der Erwerber gegen den, dem es bei Eintritt zufällt, die gleichen Rechte und Pflichten wie ein Vorerbe oder Vorvermächtnisnehmer? Bei verneinender Bedingung, bei auflösender Bedingung und bei einer Befristung auf eine gewisse Zeit (Endtermin) ja (some true); bei der aufschiebenden bejahenden Bedingung und beim Anfangstermin trifft § 708 keine Aussage (none). -/
def vorerbenRechte708 : Einschraenkungsform → Option Bool
  | .bedingung _ .verneinend => some true
  | .bedingung .aufloesend _ => some true
  | .befristung .endtermin => some true
  | .bedingung .aufschiebend .bejahend => none
  | .befristung .anfangstermin => none

/-- Die Zuwendung, die unter einer Einschränkung erworben wird. -/
inductive Zuwendung where
  /-- Eine Erbschaft. -/
  | erbschaft
  /-- Ein Vermächtnis. -/
  | vermaechtnis
  deriving DecidableEq, Repr

/-- Die Stellung, die § 708 für den Erwerber nennt. -/
inductive Vorberechtigter where
  /-- Vorerbe (§ 613). -/
  | vorerbe
  /-- Vorvermächtnisnehmer (§ 652). -/
  | vorvermaechtnisnehmer
  deriving DecidableEq, Repr

/-- § 708 ABGB: Gleichstellung: die Erbschaft mit der des Vorerben, das Vermächtnis mit der des Vorvermächtnisnehmers. -/
def vorberechtigter708 : Zuwendung → Vorberechtigter
  | .erbschaft => .vorerbe
  | .vermaechtnis => .vorvermaechtnisnehmer

/-- **Befund (§ 708):** Die verneinende Bedingung, aufschiebend oder auflösend. -/
theorem verneinende_bedingung_wie_vorerbe (w : Wirkung) : vorerbenRechte708 (.bedingung w .verneinend) = some true := by
  cases w <;> rfl

/-- **Befund (§ 708):** Die auflösende Bedingung, bejahend oder verneinend. -/
theorem aufloesende_bedingung_wie_vorerbe (b : Bezug) : vorerbenRechte708 (.bedingung .aufloesend b) = some true := by
  cases b <;> rfl

/-- **Befund (§ 708):** Die Befristung auf eine gewisse Zeit (Endtermin). -/
theorem endtermin_wie_vorerbe : vorerbenRechte708 (.befristung .endtermin) = some true := rfl

/-- **Befund (§ 708):** Die aufschiebende bejahende Bedingung nennt § 708 nicht (§ 707 regelt den Schwebezustand). -/
theorem aufschiebende_bejahende_keine_aussage : vorerbenRechte708 (.bedingung .aufschiebend .bejahend) = none := rfl

/-- **Befund (§ 708):** Der Anfangstermin ist ebenfalls nicht genannt. -/
theorem anfangstermin_keine_aussage_708 : vorerbenRechte708 (.befristung .anfangstermin) = none := rfl

/-- **Befund (§ 708):** Erbschaft und Vorerbe, Vermächtnis und Vorvermächtnisnehmer. -/
theorem vorberechtigter_gleichstellung :
    vorberechtigter708 .erbschaft = .vorerbe ∧ vorberechtigter708 .vermaechtnis = .vorvermaechtnisnehmer := ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Ein Haus bis zur Wiederverheiratung der Witwe (auflösende bejahende Bedingung): Rechte wie ein Vorvermächtnisnehmer. Ein Haus für fünf Jahre (Endtermin): ebenso. Ein Haus ab dem 1. 1. 2040 (Anfangstermin) oder bei Heirat (aufschiebende bejahende Bedingung): § 708 sagt nichts. -/
theorem beispiel_708 :
    vorerbenRechte708 (.bedingung .aufloesend .bejahend) = some true ∧ vorerbenRechte708 (.befristung .endtermin) = some true ∧
    vorerbenRechte708 (.befristung .anfangstermin) = none ∧ vorerbenRechte708 (.bedingung .aufschiebend .bejahend) = none ∧
    vorerbenRechte708 (.bedingung .aufschiebend .verneinend) = some true := by
  decide

end AustrianLawLean.ABGB.EinschraenkungBefristung
