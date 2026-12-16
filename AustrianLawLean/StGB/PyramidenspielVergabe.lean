import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen

/-!
# Ketten- oder Pyramidenspiele und Absprachen bei Vergabeverfahren (§§ 168a, 168b StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 168a (`NOR12039051`), § 168b (`NOR40029499`).

Das Modul prüft das Ketten- oder Pyramidenspiel (§ 168a) und die wettbewerbsbeschränkende Absprache bei Vergabeverfahren (§ 168b)
und gibt den Prüfausgang `Vermoegensrahmen.Ergebnis` aus: „Tatbestand nicht erfüllt“ ist nie „straflos“, eine fehlende Wertung
führt zu `offen`. Beim Pyramidenspiel ist das System (Gewinnerwartung gegen Einsatz, Zuführung weiterer Teilnehmer) ein
Wertungsmerkmal; bei § 168b gilt die Straflosigkeit nach Abs 2 als Strafaufhebungsgrund (`Ergebnis.strafaufgehoben`). Beteiligung
(§ 12), Versuch (§ 15) und Schuld prüft der Aufrufer getrennt. Geldbeträge kommen im Modul nicht vor.

Zitate:
* **§ 168a StGB Abs 1:** „Wer ein Gewinnerwartungssystem, dessen Teilnehmern gegen Einsatz ein Vermögensvorteil unter der Bedingung in Aussicht gestellt wird, daß diesem oder einem damit im Zusammenhang stehenden System unter den gleichen Bedingungen weitere Teilnehmer zugeführt werden, und bei dem die Erlangung des Vermögensvorteils ganz oder teilweise vom bedingungsgemäßen Verhalten jeweils weiterer Teilnehmer abhängt (Ketten- oder Pyramidenspiel), […] in Gang setzt oder veranstaltet oder […] durch Zusammenkünfte, Prospekte oder auf eine andere zur Anwerbung vieler Teilnehmer geeignete Weise verbreitet oder […] sonst die Verbreitung eines solchen Systems gewerbsmäßig fördert, […] ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen, es sei denn, daß das System bloß zu gemeinnützigen Zwecken veranstaltet wird oder bloß Einsätze geringen Wertes verlangt werden.“
* **§ 168a StGB Abs 2:** „Wer durch die Tat eine größere Zahl von Menschen schwer geschädigt hat, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 168b StGB Abs 1:** „Wer bei einem Vergabeverfahren einen Teilnahmeantrag stellt, ein Angebot legt oder Verhandlungen führt, die auf einer rechtswidrigen Absprache beruhen, die darauf abzielt, den Auftraggeber zur Annahme eines bestimmten Angebots zu veranlassen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 168b StGB Abs 2:** „Nach Abs. 1 ist nicht zu bestrafen, wer freiwillig verhindert, dass der Auftraggeber das Angebot annimmt oder dieser seine Leistung erbringt. […] Wird ohne Zutun des Täters das Angebot nicht angenommen oder die Leistung des Auftraggebers nicht erbracht, so wird er straflos, wenn er sich freiwillig und ernsthaft bemüht, die Annahme des Angebots oder das Erbringen der Leistung zu verhindern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 168a (2 Treffer, beide gelesen), § 168b (3 Treffer, alle gelesen). Nicht abgefragt:
VwGH und VfGH. Eingeordnet:
* **Vergabeverfahren (§ 168b Abs 1):** OGH RS0134721: »Das Tatbild des § 168b Abs 1 StGB stellt ganz allgemein auf Vergabeverfahren ab. Dazu zählen jedenfalls sämtliche Vergabeverfahren, die den Regelungen des § 31 BVergG 2018 unterliegen.« Das Modell kennt deshalb nur die Wertung `vergabeverfahren`, keine Unterscheidung nach Verfahrensart. OGH RS0134720: Die Direktvergabe nach § 31 Abs 11 BVergG 2018 bleibt selbst bei der Einholung von Angeboten ein formloses Vergabeverfahren (vom Rechtssatz aus dem Wortlaut des BVergG abgeleitet; dort nicht geprüft). OGH RS0134601: Der Rechtssatz bezieht § 168b Abs 1 auch auf Vergabeverfahren privater Auftraggeber außerhalb des sachlichen Geltungsbereichs des BVergG; die Wortlautgrenze sei dadurch nicht überschritten. Daher gibt es kein Feld für einen öffentlichen Auftraggeber.
* **Pyramidenspiel:** OGH RS0107038 (Entscheidung zum betrügerischen Vortäuschen eines Pyramidenspiels, nicht zum Veranstalten selbst) und OGH RS0131862 (Amtshaftung nach dem StEG, zum Verdienstentgang aus einer im Inland strafbaren Tätigkeit) stützen keine Merkmale des Modells; sie werden hier nicht verwertet.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

