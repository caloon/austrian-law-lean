import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.Eigentum

/-!
# Erwerb des Pfandrechts: Titel, Verpfändung durch Zeichen und Verpfändung fremder Sachen (§§ 450, 452, 456 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 450 (`NOR12018177`), § 452 (`NOR12018179`), § 456 (`NOR40070094`). Das Pfandrecht, seine Titel (§ 449) und die Erwerbungsart (§ 451) stehen in `ABGB.Pfandrecht`, der Pfandvertrag (§§ 1368 ff) in `ABGB.Pfandvertrag`, die Übergabe durch Zeichen beim Eigentum (§ 427) im Modul `UebergabeArten` und die Vormerkung (§ 453) im Modul `Vormerkung` desselben Pakets (nur im Text erwähnt, kein `import`). Der gutgläubige Eigentumserwerb nach § 367 steht in `ABGB.Eigentum`; dieses Modul importiert ihn, damit § 456 auf dieselbe Wertung verweist.

Zitate:
* **§ 450 ABGB:** „Die Fälle, in welchen das Gesetz jemanden das Pfandrecht einräumt, sind am gehörigen Orte dieses Gesetzbuches und bey dem Verfahren in Concurs-Fällen angegeben. In wie fern das Gericht ein Pfandrecht einräumen könne, bestimmt die Gerichtsordnung. Soll durch die Einwilligung des Schuldners oder eines Dritten, der seine Sache für ihn verhaftet, das Pfandrecht erworben werden; so dienen die Vorschriften von Verträgen und Vermächtnissen zur Richtschnur.“
* **§ 452 ABGB:** „Bey Verpfändung derjenigen beweglichen Sachen, welche keine körperliche Uebergabe von Hand zu Hand zulassen, muß man sich, wie bey der Uebertragung des Eigenthumes (§ 427), solcher Zeichen bedienen, woraus jedermann die Verpfändung leicht erfahren kann. Wer diese Vorsicht unterläßt, haftet für die nachtheiligen Folgen.“
* **§ 456 ABGB:** „(1) Wird eine bewegliche Sache von jemandem verpfändet, dem sie nicht gehört und der darüber auch nicht verfügen kann, so hat der Eigentümer zwar in der Regel das Recht, sie zurückzufordern. In solchen Fällen, in denen die Eigentumsklage gegen einen rechtmäßigen und redlichen Besitzer abzuweisen ist (§§ 367 und 368), ist er aber verpflichtet, den Pfandbesitzer schadlos zu halten oder das Pfand fahren zu lassen und sich mit dem Schadenersatzanspruch gegen den Verpfänder oder dritte Personen zu begnügen. (2) Ist die Sache mit dem Recht eines Dritten belastet, so geht das Pfandrecht des rechtmäßigen und redlichen Pfandbesitzers diesem Recht vor, es sei denn, dass der Pfandbesitzer in Ansehung dieses Rechtes nicht redlich ist (§ 368).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 450 (3 Treffer, alle gelesen), § 452 (35 Treffer, die ersten zehn gelesen, **die übrigen 25 nicht gelesen**), § 456 (23 Treffer, die ersten zehn gelesen, **die übrigen 13 nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 450:** Die drei gelesenen Rechtssätze betreffen die Kredithypothek nach Konkurseröffnung (RS0133420), die Herausgabe eingebrachter Sachen durch den Bestandgeber (RS0011374) und das gesetzliche Pfandrecht des Vermieters, das »zu seiner Verwertung eines gerichtlichen Exekutionstitels« bedürfe (RS0003660, `ECLI:AT:OGH0002:1952:RS0003660`, 2 Ob 736/52; 8. 10. 1952). Sie sind nicht modelliert.
* **§ 452, OGH RS0011137** (`ECLI:AT:OGH0002:1983:RS0011137`, 3 Ob 135/82 u. a.; zuletzt 20. 10. 2026): »Grundsätzlich muß der Pfandgläubiger die verpfändete bewegliche Sache in Verwahrung nehmen, und zwar so, daß er beliebig und ausschließlich darüber verfügen kann. § 452 ABGB gestattet die Verpfändung durch Zeichen nur bei solchen Sachen, die keine körperliche Übergabe von Hand zu Hand zulassen.« **RS0011185** (`ECLI:AT:OGH0002:1965:RS0011185`, 6 Ob 246/65 u. a.; zuletzt 23. 4. 2014): »Bei einer 2 1/2 Tonnen schweren Maschine ist mit Rücksicht auf ihre durch das Gewicht bedingte schwere Beweglichkeit eine körperliche Übergabe untunlich und daher eine symbolische Übergabe zulässig, und zwar auch dann, wenn die Maschine nicht im Boden verankert ist.« **RS0011378** (`ECLI:AT:OGH0002:1971:RS0011378`, 1 Ob 293/71 u. a.; zuletzt 23. 4. 2014): Lassen verpfändete Betriebsmittel (Maschinen) körperliche Übergabe zu, sei eine Verpfändung, die es ermöglicht, sie weiter im Betrieb des Schuldners zu benützen, ausgeschlossen. »Ist hingegen nach dem anzuwendenden objektiven Maßstab eine Verpfändung nach § 452 ABGB zulässig, kann auch die weitere Benützung der Pfandgegenstände durch den Schuldner selbst dann, wenn diese ausdrücklich Voraussetzung der Verpfändung war, die Wirksamkeit der Erwerbung des Pfandrechtes nicht beeinträchtigen.« **RS0016487** (`ECLI:AT:OGH0002:1994:RS0016487`, 3 Ob 45/94 u. a.; zuletzt 29. 11. 2013): »Unter 'Jedermann' ist der an den Sachen interessierte zu verstehen; auf dessen Fähigkeit, die Zeichen bei gewöhnlicher Aufmerksamkeit erkennen zu können, kommt es an.« **RS0129387** (`ECLI:AT:OGH0002:2014:RS0129387`, 5 Ob 233/13w; 23. 4. 2014): Erfolgt die Entfernung der Zeichen »eigenmächtig durch den Pfandbesteller gegen den Willen des Pfandgläubigers oder zumindest ohne dessen Kenntnis«, könne die Wirksamkeit der Verpfändung während der Zeit fehlender Publizität gutgläubigen Dritten gegenüber nicht bestehen. Nicht modelliert: Sicherungszession von Buchforderungen und Buchvermerk (RS0115472, RS0108639, RS0115470, RS0032643, RS0121560), die Publizität bei der Sicherungsabtretung im Allgemeinen und die Entfernung der Zeichen im Einzelnen.
* **§ 456, OGH RS0011412** (`ECLI:AT:OGH0002:1957:RS0011412`, 3 Ob 191/57 u. a.; zuletzt 24. 8. 2022): »Der Pfanderwerber muß jede Fahrlässigkeit vertreten. Es genügt nicht die bloße Unkenntnis des dem Erwerb entgegenstehenden Hindernisses. Der Erwerber muß die positive Überzeugung haben, daß er durch den Erwerb kein fremdes Recht verletzt. Ein ihm unterlaufener Irrtum muß in jeder Hinsicht entschuldbar und unvermeidlich sein.« **RS0011411** (`ECLI:AT:OGH0002:1985:RS0011411`, 7 Ob 599/85, 7 Ob 99/22t; 24. 8. 2022): »Der gute Glaube setzt voraus, daß der Pfandnehmer davon überzeugt ist, kein fremdes Recht zu verletzen, und daß ihm bei dieser Annahme keine Fahrlässigkeit zur Last fällt.« **RS0010898** (`ECLI:AT:OGH0002:1985:RS0010898`, 6 Ob 549/85 u. a.; zuletzt 28. 7. 2022): »Auch die dem Eigentümer betrügerisch herausgelockte Sache ist dem Gewährsmann im Sinne der genannten Gesetzesstellen anvertraut.« **RS0010897** (`ECLI:AT:OGH0002:1951:RS0010897`, 1 Ob 774/51 u. a.; zuletzt 13. 1. 1998): »Betrügerisch herausgelockte Sachen sind nicht anvertraut i.S.d. §§ 367, 456 ABGB. Der Begriff des Anvertrauens ist im Strafrecht ein anderer als im Zivilrecht.« **RS0010894** (`ECLI:AT:OGH0002:1988:RS0010894`, 3 Ob 130/87; 17. 9. 2014): »Bei Superädifikaten ist sowohl ein gutgläubiger Pfandrechtserwerb nach § 456 ABGB als auch ein Erwerb des Pfandrechtes von einem mit Ermächtigung des Eigentümers handelnden Nichteigentümer möglich.« **RS0011413** (`ECLI:AT:OGH0002:1981:RS0011413`, 3 Ob 94/80 u. a.; 19. 12. 2012): »§ 456 ABGB ist auf richterliche Pfandrechte nicht anwendbar.« **RS0011415** (`ECLI:AT:OGH0002:1986:RS0011415`, 3 Ob 13/86 u. a.; 17. 12. 2007): »Für verbücherte Liegenschaften gilt nicht § 456 ABGB, sondern der Vertrauensgrundsatz.« **RS0010222** (`ECLI:AT:OGH0002:1950:RS0010222`, 3 Ob 544/50 u. a.; 15. 5. 2001): »Wer an einer Maschine ein Pfandrecht erwirbt, ohne sich zu vergewissern, daß der Verpfänder auch tatsächlich der Eigentümer ist, handelt grob fahrlässig.« **RS0128312** (`ECLI:AT:OGH0002:2012:RS0128312`, 10 Ob 30/12b; 23. 10. 2012): Bei einem Wertpapierdepot mit Einzelverfügungsberechtigung könne ein einzelner Depotinhaber wirksam die Wertpapiere verpfänden. **RS0087648** (10 Ob 514/95 u. a.; 8. 5. 1996): Der gutgläubige Erwerb eines exekutiven Pfandrechts sei nicht möglich. Nicht modelliert: Schadenersatzfolgen im Einzelnen und das Wertpapierdepot.

## Spannungen

### § 456: Zwei Rechtssätze des OGH sagen Gegensätzliches darüber, ob eine dem Eigentümer betrügerisch herausgelockte Sache „anvertraut“ ist
**Art:** Höchstgericht

**Wortlaut:** § 456 Abs 1 „In solchen Fällen, in denen die Eigentumsklage gegen einen rechtmäßigen und redlichen Besitzer abzuweisen ist (§§ 367 und 368), […]“ (`NOR40070094`). Dass die Sache einem Vertrauensmann „anvertraut“ war, steht nicht in § 456, sondern in § 367 (siehe `ABGB.Eigentum`).

**Rechtsprechung:** OGH RS0010898 (zuletzt 28. 7. 2022): »Auch die dem Eigentümer betrügerisch herausgelockte Sache ist dem Gewährsmann im Sinne der genannten Gesetzesstellen anvertraut.« OGH RS0010897 (zuletzt 13. 1. 1998): »Betrügerisch herausgelockte Sachen sind nicht anvertraut i.S.d. §§ 367, 456 ABGB.«

**Modell:** `umstandAnvertraut` hat zwei Lesarten (`LesartAnvertraut`): `anvertrautAuchBeiBetrug` (RS0010898) und `nichtAnvertrautBeiBetrug` (RS0010897). Sie gehen genau dann auseinander, wenn die Sache mit Willen des Eigentümers, aber betrügerisch veranlasst übergeben wurde (`lesarten_anvertraut_weichen_ab_gdw`, `beispiel_betrug`). Welcher Rechtssatz die geltende Auffassung wiedergibt, sagt keiner der beiden Texte; das Modell entscheidet nicht.

### § 452: Eine körperliche Übergabe, die „untunlich“ ist, steht dem Fall gleich, dass die Sache sie „nicht zulässt“
**Art:** Ergänzung

**Wortlaut:** § 452 „Bey Verpfändung derjenigen beweglichen Sachen, welche keine körperliche Uebergabe von Hand zu Hand zulassen, muß man sich, […] solcher Zeichen bedienen, woraus jedermann die Verpfändung leicht erfahren kann.“ (`NOR12018179`).

**Rechtsprechung:** OGH RS0011185: Bei einer 2 1/2 Tonnen schweren Maschine sei »eine körperliche Übergabe untunlich und daher eine symbolische Übergabe zulässig, und zwar auch dann, wenn die Maschine nicht im Boden verankert ist«; RS0011378: Zulässig sei die Verpfändung nach § 452 »nach dem anzuwendenden objektiven Maßstab«.

**Modell:** `zeichenVerpfaendungZulaessig` hat zwei Lesarten (`Lesart`): `wortlaut` (die Sache lässt körperliche Übergabe nicht zu) und `rechtsprechung` (sie lässt sie nicht zu oder die Übergabe ist untunlich). Beide Eingaben sind Wertungen. Beispiel: `beispiel_maschine`, `lesarten_452_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 450 zählt keine Rechenregel auf: Satz 1 verweist auf Fälle im Gesetzbuch und im Konkursverfahren, Satz 2 auf die Gerichtsordnung, Satz 3 auf die Vorschriften von Verträgen und Vermächtnissen. Das ist eine Verweisvorschrift; die Titel stehen in `Pfandrecht.Titel` (§ 449). Das Modell stellt sie nicht gesondert dar.
* § 452 „jedermann“ meint nach RS0016487 den an den Sachen Interessierten, der die Zeichen bei gewöhnlicher Aufmerksamkeit erkennen kann; das Modell führt es als Wertung (jedermannErkennbar).
* § 452 Satz 2 „Wer diese Vorsicht unterläßt, haftet für die nachtheiligen Folgen“ nennt den Haftenden und die Folgen nicht; das Modell zeigt nur, dass die Haftung an das Unterlassen der Zeichen anknüpft (`haftung452`).
* § 456 Abs 1 spricht von „rechtmäßigen und redlichen“ Besitzer; RS0011412 und RS0011411 verlangen vom Pfanderwerber, dass er »jede Fahrlässigkeit« vertritt und positiv überzeugt ist, kein fremdes Recht zu verletzen. Das Modell nimmt die Redlichkeit als Wertung und entscheidet nicht, ob schon leichte Fahrlässigkeit genügt (zu § 326 siehe `BesitzRedlichkeit` aus Paket 19, nur im Text erwähnt).
* § 456 Abs 1 „in der Regel das Recht, sie zurückzufordern“: Ausnahmen gibt es nur, wo die Eigentumsklage abzuweisen ist; das Modell lässt dort dem Eigentümer die Wahl zwischen Schadloshaltung und Verzicht auf die Sache (`schadlosOderPfandFahrenLassen`) und nennt die Rückforderung sonst (`rueckforderung`).
* § 456 gilt nach RS0011415 nicht für verbücherte Liegenschaften (Vertrauensgrundsatz) und nach RS0011413 nicht für richterliche Pfandrechte. Der Wortlaut „bewegliche Sache“ und „verpfändet“ legt das nahe; das Modell behandelt nur bewegliche Sachen und die Verpfändung.
* § 456 Abs 2 „es sei denn, dass der Pfandbesitzer in Ansehung dieses Rechtes nicht redlich ist“: Die Redlichkeit bezieht sich auf das Recht des Dritten, nicht auf das Eigentum; das Modell führt sie getrennt (`vorrangDesPfandrechts`).

## Befunde

* **Verpfändung durch Zeichen (`koerperlich_moeglich_schliesst_zeichen_aus`, `lesarten_452_weichen_ab_gdw`, `weiterbenuetzung_ohne_einfluss`, `ohne_zeichen_kein_pfandrecht`, `erkennbarkeit_noetig`, `beispiel_maschine`):** Eine Sache, die körperliche Übergabe zulässt, kann nicht durch Zeichen verpfändet werden; ist sie untunlich, nach der Rechtsprechung doch; die weitere Benützung durch den Schuldner schadet bei zulässiger Zeichenverpfändung nicht.
* **Haftung (`haftung452`, `beispiel_haftung`):** Wer bei Zeichenverpfändung die Zeichen unterlässt, haftet für die nachteiligen Folgen.
* **Fremde Sache (`folge_ohne_verfuegungsmacht`, `verfuegungsberechtigt_keine_fremde_sache`, `klage_nicht_abzuweisen_rueckforderung`, `klageAbzuweisen_wie_gutglaeubig`, `lesarten_anvertraut_weichen_ab_gdw`, `beispiel_betrug`):** Der Eigentümer kann die vom Nichtberechtigten verpfändete Sache zurückfordern, es sei denn, die Eigentumsklage ist nach § 367 abzuweisen; dann hat er den Pfandbesitzer schadlos zu halten oder das Pfand fahren zu lassen.
* **Vorrang (`vorrang_nur_bei_redlichkeit`, `beispiel_vorrang`):** Das Pfandrecht des rechtmäßigen und redlichen Pfandbesitzers geht dem Recht eines Dritten vor, wenn er in Ansehung dieses Rechts redlich ist.

**Annahmen:** Tatsachen (Verfügungsmacht, Zeichen gesetzt, Weiterbenützung, Übergabe mit Willen des Eigentümers, Betrug) sind Pflichtfelder ohne Voreinstellung. Wertungen (körperliche Übergabe möglich oder untunlich, Erkennbarkeit für jedermann, Redlichkeit, ob die Eigentumsklage abzuweisen ist) sind `Wertung`; das Ergebnis ist dreiwertig.

## Nicht modelliert

Die Titel des Pfandrechts im Einzelnen (§ 449, `ABGB.Pfandrecht`), die gesetzlichen Pfandrechte und das richterliche Pfandrecht (§ 450 Sätze 1 und 2), die Verwahrung als Erwerbungsart (§ 451, `ABGB.Pfandrecht`), die Sicherungszession und der Buchvermerk (RS0115472, RS0032643), die Entfernung der Zeichen (RS0129387, RS0107696), der Schadenersatz des Pfandbesitzers im Einzelnen, die Verpfändung von Liegenschaften (§ 448, Vertrauensgrundsatz), die Redlichkeit nach § 368 und das Wertpapierdepot (RS0128312).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 450, 452, 456 ABGB, OGH RS0010898, RS0010897, RS0011185, RS0011378, RS0011137 | `koerperlich_moeglich_schliesst_zeichen_aus`, `lesarten_452_weichen_ab_gdw`, `lesarten_anvertraut_weichen_ab_gdw`, `vorrang_nur_bei_redlichkeit`

namespace AustrianLawLean.ABGB.PfandErwerbArten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 452: Verpfändung durch Zeichen -/

/-- Die Lesarten zu § 452 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Die Sache lässt eine körperliche Übergabe von Hand zu Hand nicht zu. -/
  | wortlaut
  /-- RS0011185: Die Übergabe ist untunlich (objektiver Maßstab); sie steht dem Fall gleich, dass sie nicht zugelassen ist. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 452 Satz 1: Darf die bewegliche Sache durch Zeichen verpfändet werden? `koerperlichMoeglich`: Die Sache lässt eine körperliche Übergabe zu (Wertung); `koerperlichUntunlich`: Die körperliche Übergabe ist nach objektivem Maßstab untunlich (Wertung). -/
def zeichenVerpfaendungZulaessig (l : Lesart) (koerperlichMoeglich koerperlichUntunlich : Wertung) : Wertung :=
  match l with
  | .wortlaut => nicht koerperlichMoeglich
  | .rechtsprechung => nicht (und koerperlichMoeglich (nicht koerperlichUntunlich))

/-- **Befund (§ 452, RS0011137):** Lässt die Sache körperliche Übergabe zu und ist sie nicht untunlich, ist die Verpfändung durch Zeichen in beiden Lesarten ausgeschlossen. -/
theorem koerperlich_moeglich_schliesst_zeichen_aus (l : Lesart) :
    zeichenVerpfaendungZulaessig l ja nein = nein := by
  cases l <;> rfl

/-- **Befund (Spannung zu § 452, RS0011185):** Die Lesarten weichen genau dann ab, wenn die körperliche Übergabe möglich ist und die Untunlichkeit nicht ausgeschlossen ist, oder wenn die Möglichkeit offen ist und die Untunlichkeit feststeht. -/
theorem lesarten_452_weichen_ab_gdw (m u : Wertung) :
    zeichenVerpfaendungZulaessig .wortlaut m u ≠ zeichenVerpfaendungZulaessig .rechtsprechung m u ↔
      ((m = ja ∧ u ≠ nein) ∨ (m = offen ∧ u = ja)) := by
  cases m <;> cases u <;> decide

/-- Nicht-Leerheit: Eine 2 1/2 Tonnen schwere Maschine lässt körperliche Übergabe zu, ist aber untunlich: durch Zeichen nur nach der Rechtsprechung. Ein Auto: weder noch. Eine Forderung (keine körperliche Übergabe möglich): in beiden. -/
theorem beispiel_maschine :
    zeichenVerpfaendungZulaessig .wortlaut ja ja = nein ∧ zeichenVerpfaendungZulaessig .rechtsprechung ja ja = ja ∧
    zeichenVerpfaendungZulaessig .rechtsprechung ja nein = nein ∧
    zeichenVerpfaendungZulaessig .wortlaut nein nein = ja ∧ zeichenVerpfaendungZulaessig .rechtsprechung nein nein = ja := by
  decide

/-- § 452 Satz 1 mit RS0011378 und RS0016487: Entsteht das Pfandrecht durch Zeichen? Die Verpfändung durch Zeichen muss zulässig sein, das Zeichen muss gesetzt sein (`zeichenGesetzt`) und für jedermann (den an den Sachen Interessierten) leicht erkennbar (`jedermannErkennbar`, Wertung). `schuldnerBenuetztWeiter`: Der Schuldner benützt die Sache weiter (ohne Einfluss). -/
def pfandrechtDurchZeichen (l : Lesart) (koerperlichMoeglich koerperlichUntunlich : Wertung) (zeichenGesetzt : Bool)
    (jedermannErkennbar : Wertung) (schuldnerBenuetztWeiter : Bool) : Wertung :=
  let _ := schuldnerBenuetztWeiter
  und (zeichenVerpfaendungZulaessig l koerperlichMoeglich koerperlichUntunlich) (und (ofBool zeichenGesetzt) jedermannErkennbar)

/-- **Befund (RS0011378):** Ob der Schuldner die zulässig durch Zeichen verpfändete Sache weiter benützt, ändert die Wirksamkeit nie. -/
theorem weiterbenuetzung_ohne_einfluss (l : Lesart) (m u : Wertung) (z : Bool) (e : Wertung) :
    pfandrechtDurchZeichen l m u z e true = pfandrechtDurchZeichen l m u z e false := by
  simp [pfandrechtDurchZeichen]

/-- **Befund (§ 452):** Ohne Zeichen entsteht das Pfandrecht durch Zeichen nicht, wie zulässig die Verpfändung durch Zeichen sonst wäre. -/
theorem ohne_zeichen_kein_pfandrecht (l : Lesart) (m u e : Wertung) (b : Bool) :
    pfandrechtDurchZeichen l m u false e b = nein := by
  cases l <;> cases m <;> cases u <;> cases e <;> cases b <;> rfl

/-- **Befund (§ 452 „woraus jedermann die Verpfändung leicht erfahren kann“):** Ist das Zeichen für den Interessierten feststehend nicht erkennbar, entsteht das Pfandrecht nicht; ist die Erkennbarkeit offen, bleibt das Ergebnis offen, wenn die Verpfändung durch Zeichen zulässig ist. -/
theorem erkennbarkeit_noetig (l : Lesart) (b : Bool) :
    pfandrechtDurchZeichen l nein nein true nein b = nein ∧ pfandrechtDurchZeichen l nein nein true offen b = offen ∧
    pfandrechtDurchZeichen l nein nein true ja b = ja := by
  cases l <;> cases b <;> exact ⟨rfl, rfl, rfl⟩

/-- § 452 Satz 2: Haftet jemand für die nachteiligen Folgen? Wenn die Verpfändung durch Zeichen nötig war (`zeichenNoetig`, Wertung) und er das Zeichen unterlassen hat. -/
def haftung452 (zeichenNoetig : Wertung) (zeichenGesetzt : Bool) : Wertung :=
  und zeichenNoetig (ofBool !zeichenGesetzt)

/-- Nicht-Leerheit: Haftung bei nötigem und unterlassenem Zeichen; keine Haftung bei gesetztem Zeichen oder bei nicht nötigem; offen bei unentschiedener Notwendigkeit. -/
theorem beispiel_haftung :
    haftung452 ja false = ja ∧ haftung452 ja true = nein ∧ haftung452 nein false = nein ∧ haftung452 offen false = offen := ⟨rfl, rfl, rfl, rfl⟩

/-! ## § 456: Verpfändung einer fremden Sache -/

/-- Die Folge für den Eigentümer einer vom Nichtberechtigten verpfändeten beweglichen Sache. -/
inductive Folge456 where
  /-- Der Verpfänder war Eigentümer oder konnte über die Sache verfügen: Es ist keine fremde Sache. -/
  | keineFremdeSache
  /-- § 456 Abs 1 Satz 1: Der Eigentümer kann die Sache zurückfordern. -/
  | rueckforderung
  /-- § 456 Abs 1 Satz 2: Der Eigentümer hat den Pfandbesitzer schadlos zu halten oder das Pfand fahren zu lassen. -/
  | schadlosOderPfandFahrenLassen
  /-- Es steht nicht fest, ob die Eigentumsklage abzuweisen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 456 Abs 1: Die Folge der Verpfändung durch jemanden, dem die Sache nicht gehört. `verfuegungsberechtigt`: Der Verpfänder ist Eigentümer oder kann darüber verfügen; `eigentumsklageAbzuweisen`: Wertung, ob die Eigentumsklage gegen den rechtmäßigen und redlichen Besitzer abzuweisen ist (§§ 367, 368). -/
def folge456 (verfuegungsberechtigt : Bool) (eigentumsklageAbzuweisen : Wertung) : Folge456 :=
  if verfuegungsberechtigt then .keineFremdeSache
  else
    match eigentumsklageAbzuweisen with
    | .ja => .schadlosOderPfandFahrenLassen
    | .nein => .rueckforderung
    | .offen => .offen

/-- **Befund (§ 456 Abs 1):** Ein Verfügungsberechtigter verpfändet keine fremde Sache, welche Wertung auch zur Eigentumsklage vorliegt. -/
theorem verfuegungsberechtigt_keine_fremde_sache (w : Wertung) : folge456 true w = .keineFremdeSache := by
  simp [folge456]

/-- **Befund (§ 456 Abs 1 Satz 1):** Ist die Eigentumsklage nicht abzuweisen, kann der Eigentümer zurückfordern. -/
theorem klage_nicht_abzuweisen_rueckforderung : folge456 false nein = .rueckforderung := rfl

/-- **Befund (§ 456 Abs 1 Satz 2):** Ist die Eigentumsklage abzuweisen, muss der Eigentümer schadlos halten oder das Pfand fahren lassen. -/
theorem folge_ohne_verfuegungsmacht : folge456 false ja = .schadlosOderPfandFahrenLassen ∧ folge456 false offen = .offen :=
  ⟨rfl, rfl⟩

/-- § 456 Abs 1 mit § 367: Die Eigentumsklage ist abzuweisen, wenn der Besitzer redlich ist, gegen Entgelt erworben hat und einer der Umstände des § 367 vorliegt (wie in `Eigentum.gutglaeubig`). -/
def klageAbzuweisen (redlich entgelt : Bool) (u : Eigentum.Umstand) : Bool :=
  redlich && entgelt && u != .sonstig

/-- **Befund (§ 456 Abs 1 mit § 367):** Die Abweisung der Eigentumsklage ist dieselbe Wertung wie der gutgläubige Erwerb nach § 367 in `Eigentum`. -/
theorem klageAbzuweisen_wie_gutglaeubig {Person Sache : Type} [DecidableEq Person] [DecidableEq Sache]
    (e : Eigentum.Erwerb Person Sache) : klageAbzuweisen e.redlich e.entgelt e.umstand = Eigentum.gutglaeubig e := rfl

/-- Die Lesarten zu „anvertraut“ bei betrügerisch herausgelockten Sachen (siehe Spannung im Dateikopf). -/
inductive LesartAnvertraut where
  /-- RS0010898: Auch die dem Eigentümer betrügerisch herausgelockte Sache ist anvertraut. -/
  | anvertrautAuchBeiBetrug
  /-- RS0010897: Betrügerisch herausgelockte Sachen sind nicht anvertraut. -/
  | nichtAnvertrautBeiBetrug
  deriving DecidableEq, Repr

/-- Der Umstand, ob die Sache dem Verpfänder anvertraut war: Sie ist mit Willen des Eigentümers in seine Hände gelangt (`mitWillenDesEigentuemers`), und, in der zweiten Lesart, nicht durch Betrug (`betruegerischVeranlasst`). -/
def umstandAnvertraut (l : LesartAnvertraut) (mitWillenDesEigentuemers betruegerischVeranlasst : Bool) : Eigentum.Umstand :=
  match l with
  | .anvertrautAuchBeiBetrug => if mitWillenDesEigentuemers then .anvertraut else .sonstig
  | .nichtAnvertrautBeiBetrug => if mitWillenDesEigentuemers && !betruegerischVeranlasst then .anvertraut else .sonstig

/-- **Befund (Spannung zu § 456, RS0010898 gegen RS0010897):** Die Lesarten weichen genau dann ab, wenn die Sache mit Willen des Eigentümers, aber durch Betrug in die Hände des Verpfänders gelangt ist. -/
theorem lesarten_anvertraut_weichen_ab_gdw (w b : Bool) :
    umstandAnvertraut .anvertrautAuchBeiBetrug w b ≠ umstandAnvertraut .nichtAnvertrautBeiBetrug w b ↔ (w = true ∧ b = true) := by
  cases w <;> cases b <;> simp [umstandAnvertraut]

/-- Nicht-Leerheit: Betrügerisch herausgelockter Ring, redlicher Pfandnehmer gegen Entgelt: Die Eigentumsklage ist nach RS0010898 abzuweisen (Schadloshaltung), nach RS0010897 nicht (Rückforderung). Bei freiwilliger Übergabe ohne Betrug ist es in beiden gleich. -/
theorem beispiel_betrug :
    folge456 false (Wertung.ofBool (klageAbzuweisen true true (umstandAnvertraut .anvertrautAuchBeiBetrug true true))) = .schadlosOderPfandFahrenLassen ∧
    folge456 false (Wertung.ofBool (klageAbzuweisen true true (umstandAnvertraut .nichtAnvertrautBeiBetrug true true))) = .rueckforderung ∧
    folge456 false (Wertung.ofBool (klageAbzuweisen true true (umstandAnvertraut .nichtAnvertrautBeiBetrug true false))) = .schadlosOderPfandFahrenLassen := by
  decide

/-- § 456 Abs 2: Geht das Pfandrecht des Pfandbesitzers dem Recht eines Dritten an der Sache vor? Wenn er rechtmäßiger und redlicher Pfandbesitzer ist (`rechtmaessigRedlich`, Wertung) und in Ansehung des Rechts des Dritten nicht unredlich (`redlichInAnsehungDesRechts`, Wertung, § 368). -/
def vorrangDesPfandrechts (rechtmaessigRedlich redlichInAnsehungDesRechts : Wertung) : Wertung :=
  und rechtmaessigRedlich redlichInAnsehungDesRechts

/-- **Befund (§ 456 Abs 2):** Steht fest, dass der Pfandbesitzer in Ansehung des Rechts nicht redlich ist, geht das Pfandrecht nicht vor, welche Wertung auch zur allgemeinen Redlichkeit vorliegt; sind beide gegeben, geht es vor. -/
theorem vorrang_nur_bei_redlichkeit (r : Wertung) :
    vorrangDesPfandrechts r nein = nein ∧ vorrangDesPfandrechts ja ja = ja := by
  cases r <;> exact ⟨rfl, rfl⟩

/-- Nicht-Leerheit: Pfandrecht geht vor (beide ja), geht nicht vor (unredlich in Ansehung des Dritten), offen. -/
theorem beispiel_vorrang :
    vorrangDesPfandrechts ja ja = ja ∧ vorrangDesPfandrechts ja nein = nein ∧ vorrangDesPfandrechts ja offen = offen ∧
    vorrangDesPfandrechts nein ja = nein := ⟨rfl, rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.PfandErwerbArten
