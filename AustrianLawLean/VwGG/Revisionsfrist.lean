import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz
import AustrianLawLean.VwGG.AllgemeineBestimmungen

/-!
# Revisionsfrist, Inhalt der Revision und weitere Ausfertigung (§§ 26, 28, 29 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 26 (`NOR40228869`), § 28 (`NOR40196853`), § 29 (`NOR40148063`).

Das Modul erfasst, was an §§ 26, 28 und 29 VwGG eine Rechenregel hat: wann die Revisionsfrist von sechs Wochen beginnt (je nach
Revisionsberechtigtem nach Art 133 Abs 6 und 8 B-VG, mit den Verschiebungen durch Verfahrenshilfe und Abtretung durch den
Verfassungsgerichtshof), wann sie endet, welche Bestandteile eine Revision haben muss und wann eine weitere Ausfertigung für den
Bundesminister oder die Landesregierung beizubringen ist. Wer Revision erheben kann, regelt Art 133 B-VG
(`AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz`, vollständig; die Revisionsberechtigten werden von dort wiederverwendet), den
Ausspruch über die Zulässigkeit, den Verzicht und die Einbringung `AustrianLawLean.VwGG.AllgemeineBestimmungen`. Auf das Verfahren vor
dem Verwaltungsgerichtshof ist das AVG anzuwenden, soweit das VwGG nichts anderes bestimmt (§ 62 Abs 1 VwGG, Paket 3): Die
Frist rechnet deshalb nach den Bausteinen der AVG-Fristen (`AustrianLawLean.AVG.Fristen`: Fristende nach Wochen, Verschiebung nach
§ 33 Abs 2 AVG). Das Verfahren der Verwaltungsgerichte regelt das VwGVG.

Zitate:
* **§ 26 VwGG:**
  * § 26 Abs 1 Satz 1: „Die Frist zur Erhebung einer Revision gegen ein Erkenntnis eines Verwaltungsgerichtes (Revisionsfrist) beträgt sechs Wochen.“
  * § 26 Abs 1 Satz 2: „Sie beginnt“
  * § 26 Abs 1 Z 1: „in den Fällen des Art. 133 Abs. 6 Z 1 B-VG dann, wenn das Erkenntnis dem Revisionswerber zugestellt wurde, mit dem Tag der Zustellung, wenn das Erkenntnis dem Revisionswerber nur mündlich verkündet wurde, jedoch mit dem Tag der Verkündung;“
  * § 26 Abs 1 Z 2: „in den Fällen des Art. 133 Abs. 6 Z 2 B-VG dann, wenn das Erkenntnis der belangten Behörde des Verfahrens vor dem Verwaltungsgericht zugestellt wurde, mit dem Tag der Zustellung;“
  * § 26 Abs 1 Z 3: „in den Fällen des Art. 133 Abs. 6 Z 3 B-VG dann, wenn das Erkenntnis dem zuständigen Bundesminister zugestellt wurde, mit dem Tag der Zustellung, sonst mit dem Zeitpunkt, in dem er von dem Erkenntnis Kenntnis erlangt hat;“
  * § 26 Abs 1 Z 5: „in den Fällen des Art. 133 Abs. 8 B-VG dann, wenn das Erkenntnis dem auf Grund des Bundes- oder Landesgesetzes zur Erhebung der Revision befugten Organ zugestellt wurde, mit dem Tag der Zustellung, sonst mit dem Zeitpunkt, in dem es von dem Erkenntnis Kenntnis erlangt hat.“
  * § 26 Abs 2: „Ist das Erkenntnis bereits einer anderen Partei zugestellt worden, kann die Revision bereits ab dem Zeitpunkt erhoben werden, in dem der Revisionswerber von dem Erkenntnis Kenntnis erlangt hat.“
  * § 26 Abs 3 Satz 1: „Hat die Partei innerhalb der Revisionsfrist die Bewilligung der Verfahrenshilfe beantragt (§ 61), so beginnt für sie die Revisionsfrist mit der Zustellung des Bescheides über die Bestellung des Rechtsanwaltes an diesen.“
  * § 26 Abs 3 Satz 2: „Wird der rechtzeitig gestellte Antrag auf Bewilligung der Verfahrenshilfe abgewiesen, so beginnt die Revisionsfrist mit der Zustellung des abweisenden Beschlusses an die Partei.“
  * § 26 Abs 4: „Hat der Verfassungsgerichtshof eine Beschwerde gemäß Art. 144 Abs. 3 B-VG dem Verwaltungsgerichtshof abgetreten, so beginnt die Revisionsfrist mit der Zustellung des Erkenntnisses oder Beschlusses des Verfassungsgerichtshofes oder, wenn der Antrag auf Abtretung der Beschwerde erst nach dessen Zustellung gestellt wurde, mit der Zustellung des Beschlusses gemäß § 87 Abs. 3 VfGG.“
  * § 26 Abs 5: „Auf die Beschlüsse der Verwaltungsgerichte sind die für ihre Erkenntnisse geltenden Bestimmungen dieses Paragraphen sinngemäß anzuwenden.“
