import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Vertretung im Prozess: Selbstvertretung, Anwaltspflicht, Bevollmächtigte (§§ 26, 28 und 29 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 26 (`NOR12020157`), § 28 (`NOR12020159`), § 29 (`NOR40192650`).

Dieses Modul bildet die Vertretung im Prozess nach den §§ 26, 28 und 29 ZPO ab (§ 27 steht in `Verfahrensgang`).

Zitate:
* **§ 26 ZPO:**
  * § 26 Abs 1: „Die Parteien können, sofern in diesem Gesetze nicht etwas anderes bestimmt ist, Processhandlungen entweder in Person oder durch Bevollmächtigte vornehmen.“
  * § 26 Abs 2: „Die Vertretung durch einen Bevollmächtigten schließt auch in jenen Fällen, in welchen die Vertretung durch Rechtsanwalt geboten ist, nicht aus, dass die Partei in Begleitung ihres Bevollmächtigten vor Gericht erscheint und daselbst neben diesem mündliche Erklärungen abgibt.“
* **§ 28 ZPO:**
  * § 28 Abs 1: „Rechtsanwälte, Notare, zur Ausübung des Richteramts befähigte Personen und Beamte der Finanzprokuratur, die die Rechtsanwaltsprüfung abgelegt haben, bedürfen, wenn sie in einem Rechtsstreit als Partei einschreiten, weder in der ersten noch in einer höheren Instanz der Vertretung durch einen Rechtsanwalt.“
  * § 28 Abs 2 Satz 1: „Wird gegen eine solche Partei während der Dauer des Processes die Disciplinarstrafe der Streichung von der Liste der Rechtsanwälte, der Entsetzung vom Amte, der Versetzung in den Ruhestand oder der Dienstentlassung verhängt, so ist von ihr für das weitere Verfahren, sofern in demselben die Vertretung durch Rechtsanwalt geboten ist, ein Rechtsanwalt zu bestellen.“
  * § 28 Abs 2 Satz 2: „Eine Unterbrechung des Verfahrens findet deshalb nicht statt.“
* **§ 29 ZPO:**
  * § 29 Abs 1: „Soweit eine Vertretung durch Rechtsanwälte nicht geboten ist, kann jede Person, die volljährig und geschäftsfähig ist und für die in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam ist, zum Bevollmächtigten bestellt werden, jedoch sind in Ehesachen (§ 49 Abs. 2 Z 2a JN) und in Sachen, deren Streitwert an Geld oder Geldeswert 5 000 Euro übersteigt, an Orten, an denen wenigstens zwei Rechtsanwälte ihren Sitz haben, nur Rechtsanwälte als Bevollmächtigte zuzulassen (relative Anwaltspflicht).“
  * § 29 Abs 2: „Der § 27 Abs. 3 gilt sinngemäß.“
  * § 29 Abs 3 Satz 1: „Personen, welche dem Richter als Winkelschreiber bekannt sind, dürfen weder zur Verhandlung, noch zu anderen Processhandlungen als Bevollmächtigte zugelassen werden.“
  * § 29 Abs 3 Satz 2: „Gegen diese Verweigerung der Zulassung ist ein abgesondertes Rechtsmittel nicht statthaft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen; nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Treffer: § 26 (17), § 28 (23), § 29 (8).
* **§ 26, OGH RS0122824** (`ECLI:AT:OGH0002:2007:RS0122824`): »Im Parteiprozess können Partei und Anwalt nebeneinander handeln. Die Partei ist nicht gehindert, Sachdispositionserklärungen auch anstelle des Bevollmächtigten persönlich vorzunehmen, dies selbst ohne dessen Wissen.« Partei und Anwalt können nebeneinander handeln (§ 26 Abs 1): `prozesshandlungMoeglich`, `begleitungMitErklaerungen`.
* **§ 26, OGH RS0118747** (`ECLI:AT:OGH0002:2004:RS0118747`): »Eine im Prozess ungültige, weil mit dem kontradiktorischen Charakter des Zivilprozesses unvereinbare Vertretung liegt nur vor, wenn der Vertreter beide Parteien vertritt oder wenn die Partei« Ungültig ist nur die Vertretung beider Parteien oder des Gegners; das Modell rechnet das nicht.
* **§ 28, OGH RS0035758** (`ECLI:AT:OGH0002:1987:RS0035758`): »Wer auf die Ausübung der Rechtsanwaltschaft freiwillig verzichtet hat, bedarf gemäß § 28 Abs 1 ZPO in eigener Sache als Partei nicht der Vertretung durch einen Rechtsanwalt.« Der auf die Rechtsanwaltschaft verzichtende Rechtsanwalt braucht in eigener Sache keinen Anwalt; das Modell hält dies als `Gruppe`.
* **§ 28, OGH RS0119575** (`ECLI:AT:OGH0002:2004:RS0119575`): »Hat ein Rechtsanwalt auf die Ausübung der Rechtsanwaltschaft verzichtet, bleibt er - wie ein pensionierter Richter - in eigenen Angelegenheiten von der Anwaltspflicht befreit.« Ebenso bleibt ein Rechtsanwalt, der verzichtet hat, wie ein pensionierter Richter von der Anwaltspflicht befreit.
* **§ 28, OGH RS0112282** (`ECLI:AT:OGH0002:1999:RS0112282`): »Ein Rechtsanwalt, der seine Befugnis zur Ausübung der Rechtsanwaltschaft erst während der Dauer eines Prozesses, den er in eigener Sache führt, einbüßt, verliert das Recht zur Selbstvertretung nur dann, wenn er aufgrund einer Disziplinarstrafe von der Rechtsanwaltsliste gestrichen wird.« Ein Rechtsanwalt, der seine Befugnis während des Prozesses einbüßt, verliert das Recht zur Selbstvertretung nur bei Streichung aus der Liste wegen einer Disziplinarstrafe; das ist die Eingabe `Strafe` von `eigenvertretung`.
* **§ 28, OGH RS0132799** (`ECLI:AT:OGH0002:2019:RS0132799`): »Universitätsprofessoren einer österreichischen rechtswissenschaftlichen Fakultät, die für eines der judiziellen Fächer der Richteramtsprüfung (Bürgerliches Recht, Arbeits- und Sozialrecht, Unternehmensrecht, Zivilverfahrensrecht, Strafrecht) ernannt sind, sind von der Anwaltspflicht befreit.« Auch Universitätsprofessoren der Rechtswissenschaft sind von der Anwaltspflicht befreit; das Modell kennt die Gruppe nicht (siehe Nicht modelliert).
* **§ 29, OGH RS0035733** (`ECLI:AT:OGH0002:1992:RS0035733`): »Die im § 27 Abs 3 und im § 29 Abs 2 ZPO vorgesehene Ausnahme von der (absoluten und relativen) Anwaltspflicht erstreckt sich auf alle Erklärungen der Parteien, die für das Zustandekommen des Vergleiches von Bedeutung sind.« Die Ausnahme für den Vergleich erstreckt sich auf alle Erklärungen der Parteien; das Modell: `relative_anwaltspflicht_vergleich`.
* **§ 29, OGH RS0035581** (`ECLI:AT:OGH0002:1993:RS0035581`): »Die Bestimmung des § 29 Abs 1 ZPO, daß soweit eine Vertretung durch Rechtsanwälte nicht geboten ist - jede eigenberechtigte Person zum Bevollmächtigten bestellt werden kann, schließt die Vertretung durch eine juristische Person, also auch durch einen Verein aus.« Auch ein Verein als juristische Person kann nicht Bevollmächtigter sein (zum früheren Wortlaut »eigenberechtigte Person«; siehe Wortlautfragen unter Spannungen); das Modell: `juristische_person_offen`.
* **§ 29, OGH RS0035632** (`ECLI:AT:OGH0002:1984:RS0035632`): »Nur österreichische Rechtsanwälte sind (bei Anwaltszwang) als Bevollmächtigte zuzulassen.« Nur österreichische Rechtsanwälte sind bei Anwaltszwang als Bevollmächtigte zuzulassen.
* **§ 29, OGH RS0046182** (`ECLI:AT:OGH0002:1990:RS0046182`): »Findet nach § 55 Abs 4 JN (jetzt § 55 Abs 5 JN) eine Zusammenrechnung nicht statt, so gilt dies auch für den Bereich der relativen Anwaltspflicht. Es kommt also auf die Einzelstreitwerte an.« Bei der relativen Anwaltspflicht werden die Streitwerte nicht zusammengerechnet; das Modell nimmt den Einzelstreitwert als Eingabe (`Sache`).
* **§ 29, OGH RS0035846** (`ECLI:AT:OGH0002:1963:RS0035846`): »Über die Frage der Einschreiterbefugnis nach § 29 Abs 2 ZPO hat das Gericht, bei dem der Bevollmächtigte einschreitet, nach pflichtgemäßen Ermessen und abschließend zu befinden. Gegen die Zulassung gibt es kein Rechtsmittel.« Der Rechtssatz zählt noch nach früherem Stand („§ 29 Abs 2 ZPO“); im heutigen § 29 verweist Abs 2 auf § 27 Abs 3, die Zulassung des Bevollmächtigten und das fehlende Rechtsmittel stehen in Abs 3 (Satz 1 und 2). Der Rechtssatz spricht von der „Zulassung“, Abs 3 Satz 2 von der „Verweigerung der Zulassung“; das Modell bezieht ihn aus dem Sinn auf `rechtsmittelGegenVerweigerung` (kein abgesondertes Rechtsmittel) und nimmt das Ermessen nicht auf (`winkelschreiberZulassung` kennt nur den dem Richter bekannten Winkelschreiber). Die Übertragung auf die heutige Zählung ist eine Auslegung.
* **gelesen, nicht verwertet** (§§ 26, 28, 29): RL0000259 (Kostenersatz des emeritierten Rechtsanwalts), RS0127987 (Sachwalter, der Rechtsanwalt ist, braucht keine Prozessvollmacht), RS0035571 (nur natürliche Personen als Prozessbevollmächtigte), RS0119361 (im Ausland erteilte Vollmacht richtet sich nach inländischem Recht).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 29 Abs 1 nennt jede Person, die „volljährig und geschäftsfähig ist“ und unter keiner wirksamen Erwachsenenvertretung steht. OGH RS0035581 schließt zum früheren Wortlaut („eigenberechtigte Person“) die Vertretung durch eine juristische Person, auch einen Verein, aus. Ob das für den heutigen Wortlaut gilt, hat der OGH in den gelesenen Treffern nicht gesagt. Das Modell hat dafür die Eingabe `natuerlichePerson`: Ist sie `false`, bleibt das Ergebnis `offen` (`juristische_person_offen`); der Wortlaut allein gäbe `nichtGeregelt`, die Rechtsprechung `ausgeschlossen`.
* § 26 Abs 1 und Abs 2: Wo keine Anwaltspflicht besteht, können Parteien selbst handeln oder sich vertreten lassen; § 26 regelt nicht, was bei Anwaltspflicht gilt (`prozesshandlungMoeglich`).
* § 28 Abs 1 und Abs 2: Ob die Selbstvertretung bei Strafe zulässig bleibt, hängt von der Strafe und der weiteren Anwaltspflicht ab (`eigenvertretung`); das Verfahren wird deshalb (wegen der Strafe) nicht unterbrochen (`unterbrechung_nur_wegen_strafe_ausgeschlossen`).
* § 29 Abs 2 und Abs 3: Ob die Zulassung eines Bevollmächtigten ohne Rechtsanwaltseigenschaft „zulässig“ ist, entscheidet das Gericht; das Modell lässt die Rechtsmittelfrage (`rechtsmittelGegenVerweigerung`) getrennt.

## Befunde

* **Prozesshandlungen (`prozesshandlung_beispiele`, `begleitung_unabhaengig_von_anwaltspflicht`, `begleitung_beispiele`):** Neben dem Anwalt kann die Partei handeln und ihn begleiten.
* **Eigenvertretung (`eigenvertretung_beispiele`, `strafe_erzwingt_bestellung`, `strafe_ohne_anwaltspflicht`, `andere_person_nicht_geregelt`, `selbstvertretung_in_jeder_instanz`, `unterbrechung_nur_wegen_strafe_ausgeschlossen`):** Der Rechtsanwalt in eigener Sache darf sich selbst vertreten; nach Strafe ist ein Anwalt zu bestellen, wenn Anwaltspflicht besteht.
* **Relative Anwaltspflicht (`relative_anwaltspflicht_streitwertgrenze`, `relative_anwaltspflicht_ortsgrenze`, `relative_anwaltspflicht_ehesache`, `relative_anwaltspflicht_vergleich`):** Bei Landesgerichten, Streitwert über der Grenze, außer bei Vergleich und Ehesache.
* **Zulassung (`zulassung_laie_ausgeschlossen`, `zulassung_rechtsanwalt`, `zulassung_laie_unter_grenze`, `zulassung_laie_ohne_zweiten_anwalt`, `zulassung_minderjaehrig_nicht_geregelt`, `zulassung_ungeschaeftsfaehig_nicht_geregelt`, `zulassung_mit_erwachsenenvertretung_nicht_geregelt`, `zulassung_bei_absoluter_anwaltspflicht`, `juristische_person_offen`):** Ohne Anwaltspflicht kann jede volljährige, geschäftsfähige natürliche Person ohne Erwachsenenvertretung Bevollmächtigter sein (`juristische_person_offen`: bei juristischen Personen `offen`), bei Minderjährigen ist nichts geregelt.
* **Winkelschreiber (`winkelschreiber_beispiele`).**

**Annahmen:**
* Alle Tatsachen sind Eingaben; die absolute Anwaltspflicht kommt aus `Verfahrensgang.absoluteAnwaltspflicht`.
* `musterLaie`, `musterSache` und `musterVergleich` sind Beispieleingaben, keine Voreinstellungen.

## Mutationstest

`tools/mutiere.py`: 44 Mutanten, 34 gültig, 34 getötet, 0 überlebt, 10 ungültig. Sätze ohne brechenden Mutanten (2 von 23: `begleitung_unabhaengig_von_anwaltspflicht`, `zulassung_bei_absoluter_anwaltspflicht`). Es gibt keinen Überlebenden. Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Die Beispieleingaben `musterLaie`, `musterSache`, `musterVergleich` werden bewusst nicht mutiert.

## Nicht modelliert

* Die Vertretung durch Universitätsprofessoren und andere von der Anwaltspflicht befreite Personen, die Ablehnung der Vertretung beider Parteien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 28, 29 ZPO, OGH RS0035581 | `relative_anwaltspflicht_streitwertgrenze`, `strafe_erzwingt_bestellung`, `zulassung_laie_unter_grenze`, `unterbrechung_nur_wegen_strafe_ausgeschlossen`

namespace AustrianLawLean.ZPO.Prozessvertretung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Verfahrensgang (Ebene Handlung absoluteAnwaltspflicht grenzeAnwaltspflicht)

/-! ## In Person oder durch Bevollmächtigte (§ 26) -/

/-- Die Weise, in der eine Partei eine Prozesshandlung vornimmt. -/
inductive Weise where
  | inPerson
  | durchBevollmaechtigte
  deriving DecidableEq, Repr

/-- Kann die Partei die Prozesshandlung in dieser Weise vornehmen? ‚Sofern nicht etwas anderes bestimmt ist‘: Besteht Anwaltspflicht
    (`anwaltspflicht`, siehe `Verfahrensgang.absoluteAnwaltspflicht`), regelt § 26 Abs 1 die Vornahme in Person nicht; die Vornahme durch
    Bevollmächtigte (bei Anwaltspflicht: durch Rechtsanwälte, § 27) bleibt möglich.
    @key p26/abs1 -/
def prozesshandlungMoeglich (anwaltspflicht : Bool) (w : Weise) : Ausgang :=
  match w with
  | .inPerson => if anwaltspflicht then .nichtGeregelt else .besteht
  | .durchBevollmaechtigte => .besteht

/-- Kann die Partei in Begleitung ihres Bevollmächtigten vor Gericht erscheinen und neben ihm mündliche Erklärungen abgeben? Auch dann, wenn
    die Vertretung durch einen Rechtsanwalt geboten ist (der Umstand ist unerheblich: `begleitung_unabhaengig_von_anwaltspflicht`); ohne
    Vertretung durch einen Bevollmächtigten regelt Abs 2 nichts.
    @key p26/abs2 -/
def begleitungMitErklaerungen (_anwaltspflicht vertretungDurchBevollmaechtigten : Bool) : Ausgang :=
  if vertretungDurchBevollmaechtigten then .besteht else .nichtGeregelt

theorem prozesshandlung_beispiele :
    prozesshandlungMoeglich false .inPerson = .besteht ∧ prozesshandlungMoeglich true .inPerson = .nichtGeregelt ∧
    prozesshandlungMoeglich false .durchBevollmaechtigte = .besteht ∧ prozesshandlungMoeglich true .durchBevollmaechtigte = .besteht := by
  decide

theorem begleitung_unabhaengig_von_anwaltspflicht (v : Bool) :
    begleitungMitErklaerungen true v = begleitungMitErklaerungen false v := rfl

theorem begleitung_beispiele :
    begleitungMitErklaerungen true true = .besteht ∧ begleitungMitErklaerungen false false = .nichtGeregelt := by decide

/-! ## Anwälte, Notare und Richteramtsbefähigte als Partei (§ 28) -/

/-- Die Berufsgruppen des § 28 Abs 1. -/
inductive Gruppe where
  | rechtsanwalt
  | notar
  | richteramtsbefaehigt
  /-- Beamte der Finanzprokuratur, die die Rechtsanwaltsprüfung abgelegt haben. -/
  | finanzprokuraturMitRechtsanwaltspruefung
  /-- Jede andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Disziplinarstrafen des § 28 Abs 2, die eine Bestellung erzwingen, und alle anderen. -/
inductive Strafe where
  | streichungVonDerListe
  | entsetzungVomAmt
  | versetzungInDenRuhestand
  | dienstentlassung
  | andere
  deriving DecidableEq, Repr

/-- Die Lage der Selbstvertretung. -/
inductive Eigenvertretung where
  /-- Die Partei bedarf der Vertretung durch einen Rechtsanwalt nicht. -/
  | selbstZulaessig
  /-- Für das weitere Verfahren ist ein Rechtsanwalt zu bestellen. -/
  | rechtsanwaltZuBestellen
  /-- § 28 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Bedarf eine in eigener Sache als Partei einschreitende Person der Vertretung durch einen Rechtsanwalt?
    * @key p28/abs1
    Rechtsanwälte, Notare, zur Ausübung des Richteramts befähigte Personen und Beamte der Finanzprokuratur mit
      Rechtsanwaltsprüfung brauchen als Partei weder in der ersten noch in einer höheren Instanz die Vertretung durch einen Rechtsanwalt
      (Stufe der Instanz ohne Einfluss: `selbstvertretung_in_jeder_instanz`). Für andere Personen regelt § 28 nichts.
    * @key p28/abs2/satz1
    Wird während des Prozesses eine der vier Disziplinarstrafen verhängt, ist für das weitere Verfahren, sofern
      dort Anwaltspflicht besteht, ein Rechtsanwalt zu bestellen. Gibt es im weiteren Verfahren keine Anwaltspflicht, bleibt es bei
      Abs 1. -/
def eigenvertretung (g : Gruppe) (strafeImProzess : Strafe) (anwaltspflichtImWeiterenVerfahren : Bool) : Eigenvertretung :=
  match g with
  | .andere => .nichtGeregelt
  | _ =>
    match strafeImProzess with
    | .andere => .selbstZulaessig
    | _ => if anwaltspflichtImWeiterenVerfahren then .rechtsanwaltZuBestellen else .selbstZulaessig

/-- Wird das Verfahren unterbrochen? § 28 Abs 2 Satz 2 schließt die Unterbrechung nur „deshalb“ aus, das heißt wegen der Verhängung der
    Disziplinarstrafe (`ausgeschlossen`). Aus einem anderen Grund sagt der Satz nichts (`nichtGeregelt`).
    @key p28/abs2/satz2 -/
def unterbrechungWegenStrafe (wegenDerStrafe : Bool) : Ausgang :=
  if wegenDerStrafe then .ausgeschlossen else .nichtGeregelt

theorem eigenvertretung_beispiele :
    eigenvertretung .rechtsanwalt .andere true = .selbstZulaessig ∧ eigenvertretung .notar .andere true = .selbstZulaessig ∧
    eigenvertretung .richteramtsbefaehigt .andere true = .selbstZulaessig ∧
    eigenvertretung .finanzprokuraturMitRechtsanwaltspruefung .andere true = .selbstZulaessig ∧
    eigenvertretung .andere .andere true = .nichtGeregelt := by decide

theorem strafe_erzwingt_bestellung :
    eigenvertretung .rechtsanwalt .streichungVonDerListe true = .rechtsanwaltZuBestellen ∧
    eigenvertretung .notar .entsetzungVomAmt true = .rechtsanwaltZuBestellen ∧
    eigenvertretung .richteramtsbefaehigt .versetzungInDenRuhestand true = .rechtsanwaltZuBestellen ∧
    eigenvertretung .finanzprokuraturMitRechtsanwaltspruefung .dienstentlassung true = .rechtsanwaltZuBestellen := by decide

/-- Ohne Anwaltspflicht im weiteren Verfahren (Grenzfall) bleibt die Selbstvertretung zulässig. -/
theorem strafe_ohne_anwaltspflicht :
    eigenvertretung .rechtsanwalt .streichungVonDerListe false = .selbstZulaessig := by decide

/-- Feststehend: andere Personen unterliegen § 28 nicht, auch bei einer Strafe. -/
theorem andere_person_nicht_geregelt (s : Strafe) (a : Bool) : eigenvertretung .andere s a = .nichtGeregelt := by
  cases s <;> rfl

theorem selbstvertretung_in_jeder_instanz (g : Gruppe) (h : g ≠ .andere) (a : Bool) :
    eigenvertretung g .andere a = .selbstZulaessig := by
  cases g <;> simp_all [eigenvertretung]

theorem unterbrechung_nur_wegen_strafe_ausgeschlossen :
    unterbrechungWegenStrafe true = .ausgeschlossen ∧ unterbrechungWegenStrafe false = .nichtGeregelt := by decide

/-! ## Bevollmächtigte ohne Anwaltspflicht, relative Anwaltspflicht (§ 29 Abs 1 und 2) -/

/-- Der Bevollmächtigte, der nicht notwendig Rechtsanwalt ist. -/
structure Bevollmaechtigter where
  /-- Die Person ist ein Mensch (keine juristische Person, kein Verein). -/
  natuerlichePerson : Bool
  /-- Die Person ist volljährig. -/
  volljaehrig : Bool
  /-- Sie ist geschäftsfähig. -/
  geschaeftsfaehig : Bool
  /-- Für sie ist in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt, und eine gewählte oder gesetzliche Erwachsenenvertretung
      oder Vorsorgevollmacht ist nicht wirksam. -/
  ohneErwachsenenvertretung : Bool
  /-- Sie ist Rechtsanwalt. -/
  istRechtsanwalt : Bool

/-- Die Sache, in der der Bevollmächtigte einschreiten soll. -/
structure Sache where
  /-- Die Ebene des Gerichts. -/
  ebene : Ebene
  /-- Die Prozesshandlung mit Streitwert (Cent) und Ausnahmen (siehe `Verfahrensgang.Handlung`). -/
  handlung : Handlung
  /-- Es handelt sich um eine Ehesache (§ 49 Abs 2 Z 2a JN). -/
  ehesache : Bool
  /-- Die Zahl der Rechtsanwälte, die am Ort ihren Sitz haben. -/
  rechtsanwaelteAmOrt : Nat

/-- Besteht relative Anwaltspflicht? In Ehesachen und in Sachen, deren Streitwert 5 000 Euro übersteigt, an Orten, an denen wenigstens zwei
    Rechtsanwälte ihren Sitz haben, soweit die Vertretung durch Rechtsanwälte nicht schon absolut geboten ist (`absoluteAnwaltspflicht`).
    Nach Abs 2 gilt § 27 Abs 3 sinngemäß: Bei Erweiterung des Klagebegehrens in der Tagsatzung und bei Vergleichen vor einem Bezirksgericht
    besteht sie nicht (nur vor dem Bezirksgericht; vor höheren Gerichten ist die absolute Anwaltspflicht ohnehin gegeben). Der Streitwert
    muss 5 000 Euro (500 000 Cent) übersteigen: bei genau 5 000 Euro besteht sie nicht.
    * @key p29/abs1 (relative Anwaltspflicht)
    * @key p29/abs2 -/
def relativeAnwaltspflicht (s : Sache) : Bool :=
  !absoluteAnwaltspflicht s.ebene s.handlung
    && !(s.ebene == .bezirksgericht && s.handlung.erweiterungOderVergleich)
    && (s.ehesache || decide (grenzeAnwaltspflicht < s.handlung.streitwert))
    && decide (2 ≤ s.rechtsanwaelteAmOrt)

/-- Kann die Person zum Bevollmächtigten bestellt werden?
    @key p29/abs1
    Soweit eine Vertretung durch Rechtsanwälte nicht geboten ist, jede volljährige, geschäftsfähige natürliche Person ohne
    Erwachsenenvertretung; bei relativer Anwaltspflicht nur Rechtsanwälte (`ausgeschlossen` für andere). Ist die Vertretung durch Rechtsanwälte
    geboten, regelt Abs 1 die Bestellung nicht, ebenso nicht für Personen, die die Eigenschaften nicht erfüllen. Eine juristische Person
    (auch ein Verein) ist `offen`: Der Wortlaut („jede Person, die volljährig und geschäftsfähig ist“) gewährt sie nicht (dann `nichtGeregelt`),
    der OGH hat sie zum früheren Wortlaut („eigenberechtigte Person“) ausgeschlossen (RS0035581: `ausgeschlossen`); ob die Rechtsprechung
    auf den neuen Wortlaut übertragbar ist, ist nicht entschieden (Übertragung wäre eine Analogie). -/
def bevollmaechtigterZulaessig (s : Sache) (b : Bevollmaechtigter) : Ausgang :=
  if absoluteAnwaltspflicht s.ebene s.handlung then .nichtGeregelt
  else if !b.natuerlichePerson then .offen
  else if !(b.volljaehrig && b.geschaeftsfaehig && b.ohneErwachsenenvertretung) then .nichtGeregelt
  else if relativeAnwaltspflicht s && !b.istRechtsanwalt then .ausgeschlossen
  else .besteht

/-- Muster: ein Bevollmächtigter ohne Rechtsanwaltseigenschaft mit allen Eigenschaften. -/
def musterLaie : Bevollmaechtigter :=
  { natuerlichePerson := true, volljaehrig := true, geschaeftsfaehig := true, ohneErwachsenenvertretung := true, istRechtsanwalt := false }

/-- Muster: eine Sache vor dem Bezirksgericht, in der die Anwaltspflicht nicht absolut besteht (wertunabhängige Sache), mit zwei
    Rechtsanwälten am Ort. -/
def musterSache (streitwert : Nat) (ehesache : Bool) : Sache :=
  { ebene := .bezirksgericht, handlung := { streitwert := streitwert, wertunabhaengigBezirksgericht := true }, ehesache := ehesache,
    rechtsanwaelteAmOrt := 2 }

/-- Grenzfall des Streitwerts: Bei 5 000,00 Euro besteht keine relative Anwaltspflicht, bei 5 000,01 Euro besteht sie. -/
theorem relative_anwaltspflicht_streitwertgrenze :
    relativeAnwaltspflicht (musterSache 500000 false) = false ∧ relativeAnwaltspflicht (musterSache 500001 false) = true := by decide

/-- Grenzfall der Rechtsanwälte am Ort: bei einem Rechtsanwalt keine relative Anwaltspflicht, bei zwei besteht sie. -/
theorem relative_anwaltspflicht_ortsgrenze :
    relativeAnwaltspflicht { musterSache 500001 false with rechtsanwaelteAmOrt := 1 } = false ∧
    relativeAnwaltspflicht { musterSache 500001 false with rechtsanwaelteAmOrt := 2 } = true ∧
    relativeAnwaltspflicht { musterSache 500001 false with rechtsanwaelteAmOrt := 0 } = false := by decide

/-- Ehesachen: relative Anwaltspflicht unabhängig vom Streitwert. -/
theorem relative_anwaltspflicht_ehesache :
    relativeAnwaltspflicht (musterSache 0 true) = true ∧ relativeAnwaltspflicht (musterSache 0 false) = false := by decide

/-- Muster: ein Vergleich oder eine Erweiterung vor dem Bezirksgericht in einer wertunabhängigen Sache. -/
def musterVergleich : Handlung :=
  { streitwert := 600000, wertunabhaengigBezirksgericht := true, erweiterungOderVergleich := true }

/-- Abs 2: Vergleich oder Erweiterung vor dem Bezirksgericht nimmt die relative Anwaltspflicht aus. -/
theorem relative_anwaltspflicht_vergleich :
    relativeAnwaltspflicht { musterSache 600000 true with handlung := musterVergleich } = false := by decide

theorem zulassung_laie_ausgeschlossen :
    bevollmaechtigterZulaessig (musterSache 600000 false) musterLaie = .ausgeschlossen := by decide

theorem zulassung_rechtsanwalt :
    bevollmaechtigterZulaessig (musterSache 600000 false) { musterLaie with istRechtsanwalt := true } = .besteht := by decide

theorem zulassung_laie_unter_grenze :
    bevollmaechtigterZulaessig (musterSache 500000 false) musterLaie = .besteht := by decide

theorem zulassung_laie_ohne_zweiten_anwalt :
    bevollmaechtigterZulaessig { musterSache 600000 false with rechtsanwaelteAmOrt := 1 } musterLaie = .besteht := by decide

theorem zulassung_minderjaehrig_nicht_geregelt :
    bevollmaechtigterZulaessig (musterSache 500000 false) { musterLaie with volljaehrig := false } = .nichtGeregelt := by decide

theorem zulassung_ungeschaeftsfaehig_nicht_geregelt :
    bevollmaechtigterZulaessig (musterSache 500000 false) { musterLaie with geschaeftsfaehig := false } = .nichtGeregelt := by decide

theorem zulassung_mit_erwachsenenvertretung_nicht_geregelt :
    bevollmaechtigterZulaessig (musterSache 500000 false) { musterLaie with ohneErwachsenenvertretung := false } = .nichtGeregelt := by
  decide

/-- Eine juristische Person (Verein) als Bevollmächtigter: Wortlaut und Rechtsprechung (RS0035581, zum früheren Wortlaut) gehen auseinander,
    das Ergebnis bleibt `offen`; ein Rechtsanwalt unter den Eigenschaften ändert daran nichts, bei absoluter Anwaltspflicht regelt Abs 1 nichts. -/
theorem juristische_person_offen :
    bevollmaechtigterZulaessig (musterSache 500000 false) { musterLaie with natuerlichePerson := false } = .offen ∧
    bevollmaechtigterZulaessig (musterSache 600000 false) { musterLaie with natuerlichePerson := false } = .offen ∧
    bevollmaechtigterZulaessig { musterSache 600000 false with ebene := .hoehereGerichte } { musterLaie with natuerlichePerson := false } =
      .nichtGeregelt := by decide

/-- Bei absoluter Anwaltspflicht (Landesgericht) regelt § 29 Abs 1 nichts. -/
theorem zulassung_bei_absoluter_anwaltspflicht :
    bevollmaechtigterZulaessig { musterSache 600000 false with ebene := .hoehereGerichte } musterLaie = .nichtGeregelt := by decide

/-! ## Winkelschreiber (§ 29 Abs 3) -/

/-- Darf ein dem Richter als Winkelschreiber bekannter Mensch als Bevollmächtigter zugelassen werden? Weder zur Verhandlung noch zu
    anderen Prozesshandlungen (`ausgeschlossen`). Ist er nicht bekannt, sagt Abs 3 nichts.
    @key p29/abs3/satz1 -/
def winkelschreiberZulassung (demRichterBekannt : Bool) : Ausgang :=
  if demRichterBekannt then .ausgeschlossen else .nichtGeregelt

/-- Gibt es gegen die Verweigerung der Zulassung ein abgesondertes Rechtsmittel? Nein, wenn die Zulassung nach Abs 3 verweigert wurde.
    @key p29/abs3/satz2 -/
def rechtsmittelGegenVerweigerung (verweigertNachAbs3 : Bool) : Ausgang :=
  if verweigertNachAbs3 then .ausgeschlossen else .nichtGeregelt

theorem winkelschreiber_beispiele :
    winkelschreiberZulassung true = .ausgeschlossen ∧ winkelschreiberZulassung false = .nichtGeregelt ∧
    rechtsmittelGegenVerweigerung true = .ausgeschlossen ∧ rechtsmittelGegenVerweigerung false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Prozessvertretung
