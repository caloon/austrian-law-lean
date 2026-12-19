import AustrianLawLean.ZPO.Verfahrensgang
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.Verfahrenshilfe

/-!
# Absolute Anwaltspflicht: Ausnahmen und Vertreter (§ 27 ZPO)

Das Modul ergänzt `Verfahrensgang` (Wertgrenze, Ebene, wertunabhängige Bezirksgerichtssachen, Gerichtskanzlei, Erweiterung und Vergleich) um die Teile des § 27, die dort fehlen: die Prozesshandlungen vor dem ersuchten oder beauftragten Richter, dem Gerichtsvorsteher und dem Senatsvorsitzenden mit dem Vorbehalt ‚soweit dieses Gesetz nicht etwas anderes bestimmt‘ (Abs 2), den Vorbehalt des § 29 Abs 1 und die Vertretungsbefugnis der Finanzprokuratur (Abs 4). Die Grundregel des Abs 1 und die Ausnahmen des Abs 3 rechnet `Verfahrensgang.absoluteAnwaltspflicht`; das Modul ruft sie auf.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 27 (`NOR40106053`).

Zitate:
* **§ 27 ZPO:**
  * § 27 Abs 1: „Vor den Bezirksgerichten in Sachen, deren Streitwert an Geld oder Geldeswert 5 000 Euro übersteigt, in Rechtsstreitigkeiten nach § 502 Abs. 5 Z 3 und vor allen höheren Gerichten müssen sich die Parteien durch Rechtsanwälte vertreten lassen (absolute Anwaltspflicht).“
  * § 27 Abs 2: „Der Abs. 1 findet – vorbehaltlich des § 29 Abs. 1 – keine Anwendung auf die Angelegenheiten, die von Gesetzes wegen ohne Rücksicht auf den Wert des Streitgegenstandes vor die Bezirksgerichte gehören, und, soweit dieses Gesetz nicht etwas anderes bestimmt, auch nicht auf diejenigen Prozeßhandlungen, welche vor einem ersuchten oder beauftragten Richter, vor dem Gerichtsvorsteher oder Vorsitzenden eines Senates vorgenommen werden; der Abs. 1 gilt auch nicht für die in der Gerichtskanzlei vorzunehmenden Erklärungen und Handlungen.“
  * § 27 Abs 3: „Der Abs. 1 findet ferner keine Anwendung auf eine Tagsatzung, in der ein Klagebegehren mit einem Streitwert bis 5 000 Euro auf einen solchen über 5 000 Euro erweitert wird, und schließlich auch nicht auf Vergleiche vor einem Bezirksgericht, selbst wenn deren Betrag oder Geldeswert 5 000 Euro übersteigt.“
  * § 27 Abs 4: „Die Vertretungsbefugnis der Finanzprocuratur bleibt auch in den Fällen, in welchen die Vertretung der Parteien durch Rechtsanwalt geboten ist, unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ZPO §27"` (Justiz, 19. Dezember 2026: 46 Treffer, die ersten zehn gespeichert und gelesen; VwGH und VfGH nicht abgefragt). Die Rechtssätze zu Verfahrenshilfe, Art 6 MRK, Ablehnungsstreit, Nebenintervention und Handeln neben dem Anwalt betreffen nicht die Reichweite des § 27 und sind nicht modelliert.