**Wortlautfragen:**
* § 168a Abs 1 nimmt Systeme aus, die „bloß zu gemeinnützigen Zwecken“ veranstaltet werden oder „bloß Einsätze geringen Wertes“ verlangen; eine Zahl für „geringen Wert“ nennt das Gesetz nicht. Das Modell kennt dafür die Wertung `geringerEinsatz`.
* § 168a Abs 2 sagt „größere Zahl von Menschen“ ohne Zahl; das Modell führt eine Wertung `groessereZahlSchwer`, keine Mindestzahl.

## Befunde

* **Pyramidenspiel, Ausnahmen (`pyramide_ausnahmen`):** Ein gemeinnütziges System oder eines mit geringem Einsatz ist nicht erfasst; Freiheitsstrafe bis sechs Monate oder Geldstrafe bis 360 Tagessätze.
* **Z 3 braucht Gewerbsmäßigkeit (`pyramide_foerdern`):** Das bloße Fördern ist nur gewerbsmäßig strafbar.
* **Schwere Schädigung hebt auf drei Jahre (`pyramide_schwer`).**
* **Absprache (`absprache_aufhebung`):** Freiwilliges Verhindern hebt die Strafbarkeit auf; der Tatbestand bleibt erfüllt (Ausgang `strafaufgehoben`, nicht `nichtErfuellt`).

**Annahmen:**
* System, Handlung, Gewerbsmäßigkeit (§ 70), Absprache und die Merkmale der Straflosigkeit sind Eingaben; eine fehlende Eingabe ist `offen`.

## Nicht modelliert

* Der Inhalt des Systems im Einzelnen (Gewinnerwartung, Bedingung der Zuführung weiterer Teilnehmer) ist als eine Wertung `system` geführt.
* Beteiligung, Versuch, Konkurrenzen, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 168a, 168b StGB, OGH RS0134721, RS0134720, RS0134601, RS0107038, RS0131862 | `pyramide_ausnahmen`, `pyramide_foerdern`, `pyramide_schwer`, `absprache_aufhebung`

namespace AustrianLawLean.StGB.PyramidenspielVergabe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus ausMitAufhebung)

/-- Die Tathandlung des Pyramidenspiels (Abs 1 Z 1 bis 3). -/
inductive Handlung where
  /-- Z 1: in Gang setzen oder veranstalten. -/
  | veranstalten
  /-- Z 2: verbreiten auf eine zur Anwerbung vieler Teilnehmer geeignete Weise. -/
  | verbreiten
  /-- Z 3: sonst die Verbreitung gewerbsmäßig fördern. -/
  | foerdern
  deriving DecidableEq, Repr

/-- Sachverhalt des Pyramidenspiels. -/
structure Pyramide where
  /-- Ein Gewinnerwartungssystem im Sinn des Abs 1 (Einsatz, Vermögensvorteil unter der Bedingung der Zuführung weiterer Teilnehmer). -/
  system : Wertung
  handlung : Handlung
  /-- Gewerbsmäßig (§ 70); nur bei Z 3 erheblich. -/
  gewerbsmaessig : Wertung
  /-- Das System wird bloß zu gemeinnützigen Zwecken veranstaltet. -/
  gemeinnuetzig : Wertung
  /-- Es werden bloß Einsätze geringen Wertes verlangt. -/
  geringerEinsatz : Wertung
  /-- Abs 2: Durch die Tat wurde eine größere Zahl von Menschen schwer geschädigt. -/
  groessereZahlSchwer : Wertung

