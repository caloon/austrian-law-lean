import AustrianLawLean.Grundlagen.Wertung

/-!
# Abtretung (Zession): Begriff, Gegenstand und Wirkung (§§ 1392 bis 1394 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1392 (`NOR12019137`, Überschrift „Cession“), § 1393 (`NOR12019138`, Überschrift „Gegenstände der Cession“), § 1394 (`NOR12019139`, Überschrift „Wirkung“). Die Stellung des Schuldners (§§ 1395, 1396, 1396a) steht im Modul ABGB.ZessionSchuldner, die Haftung des Überträgers (§§ 1397 bis 1399) im Modul ABGB.ZessionHaftung.

Zitate:
* **§ 1392 ABGB:** „Wenn eine Forderung von einer Person an die andere übertragen, und von dieser angenommen wird; so entsteht die Umänderung des Rechtes mit Hinzukunft eines neuen Gläubigers. Eine solche Handlung heißt Abtretung (Cession), und kann mit, oder ohne Entgeld geschlossen werden.“
* **§ 1393 ABGB:** „Alle veräußerliche Rechte sind ein Gegenstand der Abtretung. Rechte, die der Person ankleben, folglich mit ihr erlöschen, können nicht abgetreten werden. Schuldscheine, die auf den Ueberbringer lauten, werden schon durch die Uebergabe abgetreten, und bedürfen nebst dem Besitze keines andern Beweises der Abtretung.“
* **§ 1394 ABGB:** „Die Rechte des Uebernehmers sind mit den Rechten des Ueberträgers in Rücksicht auf die überlassene Forderung eben dieselben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §1392" --text --anzahl 10`: 235 Treffer, die ersten zehn gelesen, weitere nicht abgefragt. Zu § 1393: 216 Treffer, zu § 1394: 66 Treffer, jeweils die ersten zehn gelesen, weitere nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0032510** (`ECLI:AT:OGH0002:1983:RS0032510`, 5 Ob 640/83 und weitere, zuletzt 10 Ob 29/25z; gelesen unter der Abfrage zu § 1396): »Die Abtretung als kausales Verfügungsgeschäft ist nur dann wirksam, wenn sie auf einem gültigen Grundgeschäft (Verpflichtungsgeschäft, Titel) beruht.« Siehe Spannungen.
* **OGH RS0032906** (`ECLI:AT:OGH0002:1927:RS0032906`, 1 Ob 899/27 und weitere, zuletzt 5 Ob 10/25v): Zulässigkeit der Abtretung künftiger Forderungen (ohne weiteren Text). **RS0032798** (`ECLI:AT:OGH0002:1968:RS0032798`, zuletzt 5 Ob 10/25v): »Eine Abtretung zukünftiger Forderungen ist rechtswirksam, wenn diese zukünftigen Forderungen ausreichend individualisiert sind. Dies ist im Einzelfall zu prüfen.« **RS0032827** (`ECLI:AT:OGH0002:1960:RS0032827`, zuletzt 5 Ob 137/25w): Künftige Forderungen, die nach der Person des Schuldners und nach dem Grundverhältnis bestimmt sind, könnten abgetreten werden. Siehe Spannungen.
* **OGH RS0032614** (`ECLI:AT:OGH0002:1975:RS0032614`, 5 Ob 322/74 und weitere, zuletzt 4 Ob 64/25b): Bei einer Vollzession gehe das Eigentum an der zedierten Forderung bereits im Zeitpunkt der Zessionsvereinbarung über; nur bei Forderungen aus Orderpapieren und Inhaberpapieren bedürfe es als Modus der Besitzübereignung des Papiers. **RS0010938** (`ECLI:AT:OGH0002:1975:RS0010938`, zuletzt 17 Ob 1/26k): Forderungen aus Rektapapieren würden durch Abtretung der verbrieften Forderung, nicht durch Übergabe des Papiers übertragen. Nicht modelliert.
* **OGH RS0032793** (`ECLI:AT:OGH0002:1975:RS0032793`, 2 Ob 81/75 und weitere, zuletzt 8 Ob 58/23x): »Die Rechtsstellung des Schuldners darf durch eine Zession nicht verschlechtert werden.« **RS0032610** (`ECLI:AT:OGH0002:1977:RS0032610`, zuletzt 7 Ob 110/17b): »Der Inhalt der abgetretenen Forderung bestimmt sich im Zweifel nach dem Inhalt der Forderung, die dem Übergeber gegen den Schuldner zusteht.«
* **OGH RS0032684** (`ECLI:AT:OGH0002:1991:RS0032684`, 1 Ob 622/91, 10 Ob 43/23f): »Zur Wirksamkeit der Forderungsabtretung bedarf es nicht der Zustimmung des übernommenen Schuldners.« **RS0032682** (`ECLI:AT:OGH0002:1984:RS0032682`, zuletzt 10 Ob 43/23f): Die Forderung gehe mit der Abtretung in die Rechtszuständigkeit des Übernehmers über, »ohne dass es allerdings der Verständigung des Schuldners bedürfte«.
* **OGH RS0033022** (`ECLI:AT:OGH0002:1982:RS0033022`, 5 Ob 679/81 und weitere, zuletzt 7 Ob 203/25s): »Die Verjährung wird nicht unterbrochen, wenn der Zessionar die Forderung zwar vor Ablauf der Verjährungsfrist einklagt, sie aber erst danach wirksam erwirbt.«
* **OGH RS0010457** (`ECLI:AT:OGH0002:1975:RS0010457`, 1 Ob 229/75 und weitere, zuletzt 5 Ob 72/26p): Die Inkassozession sei eine Zession, bei der der Zessionar Gläubiger wird, aber die eingehobene Leistung dem Zedenten abführen muss. **RS0032583** (`ECLI:AT:OGH0002:1972:RS0032583`, zuletzt 5 Ob 10/25v): Sie sei »echte Abtretung, die dem Zessionar die Stellung eines Gläubigers verschafft«. **RS0032699** (`ECLI:AT:OGH0002:1969:RS0032699`, zuletzt 5 Ob 10/25v): Ob der Zedent mit Zustimmung des Zessionars die Forderung im eigenen Namen einklagen darf, richte sich nach dem materiellen Recht zwischen beiden; unzulässig sei nur eine bloße abstrakte Übertragung des Prozessführungsrechts. Nicht modelliert.

