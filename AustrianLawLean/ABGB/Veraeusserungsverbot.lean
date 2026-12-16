import AustrianLawLean.Grundlagen.Wertung

/-!
# Veräußerungs- und Belastungsverbot, Abtretung für das allgemeine Beste (§§ 364c, 365 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Eigenthume“: § 364c (`NOR40112785`) und § 365 (`NOR12018093`). Die Schranken des Eigentums gegenüber Nachbarn (§§ 364, 364a) stehen in `ABGB.Nachbarrecht`, die Eigentumsklage (§ 366) in `ABGB.Eigentum`, die Klagen der §§ 369 bis 379 in `ABGB.EigentumsklageBeweis`, `ABGB.EigentumsklageTitel` und `ABGB.EigentumsklageFolgen`.

Zitate:
* **§ 364c ABGB:** „Ein vertragsmäßiges oder letztwilliges Veräußerungs- oder Belastungsverbot hinsichtlich einer Sache oder eines dinglichen Rechtes verpflichtet nur den ersten Eigentümer, nicht aber seine Erben oder sonstigen Rechtsnachfolger. Gegen Dritte wirkt es dann, wenn es zwischen Ehegatten, eingetragenen Partnern, Eltern und Kindern, Wahl- oder Pflegekindern oder deren Ehegatten oder eingetragenen Partnern begründet und im öffentlichen Buche eingetragen wurde.“
* **§ 365 ABGB:** „Wenn es das allgemeine Beste erheischt, muß ein Mitglied des Staates gegen eine angemessene Schadloshaltung selbst das vollständige Eigenthum einer Sache abtreten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 364c (203 Treffer, die ersten zehn gelesen, die übrigen 193 nicht abgefragt) und § 365 (101 Treffer, die ersten zehn gelesen, die übrigen 91 nicht abgefragt). Nicht abgefragt: VwGH und VfGH.
* **§ 364c, OGH RS0108057** (`ECLI:AT:OGH0002:1997:RS0108057`, zuletzt 6 Ob 176/24m): »Das Veräußerungsverbot und Belastungsverbot ist grundsätzlich ein obligatorisches Rechtsverhältnis, das zur Unterlassung einer Verfügung verpflichtet und dessen Übertretung nach allgemeinen Regeln schadenersatzpflichtig macht. Es erlangt durch die Eintragung im Grundbuch dingliche Wirkung.« Das trägt `schuldrechtlichVerpflichtet` (Satz 1) und `wirktGegenDritte` (Satz 2: Eintragung). Zur Schadenersatzfolge ferner **RS0118165**: »Verbotswidrige Verfügungen des Verbotsbelasteten machen nach allgemeinen Regeln schadenersatzpflichtig.« (nicht modelliert).
* **§ 364c, OGH RS0010723** (`ECLI:AT:OGH0002:1980:RS0010723`, zuletzt 2 Ob 28/25v): »Das Veräußerungsverbot und Belastungsverbot kann nur zwischen den in § 364c ABGB genannten Familienmitgliedern begründet werden.« Das trägt den Ausgang `nein` für jedes andere Verhältnis (`fremde_kein_verbot`).
* **§ 364c, OGH RS0010805** (`ECLI:AT:OGH0002:1993:RS0010805`): »Ein Belastungsverbot und Veräußerungsverbot stellt kein Vermögensobjekt dar, sondern ist ein höchstpersönliches nicht verwertbares Recht.« **RS0010747:** Der Begünstigte habe vom Unterbleiben der Veräußerung allein keinen Vorteil; das Verbot könne etwa erbrechtliche Erwartungen sichern. Beides ist nicht modelliert.
* **§ 364c, OGH RS0002625** (zuletzt 3 Ob 205/25f): »Ein rechtswirksam einverleibtes, dem Pfand- oder Befriedigungsrecht des betreibenden Gläubigers vorausgehendes Veräußerungsverbot hindert die Zwangsversteigerung der Liegenschaft, soferne nicht der Verbotsberechtigte der Zwangsversteigerung zustimmt«; **RS0010734:** Das einverleibte Verbot stehe der exekutiven Bewilligung der Belastung und Veräußerung nicht entgegen, wenn Verpflichteter und Verbotsberechtigter nicht in Gütergemeinschaft leben, aber die betriebene Forderung als Gesamtschuldner zu leisten haben. Die Exekutionsfolgen sind nicht modelliert.
* **§ 364c, OGH RS0016305** (Fruchtgenussrecht neben Fruchtgenussrecht), **RS0010773** und **RS0010809** (Anfechtung nach Anfechtungsordnung und Insolvenzordnung): gelesen, nicht modelliert.
* **§ 365, OGH RS0010823** (`ECLI:AT:OGH0002:1965:RS0010823`, zuletzt 1 Ob 28/24k): »Enteignungen ohne Entschädigungen zulässig und nicht verfassungswidrig.« Siehe Spannungen. **RS0010844** (voller Ausgleich des Opfers durch die Enteignungsentschädigung), **RS0058497** (nur der durch die Enteignung verursachte Nachteil), **RS0085888** (Entschädigung bezogen auf den Zeitpunkt der Aufhebung des Rechts), **RS0010847** (originärer, lastenfreier Erwerb des Enteigners), **RS0010841**, **RS0128305**, **RS0099598** (Verfall), **RS0010817** (Grundabtretung nach Baurecht des Landes), **RS0038548** (Mietrechtsgesetz keine Legalenteignung): gelesen, nicht modelliert; sie betreffen die Enteignungsgesetze, nicht den Wortlaut des § 365.

