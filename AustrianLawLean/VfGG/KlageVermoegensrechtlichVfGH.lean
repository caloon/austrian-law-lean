import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.VfGHZustaendigkeit

/-!
# Klage auf vermögensrechtliche Ansprüche beim Verfassungsgerichtshof (§§ 37 bis 41 VfGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, VfGG (Gesetzesnummer `10000245`): § 37 (`NOR40147825`), § 38 (`NOR40147826`), § 39 (`NOR40254659`), § 40 (`NOR12004594`), § 41 (`NOR40147827`).

Zitate:
* **§ 37 VfGG:**
  * § 37: „Das Begehren ist in einer Klage zu stellen, die gegen den Bund, gegen ein Land, gegen eine Gemeinde oder gegen einen Gemeindeverband als beklagte Partei gerichtet wird.“
* **§ 38 VfGG:**
  * § 38: „Die Klage kann auch auf Feststellung des Bestehens oder Nichtbestehens eines Rechtes oder Rechtsverhältnisses gerichtet werden, wenn die klagende Partei ein rechtliches Interesse daran hat, dass das Recht oder das Rechtsverhältnis alsbald festgestellt werde.“
* **§ 39 VfGG:**
  * § 39 Abs 1 Satz 1: „Eine Ausfertigung der Klage samt deren Beilagen ist der beklagten Partei mit dem Auftrage zuzustellen, innerhalb einer bestimmten Frist eine Gegenschrift einzubringen.“
  * § 39 Abs 1 Satz 2: „Die Frist ist mit mindestens zwei Wochen zu bemessen.“
  * § 39 Abs 2: „Zur Vorbereitung der Entscheidung kann den Parteien auch die Erstattung weiterer Äußerungen und Gegenäußerungen innerhalb zu bestimmender Fristen freigestellt werden.“
  * § 39 Abs 3: „Eine Verlängerung dieser Fristen kann nur aus erheblichen Gründen bewilligt werden; die Zustimmung der Gegenpartei ist hiezu weder erforderlich noch ausreichend.“
* **§ 40 VfGG:**
  * § 40: „Nach Einlangen der Gegenschrift und weiterer etwa verlangter Äußerungen oder nach Ablauf der Fristen beraumt der Präsident die Verhandlung an.“
* **§ 41 VfGG:**
  * § 41 Satz 1: „Dem unterliegenden Teil kann auf Antrag der Ersatz der Prozesskosten auferlegt werden.“
  * § 41 Satz 2: „Der Ersatz von Kosten kann auf Antrag auch der klagenden Partei auferlegt werden, wenn sie die von ihr eingebrachte Klage vor Beginn der öffentlichen mündlichen Verhandlung zurückzieht und der beklagten Partei bereits Kosten erwachsen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 37, § 38, § 39, § 40 und § 41 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VfGG §37“ usw. im RIS (Justiz) nichts verzeichnet ist).