* **OGH RS0134641** (`ECLI:AT:OGH0002:2023:RS0134641`): »Gemäß § 27 Abs 1 ZPO muss sich eine Partei vor allen höheren Gerichten als Bezirksgerichten durch Rechtsanwälte vertreten lassen (absolute Anwaltspflicht). Das gilt auch für die Aufhebungsklage nach § 611 ZPO.« Die Regel für höhere Gerichte rechnet `Verfahrensgang.absoluteAnwaltspflicht` (Ebene `hoehereGerichte`).
* **OGH RS0124402** (`ECLI:AT:OGH0002:2008:RS0124402`): »Die zivilprozessualen Sonderbestimmungen für die in § 29 KSchG genannten Verbände sind auch dann anzuwenden, wenn sie die ihnen von Konsumenten abgetretenen Ansprüche im Rahmen ihres Verbandszwecks geltend machen, auch wenn es keine „Musterprozesse“ sind. Damit besteht absolute Anwaltspflicht nach § 27 Abs 1 ZPO. Durch sie wird auch in Verfahren, die keine „Musterprozesse“ sind, die Waffengleichheit gesichert.« Das ist der Fall der Rechtsstreitigkeiten nach § 502 Abs 5 Z 3 (`Verfahrensgang.Handlung.verbandsklage`).
* **OGH RS0121427** (`ECLI:AT:OGH0002:2006:RS0121427`): »Für eine Wiederaufnahmsklage, die infolge Geltendmachung strafbarer Handlungen des Erstrichters (§ 530 Abs 1 Z 4 ZPO) gemäß § 532 Abs 1 ZPO beim Obersten Gerichtshof einzubringen ist, besteht gemäß § 27 Abs 1 ZPO iVm § 533 ZPO absolute Anwaltspflicht.« Fall der höheren Gerichte.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Vorbehalt des § 29 Abs 1:** § 27 Abs 2 stellt die Nichtanwendung des Abs 1 „vorbehaltlich des § 29 Abs. 1“ (relative Anwaltspflicht). Ob die Klammer nur die erste oder beide Gruppen erfasst, sagt der Text nicht; das Modell bezieht den Vorbehalt auf beide (`vorbehalt29Feststehend`) und schließt die Gerichtskanzlei (der Satzteil nach dem Strichpunkt) und Abs 3 aus. Was § 29 Abs 1 verlangt, ist nicht modelliert.
* **‚Soweit dieses Gesetz nicht etwas anderes bestimmt‘:** Welche andere Bestimmung der ZPO gemeint ist, nennt der Text nicht. Das Modell nimmt sie als Eingabe (‚anderesBestimmt‘, eine Wertung): ‚ja‘ lässt Abs 1 gelten, ‚nein‘ nimmt die Handlung aus, ‚offen‘ lässt die Frage offen.

## Befunde

* **Handlung vor dem Richter oder Vorsteher (`organ_beispiele`):** Eine Prozesshandlung vor dem ersuchten oder beauftragten Richter, dem Gerichtsvorsteher oder dem Vorsitzenden eines Senates ist von Abs 1 ausgenommen, wenn kein anderes Gesetz es anders bestimmt; sonst bleibt die Pflicht; steht die andere Bestimmung offen, ist der Ausgang offen.
* **Der Vorbehalt (`vorbehalt29_beispiele`):** Beruht die Ausnahme auf Abs 2 erste oder zweite Gruppe, bleibt die relative Anwaltspflicht möglich; bei der Gerichtskanzlei und bei Abs 3 ist kein Vorbehalt genannt.
* **Finanzprokuratur (`finanzprokuratur_beispiele`):** Die Finanzprokuratur genügt der Pflicht, wenn sie nach ihren Vorschriften zur Vertretung befugt ist; die Pflicht ändert daran nichts (`finanzprokuratur_unabhaengig_von_pflicht`).
* **Höhere Gerichte und Kanzlei (`abs1_wie_verfahrensgang`):** Der Wert nach § 27 stimmt mit `Verfahrensgang.absoluteAnwaltspflicht` überein, wenn die Handlung vor dem Gericht selbst stattfindet.
* **Brücke zur Verfahrenshilfe (`anwaltBeigebbar27_wie_verfahrenshilfe`, `anwaltBeigebbar27_beispiele`):** Die Beigabe eines Rechtsanwalts nach § 64 Abs 1 Z 3 (`Verfahrenshilfe.anwaltBeigebbar`) hängt an der gesetzlich gebotenen Vertretung; `anwaltBeigebbar27` bindet sie an die Wertung `absolut27` (keine Stelle des Gesetzes, nur die Verbindung der Module): vor dem Gericht selbst stimmt der Wert mit `Verfahrenshilfe.anwaltBeigebbar` überein, bei offener Pflicht bleibt er offen, wenn die Lage des Falles die Beigabe nicht ohnehin begründet.