## Spannungen

### Die Abtretung ist nach der Rechtsprechung nur mit gültigem Grundgeschäft wirksam
**Art:** Ergänzung

**Wortlaut:** § 1392 Satz 1 „Wenn eine Forderung von einer Person an die andere übertragen, und von dieser angenommen wird; so entsteht die Umänderung des Rechtes mit Hinzukunft eines neuen Gläubigers.“ (`NOR12019137`): Der Wortlaut nennt Übertragung und Annahme, kein Grundgeschäft.

**Rechtsprechung:** OGH RS0032510 (`ECLI:AT:OGH0002:1983:RS0032510`): »Die Abtretung als kausales Verfügungsgeschäft ist nur dann wirksam, wenn sie auf einem gültigen Grundgeschäft (Verpflichtungsgeschäft, Titel) beruht.«

**Modell:** `LesartAbtretung` führt beide: Nach dem Wortlaut genügen Übertragung und Annahme, nach der Rechtsprechung braucht es zusätzlich ein gültiges Grundgeschäft. Die Lesarten weichen nur ab, wenn übertragen und angenommen wurde, das Grundgeschäft aber ungültig ist (`lesarten_abtretung_weichen_nur_ab`).

### Künftige Forderungen sind nach der Rechtsprechung bei ausreichender Individualisierung abtretbar
**Art:** Ergänzung

**Wortlaut:** § 1393 Satz 1 „Alle veräußerliche Rechte sind ein Gegenstand der Abtretung.“ (`NOR12019138`): Der Wortlaut nennt künftige Forderungen nicht.