* **§ 28 VwGG:**
  * § 28 Abs 1 Satz 1: „Die Revision hat zu enthalten“
  * § 28 Abs 1 Z 1: „die Bezeichnung des angefochtenen Erkenntnisses oder des angefochtenen Beschlusses,“
  * § 28 Abs 1 Z 2: „die Bezeichnung des Verwaltungsgerichtes, das das Erkenntnis bzw. den Beschluss erlassen hat,“
  * § 28 Abs 1 Z 3: „den Sachverhalt,“
  * § 28 Abs 1 Z 4: „die Bezeichnung der Rechte, in denen der Revisionswerber verletzt zu sein behauptet (Revisionspunkte),“
  * § 28 Abs 1 Z 5: „die Gründe, auf die sich die Behauptung der Rechtswidrigkeit stützt,“
  * § 28 Abs 1 Z 6: „ein bestimmtes Begehren,“
  * § 28 Abs 1 Z 7: „die Angaben, die erforderlich sind, um zu beurteilen, ob die Revision rechtzeitig eingebracht ist.“
  * § 28 Abs 2: „Bei Revisionen gegen Erkenntnisse, die nicht wegen Verletzung in Rechten erhoben werden, tritt an die Stelle der Revisionspunkte die Erklärung über den Umfang der Anfechtung.“
  * § 28 Abs 3: „Hat das Verwaltungsgericht im Erkenntnis ausgesprochen, dass die Revision nicht gemäß Art. 133 Abs. 4 B-VG zulässig ist, hat die Revision auch gesondert die Gründe zu enthalten, aus denen entgegen dem Ausspruch des Verwaltungsgerichtes die Revision für zulässig erachtet wird (außerordentliche Revision).“
  * § 28 Abs 4 Satz 1: „Der Revision ist eine Ausfertigung, Abschrift oder Kopie des angefochtenen Erkenntnisses anzuschließen, wenn es dem Revisionswerber zugestellt worden ist.“
  * § 28 Abs 4 Satz 2: „Andernfalls ist das Vorliegen der Voraussetzungen des § 25a Abs. 4a letzter Satz oder des § 26 Abs. 2 nachzuweisen.“
  * § 28 Abs 5: „Auf die Beschlüsse der Verwaltungsgerichte sind die für ihre Erkenntnisse geltenden Bestimmungen dieses Paragraphen sinngemäß anzuwenden.“
* **§ 29 VwGG:**
  * § 29: „Ist Partei im Sinne des § 21 Abs. 1 Z 2 in einer Rechtssache in den Angelegenheiten der Bundesverwaltung nicht der zuständige Bundesminister oder in den Angelegenheiten der Landesverwaltung nicht die Landesregierung, ist außer den sonst erforderlichen Ausfertigungen der Revision samt Beilagen noch eine weitere Ausfertigung für den Bundesminister bzw. die Landesregierung anzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026 (RIS Justiz, `ris.py judikatur`, mit Text, erste zehn Treffer je Paragraph): §§ 26, 28 und 29 VwGG ohne
Treffer. Das heißt nur, dass unter der Norm „VwGG §n“ im RIS (Justiz) nichts verzeichnet ist. VwGH: abgefragt, aber nicht ausgewertet (siehe „Spannungen“); VfGH: nicht
abgefragt. Es gibt deshalb in diesem Modul keinen Rechtsprechungssatz.

## Spannungen

Nicht geprüft, keine Aussage über Spannungen: Am 16. Dezember 2026 wurde zusätzlich der VwGH abgefragt (`ris.py judikatur "VwGG §26"`
bzw. `"VwGG §28"`, `--gericht Vwgh`): 1359 Treffer zu § 26 und 4482 Treffer zu § 28. Gesichtet wurden nur die Kopfzeilen der ersten
zehn Treffer, kein Rechtssatz wurde ausgewertet. Ob die Rechtsprechung des Verwaltungsgerichtshofes zu § 26 Abs 3, § 28 Abs 3 und den
übrigen Rechenregeln vom Wortlaut abweicht, ist **offen** (Lücke, kein Befund „keine Spannungen“).

## Befunde

* **Die Frist beginnt je nach Berechtigtem anders (`grundbeginn`):** Beim Revisionswerber mit der Zustellung, sonst, wenn das Erkenntnis ihm
  nur mündlich verkündet wurde, mit der Verkündung; bei der belangten Behörde nur mit der Zustellung (ohne Zustellung sagt § 26
  nichts: `keinAusloeser`); beim Bundesminister und beim sonst Befugten mit der Zustellung, sonst mit der Kenntnis.
* **Sechs Wochen enden am gleichen Wochentag (`fristende_mindestens_sechs_wochen`):** Das rechnerische Ende liegt 42 Tage nach dem Beginn
  und ist ein Samstag, Sonntag oder Feiertag nur in Ausnahmefällen; dann gilt § 33 Abs 2 AVG (über § 62 Abs 1 VwGG): das Ende
  verschiebt sich auf den nächsten Werktag (`ende_verschiebung_beispiele`).
* **Die Verfahrenshilfe verschiebt den Beginn nur bei rechtzeitigem Antrag (`beginn`):** Wer den Antrag nach Ablauf der Frist stellt,
  gewinnt keine neue Frist; wer rechtzeitig beantragt, beginnt mit der Zustellung des Bestellungsbescheids an den Rechtsanwalt oder
  des abweisenden Beschlusses an die Partei; solange nicht entschieden ist, steht der Beginn nicht fest
  (`abwartenVerfahrenshilfe`).