**Annahmen:** Wer Vertreter ist und ob die Finanzprokuratur zur Vertretung befugt ist, sind Eingaben. Das ‚Gericht selbst‘ ist der Fall, in dem keines der in Abs 2 genannten Organe handelt.

## Mutationstest

`tools/mutiere.py`: 14 Mutanten, 13 gültig, 13 getötet, 0 überlebt, 1 ungültig. Alle Sätze haben einen brechenden Mutanten; alle Definitionen einen Killer.

**Nachlauf nach dem Fix zum Review (19. Dezember 2026, `tools/mutiere.py --def anwaltBeigebbar27`, `-j 2`):** 3 Mutanten, 3 gültig, 2 getötet, 1 überlebt, 0 ungültig; der Überlebende vertauscht die Argumente der kommutativen `Wertung.oder` und ist gleichwertig. Die Mutanten der Wertung bricht `anwaltBeigebbar27_beispiele`.

## Nicht modelliert

* Die Voraussetzungen und Rechtsfolgen der relativen Anwaltspflicht (§ 29 Abs 1) und die Vollmacht (§§ 28 bis 31).
* Welche andere Bestimmung der ZPO ‚etwas anderes‘ bestimmt: Eingabe.
* Der Streitwert selbst (§§ 54 ff. JN), `Verfahrensgang`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 ZPO, OGH RS0134641, RS0124402 | `abs1_wie_verfahrensgang`, `finanzprokuratur_unabhaengig_von_pflicht`, `organ_beispiele`

namespace AustrianLawLean.ZPO.Anwaltspflicht27

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Verfahrensgang (Ebene Handlung absoluteAnwaltspflicht)

/-- Das Organ, vor dem die Prozesshandlung vorgenommen wird (§ 27 Abs 2). -/
inductive Organ where
  /-- Das Gericht selbst (kein in Abs 2 genanntes Organ). -/
  | gericht
  | ersuchterRichter
  | beauftragterRichter
  | gerichtsvorsteher
  | senatsvorsitzender
  deriving DecidableEq, Repr