## Spannungen

### § 365: „gegen eine angemessene Schadloshaltung“ und die Zulässigkeit der Enteignung ohne Entschädigung
**Art:** Einschränkung

**Wortlaut:** § 365 „Wenn es das allgemeine Beste erheischt, muß ein Mitglied des Staates gegen eine angemessene Schadloshaltung selbst das vollständige Eigenthum einer Sache abtreten.“ (`NOR12018093`)

**Rechtsprechung:** OGH RS0010823: »Enteignungen ohne Entschädigungen zulässig und nicht verfassungswidrig.«

**Modell:** `ohneEntschaedigungZulaessig` hat zwei Lesarten (`Lesart365`). Nach dem Wortlaut gibt es keine Abtretung ohne Schadloshaltung, nach dem Rechtssatz ist eine Enteignung ohne Entschädigung zulässig. Beide gehen genau dann auseinander, wenn das allgemeine Beste die Abtretung erheischt (`lesarten_weichen_ab`). Der Rechtssatz nennt keine Voraussetzungen und keine Entscheidungsgründe; die Entscheidungstexte sind nicht gelesen. Dass der Rechtssatz das allgemeine Beste voraussetzt, ist eine Annahme dieses Modells.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 364c Satz 2: Worauf sich „deren“ in „Wahl- oder Pflegekindern oder deren Ehegatten oder eingetragenen Partnern“ bezieht (nur auf die Wahl- oder Pflegekinder, auf alle zuvor genannten Personen), sagt der Wortlaut nicht. Das Verhältnis zwischen einem Elternteil und dem Ehegatten oder eingetragenen Partner eines Kindes steht im Modell deshalb auf `offen` (`ehegatteOderPartnerDesKindes`, `schwiegerkind_offen`).
* § 364c Satz 1 und 2: Ob ein Rechtsnachfolger, der nicht Erbe ist (etwa ein Käufer), „Dritter“ im Sinn des Satzes 2 ist, sagt der Wortlaut nicht; Satz 1 nimmt ihm die schuldrechtliche Verpflichtung, Satz 2 gibt dem eingetragenen Verbot Wirkung gegen Dritte. Das Modell führt beide Fragen getrennt (`schuldrechtlichVerpflichtet`, `wirktGegenDritte`) und beantwortet die Frage nach dem Rechtsnachfolger als Dritten nicht.
* § 365: Wer die „angemessene Schadloshaltung“ bemisst und wann sie fällig ist, sagt der Wortlaut nicht (RS0085888: bezogen auf den Zeitpunkt der Aufhebung des Rechts); das Modell führt nur, ob eine Abtretung ohne Schadloshaltung zulässig ist.