**Rechtsprechung:** OGH RS0032798 (`ECLI:AT:OGH0002:1968:RS0032798`): Die Abtretung künftiger Forderungen sei wirksam, wenn sie ausreichend individualisiert sind; RS0032906: Zulässigkeit der Abtretung künftiger Forderungen.

**Modell:** `LesartGegenstand` führt beide: Für künftige Forderungen lässt der Wortlaut die Abtretbarkeit offen, die Rechtsprechung bejaht sie bei ausreichender Individualisierung und verneint sie sonst (`lesarten_gegenstand_weichen_nur_bei_kuenftigen_ab`).

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1393 Satz 1 nennt „veräußerliche Rechte“; ob ein unveräußerliches Recht, das nicht der Person anklebt, abtretbar ist, sagt der Wortlaut nicht. Das Modell gibt dann `offen` zurück.
* § 1393 Satz 3 nennt Schuldscheine „auf den Ueberbringer“; Wertpapiere im engeren Sinn (Order- und Inhaberpapiere) behandelt die Rechtsprechung getrennt (RS0032614, RS0010938). Das Modell erfasst nur den Wortlaut.
* § 1394 sagt „eben dieselben“; das Modell rechnet Betrag, Fälligkeit und Inhalt gleich, ohne Nebenrechte im Einzelnen.
* § 1392 nennt „mit, oder ohne Entgeld“; die Folgen für die Haftung stehen in § 1397 (Modul ABGB.ZessionHaftung).

## Befunde

* **§ 1392: Ein neuer Gläubiger tritt hinzu, wenn die Forderung übertragen und angenommen wird (`abtretung_wortlaut_gdw`); die Rechtsprechung verlangt zusätzlich ein gültiges Grundgeschäft (`lesarten_abtretung_weichen_nur_ab`).**
* **§ 1393: Rechte, die der Person ankleben, sind nie abtretbar (`person_ankleben_nie_abtretbar`); veräußerliche Rechte sind abtretbar (`veraeusserlich_abtretbar`); für künftige Forderungen weichen Wortlaut und Rechtsprechung ab (`lesarten_gegenstand_weichen_nur_bei_kuenftigen_ab`); ein Überbringerschuldschein ist durch Übergabe abgetreten (`ueberbringer_gdw`).**
* **§ 1394: Mit der Abtretung wechselt nur der Gläubiger; Betrag, Fälligkeit und Inhalt bleiben (`abtreten_aendert_inhalt_nicht`). Nach RS0033022 unterbricht die Klage des noch nicht wirksamen Zessionars die Verjährung nicht (`klage_vor_erwerb_unterbricht_nicht`).**

**Annahmen:** (1) Beträge in ganzen Cent, Fälligkeit als Tageszahl. (2) Ob ein Recht veräußerlich ist oder der Person ankleben, ist Tatsache als Eingabe. (3) Die Individualisierung künftiger Forderungen ist Tatsache als Eingabe (RS0032798: Einzelfall).

## Nicht modelliert

* § 1392: die Zession in ihren Spielarten, besonders die Inkassozession und die Prozessführung des Zedenten (RS0010457, RS0032583, RS0032699), die Vertragsübernahme (im Modul ABGB.SchuldUebernahme beim Schuldnerwechsel), das Entgelt als Voraussetzung der Haftung (§ 1397).
* § 1393: Rektapapiere und Wertpapiere im engeren Sinn (RS0010938, RS0041394), der Modus der Vollzession (RS0032614), die Zustimmung des Bestandgebers bei Mietrechtszessionen (RS0032668).
* § 1394: die Einwendungen des Schuldners (Modul ABGB.ZessionSchuldner), die Rechtsmittelbefugnis des Zessionars (RS0032968), die Pfandrechte (RS0003367, RS0006671).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1392–1394 ABGB, OGH RS0032583, RS0033022 | `lesarten_abtretung_weichen_nur_ab`, `person_ankleben_nie_abtretbar`, `ueberbringer_gdw`, `klage_vor_erwerb_unterbricht_nicht`

namespace AustrianLawLean.ABGB.Zession

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Begriff der Abtretung (§ 1392 ABGB) -/

