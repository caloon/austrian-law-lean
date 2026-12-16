import AustrianLawLean.Grundlagen.Wertung

/-!
# Ausstattung des Kindes bei der Verehelichung (§§ 1220 bis 1223 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück (Ehepakte und Ausstattung):
§ 1220 (`NOR40108829`, „Ausstattung“), § 1221 (`NOR40108830`), § 1222 (`NOR40108831`), § 1223 (`NOR40108832`). Die Ehepakte (§§ 1217 ff.) stehen in anderen Paketen (Paket 8: Begriff der Ehepakte).

Zitate:
* **§ 1220 ABGB:** „Besitzt ein Kind kein eigenes, zu einer angemessenen Ausstattung hinlängliches Vermögen, so sind Eltern oder Großeltern nach der Reihenfolge und nach den Grundsätzen, nach denen sie für den Unterhalt der Kinder zu sorgen haben, verpflichtet, den Kindern oder Enkelkindern bei ihrer Verehelichung eine Ausstattung zu geben oder dazu verhältnismäßig beizutragen.“
* **§ 1221 ABGB:** „Berufen sich Eltern oder Großeltern auf ihr Unvermögen zur Bestellung einer angemessenen Ausstattung, so hat das Gericht auf Antrag des Ausstattungsberechtigten, jedoch ohne strenge Untersuchung des Vermögensstands, darüber zu entscheiden.“
* **§ 1222 ABGB:** „Wenn ein Kind ohne Wissen oder gegen den Willen seiner Eltern geheiratet hat und das Gericht die Ursache der Missbilligung begründet findet, sind die Eltern selbst in dem Falle, dass sie in der Folge die Ehe genehmigen, nicht schuldig, ihm eine Ausstattung zu geben.“
* **§ 1223 ABGB:** „Hat ein Kind seine Ausstattung schon erhalten und sie, wenn auch ohne sein Verschulden, verloren, so ist es nicht mehr – selbst nicht bei Eingehung einer weiteren Ehe – berechtigt, eine neue zu fordern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1220 (91 Treffer), § 1221 (27 Treffer) und § 1222 (19 Treffer): je die ersten zehn gelesen; § 1223 (3 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die Rechtssätze sprechen vom „Heiratsgut“ und von der „Dotation“; gemeint ist dasselbe wie die „Ausstattung“ des Gesetzes.
* **§ 1220, OGH RS0022246** (`ECLI:AT:OGH0002:1972:RS0022246`, 17 Entscheidungen, zuletzt 2024): »Die Pflicht zur Beistellung eines Heiratsgutes geht aus der elterlichen Unterhaltspflicht und Versorgungspflicht hervor und bildet deren letzten Akt.« Das Modell führt die Pflichtigen als Eingabe (`nachUnterhaltspflichtig`).
* **§ 1220, OGH RS0022296** (`ECLI:AT:OGH0002:1980:RS0022296`, 6 Entscheidungen, zuletzt 2010): Durch die Beendigung der Ehe entfalle der Anspruch auf eine Heiratsausstattung, »da ihr zukunftsorientierter Zweck nicht mehr erreicht werden kann«; es komme nicht auf den Zeitpunkt der Antragstellung an, sondern auf den der Entscheidung in erster Instanz. **RS0022649** (`ECLI:AT:OGH0002:1924:RS0022649`): »Die verheiratete Tochter hat nach Scheidung ihrer Ehe keinen Anspruch gegen die Eltern auf Bestellung des Heiratsgutes.« Das Modell führt es als Lesart mit Rechtsprechung (`eheBeendet`, siehe Spannungen).
* **§ 1220, OGH RS0022265** (`ECLI:AT:OGH0002:1980:RS0022265`, 25 Entscheidungen, zuletzt 2013): »Für die Rechtspflicht, ein Heiratsgut zu geben, sind die Verhältnisse im Zeitpunkt der Eheschließung maßgebend.« Die Eingaben des Modells gelten für diesen Zeitpunkt.
* **§ 1220, OGH RS0022303** (`ECLI:AT:OGH0002:1982:RS0022303`, 26 Entscheidungen, zuletzt 2016): »Für die Ermittlung der Höhe der Heiratsaustattung gibt es keine starren Regeln, es sind vielmehr jeweils die Verhältnisse des Einzelfalles maßgeblich.« Deshalb rechnet das Modell die Höhe nicht, sondern nimmt den angemessenen Betrag als Eingabe. **RS0030775** nennt als Maß »fünfundzwanzig bis dreißig Prozent des anrechenbaren Nettoeinkommens der Ausstattungspflichtigen« und lässt die Frage nach der Beibehaltung früherer Unterscheidungen ausdrücklich offen; nicht modelliert.
* **§ 1220, OGH RS0022539** (`ECLI:AT:OGH0002:1984:RS0022539`, 8 Entscheidungen, zuletzt 2011): Eine Ausnahme von der Pflicht bildeten nur die Fälle, in denen ein »zu einem ‚angemessenen Heiratsgut hinlängliches eigenes Vermögen‘« des Anspruchsberechtigten besteht. Dazu **RS0123341** (`ECLI:AT:OGH0002:2008:RS0123341`, 2008): »Übersteigt das Eigenvermögen des Dotationsberechtigten das rechnerisch ermittelte angemessene Heiratsgut, ist grundsätzlich von „hinlänglichem Vermögen“ iSd § 1220 ABGB auszugehen und der Zuspruch von Heiratsgut nicht statthaft.« Das Modell führt es als `hinlaenglich`.
* **§ 1220, OGH RS0022452** (`ECLI:AT:OGH0002:1968:RS0022452`): Der Anspruch sei höchstpersönlicher Natur und passiv nicht vererblich, außer er wäre durch Zusage bereits ein rechtsgeschäftlicher geworden. **RS0022276** (Entgang eines Heiratsgutes als Schadenersatzanspruch nach § 1327 ABGB): gelesen, nicht modelliert.
* **§ 1221, OGH RS0022211** (`ECLI:AT:OGH0002:1972:RS0022211`, 7 Entscheidungen, zuletzt 2013): Der Anspruch auf Bestellung des Heiratsgutes werde erst im Zeitpunkt der Eheschließung fällig; vorher stehe es der Braut frei, den Anspruch notfalls der Höhe nach gerichtlich feststellen zu lassen. **RS0022224** (`ECLI:AT:OGH0002:1935:RS0022224`): Über solche Ansprüche sei »unter allen Umständen im Verfahren außer Streitsachen zu entscheiden.« **RS0116624** (zweiseitiges Rekursverfahren), **RS0048108** (rechtskräftig festgesetztes Heiratsgut nicht wegen geänderter Verhältnisse abänderbar), **RS0022440** (Vermögen eines Kaufmanns einschließlich des Unternehmenswerts), **RS0022317** (frühere Vermögensverringerungen), **RS0010753** (Veräußerungsverbot) sowie **RS0123340** und **RS0123339** (Bemessung des Heiratsguts, Erbansprüche): gelesen, Verfahrens- und Bemessungsfragen, nicht modelliert.
* **§ 1222, OGH RS0022274** (`ECLI:AT:OGH0002:1992:RS0022274`, 3 Entscheidungen, zuletzt 2003): Der Ausstattungsanspruch hänge auch bei Heirat der Tochter ohne Wissen der Eltern davon ab, dass der Dotierungspflichtige nicht zureichende Gründe für eine Missbilligung der Ehe gehabt hätte. **RS0022278** (`ECLI:AT:OGH0002:1964:RS0022278`, 11 Entscheidungen, zuletzt 1995): »Im Falle einer Eheschließung ohne Wissen der Eltern genügt es, wenn der Dotationspflichtige nachweist, er hätte zureichende Gründe gehabt, die Ehe zu mißbilligen, es sei denn, er hätte in der Zwischenzeit den Eheabschluß ausdrücklich oder stillschweigend gebilligt.« Das Modell führt es als Lesart mit Rechtsprechung (`nachtraeglichGebilligt`, siehe Spannungen).
* **§ 1222, OGH RS0081671** (`ECLI:AT:OGH0002:1995:RS0081671`, 2 Entscheidungen, zuletzt 2003): Für die Beurteilung der Missbilligung sei der Tatbestand im Zeitpunkt der Eheschließung maßgebend; bewahrheiteten sich die Gründe später nicht, lebe der Anspruch nicht wieder auf. **RS0022242** (Gründe der Missbilligung, »Das Wohl des Kindes muß im Vordergrund stehen und nicht die Interessen der Eltern«), **RS0022258** und **RS0022264** (Information über den Bräutigam), **RS0022240** (Verurteilungen), **RS0022247** (Verhinderung leichtfertiger Ehen), **RS0022260** (Verschuldung des Bräutigams) und **RS0008455** (Mißbilligungsgründe allgemein): gelesen. Ob die Missbilligung begründet ist, ist eine Wertung des Einzelfalls (`missbilligungBegruendet`), die das Modell nicht entscheidet.
* **§ 1223, OGH RS0022630** (`ECLI:AT:OGH0002:1983:RS0022630`, 7 Entscheidungen, zuletzt 2004): »Der Dotationsberechtigte hat grundsätzlich nur einmal Anspruch auf Bestellung eines Heiratsgutes. Ist der Anspruch aber weder durch Erfüllung noch durch Verzicht erloschen, kann er auch nach Eingehung einer weiteren Ehe (nach Auflösung der ersten Ehe) geltend gemacht werden.« Das passt zu § 1223: Dieser sperrt nur, wenn die Ausstattung schon erhalten wurde (`bereitsErhalten`). **RS0113419** (`ECLI:AT:OGH0002:2000:RS0113419`): Ohne Geltendmachung bei der ersten Ehe seien für den Anspruch bei einer weiteren Ehe die Verhältnisse bei dieser maßgebend. **RS0025737**: Keine Ergänzung wegen eines irrtümlich zu niedrig angenommenen Heiratsguts. Gelesen, nicht modelliert.

## Spannungen

### § 1222: Der Wortlaut lässt die nachträgliche Genehmigung nicht schaden, die Rechtsprechung nimmt eine nachträgliche Billigung aus
**Art:** Einschränkung

**Wortlaut:** § 1222 „Wenn ein Kind ohne Wissen oder gegen den Willen seiner Eltern geheiratet hat und das Gericht die Ursache der Missbilligung begründet findet, sind die Eltern selbst in dem Falle, dass sie in der Folge die Ehe genehmigen, nicht schuldig, ihm eine Ausstattung zu geben.“ (`NOR40108831`)

**Rechtsprechung:** OGH RS0022278 (8Ob302/64 u. a., zuletzt 4Ob585/95, 5. 12. 1995): »Im Falle einer Eheschließung ohne Wissen der Eltern genügt es, wenn der Dotationspflichtige nachweist, er hätte zureichende Gründe gehabt, die Ehe zu mißbilligen, es sei denn, er hätte in der Zwischenzeit den Eheabschluß ausdrücklich oder stillschweigend gebilligt.«

**Modell:** `pflicht .wortlaut` lässt die Pflicht auch bei nachträglicher Billigung entfallen, wenn die Missbilligung begründet ist; `pflicht .mitRechtsprechung` prüft die Missbilligung bei einer Billigung gar nicht mehr und lässt die Pflicht bestehen (`genehmigung_lesarten`). Ob die Rechtsprechung die nachträgliche „Genehmigung“ des Gesetzes mit der „Billigung“ im Rechtssatz meint, ist nicht entschieden; das Modell setzt sie gleich (Eingabe `nachtraeglichGebilligt`).

### § 1220: Der Wortlaut nennt nur die Verehelichung, die Rechtsprechung lässt den Anspruch mit dem Ende der Ehe entfallen
**Art:** Ergänzung

**Wortlaut:** § 1220 „… verpflichtet, den Kindern oder Enkelkindern bei ihrer Verehelichung eine Ausstattung zu geben oder dazu verhältnismäßig beizutragen.“ (`NOR40108829`)

**Rechtsprechung:** OGH RS0022296 (3Ob504/80 u. a., zuletzt 7Ob137/10p, 29. 9. 2010): »Durch die Beendigung der Ehe entfällt auch der Anspruch auf eine Heiratsausstattung, da ihr zukunftsorientierter Zweck nicht mehr erreicht werden kann.«

**Modell:** `pflicht .wortlaut` fragt nicht nach dem Bestand der Ehe; `pflicht .mitRechtsprechung` lässt die Pflicht entfallen, wenn die Ehe bei der Entscheidung schon beendet ist (`ehe_beendet_lesarten`). Mit § 1223 und RS0022630 verträgt sich das: Wer die Ausstattung nie erhalten hat, kann sie bei einer weiteren Ehe fordern (`bereitsErhalten` ist falsch).

**Wortlautfragen, die das Modell offenlässt:**
* § 1220 nennt als Voraussetzung ein „eigenes, zu einer angemessenen Ausstattung hinlängliches Vermögen“. Ob Vermögen genau in Höhe der angemessenen Ausstattung hinlänglich ist, sagt der Wortlaut nicht; RS0123341 spricht vom Übersteigen. Das Modell nimmt „hinlänglich“ wörtlich (`angemesseneAusstattung ≤ eigenesVermoegen`), Grenze beidseitig in `hinlaenglich_grenze`.
* § 1221 sagt nur, dass das Gericht „darüber zu entscheiden“ hat, ob sich Eltern oder Großeltern zu Recht auf Unvermögen berufen, nicht, was daraus folgt. Das Modell nimmt an, dass festgestelltes Unvermögen die Pflicht ausschließt und offenes Unvermögen sie offenlässt (Annahme; Eingabe `unvermoegenFestgestellt`).
* § 1220 verweist für die Pflichtigen auf „Reihenfolge“ und „Grundsätze“ der Unterhaltspflicht (RS0022246); das Modell prüft nur, ob der in Anspruch Genommene danach pflichtig ist (Eingabe).
* § 1223 sagt „nicht mehr“ berechtigt; ob damit auch ein teilweiser Empfang die weitere Forderung ausschließt, sagt der Wortlaut nicht (Eingabe `bereitsErhalten` für den Empfang der Ausstattung).

## Befunde

* **§ 1223: Wer die Ausstattung schon erhalten hat, auch wenn er sie ohne Verschulden verloren hat, kann bei keiner weiteren Ehe eine neue fordern, in jeder Lesart (`erhalten_keine_neue`).**
* **§ 1220: Hat das Kind hinlängliches eigenes Vermögen, besteht keine Pflicht (`hinlaenglich_keine_pflicht`); die Grenze liegt beim gleichen Betrag, ein Cent weniger Vermögen macht die Pflicht möglich (`hinlaenglich_grenze`). Eine Pflicht besteht nur, wenn verheiratet, noch nichts erhalten, kein hinlängliches Vermögen und der Pflichtige nach den Unterhaltsregeln dran ist (`pflicht_besteht_nur_wenn`).**
* **§§ 1221, 1222: Feststehendes schlägt Offenes: Steht das Unvermögen oder die begründete Missbilligung fest, ist die Pflicht ausgeschlossen, auch wenn die andere Wertung offen ist; sonst bleibt sie offen (`feststehend_schlaegt_offen`).**
* **Lesarten: Mit der Rechtsprechung entfällt die Pflicht bei beendeter Ehe (`ehe_beendet_lesarten`) und lebt bei nachträglicher Billigung trotz begründeter Missbilligung auf (`genehmigung_lesarten`).**

**Annahmen:** (1) Alle Tatsachen (Verehelichung, Beendigung der Ehe, früherer Empfang, Vermögen und angemessene Ausstattung in ganzen Cent, Pflicht nach den Unterhaltsregeln, Heirat ohne Wissen oder gegen den Willen, nachträgliche Billigung) sind Eingaben ohne Voreinstellung; sie beziehen sich auf den Zeitpunkt der Eheschließung (RS0022265), bei der Beendigung der Ehe auf den der Entscheidung (RS0022296). (2) Ob die Missbilligung begründet ist und ob Unvermögen festgestellt ist, sind Wertungen (`ja`, `nein`, `offen`). (3) „Verehelichung“ gilt für jede Ehe, also auch für eine weitere. (4) Das Ergebnis `nichtErfasst` heißt nur: Ohne Verehelichung trifft die Vorschrift keine Aussage.

## Nicht modelliert

* Die Höhe der Ausstattung und ihre Bemessung (RS0022303, RS0030775, RS0123340, RS0123339); die Reihenfolge der Pflichtigen nach den Unterhaltsregeln (siehe `ABGB.Unterhalt`).
* Das gerichtliche Verfahren (§ 1221, RS0022224, RS0116624), Fälligkeit und Feststellung vor der Eheschließung (RS0022211), die Vererblichkeit (RS0022452) und die Gründe der Missbilligung im Einzelnen (§ 1222, RS0022242 und andere).
* Die Ehepakte selbst (§§ 1217 ff., Paket 8) und das Verhältnis der Ausstattung zu den Ehepakten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1220–1223 ABGB, OGH RS0022278, RS0022296 | `hinlaenglich_grenze`, `pflicht_besteht_nur_wenn`, `genehmigung_lesarten`, `ehe_beendet_lesarten`

namespace AustrianLawLean.ABGB.Ausstattung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Lesarten: allein der Wortlaut der §§ 1220 bis 1223 oder der Wortlaut mit den Rechtssätzen RS0022296 (Ende der Ehe) und RS0022278 (nachträgliche Billigung). -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit den genannten Rechtssätzen. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung, ob der in Anspruch Genommene zur Ausstattung verpflichtet ist. -/
inductive Pflicht where
  /-- Die Pflicht besteht (§ 1220). -/
  | besteht
  /-- Die Pflicht besteht nicht. -/
  | keine
  /-- Es hängt an einer offenen Wertung (Missbilligung, Unvermögen). -/
  | offen
  /-- Ohne Verehelichung trifft die Vorschrift keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Die Lage bei der Verehelichung des Kindes (§§ 1220 bis 1223). Keine Voreinstellungen. -/
structure Lage where
  /-- Das Kind verheiratet sich (auch zu einer weiteren Ehe, § 1223). -/
  verehelichung : Bool
  /-- Die Ehe ist bei der Entscheidung schon beendet (RS0022296). -/
  eheBeendet : Bool
  /-- Das Kind hat seine Ausstattung schon erhalten, auch wenn es sie verloren hat (§ 1223). -/
  bereitsErhalten : Bool
  /-- Eigenes Vermögen des Kindes in Cent (§ 1220). -/
  eigenesVermoegen : Nat
  /-- Angemessene Ausstattung in Cent (§ 1220; Einzelfall, RS0022303). -/
  angemesseneAusstattung : Nat
  /-- Der in Anspruch Genommene ist nach der Reihenfolge und den Grundsätzen der Unterhaltspflicht dran (§ 1220). -/
  nachUnterhaltspflichtig : Bool
  /-- Das Kind hat ohne Wissen oder gegen den Willen der Eltern geheiratet (§ 1222). -/
  ohneWissenOderGegenWillen : Bool
  /-- Die Eltern haben die Ehe nachträglich genehmigt, gebilligt (§ 1222, RS0022278). -/
  nachtraeglichGebilligt : Bool
  /-- Das Gericht findet die Ursache der Missbilligung begründet (§ 1222). -/
  missbilligungBegruendet : Wertung
  /-- Das Gericht stellt das Unvermögen der Eltern oder Großeltern fest (§ 1221). -/
  unvermoegenFestgestellt : Wertung
  deriving DecidableEq, Repr

/-- § 1220: Das Kind hat ein zu einer angemessenen Ausstattung hinlängliches eigenes Vermögen (wörtlich: die angemessene Ausstattung ist nicht größer als das Vermögen). -/
def hinlaenglich (l : Lage) : Bool := l.angemesseneAusstattung ≤ l.eigenesVermoegen

/-- § 1222: Schließt die begründete Missbilligung die Pflicht aus? Ohne Heirat gegen oder ohne Wissen: nein. Mit der Rechtsprechung (RS0022278) auch nein bei nachträglicher Billigung. -/
def missbilligungSchliesstAus (les : Lesart) (l : Lage) : Wertung :=
  if l.ohneWissenOderGegenWillen = false then .nein
  else if les = .mitRechtsprechung ∧ l.nachtraeglichGebilligt = true then .nein
  else l.missbilligungBegruendet

/-- §§ 1220 bis 1223: Besteht die Pflicht zur Ausstattung? Feststehende Ausschlüsse (§ 1223, Ende der Ehe, hinlängliches Vermögen, nicht Pflichtiger, festgestelltes Unvermögen, begründete Missbilligung) kommen vor den offenen Wertungen. -/
def pflicht (les : Lesart) (l : Lage) : Pflicht :=
  if l.verehelichung = false then .nichtErfasst
  else if l.bereitsErhalten = true then .keine
  else if les = .mitRechtsprechung ∧ l.eheBeendet = true then .keine
  else if hinlaenglich l = true then .keine
  else if l.nachUnterhaltspflichtig = false then .keine
  else if l.unvermoegenFestgestellt = .ja then .keine
  else match missbilligungSchliesstAus les l with
    | .ja => .keine
    | .offen => .offen
    | .nein => if l.unvermoegenFestgestellt = .offen then .offen else .besteht

/-- Ein Muster ohne Besonderheit: verheiratet, nichts erhalten, kein Vermögen, die angemessene Ausstattung beträgt 10 000 Euro, der Pflichtige ist dran, Heirat mit Wissen der Eltern, Unvermögen nicht festgestellt. -/
def muster : Lage where
  verehelichung := true
  eheBeendet := false
  bereitsErhalten := false
  eigenesVermoegen := 0
  angemesseneAusstattung := 1000000
  nachUnterhaltspflichtig := true
  ohneWissenOderGegenWillen := false
  nachtraeglichGebilligt := false
  missbilligungBegruendet := .nein
  unvermoegenFestgestellt := .nein

/-- **Befund (§ 1223):** Wer die Ausstattung schon erhalten hat, kann bei keiner Ehe, auch keiner weiteren, eine neue fordern, in jeder Lesart. -/
theorem erhalten_keine_neue (les : Lesart) (l : Lage) (hv : l.verehelichung = true) (he : l.bereitsErhalten = true) :
    pflicht les l = .keine := by
  simp [pflicht, hv, he]

/-- **Befund (§ 1220):** Hat das Kind hinlängliches eigenes Vermögen und hat es noch nichts erhalten, besteht in keiner Lesart eine Pflicht. -/
theorem hinlaenglich_keine_pflicht (les : Lesart) (l : Lage) (hv : l.verehelichung = true) (he : l.bereitsErhalten = false)
    (hh : hinlaenglich l = true) : pflicht les l = .keine := by
  cases les <;> simp [pflicht, hv, he, hh]

/-- **Befund (§ 1220, Grenze beidseitig):** Bei gleichem Betrag ist das Vermögen hinlänglich (keine Pflicht), ein Cent weniger macht die Pflicht möglich. -/
theorem hinlaenglich_grenze :
    pflicht .wortlaut { muster with eigenesVermoegen := 1000000 } = .keine ∧
    pflicht .wortlaut { muster with eigenesVermoegen := 999999 } = .besteht := by
  decide

/-- **Befund (§ 1220):** Eine Pflicht besteht nur, wenn das Kind heiratet, noch nichts erhalten hat, kein hinlängliches Vermögen hat und der Inanspruchgenommene nach den Unterhaltsregeln dran ist. -/
theorem pflicht_besteht_nur_wenn (les : Lesart) (l : Lage) (h : pflicht les l = .besteht) :
    l.verehelichung = true ∧ l.bereitsErhalten = false ∧ hinlaenglich l = false ∧ l.nachUnterhaltspflichtig = true := by
  cases les <;> cases hv : l.verehelichung <;> cases hb : l.bereitsErhalten <;> cases hh : hinlaenglich l <;>
    cases hn : l.nachUnterhaltspflichtig <;> simp_all [pflicht]

/-- **Befund (§§ 1221, 1222):** Feststehendes schlägt Offenes. Offene Missbilligung bei festgestelltem Unvermögen: keine Pflicht. Begründete Missbilligung bei offenem Unvermögen: keine Pflicht.
    Offene Missbilligung bei verneintem Unvermögen: offen. -/
theorem feststehend_schlaegt_offen :
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .offen, unvermoegenFestgestellt := .ja } = .keine ∧
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .ja, unvermoegenFestgestellt := .offen } = .keine ∧
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .offen, unvermoegenFestgestellt := .nein } = .offen ∧
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .nein, unvermoegenFestgestellt := .offen } = .offen ∧
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .nein, unvermoegenFestgestellt := .nein } = .besteht := by
  decide