## Befunde

* **§ 364c Satz 1: Das Verbot verpflichtet nur den ersten Eigentümer (`schuldrechtlichVerpflichtet`, `nur_erster_eigentuemer_verpflichtet`).**
* **§ 364c Satz 2: Gegen Dritte wirkt das Verbot genau dann, wenn es im öffentlichen Buch eingetragen ist und zwischen den genannten Personen begründet wurde; ohne Eintragung nie, zwischen anderen Personen nie (`wirktGegenDritte`, `drittwirkung_gdw`, `ohne_eintragung_keine_drittwirkung`, `fremde_kein_verbot`, `schwiegerkind_offen`).**
* **§ 365: Der Wortlaut kennt keine Abtretung ohne Schadloshaltung; die Rechtsprechung lässt sie zu (`lesarten_weichen_ab`, `ohne_allgemeines_beste_nie`, `rechtsprechung_offen_bleibt_offen`).**

**Annahmen:** (1) Ob die Eintragung vorliegt und ob das Verhältnis den genannten Personen entspricht, sind Tatsachen der Eingabe; das Verhältnis zwischen Elternteil und Ehegatte des Kindes ist eine Wortlautfrage und steht auf `offen`. (2) Das allgemeine Beste (§ 365) ist eine Wertung (`Wertung`, nie vorbelegt). (3) Bei § 365 gilt der Rechtssatz RS0010823 nur, wenn das allgemeine Beste die Abtretung erheischt (Annahme, siehe Spannungen).

## Nicht modelliert

* § 364c: die Schadenersatzfolge eines Verstoßes (RS0118165), die Wirkung in der Zwangsvollstreckung (RS0002625, RS0010734), die Anfechtung (RS0010773, RS0010809), die Höchstpersönlichkeit und das Fehlen eines Vermögenswerts (RS0010805), die Eintragung selbst (Grundbuchsrecht) und die Fortsetzungsvereinbarungen.
* § 365: die Enteignungsgesetze des Bundes und der Länder (Voraussetzungen, Verfahren, Höhe und Zeitpunkt der Entschädigung), der Verfall im Strafrecht und die Eigentumsfreiheit nach Art 5 StGG und Art 1 ZP 1 zur EMRK.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 364c, 365 ABGB (Veräußerungs- und Belastungsverbot, Personenkreis, Eintragung, Lesarten des § 365 mit und ohne allgemeines Beste), OGH RS0010823 | `nur_erster_eigentuemer_verpflichtet`, `ohne_eintragung_keine_drittwirkung`, `drittwirkung_gdw`, `schwiegerkind_offen`, `lesarten_weichen_ab`, `ohne_allgemeines_beste_nie`

namespace AustrianLawLean.ABGB.Veraeusserungsverbot

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 364c Satz 1: Wer verpflichtet ist -/

/-- Wer an ein Veräußerungs- oder Belastungsverbot gebunden sein könnte (§ 364c Satz 1). -/
inductive Adressat where
  /-- Der erste Eigentümer, dem das Verbot auferlegt wurde. -/
  | ersterEigentuemer
  /-- Ein Erbe des ersten Eigentümers. -/
  | erbe
  /-- Ein sonstiger Rechtsnachfolger des ersten Eigentümers. -/
  | sonstigerRechtsnachfolger
  deriving DecidableEq, Repr