/-- § 168a Abs 1: Tatbestand. Die Ausnahme gilt, wenn das System bloß gemeinnützig ist oder bloß Einsätze geringen Wertes verlangt.
    @key p168a/abs1/satz1 p168a/abs1/z1 p168a/abs1/z2 p168a/abs1/z3 -/
def tatbestand168a (t : Pyramide) : Wertung :=
  Wertung.und t.system
    (Wertung.und
      (match t.handlung with
       | .veranstalten => .ja
       | .verbreiten => .ja
       | .foerdern => t.gewerbsmaessig)
      (Wertung.nicht (Wertung.oder t.gemeinnuetzig t.geringerEinsatz)))

/-- § 168a: Freiheitsstrafe bis zu sechs Monaten oder Geldstrafe bis zu 360 Tagessätzen; bei schwerer Schädigung einer größeren Zahl
    von Menschen Freiheitsstrafe bis zu drei Jahren.
    @key p168a/abs1/s1 p168a/abs2 -/
def pyramide (t : Pyramide) : Ergebnis :=
  match tatbestand168a t with
  | .nein => .nichtErfuellt
  | .offen => .offen
  | .ja =>
    match t.groessereZahlSchwer with
    | .ja => .strafbar (Rahmen.bis' 36)
    | .nein => .strafbar (Rahmen.bisOderGeld 6 360)
    | .offen => .offen

/-- Beispiel: Ein Pyramidenspiel wird veranstaltet. -/
def beispielPyramide : Pyramide :=
  { system := .ja, handlung := .veranstalten, gewerbsmaessig := .nein, gemeinnuetzig := .nein, geringerEinsatz := .nein,
    groessereZahlSchwer := .nein }

/-- **Satz (Ausnahmen):** Veranstalten ist strafbar; ein gemeinnütziges System oder eines mit Einsätzen geringen Wertes ist nicht
    erfasst; ist die Ausnahme offen, ist der Ausgang offen, aber eine feststehend fehlende Gewinnerwartung schlägt das Offene. -/
theorem pyramide_ausnahmen :
    pyramide beispielPyramide = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    pyramide { beispielPyramide with gemeinnuetzig := .ja } = .nichtErfuellt ∧
    pyramide { beispielPyramide with geringerEinsatz := .ja } = .nichtErfuellt ∧
    pyramide { beispielPyramide with geringerEinsatz := .offen } = .offen ∧
    pyramide { beispielPyramide with system := .nein, geringerEinsatz := .offen } = .nichtErfuellt := by decide

/-- **Satz (Fördern, Z 3):** Das bloße Fördern ist nur gewerbsmäßig strafbar; Verbreiten und Veranstalten brauchen keine
    Gewerbsmäßigkeit. -/
theorem pyramide_foerdern :
    pyramide { beispielPyramide with handlung := .foerdern } = .nichtErfuellt ∧
    pyramide { beispielPyramide with handlung := .foerdern, gewerbsmaessig := .ja } = .strafbar (Rahmen.bisOderGeld 6 360) ∧
    pyramide { beispielPyramide with handlung := .foerdern, gewerbsmaessig := .offen } = .offen ∧
    pyramide { beispielPyramide with handlung := .verbreiten } = .strafbar (Rahmen.bisOderGeld 6 360) := by decide

/-- **Satz (Schwere Schädigung, Abs 2):** Bei schwerer Schädigung einer größeren Zahl von Menschen bis drei Jahre. -/
theorem pyramide_schwer :
    pyramide { beispielPyramide with groessereZahlSchwer := .ja } = .strafbar (Rahmen.bis' 36) ∧
    pyramide { beispielPyramide with groessereZahlSchwer := .offen } = .offen ∧
    pyramide { beispielPyramide with groessereZahlSchwer := .ja, gemeinnuetzig := .ja } = .nichtErfuellt := by decide

/-! ## § 168b: Absprachen bei Vergabeverfahren -/

/-- Sachverhalt der Absprache. -/
structure Absprache where
  /-- Ein Vergabeverfahren (auch eines privaten Auftraggebers, OGH RS0134601). -/
  vergabeverfahren : Wertung
  /-- Teilnahmeantrag, Angebot oder Verhandlung im Verfahren. -/
  teilnahme : Wertung
  /-- Die Teilnahme beruht auf einer rechtswidrigen Absprache, die den Auftraggeber zur Annahme eines bestimmten Angebots veranlassen soll. -/
  rechtswidrigeAbsprache : Wertung
  /-- Abs 2 Satz 1: Der Täter verhindert freiwillig, dass der Auftraggeber das Angebot annimmt oder dieser seine Leistung erbringt. -/
  freiwilligVerhindert : Wertung
  /-- Abs 2 Satz 2: Ohne Zutun des Täters wird das Angebot nicht angenommen oder die Leistung nicht erbracht. -/
  ohneZutunNichtAngenommen : Wertung
  /-- Abs 2 Satz 2: Der Täter bemüht sich freiwillig und ernsthaft, die Annahme oder das Erbringen zu verhindern. -/
  ernsthaftBemueht : Wertung

/-- § 168b Abs 1: Tatbestand.
    @key p168b/abs1 -/
def tatbestand168b (t : Absprache) : Wertung :=
  Wertung.und t.vergabeverfahren (Wertung.und t.teilnahme t.rechtswidrigeAbsprache)

/-- § 168b Abs 2: Der Täter ist nach Abs 1 nicht zu bestrafen, wenn er freiwillig verhindert (Satz 1) oder wenn ohne sein Zutun
    nicht angenommen wird und er sich freiwillig und ernsthaft bemüht (Satz 2).
    @key p168b/abs2/satz1 p168b/abs2/satz2 -/
def aufhebung168b (t : Absprache) : Wertung :=
  Wertung.oder t.freiwilligVerhindert (Wertung.und t.ohneZutunNichtAngenommen t.ernsthaftBemueht)

/-- § 168b: Freiheitsstrafe bis zu drei Jahren, bei Reue Strafaufhebung. -/
def absprache (t : Absprache) : Ergebnis :=
  ausMitAufhebung (tatbestand168b t) (aufhebung168b t) (Rahmen.bis' 36)

/-- Beispiel: Ein Bieter legt ein abgesprochenes Angebot; keine Reue. -/
def beispielAbsprache : Absprache :=
  { vergabeverfahren := .ja, teilnahme := .ja, rechtswidrigeAbsprache := .ja, freiwilligVerhindert := .nein,
    ohneZutunNichtAngenommen := .nein, ernsthaftBemueht := .nein }

/-- **Satz (Straflosigkeit nach Abs 2):** Ohne Reue Freiheitsstrafe bis drei Jahre; freiwilliges Verhindern hebt die Strafbarkeit
    auf; ohne Zutun nicht angenommen und ernsthaft bemüht ebenso, aber ohne Bemühen nicht; fehlt die Absprache, ist der Tatbestand
    nicht erfüllt (auch bei offener Reue). -/
theorem absprache_aufhebung :
    absprache beispielAbsprache = .strafbar (Rahmen.bis' 36) ∧
    absprache { beispielAbsprache with freiwilligVerhindert := .ja } = .strafaufgehoben (Rahmen.bis' 36) ∧
    absprache { beispielAbsprache with ohneZutunNichtAngenommen := .ja, ernsthaftBemueht := .ja } =
      .strafaufgehoben (Rahmen.bis' 36) ∧
    absprache { beispielAbsprache with ohneZutunNichtAngenommen := .ja } = .strafbar (Rahmen.bis' 36) ∧
    absprache { beispielAbsprache with freiwilligVerhindert := .offen } = .offen ∧
    absprache { beispielAbsprache with rechtswidrigeAbsprache := .nein, freiwilligVerhindert := .offen } = .nichtErfuellt := by decide

/-- **Satz (jedes Merkmal des § 168b Abs 1 nötig):** Ohne Vergabeverfahren, ohne Teilnahme oder ohne rechtswidrige Absprache ist der
    Tatbestand nicht erfüllt. -/
theorem absprache_jedes_merkmal :
    absprache { beispielAbsprache with vergabeverfahren := .nein } = .nichtErfuellt ∧
    absprache { beispielAbsprache with teilnahme := .nein } = .nichtErfuellt ∧
    absprache { beispielAbsprache with rechtswidrigeAbsprache := .nein } = .nichtErfuellt := by decide

end AustrianLawLean.StGB.PyramidenspielVergabe