* **Die Abtretung durch den Verfassungsgerichtshof ersetzt den Beginn (`beginn`):** mit der Zustellung seines Erkenntnisses oder
  Beschlusses, bei einem erst danach gestellten Antrag auf Abtretung mit der Zustellung des Beschlusses nach § 87 Abs 3 VfGG.
* **Vorzeitige Erhebung nach Kenntnis (`fruehesteErhebung`):** Ist das Erkenntnis schon einer anderen Partei zugestellt worden, kann
  der Revisionswerber ab Kenntnis Revision erheben, ohne die eigene Zustellung abzuwarten.
* **Eine Revision ist vollständig, wenn alle Bestandteile da sind (`fehlendeBestandteile`):** je nach Art der Revision treten
  Erklärung über den Umfang der Anfechtung statt der Revisionspunkte (Abs 2) und die Gründe der Zulässigkeit hinzu, wenn das
  Verwaltungsgericht ausgesprochen hat, dass die Revision nicht zulässig ist (Abs 3: außerordentliche Revision); statt der
  Ausfertigung des Erkenntnisses ist ein Nachweis beizulegen, wenn es nicht zugestellt wurde (Abs 4).
* **Die weitere Ausfertigung für Bundesminister oder Landesregierung (`weitereAusfertigungen`):** eine, wenn die belangte Behörde Partei
  ist und nicht schon der zuständige Bundesminister oder die Landesregierung; sonst keine.
* **Nicht-Leerheit:** Jeder Ausgang von `beginn`, `grundbeginn`, `fehlendeBestandteile` und `weitereAusfertigungen` kommt in einem
  Beispiel vor.

**Annahmen:**

* **Fristrechnung:** Die Revisionsfrist wird nach § 32 Abs 2 AVG (Wochen: gleicher Wochentag) und § 33 Abs 2 AVG (Verschiebung auf den
  nächsten Werktag) gerechnet, weil § 62 Abs 1 VwGG das AVG für das Verfahren vor dem Verwaltungsgerichtshof anwendbar erklärt, soweit
  das VwGG nichts anderes bestimmt; § 26 selbst nennt keine Berechnung. Ob diese Berechnung auch für die Revisionsfrist gilt, ist nicht
  durch Rechtsprechung belegt (nicht abgefragt) und hier Annahme. Der Kalender ist ein Parameter (`AustrianLawLean.AVG.Fristen.Kalender`).
* **Rechtzeitigkeit:** Maßgebend ist der Tag, an dem die Revision dem Zustelldienst übergeben wird oder einlangt; der Postlauf wird
  nach § 33 Abs 3 AVG nicht eingerechnet (`AustrianLawLean.AVG.Fristen.rechtzeitigMitPostlauf`). Ob der Revisionswerber die
  Revision beim Verwaltungsgericht einbringt (§ 24 Abs 1, § 25a Abs 5), steht in `AustrianLawLean.VwGG.AllgemeineBestimmungen`.
* Die Tatsachen (Zustellung, Verkündung, Kenntnis, Antrag auf Verfahrenshilfe, Zustellung des Bestellungsbescheids) bringt der Aufrufer mit.
* **Lesart zu § 26 Abs 3 Satz 1 und 2:** „innerhalb der Revisionsfrist“ ist die Frist, die sich ohne die Verfahrenshilfe aus Zustellung
  oder Abtretung ergibt; der Antrag ist rechtzeitig, wenn sein Tag nicht nach dem Ende dieser Frist liegt.

## Mutationstest

Werkzeug `tools/mutiere.py` (am 16. Dezember 2026): 33 Mutanten, 29 gültig, 29 getötet, 0 überlebt, 4 ungültig (Fehler in der Definition). Ein Satz
ohne brechenden Mutanten: `abtretung_geht_vor`; er ist eine Unabhängigkeitsaussage über alle Kalender, Revisionswerber und Ereignisse
und ändert sich durch keine Konstantenänderung, die Abtretungszweige selbst sind durch `beginn_abtretung_beispiele` gebunden.

## Nicht modelliert

* @nicht-modelliert p26/abs5: Verweis, dass die Bestimmungen für Erkenntnisse auf die Beschlüsse der Verwaltungsgerichte sinngemäß anzuwenden sind; das Modell rechnet für beide gleich (Annahme).
* @nicht-modelliert p28/abs5: Verweis, dass die Bestimmungen für Erkenntnisse auf Beschlüsse sinngemäß anzuwenden sind; das Modell rechnet für beide gleich (Annahme).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26, 28, 29 VwGG (Beginn und Ende der Revisionsfrist, Verfahrenshilfe, Abtretung durch den Verfassungsgerichtshof, Inhalt der Revision, weitere Ausfertigung) | `grundbeginn_beispiele`, `ende_verschiebung_beispiele`, `beginn_verfahrenshilfe_beispiele`, `fehlendeBestandteile_beispiele`

namespace AustrianLawLean.VwGG.Revisionsfrist