/-- § 364c Satz 1: Das Verbot „verpflichtet nur den ersten Eigentümer, nicht aber seine Erben oder sonstigen Rechtsnachfolger“. `false` heißt hier: Das Gesetz nimmt die schuldrechtliche Verpflichtung ausdrücklich aus
    (RS0108057: obligatorisches Rechtsverhältnis); die Wirkung gegen Dritte regelt Satz 2 (`wirktGegenDritte`). -/
def schuldrechtlichVerpflichtet : Adressat → Bool
  | .ersterEigentuemer => true
  | .erbe => false
  | .sonstigerRechtsnachfolger => false

/-- **Befund (§ 364c Satz 1):** Verpflichtet ist genau der erste Eigentümer. -/
theorem nur_erster_eigentuemer_verpflichtet (a : Adressat) :
    schuldrechtlichVerpflichtet a = true ↔ a = .ersterEigentuemer := by
  cases a <;> decide

/-! ## § 364c Satz 2: Wirkung gegen Dritte -/

/-- Das Verhältnis, in dem das Verbot begründet wurde (§ 364c Satz 2). -/
inductive Verhaeltnis where
  /-- Zwischen Ehegatten. -/
  | ehegatten
  /-- Zwischen eingetragenen Partnern. -/
  | eingetragenePartner
  /-- Zwischen Eltern und Kindern. -/
  | elternUndKinder
  /-- Zwischen Wahl- oder Pflegeeltern und Wahl- oder Pflegekindern. -/
  | wahlOderPflegekinder
  /-- Zwischen einem Elternteil und dem Ehegatten oder eingetragenen Partner eines Kindes oder Wahl- oder Pflegekindes („deren Ehegatten oder eingetragenen Partnern“): Das Bezugswort von „deren“ ist offen. -/
  | ehegatteOderPartnerDesKindes
  /-- Jedes andere Verhältnis (Freunde, Geschwister, Unternehmen). -/
  | fremde
  deriving DecidableEq, Repr

/-- § 364c Satz 2: Gehört das Verhältnis zum genannten Personenkreis? Die ausdrücklich genannten Verhältnisse `ja`, jedes andere `nein` (RS0010723), die Wortlautfrage `offen`. -/
def imPersonenkreis : Verhaeltnis → Wertung
  | .ehegatten => ja
  | .eingetragenePartner => ja
  | .elternUndKinder => ja
  | .wahlOderPflegekinder => ja
  | .ehegatteOderPartnerDesKindes => offen
  | .fremde => nein

/-- § 364c Satz 2: „Gegen Dritte wirkt es dann, wenn es zwischen […] begründet und im öffentlichen Buche eingetragen wurde.“ -/
def wirktGegenDritte (v : Verhaeltnis) (eingetragen : Bool) : Wertung :=
  und (ofBool eingetragen) (imPersonenkreis v)

/-- **Befund (§ 364c Satz 2 „und im öffentlichen Buche eingetragen“):** Ohne Eintragung wirkt das Verbot in keinem Verhältnis gegen Dritte. -/
theorem ohne_eintragung_keine_drittwirkung (v : Verhaeltnis) : wirktGegenDritte v false = nein := by
  cases v <;> rfl

/-- **Befund (RS0010723):** Zwischen anderen als den genannten Personen kann das Verbot nicht begründet werden; es wirkt auch eingetragen nicht gegen Dritte. -/
theorem fremde_kein_verbot (e : Bool) : wirktGegenDritte .fremde e = nein := by
  cases e <;> rfl

/-- **Befund (§ 364c Satz 2):** Die Wirkung gegen Dritte steht fest genau dann, wenn das Verbot eingetragen ist und zwischen Ehegatten, eingetragenen Partnern, Eltern und Kindern oder Wahl- oder Pflegekindern begründet wurde. -/
theorem drittwirkung_gdw (v : Verhaeltnis) (e : Bool) :
    wirktGegenDritte v e = ja ↔
      (e = true ∧ (v = .ehegatten ∨ v = .eingetragenePartner ∨ v = .elternUndKinder ∨ v = .wahlOderPflegekinder)) := by
  cases v <;> cases e <;> simp [wirktGegenDritte, imPersonenkreis, Wertung.und, ofBool]