Nicht abgefragt: VwGH und VfGH. Die Rechtsprechung des OGH zur Abgrenzung des Art 137 B-VG gegen den ordentlichen Rechtsweg steht in `AustrianLawLean.BVG.VfGHZustaendigkeit` (dort gelesen und eingeordnet); sie betrifft die Zuständigkeit, nicht das Verfahren der §§ 37 bis 41.

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Beklagte Partei (§ 37):** Der Satz nennt Bund, Land, Gemeinde und Gemeindeverband als mögliche beklagte Parteien (wie Art 137 B-VG); ein anderer Rechtsträger ist `offen`, nicht `nein` (`AustrianLawLean.BVG.VfGHZustaendigkeit.gegnerGenannt`). Ob ein Anspruch gegen eine Körperschaft öffentlichen Rechts, die keine Gebietskörperschaft ist, hierher gehört, sagt der Text nicht.
* **Rechtliches Interesse (§ 38):** „alsbald festgestellt“ und „rechtliches Interesse“ sind Wertungen; sie sind Eingaben ohne Voreinstellung.
* **Bemessung der Frist (§ 39 Abs 1 Satz 2):** „mindestens zwei Wochen“ wird als Zeitraum von der Zustellung bis zum Fristende gelesen: Das Ende liegt nicht vor dem vierzehnten Tag nach der Zustellung (§ 125 Abs 1 ZPO: der Tag der Zustellung zählt nicht mit). Ob die Frist auch mit Tagen oder Kalendertag bemessen werden darf, sagt der Text nicht; das Modell prüft nur den Abstand.
* **Verlängerung (§ 39 Abs 3):** „diese Fristen“ sind die Fristen nach Abs 1 und Abs 2. Das Modell prüft nur die Wertung „erhebliche Gründe“; Zahl und Dauer der Verlängerungen regelt der Text nicht.
* **Auferlegung ohne Obsiegen (§ 41 Satz 1):** Der Text nennt nur den „unterliegenden Teil“. Für die obsiegende Partei sagt er nichts; das Modell liefert `offen`, nicht `nein`. Ebenso ist offen, ob bei Zurückziehung nach Beginn der Verhandlung Satz 1 gilt (wer ist dann „unterliegend“?).
* **Kostenersatz und § 27:** § 27 verlangt eine ausdrückliche Bestimmung; § 41 ist sie (`AustrianLawLean.VfGG.KostenOrdnungsstrafenVfGH.kostenersatzMoeglich`).

## Befunde

* **Klage und Beklagte (`klage_faelle`):** Nur in Klageform; Bund, Land, Gemeinde und Gemeindeverband als Beklagte `ja`, andere `offen`; dieselbe Aufzählung wie Art 137 B-VG (`klage_beklagter_wie_art137`).
* **Feststellungsklage (`feststellungsklage_faelle`):** Fehlt das rechtliche Interesse feststehend, ist sie unzulässig, auch wenn die Klage sonst offen ist.
* **Zustellung der Klage (`zustellung_faelle`):** Klage samt Beilagen, Auftrag zur Gegenschrift und Fristsetzung sind alle nötig.
* **Frist für die Gegenschrift (`gegenschriftfrist_grenzen`):** 14 Tage nach der Zustellung sind genug, 13 nicht.
* **Verlängerung (`verlaengerung_zustimmung_unerheblich`, `verlaengerung_faelle`):** Nur bei erheblichen Gründen; die Zustimmung der Gegenpartei ändert nichts.
* **Anberaumung (`anberaumung_faelle`):** Nach der Gegenschrift und den verlangten weiteren Äußerungen, oder nach Ablauf der Fristen; sonst sagt § 40 nichts.
* **Kosten (`kostenersatz41_faelle`):** Auf Antrag dem Unterliegenden; dem Kläger, der vor Beginn der Verhandlung zurückzieht, wenn der Beklagten schon Kosten erwachsen sind.

**Annahmen:**
* Tageszahlen zählen fortlaufend; die Rechnung des Fristendes (Verschiebung auf einen Werktag) steht in `AustrianLawLean.VfGG.FristberechnungVfGH`, hier nicht benötigt.
* Das Ende der Gegenschriftfrist ist eine Eingabe (Tageszahl).

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 31 Mutanten, 31 gültig, 30 getötet, 1 überlebt, 0 ungültig.
* Überlebender: `feststellungsklageZulaessig`, Vertauschen der Argumente von `Wertung.und`: gleichwertig, die Kleene-Verknüpfung ist kommutativ.
* Sätze ohne brechenden Mutanten: `verlaengerung_zustimmung_unerheblich` (Unerheblichkeit) und `verlaengerung_faelle` (Fallsatz).
* Definition ohne gültigen Mutanten: `verlaengerungMoeglich`. Handmutant: GETÖTET.

## Nicht modelliert