/-- Wer vertritt die Partei? -/
inductive Vertreter where
  | rechtsanwalt
  /-- Die Finanzprokuratur; `befugt`: Sie ist nach den für sie geltenden Vorschriften zur Vertretung befugt (Eingabe). -/
  | finanzprokuratur (befugt : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- § 27 Abs 1 bis 3: Besteht absolute Anwaltspflicht für die Prozesshandlung vor dem Organ? Die Grundregel samt den Ausnahmen für wertunabhängige
    Bezirksgerichtssachen, die Gerichtskanzlei, Erweiterung und Vergleich rechnet `Verfahrensgang.absoluteAnwaltspflicht`; gilt danach Abs 1, nimmt
    Abs 2 die Handlung aus, wenn sie vor dem ersuchten oder beauftragten Richter, dem Gerichtsvorsteher oder dem Senatsvorsitzenden stattfindet,
    außer ein anderes Gesetz bestimmt etwas anderes (‚anderesBestimmt‘: `ja` lässt die Pflicht bestehen, `nein` nimmt aus, `offen` bleibt offen).
    * @key p27/abs1
    * @key p27/abs2
    * @key p27/abs3 -/
def absolut27 (e : Ebene) (h : Handlung) (o : Organ) (anderesBestimmt : Wertung) : Wertung :=
  if absoluteAnwaltspflicht e h then
    match o with
    | .gericht => .ja
    | _ => anderesBestimmt
  else .nein

/-- Beruht die Nichtanwendung des Abs 1 auf Abs 2 erste oder zweite Gruppe (wertunabhängige Bezirksgerichtssachen vor dem Bezirksgericht,
    Prozesshandlungen vor dem Richter, Vorsteher oder Senatsvorsitzenden), bleibt der Vorbehalt des § 29 Abs 1 (relative Anwaltspflicht).
    Für die Gerichtskanzlei und für Abs 3 nennt der Text keinen Vorbehalt.
    * @key p27/abs2 -/
def vorbehalt29Feststehend (e : Ebene) (h : Handlung) (o : Organ) (anderesBestimmt : Wertung) : Bool :=
  if h.inGerichtskanzlei then false
  else (decide (e = .bezirksgericht) && h.wertunabhaengigBezirksgericht)
    || (absoluteAnwaltspflicht e h && decide (o ≠ .gericht) && decide (anderesBestimmt = .nein))

/-- Genügt der Vertreter der absoluten Anwaltspflicht? Der Rechtsanwalt genügt; die Finanzprokuratur genügt, wenn sie befugt ist (Abs 4); ein
    sonstiger Vertreter genügt nicht. Eine Partei, die selbst auftritt, ist nicht dargestellt.
    * @key p27/abs4 -/
def genuegtPflicht (v : Vertreter) : Bool :=
  match v with
  | .rechtsanwalt => true
  | .finanzprokuratur befugt => befugt
  | .sonstiger => false

/-- Ist die Partei so vertreten, wie § 27 es verlangt? `ja`, wenn der Vertreter genügt (die Finanzprokuratur auch dann, wenn die Pflicht besteht,
    Abs 4); `nein`, wenn die Pflicht besteht und er nicht genügt; sonst `offen` (ohne absolute Pflicht entscheidet § 29, bei offener Pflicht die Pflicht).
    * @key p27/abs4 -/
def ordnungsgemaessVertreten (pflicht : Wertung) (v : Vertreter) : Wertung :=
  if genuegtPflicht v then .ja
  else match pflicht with
    | .ja => .nein
    | .nein => .offen
    | .offen => .offen

/-- Beispielhandlung vor dem Bezirksgericht über 6 000 Euro. -/
def beispielHandlung : Handlung :=
  { streitwert := 600000, wertunabhaengigBezirksgericht := false, verbandsklage := false, inGerichtskanzlei := false,
    erweiterungOderVergleich := false }

theorem organ_beispiele :
    absolut27 .bezirksgericht beispielHandlung .gericht .nein = .ja ∧
    absolut27 .bezirksgericht beispielHandlung .ersuchterRichter .nein = .nein ∧
    absolut27 .bezirksgericht beispielHandlung .gerichtsvorsteher .ja = .ja ∧
    absolut27 .bezirksgericht beispielHandlung .senatsvorsitzender .offen = .offen ∧
    absolut27 .hoehereGerichte beispielHandlung .beauftragterRichter .nein = .nein ∧
    absolut27 .bezirksgericht { beispielHandlung with streitwert := 500000 } .gericht .ja = .nein := by
  decide

theorem vorbehalt29_beispiele :
    vorbehalt29Feststehend .bezirksgericht { beispielHandlung with wertunabhaengigBezirksgericht := true } .gericht .nein = true ∧
    vorbehalt29Feststehend .bezirksgericht beispielHandlung .ersuchterRichter .nein = true ∧
    vorbehalt29Feststehend .bezirksgericht beispielHandlung .ersuchterRichter .ja = false ∧
    vorbehalt29Feststehend .bezirksgericht { beispielHandlung with inGerichtskanzlei := true } .ersuchterRichter .nein = false ∧
    vorbehalt29Feststehend .bezirksgericht { beispielHandlung with erweiterungOderVergleich := true } .gericht .nein = false ∧
    vorbehalt29Feststehend .hoehereGerichte beispielHandlung .gericht .nein = false := by
  decide

theorem abs1_wie_verfahrensgang (e : Ebene) (h : Handlung) (a : Wertung) :
    absolut27 e h .gericht a = if absoluteAnwaltspflicht e h then .ja else .nein := by
  simp [absolut27]

/-- Brücke zur Verfahrenshilfe (§ 64 Abs 1 Z 3 ZPO, `Verfahrenshilfe.anwaltBeigebbar`): Ein Rechtsanwalt kann beigegeben werden, wenn die Vertretung
    gesetzlich geboten ist (hier die Wertung `absolut27`) oder nach der Lage des Falles erforderlich erscheint (Eingabe). Das ist keine Stelle des
    Gesetzes, sondern die Verbindung der beiden Module; die Ist die Pflicht `offen`, bleibt es bei `offen`,
    solange die Lage des Falles die Beigabe nicht ohnehin begründet.
    * Keine eigene Stelle des Gesetzes -/
def anwaltBeigebbar27 (e : Ebene) (h : Handlung) (o : Organ) (anderesBestimmt : Wertung) (erforderlichNachLage : Bool) : Wertung :=
  Wertung.oder (absolut27 e h o anderesBestimmt) (Wertung.ofBool erforderlichNachLage)

/-- Bei der Handlung vor dem Gericht selbst (die ‚andere Bestimmung‘ spielt dort keine Rolle) stimmt die Wertung mit `Verfahrenshilfe.anwaltBeigebbar`
    überein. -/
theorem anwaltBeigebbar27_wie_verfahrenshilfe (e : Ebene) (h : Handlung) (a : Wertung) (erf : Bool) :
    anwaltBeigebbar27 e h .gericht a erf = Wertung.ofBool (Verfahrenshilfe.anwaltBeigebbar (absoluteAnwaltspflicht e h) erf) := by
  have := abs1_wie_verfahrensgang e h a
  unfold anwaltBeigebbar27
  rw [this]
  cases hp : absoluteAnwaltspflicht e h <;> cases erf <;> simp [Verfahrenshilfe.anwaltBeigebbar, Wertung.oder, Wertung.ofBool]

theorem anwaltBeigebbar27_beispiele :
    anwaltBeigebbar27 .hoehereGerichte beispielHandlung .gericht .nein false = .ja ∧
    anwaltBeigebbar27 .bezirksgericht { beispielHandlung with streitwert := 500000 } .gericht .ja false = .nein ∧
    anwaltBeigebbar27 .bezirksgericht { beispielHandlung with streitwert := 500000 } .gericht .ja true = .ja ∧
    anwaltBeigebbar27 .bezirksgericht beispielHandlung .senatsvorsitzender .offen false = .offen := by
  decide

theorem finanzprokuratur_unabhaengig_von_pflicht (b : Bool) :
    ordnungsgemaessVertreten .ja (.finanzprokuratur b) = (if b then .ja else .nein) ∧
    (b = true → ∀ p, ordnungsgemaessVertreten p (.finanzprokuratur b) = .ja) := by
  refine ⟨?_, ?_⟩
  · cases b <;> rfl
  · intro hb p; subst hb; rfl

theorem finanzprokuratur_beispiele :
    genuegtPflicht (.finanzprokuratur true) = true ∧ genuegtPflicht (.finanzprokuratur false) = false ∧
    genuegtPflicht .rechtsanwalt = true ∧ genuegtPflicht .sonstiger = false ∧
    ordnungsgemaessVertreten .ja (.finanzprokuratur true) = .ja ∧ ordnungsgemaessVertreten .ja .sonstiger = .nein ∧
    ordnungsgemaessVertreten .offen .sonstiger = .offen ∧ ordnungsgemaessVertreten .nein .sonstiger = .offen := by
  decide

end AustrianLawLean.ZPO.Anwaltspflicht27