open AustrianLawLean.AVG.Fristen (Tag Kalender fristEndeWochen rechtzeitigMitPostlauf kalender2026 tagNr wtNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BVG.VerwaltungsgerichteRechtsschutz (Revisionswerber)
open AustrianLawLean.VwGG.AllgemeineBestimmungen (Ausspruch)

/-! ## Beginn der Revisionsfrist (§ 26) -/

/-- Die Ereignisse, an die § 26 Abs 1 den Beginn der Frist knüpft, als Tage. -/
structure Ereignisse where
  /-- Zustellung des Erkenntnisses an den Berechtigten (falls zugestellt). -/
  zustellung : Option Tag
  /-- Mündliche Verkündung des Erkenntnisses (falls nur mündlich verkündet). -/
  verkuendung : Option Tag
  /-- Zeitpunkt, in dem der Berechtigte vom Erkenntnis Kenntnis erlangt hat (falls bekannt). -/
  kenntnis : Option Tag
  deriving DecidableEq, Repr

/-- Der Beginn der Revisionsfrist. -/
inductive Beginn where
  /-- Die Frist beginnt an diesem Tag. -/
  | am (tag : Tag)
  /-- Ein Antrag auf Verfahrenshilfe ist rechtzeitig gestellt, aber noch nicht entschieden: der Beginn steht noch nicht fest. -/
  | abwartenVerfahrenshilfe
  /-- Kein Ereignis, das § 26 für diesen Berechtigten nennt: der Paragraph sagt über den Beginn nichts. -/
  | keinAusloeser
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1 Satz 2 und Z 1 bis 5:** Die Revisionsfrist beginnt beim Revisionswerber nach Art 133 Abs 6 Z 1 B-VG mit dem Tag der
Zustellung, wenn ihm das Erkenntnis nur mündlich verkündet wurde, mit dem Tag der Verkündung (Z 1); bei der belangten Behörde
(Z 2) mit dem Tag der Zustellung; beim zuständigen Bundesminister (Z 3) und beim durch Gesetz befugten Organ (Z 5) mit dem Tag der
Zustellung, sonst mit dem Zeitpunkt der Kenntnis. Z 4 ist aufgehoben (Anm.).
@key p26/abs1/satz2
@key p26/abs1/z1
@key p26/abs1/z2
@key p26/abs1/z3
@key p26/abs1/z5 -/
def grundbeginn (r : Revisionswerber) (e : Ereignisse) : Beginn :=
  match r with
  | .rechtsverletzter _ =>
    match e.zustellung, e.verkuendung with
    | some z, _ => .am z
    | none, some v => .am v
    | none, none => .keinAusloeser
  | .belangteBehoerde =>
    match e.zustellung with
    | some z => .am z
    | none => .keinAusloeser
  | .bundesminister _ =>
    match e.zustellung, e.kenntnis with
    | some z, _ => .am z
    | none, some k => .am k
    | none, none => .keinAusloeser
  | .sonstiger _ =>
    match e.zustellung, e.kenntnis with
    | some z, _ => .am z
    | none, some k => .am k
    | none, none => .keinAusloeser

/-- Der Ausgang eines Antrags auf Verfahrenshilfe (§ 26 Abs 3). -/
inductive VhAusgang where
  /-- Ein Rechtsanwalt ist bestellt; der Bescheid über die Bestellung wurde diesem an dem Tag zugestellt. -/
  | rechtsanwaltBestellt (zustellungAnRechtsanwalt : Tag)
  /-- Der Antrag wurde abgewiesen; der Beschluss wurde der Partei an dem Tag zugestellt. -/
  | abgewiesen (zustellungBeschlussAnPartei : Tag)
  /-- Noch nicht entschieden. -/
  | nochOffen
  deriving DecidableEq, Repr

/-- Ein Antrag auf Verfahrenshilfe (§ 61) vor dem Verwaltungsgerichtshof. -/
inductive Verfahrenshilfe where
  /-- Kein Antrag. -/
  | keine
  /-- Antrag am Tag `antragAm` mit Ausgang. -/
  | beantragt (antragAm : Tag) (ausgang : VhAusgang)
  deriving DecidableEq, Repr

/-- Die Abtretung einer Beschwerde durch den Verfassungsgerichtshof (§ 26 Abs 4). -/
inductive Abtretung where
  /-- Keine Abtretung. -/
  | keine
  /-- Abgetreten (Art 144 Abs 3 B-VG): Das Erkenntnis oder der Beschluss des Verfassungsgerichtshofes wurde an dem Tag zugestellt;
  `antragErstNachZustellung`: der Antrag auf Abtretung wurde erst nach dessen Zustellung gestellt, dann zählt die Zustellung des
  Beschlusses nach § 87 Abs 3 VfGG (`zustellungBeschluss`, falls schon zugestellt). -/
  | abgetreten (zustellungVfgh : Tag) (antragErstNachZustellung : Bool) (zustellungBeschluss : Option Tag)
  deriving DecidableEq, Repr

/-- Das rechnerische Ende der Revisionsfrist nach dem Beginn: sechs Wochen, gleicher Wochentag, bei freiem Tag der nächste Werktag
(§ 26 Abs 1 Satz 1 mit § 32 Abs 2 und § 33 Abs 2 AVG über § 62 Abs 1 VwGG).
@key p26/abs1/satz1 -/
def fristende (k : Kalender) (beginn : Tag) : Tag := fristEndeWochen k beginn 6

/-- Der Beginn der Revisionsfrist unter Berücksichtigung der Abtretung (§ 26 Abs 4) und der Verfahrenshilfe (§ 26 Abs 3): Zuerst wird
der Beginn aus Ereignissen oder Abtretung bestimmt; wurde innerhalb der daraus folgenden Frist Verfahrenshilfe beantragt, beginnt die
Frist mit der Zustellung des Bestellungsbescheids an den Rechtsanwalt bzw. des abweisenden Beschlusses an die Partei, solange
nicht entschieden ist, steht der Beginn nicht fest; ein verspäteter Antrag ändert nichts.
@key p26/abs3/satz1
@key p26/abs3/satz2
@key p26/abs4 -/
def beginn (k : Kalender) (r : Revisionswerber) (e : Ereignisse) (a : Abtretung) (v : Verfahrenshilfe) : Beginn :=
  let basis : Beginn :=
    match a with
    | .keine => grundbeginn r e
    | .abgetreten z antragNach beschl =>
      if antragNach then
        match beschl with
        | some b => .am b
        | none => .keinAusloeser
      else .am z
  match basis, v with
  | .am b, .beantragt antrag ausgang =>
    if antrag ≤ fristende k b then
      match ausgang with
      | .rechtsanwaltBestellt z => .am z
      | .abgewiesen z => .am z
      | .nochOffen => .abwartenVerfahrenshilfe
    else basis
  | _, _ => basis

/-- **§ 26 Abs 2:** Ist das Erkenntnis bereits einer anderen Partei zugestellt worden, kann die Revision bereits ab dem Zeitpunkt
erhoben werden, in dem der Revisionswerber vom Erkenntnis Kenntnis erlangt hat. Ergebnis: der früheste Tag der Erhebung (der frühere
von Kenntnis und eigenem Beginn); `none`, wenn weder Kenntnis noch Beginn feststehen.
@key p26/abs2 -/
def fruehesteErhebung (andereParteiZugestellt : Bool) (kenntnis : Option Tag) (b : Beginn) : Option Tag :=
  let ausBeginn : Option Tag :=
    match b with
    | .am d => some d
    | _ => none
  if andereParteiZugestellt then
    match kenntnis, ausBeginn with
    | some kk, some bb => some (min kk bb)
    | some kk, none => some kk
    | none, bb => bb
  else ausBeginn

/-- Ob die Revision rechtzeitig übergeben oder eingebracht wird: bis zum Ende der Frist, gerechnet nach Übergabe an den Zustelldienst
(`einbringung`); ohne feststehenden Beginn steht es nicht fest (`none`). -/
def rechtzeitig (k : Kalender) (b : Beginn) (einbringung : Tag) : Option Bool :=
  match b with
  | .am d => some (rechtzeitigMitPostlauf (fristende k d) einbringung)
  | _ => none

/-! ## Inhalt der Revision (§ 28) -/

/-- Was die Revision enthält (§ 28 Abs 1 bis 4). -/
structure Revisionsinhalt where
  /-- Bezeichnung des angefochtenen Erkenntnisses oder Beschlusses (Z 1). -/
  bezeichnungErkenntnis : Bool
  /-- Bezeichnung des Verwaltungsgerichtes (Z 2). -/
  bezeichnungGericht : Bool
  /-- Der Sachverhalt (Z 3). -/
  sachverhalt : Bool
  /-- Die Revisionspunkte (Z 4) beziehungsweise bei Revisionen nicht wegen Verletzung in Rechten die Erklärung über den Umfang der
  Anfechtung (Abs 2). -/
  revisionspunkteOderUmfang : Bool
  /-- Die Gründe der behaupteten Rechtswidrigkeit (Z 5). -/
  gruende : Bool
  /-- Ein bestimmtes Begehren (Z 6). -/
  begehren : Bool
  /-- Angaben zur Rechtzeitigkeit (Z 7). -/
  angabenRechtzeitigkeit : Bool
  /-- Gesonderte Gründe der Zulässigkeit entgegen dem Ausspruch des Verwaltungsgerichts (Abs 3). -/
  zulaessigkeitsgruende : Bool
  /-- Ausfertigung, Abschrift oder Kopie des angefochtenen Erkenntnisses (Abs 4 Satz 1). -/
  ausfertigungErkenntnis : Bool
  /-- Nachweis der Voraussetzungen des § 25a Abs 4a letzter Satz oder des § 26 Abs 2 (Abs 4 Satz 2). -/
  nachweis : Bool
  deriving DecidableEq, Repr

/-- Ein fehlender Bestandteil der Revision. -/
inductive Mangel where
  /-- Bezeichnung des Erkenntnisses fehlt (Z 1). -/
  | bezeichnungErkenntnis
  /-- Bezeichnung des Gerichts fehlt (Z 2). -/
  | bezeichnungGericht
  /-- Sachverhalt fehlt (Z 3). -/
  | sachverhalt
  /-- Revisionspunkte fehlen (Z 4). -/
  | revisionspunkte
  /-- Erklärung über den Umfang der Anfechtung fehlt (Abs 2). -/
  | umfangDerAnfechtung
  /-- Gründe der Rechtswidrigkeit fehlen (Z 5). -/
  | gruende
  /-- Begehren fehlt (Z 6). -/
  | begehren
  /-- Angaben zur Rechtzeitigkeit fehlen (Z 7). -/
  | rechtzeitigkeit
  /-- Gründe der Zulässigkeit der außerordentlichen Revision fehlen (Abs 3). -/
  | zulaessigkeitsgruende
  /-- Ausfertigung des Erkenntnisses fehlt (Abs 4 Satz 1). -/
  | ausfertigungErkenntnis
  /-- Nachweis fehlt (Abs 4 Satz 2). -/
  | nachweis
  deriving DecidableEq, Repr

/-- **§ 28 Abs 1 bis 4:** Die fehlenden Bestandteile einer Revision. Z 1 bis 3, 5 bis 7 immer; Z 4 (Revisionspunkte) bei Revisionen
wegen Verletzung in Rechten, sonst die Erklärung über den Umfang der Anfechtung (Abs 2); die Zulässigkeitsgründe, wenn das
Verwaltungsgericht ausgesprochen hat, dass die Revision nicht zulässig ist (Abs 3); die Ausfertigung des Erkenntnisses, wenn es dem
Revisionswerber zugestellt wurde, sonst der Nachweis (Abs 4). Fehlt der Ausspruch, sagt Abs 3 nichts, es wird nichts verlangt.
@key p28/abs1/satz1
@key p28/abs1/z1
@key p28/abs1/z2
@key p28/abs1/z3
@key p28/abs1/z4
@key p28/abs1/z5
@key p28/abs1/z6
@key p28/abs1/z7
@key p28/abs2
@key p28/abs3
@key p28/abs4/satz1
@key p28/abs4/satz2 -/
def fehlendeBestandteile (i : Revisionsinhalt) (wegenRechtsverletzung : Bool) (ausspruch : Ausspruch) (erkenntnisZugestellt : Bool) :
    List Mangel :=
  (if i.bezeichnungErkenntnis then [] else [Mangel.bezeichnungErkenntnis]) ++
  (if i.bezeichnungGericht then [] else [Mangel.bezeichnungGericht]) ++
  (if i.sachverhalt then [] else [Mangel.sachverhalt]) ++
  (if i.revisionspunkteOderUmfang then []
   else if wegenRechtsverletzung then [Mangel.revisionspunkte] else [Mangel.umfangDerAnfechtung]) ++
  (if i.gruende then [] else [Mangel.gruende]) ++
  (if i.begehren then [] else [Mangel.begehren]) ++
  (if i.angabenRechtzeitigkeit then [] else [Mangel.rechtzeitigkeit]) ++
  (if ausspruch = .nichtZulaessig && !i.zulaessigkeitsgruende then [Mangel.zulaessigkeitsgruende] else []) ++
  (if erkenntnisZugestellt then (if i.ausfertigungErkenntnis then [] else [Mangel.ausfertigungErkenntnis])
   else (if i.nachweis then [] else [Mangel.nachweis]))

/-! ## Weitere Ausfertigung (§ 29) -/

/-- **§ 29:** Ist die belangte Behörde Partei im Sinn des § 21 Abs 1 Z 2 und nicht der zuständige Bundesminister (Bundesverwaltung)
oder die Landesregierung (Landesverwaltung), ist außer den sonst erforderlichen Ausfertigungen der Revision samt Beilagen noch eine
weitere Ausfertigung für den Bundesminister bzw. die Landesregierung anzuschließen. Ergebnis: die Zahl der weiteren
Ausfertigungen.
@key p29/t1 -/
def weitereAusfertigungen (belangteBehoerdeIstParteiNachP21Z2 belangteIstMinisterOderLandesregierung : Bool) : Nat :=
  if belangteBehoerdeIstParteiNachP21Z2 && !belangteIstMinisterOderLandesregierung then 1 else 0

/-! ## Beispiele und Sätze -/

/-- Ein Ereignisfall für Beispiele. -/
def beispielEreignisse (z v k : Option Tag) : Ereignisse := { zustellung := z, verkuendung := v, kenntnis := k }

/-- Beginn der Frist: alle Berechtigten, Zustellung geht der Verkündung und der Kenntnis vor; ohne Zustellung zählt beim
Revisionswerber die Verkündung, beim Bundesminister und beim sonst Befugten die Kenntnis; die belangte Behörde braucht eine
Zustellung. -/
theorem grundbeginn_beispiele :
    grundbeginn (.rechtsverletzter true) (beispielEreignisse (some 100) (some 90) (some 80)) = .am 100 ∧
    grundbeginn (.rechtsverletzter true) (beispielEreignisse none (some 90) (some 80)) = .am 90 ∧
    grundbeginn (.rechtsverletzter true) (beispielEreignisse none none (some 80)) = .keinAusloeser ∧
    grundbeginn .belangteBehoerde (beispielEreignisse (some 100) (some 90) (some 80)) = .am 100 ∧
    grundbeginn .belangteBehoerde (beispielEreignisse none (some 90) (some 80)) = .keinAusloeser ∧
    grundbeginn (.bundesminister true) (beispielEreignisse (some 100) none (some 80)) = .am 100 ∧
    grundbeginn (.bundesminister true) (beispielEreignisse none none (some 80)) = .am 80 ∧
    grundbeginn (.bundesminister true) (beispielEreignisse none (some 90) none) = .keinAusloeser ∧
    grundbeginn (.sonstiger .ja) (beispielEreignisse (some 100) none (some 80)) = .am 100 ∧
    grundbeginn (.sonstiger .ja) (beispielEreignisse none none (some 80)) = .am 80 ∧
    grundbeginn (.sonstiger .ja) (beispielEreignisse none none none) = .keinAusloeser := by
  decide

/-- Die Fristende-Beispiele rechnen mit dem Beispielkalender (2026 und 2027): Sechs Wochen vom Montag, 4. 5. 2026, enden am
Montag, 15. 6.; vom Samstag, 2. 5., rechnerisch am Samstag, 13. 6., tatsächlich am Montag, 15. 6.; vom Donnerstag, 23. 4., am
Fronleichnamstag (4. 6.), tatsächlich Freitag, 5. 6.; vom Sonntag, 25. 10. 2026, am Sonntag, 6. 12., tatsächlich Montag, 7. 12.;
vom 27. 10. am Feiertag 8. 12., tatsächlich Mittwoch, 9. 12. -/
theorem ende_verschiebung_beispiele :
    fristende kalender2026 (tagNr 2026 5 4) = tagNr 2026 6 15 ∧ fristende kalender2026 (tagNr 2026 5 2) = tagNr 2026 6 15 ∧
    fristende kalender2026 (tagNr 2026 4 23) = tagNr 2026 6 5 ∧ fristende kalender2026 (tagNr 2026 10 25) = tagNr 2026 12 7 ∧
    fristende kalender2026 (tagNr 2026 10 27) = tagNr 2026 12 9 := by
  decide

/-- Das Fristende liegt 42 Tage nach dem Beginn, wenn dort ein Werktag ist (gleicher Wochentag); sonst später. -/
theorem fristende_mindestens_sechs_wochen (k : Kalender) (b : Tag) : b + 42 ≤ fristende k b := by
  unfold fristende AustrianLawLean.AVG.Fristen.fristEndeWochen
  exact AustrianLawLean.AVG.Fristen.verschiebe_nie_frueher k _ _

/-- Beginn mit Verfahrenshilfe: rechtzeitiger Antrag verschiebt den Beginn auf die Zustellung an den Rechtsanwalt oder die Partei,
der Antrag am letzten Tag der Frist noch, einen Tag danach nicht mehr; ohne Entscheidung steht der Beginn nicht fest. Beginn am
Montag, 4. 5. 2026, Fristende Montag, 15. 6. 2026. -/
theorem beginn_verfahrenshilfe_beispiele :
    let e := beispielEreignisse (some (tagNr 2026 5 4)) none none
    let r : Revisionswerber := .rechtsverletzter true
    beginn kalender2026 r e .keine .keine = .am (tagNr 2026 5 4) ∧
    beginn kalender2026 r e .keine (.beantragt (tagNr 2026 6 15) (.rechtsanwaltBestellt (tagNr 2026 7 1))) = .am (tagNr 2026 7 1) ∧
    beginn kalender2026 r e .keine (.beantragt (tagNr 2026 6 15) (.abgewiesen (tagNr 2026 7 2))) = .am (tagNr 2026 7 2) ∧
    beginn kalender2026 r e .keine (.beantragt (tagNr 2026 6 16) (.rechtsanwaltBestellt (tagNr 2026 7 1))) = .am (tagNr 2026 5 4) ∧
    beginn kalender2026 r e .keine (.beantragt (tagNr 2026 6 1) .nochOffen) = .abwartenVerfahrenshilfe ∧
    beginn kalender2026 r (beispielEreignisse none none (some (tagNr 2026 5 1))) .keine
      (.beantragt (tagNr 2026 6 1) .nochOffen) = .keinAusloeser := by
  decide

/-- Beginn nach Abtretung: Zustellung der Entscheidung des Verfassungsgerichtshofes; bei erst danach gestelltem Antrag die
Zustellung des Beschlusses nach § 87 Abs 3 VfGG, ohne diese Zustellung steht der Beginn nicht fest. -/
theorem beginn_abtretung_beispiele :
    let e := beispielEreignisse (some (tagNr 2026 5 4)) none none
    let r : Revisionswerber := .rechtsverletzter true
    beginn kalender2026 r e (.abgetreten (tagNr 2026 3 2) false none) .keine = .am (tagNr 2026 3 2) ∧
    beginn kalender2026 r e (.abgetreten (tagNr 2026 3 2) true (some (tagNr 2026 4 1))) .keine = .am (tagNr 2026 4 1) ∧
    beginn kalender2026 r e (.abgetreten (tagNr 2026 3 2) true none) .keine = .keinAusloeser := by
  decide

/-- Die Abtretung geht der eigenen Zustellung vor: Ohne Verfahrenshilfe beginnt die Frist mit der Zustellung der Entscheidung des
Verfassungsgerichtshofes, was immer Kalender, Revisionswerber und Ereignisse des Verwaltungsgerichtes sind. Der Satz ist eine
Unabhängigkeitsaussage (alle drei Größen sind allquantifiziert); er hat keinen brechenden Mutanten, weil jede Änderung des Zweiges
`abgetreten` schon von den Beispielen in `beginn_abtretung_beispiele` getötet wird (siehe „Mutationstest“). -/
theorem abtretung_geht_vor (k : Kalender) (r : Revisionswerber) (e : Ereignisse) (z : Tag) :
    beginn k r e (.abgetreten z false none) .keine = .am z := by
  rfl

/-- Vorzeitige Erhebung nach Kenntnis: nur wenn die andere Partei zugestellt bekam; sonst zählt der eigene Beginn. -/
theorem fruehesteErhebung_beispiele :
    fruehesteErhebung true (some 80) (.am 100) = some 80 ∧ fruehesteErhebung true (some 120) (.am 100) = some 100 ∧
    fruehesteErhebung true (some 80) .keinAusloeser = some 80 ∧ fruehesteErhebung true none (.am 100) = some 100 ∧
    fruehesteErhebung true none .keinAusloeser = none ∧ fruehesteErhebung false (some 80) (.am 100) = some 100 ∧
    fruehesteErhebung false (some 80) .keinAusloeser = none := by
  decide

/-- Rechtzeitigkeit: am letzten Tag noch, am Tag danach nicht; ohne Beginn nicht bestimmbar. -/
theorem rechtzeitig_grenzen :
    rechtzeitig kalender2026 (.am (tagNr 2026 5 4)) (tagNr 2026 6 15) = some true ∧
    rechtzeitig kalender2026 (.am (tagNr 2026 5 4)) (tagNr 2026 6 16) = some false ∧
    rechtzeitig kalender2026 (.am (tagNr 2026 5 2)) (tagNr 2026 6 15) = some true ∧
    rechtzeitig kalender2026 (.am (tagNr 2026 5 2)) (tagNr 2026 6 16) = some false ∧
    rechtzeitig kalender2026 .abwartenVerfahrenshilfe (tagNr 2026 6 15) = none ∧
    rechtzeitig kalender2026 .keinAusloeser (tagNr 2026 6 15) = none := by
  decide

/-- Ein vollständiger Inhalt für Beispiele. -/
def beispielInhalt : Revisionsinhalt :=
  { bezeichnungErkenntnis := true, bezeichnungGericht := true, sachverhalt := true, revisionspunkteOderUmfang := true,
    gruende := true, begehren := true, angabenRechtzeitigkeit := true, zulaessigkeitsgruende := true,
    ausfertigungErkenntnis := true, nachweis := true }

/-- Bestandteile: Ein vollständiger Inhalt hat keinen Mangel; jeder Bestandteil fehlt einzeln; Revisionspunkte oder Umfang je nach
Art der Revision; Zulässigkeitsgründe nur bei Ausspruch „nicht zulässig“; Ausfertigung oder Nachweis je nach Zustellung. -/
theorem fehlendeBestandteile_beispiele :
    fehlendeBestandteile beispielInhalt true .nichtZulaessig true = [] ∧
    fehlendeBestandteile { beispielInhalt with bezeichnungErkenntnis := false } true .zulaessig true = [.bezeichnungErkenntnis] ∧
    fehlendeBestandteile { beispielInhalt with bezeichnungGericht := false } true .zulaessig true = [.bezeichnungGericht] ∧
    fehlendeBestandteile { beispielInhalt with sachverhalt := false } true .zulaessig true = [.sachverhalt] ∧
    fehlendeBestandteile { beispielInhalt with revisionspunkteOderUmfang := false } true .zulaessig true = [.revisionspunkte] ∧
    fehlendeBestandteile { beispielInhalt with revisionspunkteOderUmfang := false } false .zulaessig true = [.umfangDerAnfechtung] ∧
    fehlendeBestandteile { beispielInhalt with gruende := false } true .zulaessig true = [.gruende] ∧
    fehlendeBestandteile { beispielInhalt with begehren := false } true .zulaessig true = [.begehren] ∧
    fehlendeBestandteile { beispielInhalt with angabenRechtzeitigkeit := false } true .zulaessig true = [.rechtzeitigkeit] ∧
    fehlendeBestandteile { beispielInhalt with zulaessigkeitsgruende := false } true .nichtZulaessig true = [.zulaessigkeitsgruende] ∧
    fehlendeBestandteile { beispielInhalt with zulaessigkeitsgruende := false } true .zulaessig true = [] ∧
    fehlendeBestandteile { beispielInhalt with zulaessigkeitsgruende := false } true .fehlt true = [] ∧
    fehlendeBestandteile { beispielInhalt with ausfertigungErkenntnis := false } true .zulaessig true = [.ausfertigungErkenntnis] ∧
    fehlendeBestandteile { beispielInhalt with ausfertigungErkenntnis := false } true .zulaessig false = [] ∧
    fehlendeBestandteile { beispielInhalt with nachweis := false } true .zulaessig false = [.nachweis] ∧
    fehlendeBestandteile { beispielInhalt with nachweis := false } true .zulaessig true = [] := by
  decide

/-- Mehrere Mängel zugleich werden alle gemeldet, in der Reihenfolge des Gesetzes. -/
theorem fehlendeBestandteile_mehrere :
    fehlendeBestandteile { beispielInhalt with sachverhalt := false, begehren := false, nachweis := false } true .zulaessig false =
      [.sachverhalt, .begehren, .nachweis] := by
  decide

/-- Weitere Ausfertigung: nur wenn die belangte Behörde Partei ist und nicht selbst Minister oder Landesregierung. -/
theorem weitereAusfertigungen_beispiele :
    weitereAusfertigungen true false = 1 ∧ weitereAusfertigungen true true = 0 ∧ weitereAusfertigungen false false = 0 ∧
    weitereAusfertigungen false true = 0 := by
  decide

end AustrianLawLean.VwGG.Revisionsfrist