/-- **Befund (Wortlautfrage „deren“):** Das Verhältnis zwischen Elternteil und Ehegatten oder Partner des Kindes bleibt, eingetragen, offen; ohne Eintragung ist die Wirkung gegen Dritte auch hier ausgeschlossen. -/
theorem schwiegerkind_offen :
    wirktGegenDritte .ehegatteOderPartnerDesKindes true = offen ∧ wirktGegenDritte .ehegatteOderPartnerDesKindes false = nein := by
  decide

/-- **Beispiele (Grenzfälle beidseitig):** Eingetragen zwischen Ehegatten wirkt es gegen Dritte; nicht eingetragen zwischen denselben nicht; eingetragen zwischen Fremden nicht; der erste Eigentümer ist verpflichtet, Erbe und
    Käufer als sonstiger Rechtsnachfolger nicht. -/
theorem beispiele_364c :
    wirktGegenDritte .ehegatten true = ja ∧ wirktGegenDritte .ehegatten false = nein ∧ wirktGegenDritte .fremde true = nein ∧
    wirktGegenDritte .elternUndKinder true = ja ∧ wirktGegenDritte .wahlOderPflegekinder true = ja ∧
    schuldrechtlichVerpflichtet .ersterEigentuemer = true ∧ schuldrechtlichVerpflichtet .erbe = false ∧
    schuldrechtlichVerpflichtet .sonstigerRechtsnachfolger = false := by
  decide

/-! ## § 365: Abtretung für das allgemeine Beste -/

/-- Die Lesarten zu „gegen eine angemessene Schadloshaltung“ in § 365 (siehe Spannungen im Dateikopf). -/
inductive Lesart365 where
  /-- Wortlaut: Die Abtretung gibt es nur gegen angemessene Schadloshaltung. -/
  | wortlaut
  /-- OGH RS0010823: Enteignungen ohne Entschädigung sind zulässig. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 365: Ist eine Abtretung des Eigentums ohne Schadloshaltung zulässig, wenn das allgemeine Beste es erheischt (`allgemeinesBeste`, eine Wertung)? Nach dem Wortlaut nie; nach dem Rechtssatz, wenn die Abtretung
    erheischt ist (Annahme: ohne diese Voraussetzung gibt es keine Abtretung). -/
def ohneEntschaedigungZulaessig (l : Lesart365) (allgemeinesBeste : Wertung) : Wertung :=
  match l with
  | .wortlaut => nein
  | .rechtsprechung => allgemeinesBeste

/-- **Befund (Spannung Einschränkung):** Erheischt das allgemeine Beste die Abtretung, gehen die Lesarten auseinander (Wortlaut `nein`, Rechtsprechung `ja`). -/
theorem lesarten_weichen_ab :
    ohneEntschaedigungZulaessig .wortlaut ja = nein ∧ ohneEntschaedigungZulaessig .rechtsprechung ja = ja := by
  decide

/-- **Befund (§ 365 „Wenn es das allgemeine Beste erheischt“):** Erheischt das allgemeine Beste die Abtretung feststehend nicht, ist sie in keiner Lesart ohne Schadloshaltung zulässig. -/
theorem ohne_allgemeines_beste_nie (l : Lesart365) : ohneEntschaedigungZulaessig l nein = nein := by
  cases l <;> rfl

/-- **Befund:** Ist das allgemeine Beste offen, bleibt das Ergebnis nach der Rechtsprechung offen und nach dem Wortlaut `nein`. -/
theorem rechtsprechung_offen_bleibt_offen :
    ohneEntschaedigungZulaessig .rechtsprechung offen = offen ∧ ohneEntschaedigungZulaessig .wortlaut offen = nein := by
  decide

end AustrianLawLean.ABGB.Veraeusserungsverbot