* @nicht-modelliert p39/abs2: Befugnis des Gerichtshofes („kann“) ohne Voraussetzung und ohne Mindestfrist („innerhalb zu bestimmender Fristen“); Rechenregel gibt es nicht
* Die Zulässigkeitsvoraussetzungen der Klage nach Art 137 B-VG (`AustrianLawLean.BVG.VfGHZustaendigkeit.vfghZustaendigArt137`), die Form der Klage und die Verhandlung selbst (siehe `AustrianLawLean.VfGG.MuendlicheVerhandlungVfGH`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 41 VfGG (Klage auf vermögensrechtliche Ansprüche nach Art 137 B-VG: beklagte Partei, Feststellungsklage, Gegenschrift und Fristen, Anberaumung, Kosten) | `klage_beklagter_wie_art137`, `feststellungsklage_faelle`, `zustellung_faelle`, `gegenschriftfrist_grenzen`, `verlaengerung_zustimmung_unerheblich`, `anberaumung_faelle`, `kostenersatz41_faelle`

namespace AustrianLawLean.VfGG.KlageVermoegensrechtlichVfGH

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BVG.VfGHZustaendigkeit (Anspruchsgegner gegnerGenannt)

/-! ## § 37: Klage -/

/-- § 37 VfGG: Das Begehren ist in einer Klage zu stellen, die gegen den Bund, ein Land, eine Gemeinde oder einen Gemeindeverband als beklagte Partei gerichtet wird. Eingänge: das Begehren wird als Klage gestellt, der Beklagte.
    `nein`: nicht in Klageform; `ja`: Klage gegen einen Genannten; `offen`: gegen einen anderen Rechtsträger.
    @key p37/t1 -/
def klageformUndBeklagter (alsKlage : Bool) (beklagter : Anspruchsgegner) : Wertung :=
  if alsKlage then gegnerGenannt beklagter else .nein

/-- **Satz (Fälle, beidseitig):** Die vier Genannten ja, ein anderer offen, ohne Klageform nein. -/
theorem klage_faelle :
    klageformUndBeklagter true .bund = .ja ∧ klageformUndBeklagter true .land = .ja ∧ klageformUndBeklagter true .gemeinde = .ja ∧
    klageformUndBeklagter true .gemeindeverband = .ja ∧ klageformUndBeklagter true .anderer = .offen ∧ klageformUndBeklagter false .bund = .nein := by
  decide

/-- **Satz (wie Art 137 B-VG):** Der Kreis der Beklagten ist der des Art 137 B-VG. -/
theorem klage_beklagter_wie_art137 (g : Anspruchsgegner) : klageformUndBeklagter true g = gegnerGenannt g := rfl

/-! ## § 38: Feststellungsklage -/

/-- § 38 VfGG: Die Klage kann auch auf Feststellung des Bestehens oder Nichtbestehens eines Rechtes oder Rechtsverhältnisses gerichtet werden, wenn die klagende Partei ein rechtliches Interesse an der alsbaldigen Feststellung hat.
    Eingänge: die Klage ist im Übrigen zulässig, das rechtliche Interesse (Wertung). Feststehend fehlendes Interesse macht sie unzulässig, auch wenn das Übrige offen ist.
    @key p38/t1 -/
def feststellungsklageZulaessig (klageImUebrigenZulaessig rechtlichesInteresse : Wertung) : Wertung :=
  Wertung.und klageImUebrigenZulaessig rechtlichesInteresse

/-- **Satz (Fälle, beidseitig).** -/
theorem feststellungsklage_faelle :
    feststellungsklageZulaessig .ja .ja = .ja ∧ feststellungsklageZulaessig .ja .nein = .nein ∧ feststellungsklageZulaessig .offen .nein = .nein ∧
    feststellungsklageZulaessig .offen .ja = .offen ∧ feststellungsklageZulaessig .nein .ja = .nein ∧ feststellungsklageZulaessig .ja .offen = .offen := by
  decide

/-! ## § 39: Gegenschrift und Fristen -/

/-- Der Inhalt der Zustellung an die beklagte Partei (Abs 1 Satz 1). -/
structure Zustellung where
  /-- Eine Ausfertigung der Klage ist zugestellt. -/
  klage : Bool
  /-- Die Beilagen sind mitzugestellt. -/
  beilagen : Bool
  /-- Mit dem Auftrag, eine Gegenschrift einzubringen. -/
  auftragGegenschrift : Bool
  /-- Mit einer bestimmten Frist. -/
  fristBestimmt : Bool
  deriving DecidableEq, Repr

/-- § 39 Abs 1 Satz 1 VfGG: Eine Ausfertigung der Klage samt Beilagen ist der beklagten Partei mit dem Auftrag zuzustellen, innerhalb einer bestimmten Frist eine Gegenschrift einzubringen. Alle vier Bestandteile sind nötig.
    @key p39/abs1/satz1 -/
def zustellungVollstaendig (z : Zustellung) : Bool := z.klage && z.beilagen && z.auftragGegenschrift && z.fristBestimmt

/-- **Satz (Fälle, beidseitig):** Alles: ja; jeder fehlende Bestandteil: nein. -/
theorem zustellung_faelle :
    zustellungVollstaendig ⟨true, true, true, true⟩ = true ∧ zustellungVollstaendig ⟨false, true, true, true⟩ = false ∧
    zustellungVollstaendig ⟨true, false, true, true⟩ = false ∧ zustellungVollstaendig ⟨true, true, false, true⟩ = false ∧
    zustellungVollstaendig ⟨true, true, true, false⟩ = false := by
  decide

/-- § 39 Abs 1 Satz 2 VfGG: Die Frist ist mit mindestens zwei Wochen zu bemessen. Eingänge: Tageszahl der Zustellung, Tageszahl des Fristendes. Wahr: das Ende liegt mindestens 14 Tage nach der Zustellung.
    @key p39/abs1/satz2 -/
def gegenschriftfristZulaessig (zustellung fristende : Nat) : Bool := decide (zustellung + 14 ≤ fristende)

/-- **Satz (Grenzfälle, beidseitig):** Zustellung am Tag 100: Ende am Tag 114 genügt (zwei Wochen), Ende am Tag 113 nicht, Ende am Tag 115 genügt. -/
theorem gegenschriftfrist_grenzen :
    gegenschriftfristZulaessig 100 114 = true ∧ gegenschriftfristZulaessig 100 113 = false ∧ gegenschriftfristZulaessig 100 115 = true := by
  decide

/-- § 39 Abs 3 VfGG: Eine Verlängerung der Fristen kann nur aus erheblichen Gründen bewilligt werden; die Zustimmung der Gegenpartei ist weder erforderlich noch ausreichend. Eingänge: erhebliche Gründe (Wertung), Zustimmung der Gegenpartei.
    `ja`: Verlängerung möglich (keine Pflicht); `nein`: nicht möglich; `offen`: hängt an der Wertung. Die Zustimmung bleibt bewusst ohne Einfluss.
    @key p39/abs3 -/
def verlaengerungMoeglich : Wertung → Bool → Wertung
  | gruende, _ => gruende

/-- **Satz (Zustimmung unerheblich):** Mit oder ohne Zustimmung dasselbe Ergebnis. -/
theorem verlaengerung_zustimmung_unerheblich (g : Wertung) : verlaengerungMoeglich g true = verlaengerungMoeglich g false := rfl

/-- **Satz (alle Ausgänge).** -/
theorem verlaengerung_faelle :
    verlaengerungMoeglich .ja false = .ja ∧ verlaengerungMoeglich .nein true = .nein ∧ verlaengerungMoeglich .offen true = .offen := by
  decide

/-! ## § 40: Anberaumung der Verhandlung -/

/-- § 40 VfGG: Nach Einlangen der Gegenschrift und weiterer etwa verlangter Äußerungen oder nach Ablauf der Fristen beraumt der Präsident die Verhandlung an. Eingänge: Gegenschrift eingelangt, weitere Äußerungen verlangt, weitere
    Äußerungen eingelangt, Fristen abgelaufen. `ja`: Die Voraussetzung ist erfüllt; sonst sagt § 40 nichts (`offen`).
    @key p40/t1 -/
def anberaumungMoeglich (gegenschriftEingelangt weitereVerlangt weitereEingelangt fristenAbgelaufen : Bool) : Wertung :=
  if fristenAbgelaufen || (gegenschriftEingelangt && (!weitereVerlangt || weitereEingelangt)) then .ja else .offen

/-- **Satz (Fälle, beidseitig):** Gegenschrift ohne weitere Äußerungen: ja; mit verlangten, aber nicht eingelangten weiteren Äußerungen: offen; wenn auch diese eingelangt sind: ja; nach Ablauf der Fristen ohne Gegenschrift: ja; vorher ohne Gegenschrift: offen. -/
theorem anberaumung_faelle :
    anberaumungMoeglich true false false false = .ja ∧ anberaumungMoeglich true true false false = .offen ∧
    anberaumungMoeglich true true true false = .ja ∧ anberaumungMoeglich false false false true = .ja ∧
    anberaumungMoeglich false false false false = .offen ∧ anberaumungMoeglich true true false true = .ja := by
  decide

/-! ## § 41: Kosten -/

/-- Die Rolle der Partei, der Kosten auferlegt werden sollen. -/
inductive Prozessrolle where
  /-- Die klagende Partei. -/
  | klaeger
  /-- Die beklagte Partei. -/
  | beklagter
  deriving DecidableEq, Repr

/-- Der Ausgang des Verfahrens. -/
inductive Ausgang where
  /-- Der Klage ist stattgegeben: Der Beklagte unterliegt. -/
  | klageStattgegeben
  /-- Die Klage ist abgewiesen: Der Kläger unterliegt. -/
  | klageAbgewiesen
  /-- Der Kläger hat die Klage vor Beginn der öffentlichen mündlichen Verhandlung zurückgezogen. -/
  | zurueckgezogenVorBeginn
  /-- Der Kläger hat die Klage nach Beginn der öffentlichen mündlichen Verhandlung zurückgezogen. -/
  | zurueckgezogenNachBeginn
  deriving DecidableEq, Repr

/-- § 41 VfGG: Dem unterliegenden Teil kann auf Antrag der Ersatz der Prozesskosten auferlegt werden (Satz 1); dem Kläger auch, wenn er die Klage vor Beginn der öffentlichen mündlichen Verhandlung zurückzieht und der beklagten Partei bereits Kosten erwachsen
    sind (Satz 2). `ja`: zulässig (nicht geboten); ohne Antrag `nein`; sonst sagt § 41 nichts (`offen`). Eingänge: Rolle, Ausgang, Antrag gestellt, der beklagten Partei sind schon Kosten erwachsen.
    @key p41/t1/satz1
    @key p41/t1/satz2 -/
def kostenersatzAuferlegbar (rolle : Prozessrolle) (ausgang : Ausgang) (antragGestellt beklagterKostenErwachsen : Bool) : Wertung :=
  if !antragGestellt then .nein
  else
    match ausgang, rolle with
    | .klageStattgegeben, .beklagter => .ja
    | .klageAbgewiesen, .klaeger => .ja
    | .zurueckgezogenVorBeginn, .klaeger => if beklagterKostenErwachsen then .ja else .offen
    | _, _ => .offen

/-- **Satz (Fälle, beidseitig):** Dem unterliegenden Teil ja (Beklagter bei Stattgebung, Kläger bei Abweisung), dem obsiegenden offen; Rückziehung vor Beginn: Kläger ja nur bei erwachsenen Kosten; nach Beginn offen; ohne Antrag nein. -/
theorem kostenersatz41_faelle :
    kostenersatzAuferlegbar .beklagter .klageStattgegeben true false = .ja ∧ kostenersatzAuferlegbar .klaeger .klageStattgegeben true false = .offen ∧
    kostenersatzAuferlegbar .klaeger .klageAbgewiesen true false = .ja ∧ kostenersatzAuferlegbar .beklagter .klageAbgewiesen true false = .offen ∧
    kostenersatzAuferlegbar .klaeger .zurueckgezogenVorBeginn true true = .ja ∧ kostenersatzAuferlegbar .klaeger .zurueckgezogenVorBeginn true false = .offen ∧
    kostenersatzAuferlegbar .klaeger .zurueckgezogenNachBeginn true true = .offen ∧ kostenersatzAuferlegbar .beklagter .zurueckgezogenVorBeginn true true = .offen ∧
    kostenersatzAuferlegbar .beklagter .klageStattgegeben false false = .nein := by
  decide

end AustrianLawLean.VfGG.KlageVermoegensrechtlichVfGH