/-- **Befund (Spannung zu § 1222):** Bei begründeter Missbilligung und nachträglicher Billigung entfällt die Pflicht nach dem Wortlaut, nach der Rechtsprechung besteht sie. -/
theorem genehmigung_lesarten :
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, nachtraeglichGebilligt := true, missbilligungBegruendet := .ja } = .keine ∧
    pflicht .mitRechtsprechung { muster with ohneWissenOderGegenWillen := true, nachtraeglichGebilligt := true, missbilligungBegruendet := .ja } = .besteht := by
  decide

/-- **Befund (Spannung zu § 1220):** Ist die Ehe bei der Entscheidung beendet, besteht die Pflicht nach dem Wortlaut, nach der Rechtsprechung nicht. -/
theorem ehe_beendet_lesarten :
    pflicht .wortlaut { muster with eheBeendet := true } = .besteht ∧
    pflicht .mitRechtsprechung { muster with eheBeendet := true } = .keine := by
  decide

/-- **Beispiel (alle Ausgänge):** Das Muster ergibt die Pflicht; ohne Verehelichung ist die Vorschrift nicht erfasst; bei Empfang keine Pflicht; bei offener Missbilligung offen. -/
theorem pflicht_beispiele :
    pflicht .wortlaut muster = .besteht ∧
    pflicht .wortlaut { muster with verehelichung := false } = .nichtErfasst ∧
    pflicht .wortlaut { muster with bereitsErhalten := true } = .keine ∧
    pflicht .wortlaut { muster with nachUnterhaltspflichtig := false } = .keine ∧
    pflicht .wortlaut { muster with ohneWissenOderGegenWillen := true, missbilligungBegruendet := .offen } = .offen := by
  decide

end AustrianLawLean.ABGB.Ausstattung