/-- Zwei Lesarten zu § 1392: Wortlaut (Übertragung und Annahme) und Rechtsprechung (RS0032510: zusätzlich gültiges Grundgeschäft). -/
inductive LesartAbtretung where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Tritt durch die Abtretung ein neuer Gläubiger hinzu? Die Forderung wurde übertragen (`uebertragen`) und vom Übernehmer angenommen (`angenommen`); nach der Rechtsprechung muss ein gültiges Grundgeschäft
    vorliegen (`grundgeschaeftGueltig`). -/
def neuerGlaeubiger (l : LesartAbtretung) (uebertragen angenommen grundgeschaeftGueltig : Bool) : Bool :=
  uebertragen && angenommen &&
    (match l with
     | .wortlaut => true
     | .rechtsprechung => grundgeschaeftGueltig)

/-- **Befund (§ 1392):** Nach dem Wortlaut tritt ein neuer Gläubiger genau bei Übertragung und Annahme hinzu. -/
theorem abtretung_wortlaut_gdw (u a g : Bool) :
    neuerGlaeubiger .wortlaut u a g = true ↔ (u = true ∧ a = true) := by
  cases u <;> cases a <;> simp [neuerGlaeubiger]

/-- **Befund (Spannung zu § 1392):** Die Lesarten weichen nur ab, wenn übertragen und angenommen wurde, das Grundgeschäft aber ungültig ist. -/
theorem lesarten_abtretung_weichen_nur_ab (u a g : Bool) :
    neuerGlaeubiger .wortlaut u a g ≠ neuerGlaeubiger .rechtsprechung u a g ↔ (u = true ∧ a = true ∧ g = false) := by
  cases u <;> cases a <;> cases g <;> simp [neuerGlaeubiger]

/-! ## Gegenstand der Abtretung (§ 1393 ABGB) -/

/-- Zwei Lesarten zu § 1393 für künftige Forderungen: Wortlaut (offen) und Rechtsprechung (RS0032798: abtretbar bei ausreichender Individualisierung). -/
inductive LesartGegenstand where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Ist das Recht abtretbar? `personAnklebend`: Das Recht klebt der Person an und erlischt mit ihr; `veraeusserlich`: Das Recht ist veräußerlich; `kuenftig`: Die Forderung ist noch nicht entstanden;
    `individualisiert`: Die künftige Forderung ist ausreichend bestimmt. -/
def abtretbar (l : LesartGegenstand) (personAnklebend veraeusserlich kuenftig individualisiert : Bool) : Wertung :=
  if personAnklebend then nein
  else if !veraeusserlich then offen
  else if kuenftig then
    (match l with
     | .wortlaut => offen
     | .rechtsprechung => ofBool individualisiert)
  else ja

/-- **Befund (§ 1393 Satz 2):** Rechte, die der Person ankleben, sind nie abtretbar. -/
theorem person_ankleben_nie_abtretbar (l : LesartGegenstand) (v k i : Bool) :
    abtretbar l true v k i = nein := by
  simp [abtretbar]

/-- **Befund (§ 1393 Satz 1):** Ein bestehendes veräußerliches Recht, das nicht der Person anklebt, ist abtretbar. -/
theorem veraeusserlich_abtretbar (l : LesartGegenstand) (i : Bool) :
    abtretbar l false true false i = ja := by
  simp [abtretbar]

/-- **Befund (Spannung zu § 1393):** Die Lesarten weichen genau bei künftigen Forderungen ab, die veräußerlich sind und der Person nicht ankleben. -/
theorem lesarten_gegenstand_weichen_nur_bei_kuenftigen_ab (p v k i : Bool) :
    abtretbar .wortlaut p v k i ≠ abtretbar .rechtsprechung p v k i ↔ (p = false ∧ v = true ∧ k = true) := by
  cases p <;> cases v <;> cases k <;> cases i <;> simp [abtretbar, ofBool]

/-- § 1393 Satz 3: Ein Schuldschein, der auf den Überbringer lautet, wird schon durch die Übergabe abgetreten (`some true`); sonst sagt der Wortlaut nichts. -/
def ueberbringerAbgetreten (lautetAufUeberbringer uebergeben : Bool) : Option Bool :=
  if lautetAufUeberbringer && uebergeben then some true else none

/-- **Befund (§ 1393 Satz 3):** Ein Überbringerschuldschein ist genau durch die Übergabe abgetreten. -/
theorem ueberbringer_gdw (l u : Bool) : ueberbringerAbgetreten l u = some true ↔ (l = true ∧ u = true) := by
  cases l <;> cases u <;> simp [ueberbringerAbgetreten]

/-! ## Wirkung (§ 1394 ABGB) -/

/-- Eine Forderung mit Gläubiger (Nummer), Betrag in Cent und Fälligkeit (Tageszahl). -/
structure Forderung where
  glaeubiger : Nat
  betragCent : Nat
  faelligTag : Nat
  deriving DecidableEq, Repr

/-- § 1394: Der Übernehmer hat in Rücksicht auf die überlassene Forderung dieselben Rechte wie der Überträger: Nur der Gläubiger wechselt. -/
def abtreten (f : Forderung) (neuerGlaeubigerNr : Nat) : Forderung :=
  { f with glaeubiger := neuerGlaeubigerNr }

/-- **Befund (§ 1394):** Mit der Abtretung wechselt nur der Gläubiger; Betrag und Fälligkeit bleiben. -/
theorem abtreten_aendert_inhalt_nicht (f : Forderung) (n : Nat) :
    (abtreten f n).betragCent = f.betragCent ∧ (abtreten f n).faelligTag = f.faelligTag ∧ (abtreten f n).glaeubiger = n := by
  simp [abtreten]

/-- RS0033022: Klagt der Zessionar die Forderung vor Ablauf der Verjährungsfrist ein, erwirbt sie aber erst danach wirksam, wird die Verjährung nicht unterbrochen (`some false`); für andere Lagen sagt
    der Rechtssatz nichts (`none`). -/
def klageUnterbrichtVerjaehrung (klageVorAblauf erwerbVorAblauf : Bool) : Option Bool :=
  if klageVorAblauf && !erwerbVorAblauf then some false else none

/-- **Befund (RS0033022):** Eine Klage vor Ablauf, aber erst nach Ablauf wirksam erworbener Forderung unterbricht die Verjährung nicht. -/
theorem klage_vor_erwerb_unterbricht_nicht : klageUnterbrichtVerjaehrung true false = some false := by
  simp [klageUnterbrichtVerjaehrung]

/-- **Befund (RS0033022):** Fehlt die Klage vor Ablauf oder ist die Forderung zuvor wirksam erworben, macht der Rechtssatz keine Aussage. -/
theorem klage_sonst_keine_aussage (k e : Bool) (h : ¬ (k = true ∧ e = false)) : klageUnterbrichtVerjaehrung k e = none := by
  cases k <;> cases e <;> simp_all [klageUnterbrichtVerjaehrung]

/-- Beispiele: Ohne gültiges Grundgeschäft: Wortlaut ja, Rechtsprechung nein; ein persönliches Recht ist nie abtretbar; eine künftige, nicht individualisierte Forderung: Wortlaut offen, Rechtsprechung nein;
    Abtretung einer Forderung von 500 Cent, fällig am Tag 30, an Gläubiger 2. -/
theorem zession_beispiele :
    neuerGlaeubiger .wortlaut true true false = true ∧ neuerGlaeubiger .rechtsprechung true true false = false ∧
    abtretbar .wortlaut true true false false = nein ∧
    abtretbar .wortlaut false true true false = offen ∧ abtretbar .rechtsprechung false true true false = nein ∧
    abtretbar .rechtsprechung false true true true = ja ∧
    ueberbringerAbgetreten true true = some true ∧ ueberbringerAbgetreten true false = none ∧
    abtreten ⟨1, 500, 30⟩ 2 = ⟨2, 500, 30⟩ := by
  decide

end AustrianLawLean.ABGB.Zession
