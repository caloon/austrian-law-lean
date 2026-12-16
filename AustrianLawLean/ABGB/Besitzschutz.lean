import AustrianLawLean.Grundlagen.Wertung

/-!
# Besitzschutz: Störung, Bauverbot, Selbsthilfe und Verwahrung (§§ 339 bis 344, 347, 348 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zweites Hauptstück „Von dem Besitze“, Abschnitt über die Rechtsmittel des Besitzers: § 339 (`NOR12018065`), § 340 (`NOR12018066`), § 341 (`NOR12018067`), § 342 (`NOR12018068`), § 343 (`NOR12018069`), § 344 (`NOR12018070`), § 347 (`NOR12018073`), § 348 (`NOR12018074`). Der Wortlaut ist seit dem Inkrafttreten am 1. Jänner 1812 unverändert. Der unechte Besitz mit der Klage auf Zurücksetzung (§§ 345, 346) steht in `UnechterBesitz`. Titel und Vermutung (§§ 317 bis 325) stehen im Modul `BesitzTitel`, Redlichkeit in `BesitzRedlichkeit`, die Rechte des Besitzers in `BesitzerRechte`, das Ende des Besitzes in `BesitzEnde` (selbes Paket, nur im Text erwähnt, kein `import`). Das Nachbarrecht (§§ 364 ff) steht in `Nachbarrecht`.

Zitate:
* **§ 339 ABGB:** „Der Besitz mag von was immer für einer Beschaffenheit seyn, so ist niemand befugt, denselben eigenmächtig zu stören. Der Gestörte hat das Recht, die Untersagung des Eingriffes, und den Ersatz des erweislichen Schadens gerichtlich zu fordern.“
* **§ 340 ABGB:** „Wird der Besitzer einer unbeweglichen Sache oder eines dinglichen Rechtes durch Führung eines neuen Gebäudes, Wasserwerkes, oder andern Werkes in seinen Rechten gefährdet, ohne daß sich der Bauführer nach Vorschrift der allgemeinen Gerichtsordnung gegen ihn geschützt hat; so ist der Gefährdete berechtigt, das Verboth einer solchen Neuerung vor Gericht zu fordern, und das Gericht ist verbunden, die Sache auf das schleunigste zu entscheiden.“
* **§ 341 ABGB:** „Bis zur Entscheidung der Sache ist die Fortsetzung des Baues von dem Gerichte in der Regel nicht zu gestatten. Nur bey einer nahen, offenbaren Gefahr, oder, wenn der Bauführer eine angemessene Sicherheit leistet, daß er die Sache in den vorigen Stand setzen, und den Schaden vergüten wolle, der Verbothsleger dagegen in dem letztern Falle keine ähnliche Sicherstellung für die Folgen seines Verbothes leistet, ist die einstweilige Fortsetzung des Baues zu bewilligen.“
* **§ 342 ABGB:** „Was in den vorhergehenden §§.in Rücksicht einer neuen Bauführung verordnet wird, ist auch auf die Niederreißung eines alten Gebäudes, oder andern Werkes anzuwenden.“
* **§ 343 ABGB:** „Kann der Besitzer eines dinglichen Rechtes beweisen, daß ein bereits vorhandener fremder Bau oder eine andere fremde Sache dem Einsturze nahe sey, und ihm offenbarer Schaden drohe; so ist er befugt, gerichtlich auf Sicherstellung zu dringen, wenn anders die politische Behörde nicht bereits hinlänglich für die öffentliche Sicherheit gesorgt hat.“
* **§ 344 ABGB:** „Zu den Rechten des Besitzes gehört auch das Recht, sich in seinem Besitze zu schützen, und in dem Falle, daß die richterliche Hülfe zu spät kommen würde, Gewalt mit angemessener Gewalt abzutreiben (§. 19). Uebrigens hat die politische Behörde für die Erhaltung der öffentlichen Ruhe, so wie das Strafgericht für die Bestrafung öffentlicher Gewaltthätigkeiten zu sorgen.“
* **§ 347 ABGB:** „Zeigt es sich nicht gleich auf der Stelle, wer sich in einem echten Besitze befinde, und in wie fern der eine oder der andere Theil auf gerichtliche Unterstützung Anspruch habe; so wird die im Streite verfangene Sache so lange der Gewahrsame des Gerichtes oder eines Dritten anvertraut, bis der Streit über den Besitz verhandelt und entschieden worden ist. Der Sachfällige kann auch nach dieser Entscheidung die Klage aus einem vermeintlich stärkeren Rechte auf die Sache noch anhängig machen.“
* **§ 348 ABGB:** „Wenn der bloße Inhaber von mehreren Besitzwerbern zugleich um die Uebergabe der Sache angegangen wird, und sich Einer darunter befindet, in dessen Nahmen die Sache aufbewahrt wurde; so wird sie vorzüglich diesem übergeben, und die Uebergabe den Uebrigen bekannt gemacht. Kommt dieser Umstand Keinem zu Statten, so wird die Sache der Gewahrsame des Richters oder eines Dritten anvertraut. Der Richter hat die Rechtsgründe der Besitzwerber zu prüfen, und darüber zu entscheiden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 339 (53 Treffer, die ersten zehn gelesen, **43 nicht gelesen**), § 340 (8, alle gelesen), § 341 (0), § 342 (0), § 343 (2), § 344 (32, zehn gelesen, **22 nicht**), § 347 (1), § 348 (1). Nicht abgefragt: VwGH und VfGH. Der Rechtssatz RS0105974 zu § 347 betrifft die Mietkaution nach § 27 MRG und nicht die Verwahrung; er ist nicht verwertet. Rechtssätze im Wortlaut:
* **§ 339, OGH RS0010259** (`ECLI:AT:OGH0002:1985:RS0010259`): »Der provisorische Besitzschutz endet erst mit der rechtskräftigen Entscheidung im Streit über das Recht.« **RS0000741**: ein Endbeschluss zur Wiederherstellung des alten Zustandes könne von Miteigentümern oder Mitbesitzern nicht durch Berufung auf eigene Rechte gehindert werden (nicht modelliert). **RS0010299**: »Der Veranstalter ist grundsätzlich berechtigt, im Rahmen seines Hausrechts andere Personen von der Veranstaltung auszuschließen.« (zu §§ 354, 339, 344 ff; nicht modelliert). **RS0010111** (siehe `BesitzTitel`): »Der Tabularbesitzer als solcher hat keine Besitzrechte, keiner Besitzklage, kein Recht des Selbstschutzes und unterliegt im Besitzstreit gegen den Naturalbesitzer.«
* **§ 339, Landesgerichte (RIS-Rechtssätze der Landesgerichte, keine Höchstgerichte):** **LG für Zivilrechtssachen Wien RWZ0000230** (34 R 176/22t, 34 R 35/25m, 22. 7. 2025): »Außerhalb des Kernbereichs des § 345 ABGB ist ein possessorischer Wiederherstellungsanspruch nach § 346 (analog) ABGB nur dann anzuerkennen, wenn dessen Erfüllung nicht mit besonderen Kosten verbunden ist und nicht zu einer endgültigen Vernichtung wirtschaftlicher Werte führt. Aus diesem Grund ist eine Beseitigung der Bauführung im Besitzstörungsverfahren nicht (also weder nach § 339 ABGB noch nach § 340 ABGB) möglich.« **LG Leoben RLE0000037** (1 R 147/15g, 20. 8. 2015): Die Wiederherstellung des letzten Besitzstandes nach § 454 ZPO sei »einen bloßen Unterfall des Beseitigungsanspruches«; das Begehren sei »nur dann berechtigt, wenn die Störung noch fortwirkt und es sich nicht bloß um eine vorübergehende, abgeschlossene Besitzstörung handelt«. **RWZ0000250** (Schikaneeinwand ohne Interessenabwägung), **RWZ0000238** (Fahrzeughalter), **RWZ0000240** und **RWZ0000246** (Mitbesitzer), **RWZ0000241** (Unterlassungsvergleich): nicht modelliert.
* **§ 340, OGH RS0010300** (`ECLI:AT:OGH0002:1976:RS0010300`): »Klagetatbestand der Bauverbotsklage, den der Verbotswerber zu behaupten und zu beweisen hat, ist Besitz des Klägers u.zw. tatsächlicher, nicht bloßer Tabularbesitz, und Gefährdung des Besitzes.« **RS0010311**: Die §§ 340 bis 342 seien in § 456 ZPO aufrechterhalten; das Verfahren sei das in Besitzstörungsfällen vorgezeichnete (§§ 454 ff ZPO). **RS0010301**: »Es widerspricht Treu und Glauben, wenn der Berechtigte in Kenntnis der Folgen der Bauführung für die Ausübbarkeit des ihm eingeräumten Rechtes ( Garagenbenützung ) die Fertigstellung des Baues abwartet und erst dann […] die Entfernung der baulichen Veränderungen verlangt.« **RS0010307**: Der bücherliche Eigentümer könne »die die von ihm angestrebte Rückübertragung gefährdenden Bauführungen verbieten, dagegen nicht die Entfernung bereits errichteter Bauten verlangen« (Mehrheitsentscheidung). **RS0010305**: »Der Eigentümer einer Grenzmauer, die durch Erhöhung des Nachbargrundes zum Einsturz gebracht wurde, kann vom Eigentümer des Nachbargrundes die Wiederherstellung der Mauer fordern.« **RS0010303**, **RS0001196** und **RS0005048**: nicht verwertet.
* **§ 343, OGH RS0010318** (`ECLI:AT:OGH0002:1930:RS0010318`): »Der Liegenschaftseigentümer, der befürchtet, daß durch den Einsturz der Grenzmauer des Nachbars sein Grund beschädigt werden könnte, kann den Nachbar nicht auf Vornahme von Vorkehrungen zur Verhütung des Einsturzes klagen.« **RS0111569**: »Der Sicherstellungsanspruch gemäß § 343 ABGB ist im beschleunigten Verfahren nach den §§ 454 ff ZPO abzuwickeln.«
* **§ 344, OGH RS0009019** (`ECLI:AT:OGH0002:1967:RS0009019`): »Selbsthilfe (d.h. eigenmächtige Herstellung eines dem Rechte entsprechenden Zustandes) ist im allgemeinen nicht gestattet. […] Wenn die Hilfe der Behörde zu spät käme und wenn die Grenzen des Angemessenen eingehalten werden […], kann Selbsthilfe gerechtfertigt sein.« **RS0009026** (`ECLI:AT:OGH0002:1967:RS0009026`): »Als Rechtfertigungsgrund kommt neben der im § 3 StGB ( § 2 lit g StG ) behandelten Notwehr ( defensive Selbsthilfe ) auch die erlaubte offensive Selbsthilfe in Betracht. Erlaubt ist eine angriffsweise geübte Selbsthilfe, die in der Regel die Widerherstellung des rechtmäßigen Zustandes zum Ziele hat, unter den beiden Voraussetzungen, daß dabei die Grenzen des Angemessenen eingehalten werden und daß behördliche Hilfe zu spät käme, um den rechtmäßigen Zustand wieder herzustellen […].« **RS0009032**: »Eine sinngemäße Anwendung des § 344 ABGB ergibt, daß Selbsthilfe nur zulässig ist, wenn die Behörde nicht unverzüglich angerufen werden kann.« **RS0009025**: »Daß sonst unwiederbringlicher Schaden drohte, ist keine Voraussetzung für erlaubte Selbsthilfe. Es genügt, daß die Herstellung des rechtmäßigen Zustandes ernstlich in Frage gestellt würde.« **RS0009031**: »Die Aufrechterhaltung des durch die Selbsthilfemaßnahmen geschaffenen Zustandes, ohne geeignete gerichtliche Schritte einzuleiten, ist jedenfalls rechtswidrig.« **RS0009029**: »Geht es um den Schutz nicht notwehrfähiger Güter, dann hat eine umfassende Interessenabwägung stattzufinden, bei der insbesondere der durch das Unterbleiben der Selbsthilfe zu erwartende Nachteil und die durch die Selbsthilfe geschehene Güterbeeinträchtigung abzuwägen sind.« **RS0009052**, **RS0122592** und **RS0130259** (Selbsthilfe im Bestand, Schwarzfahrer, Hausrecht der Republik): nicht modelliert.
* **§§ 347, 348, OGH RS0010330** (zu §§ 348, 372, 971): ein Fall zur Rückforderung aus Vertrag gegenüber der Einwendung des fehlenden dinglichen Rechts; nicht verwertet. **§§ 341, 342:** keine Rechtssätze gefunden.

## Spannungen

### § 344: Abwehr von Gewalt oder auch angriffsweise Selbsthilfe?
**Art:** Ergänzung

**Wortlaut:** § 344 „[…] in dem Falle, daß die richterliche Hülfe zu spät kommen würde, Gewalt mit angemessener Gewalt abzutreiben (§. 19).“ (`NOR12018070`). Der Wortlaut nennt das Abtreiben von Gewalt.

**Rechtsprechung:** OGH RS0009026: »Als Rechtfertigungsgrund kommt neben der im § 3 StGB […] behandelten Notwehr ( defensive Selbsthilfe ) auch die erlaubte offensive Selbsthilfe in Betracht. Erlaubt ist eine angriffsweise geübte Selbsthilfe, die in der Regel die Widerherstellung des rechtmäßigen Zustandes zum Ziele hat […].«

**Modell:** `selbsthilfe344` hat zwei Lesarten (`Lesart344`): `wortlaut` (nur Abwehr, `Selbsthilfeart.abwehr`) und `rechtsprechung` (auch die Wiederherstellung, `Selbsthilfeart.wiederherstellung`). Die Lesarten gehen genau bei der Wiederherstellung auseinander (`lesarten_344_weichen_ab_gdw`); in beiden Lesarten verlangt die Selbsthilfe, dass die richterliche (behördliche) Hilfe zu spät käme und die Gewalt angemessen bleibt (`selbsthilfe_braucht_beides`).

### § 339: Wiederherstellung des früheren Zustands bei einer fortwirkenden Störung
**Art:** Analogie

**Wortlaut:** § 339 „Der Gestörte hat das Recht, die Untersagung des Eingriffes, und den Ersatz des erweislichen Schadens gerichtlich zu fordern.“ (`NOR12018065`). Eine Wiederherstellung nennt der Satz nicht.

**Rechtsprechung:** LG für Zivilrechtssachen Wien RWZ0000230: Ein Wiederherstellungsanspruch nach § 346 (analog) sei außerhalb des Kernbereichs des § 345 »nur dann anzuerkennen, wenn dessen Erfüllung nicht mit besonderen Kosten verbunden ist und nicht zu einer endgültigen Vernichtung wirtschaftlicher Werte führt«. LG Leoben RLE0000037: Das Begehren sei »nur dann berechtigt, wenn die Störung noch fortwirkt und es sich nicht bloß um eine vorübergehende, abgeschlossene Besitzstörung handelt«. Beide Landesgerichte; zu dieser Frage wurde keine Entscheidung des OGH gelesen.

**Modell:** `anspruch339` hat zwei Lesarten (`Lesart339`): `wortlaut` (Untersagung und Ersatz des erweislichen Schadens) und `landesgerichte` (zusätzlich Wiederherstellung, wenn die Störung fortwirkt und die Wiederherstellung nicht mit besonderen Kosten verbunden ist). Sie gehen genau dann auseinander, wenn die Wiederherstellung nach den Landesgerichten nicht ausgeschlossen ist (`lesarten_339_weichen_ab`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 339 sagt, der Besitz „mag von was immer für einer Beschaffenheit seyn“ (echt oder unecht, redlich oder unredlich); die Rechtssätze verlangen für die Klage tatsächlichen Besitz, der bloße Tabularbesitzer hat keine Besitzklage (RS0010111, RS0010300). Der Wortlaut sagt dazu nichts; das Modell verlangt tatsächlichen Besitz (`Besitz`).
* § 340 nennt den Fall, dass „sich der Bauführer nach Vorschrift der allgemeinen Gerichtsordnung“ nicht geschützt hat; welche heutige Vorschrift das ist, sagt der Wortlaut nicht. Das Modell nimmt die Schutzmaßnahme als Tatsache (bauherrGeschuetzt).
* § 341 Satz 2: Wessen „nahe, offenbare Gefahr“ gemeint ist (die des Bauführers bei Einstellung oder die des Verbotslegers bei Fortsetzung), sagt der Wortlaut nicht; das Modell nimmt die Gefahr als Wertung ohne Zuordnung. Auch „in dem letztern Falle“ (nur bei der Sicherheitsleistung des Bauführers) ist als Verbindung beider Bedingungen gelesen (`fortsetzung_bei_sicherheit`).
* § 343: Der Besitzer eines dinglichen Rechts muss „beweisen“; das Modell nimmt beide Beweise als Tatsachen (einsturzBewiesen, schadenBewiesen). RS0010318 betrifft einen Eigentümer, der auf Vorkehrungen klagen wollte, und sagt, das sei nicht möglich (`klagebegehren343`); § 343 selbst sagt nur „auf Sicherstellung zu dringen“.
* § 347 sagt nicht, wer „der Sachfällige“ ist, wenn die Entscheidung den Besitzstreit nur vorläufig beendet; RS0010259 sagt, der provisorische Besitzschutz ende erst mit der rechtskräftigen Entscheidung im Streit über das Recht.

## Befunde

* **§ 339 (`anspruch339`, `beschaffenheit_unerheblich`, `nur_tatsaechlicher_besitz`, `lesarten_339_weichen_ab`):** Der Gestörte hat die Untersagung und den Ersatz des erweislichen Schadens, wenn er tatsächlicher Besitzer ist und der Eingriff eigenmächtig war; die Beschaffenheit des Besitzes ist unerheblich.
* **§§ 340, 342 (`bauverbot340`, `niederreissung_wie_neubau`, `bauverbot_gdw`):** Das Bauverbot kann fordern, wer tatsächlicher Besitzer einer unbeweglichen Sache oder eines dinglichen Rechts ist, gefährdet wird und gegen wen sich der Bauführer nicht geschützt hat; bei der Niederreißung gilt dasselbe.
* **§ 341 (`fortsetzungBewilligt341`, `regel_keine_fortsetzung`, `fortsetzung_bei_sicherheit`, `gefahr_genuegt`):** In der Regel keine Fortsetzung des Baues; Ausnahme bei naher offenbarer Gefahr oder wenn der Bauführer Sicherheit leistet und der Verbotsleger keine.
* **§ 343 (`sicherstellung343`, `klagebegehren343`, `sicherstellung_braucht_alles`):** Sicherstellung nur bei bewiesener Einsturzgefahr und bewiesenem offenbaren Schaden, wenn die Behörde nicht hinreichend gesorgt hat; nicht auf Vorkehrungen.
* **§ 344 (`selbsthilfe344`, `lesarten_344_weichen_ab_gdw`, `selbsthilfe_richtung_der_lesarten`, `selbsthilfe_braucht_beides`, `aufrechterhaltungRechtmaessig344`):** Selbsthilfe nur, wenn die richterliche Hilfe zu spät käme und die Gewalt angemessen ist; die Wiederherstellung (angriffsweise Selbsthilfe) nur nach der Rechtsprechung; ohne gerichtliche Schritte ist der geschaffene Zustand rechtswidrig.
* **§§ 347, 348 (`verbleib347`, `uebergabe348`, `vorzug_des_hinterlegers`):** Bei Zweifel über den echten Besitz kommt die Sache in Gewahrsame des Gerichts oder eines Dritten bis zur Entscheidung; der Inhaber übergibt bei mehreren Besitzwerbern vorzüglich dem, in dessen Namen er aufbewahrte.

**Annahmen:** Tatsachen (Besitzart, Eigenmacht, Eingriff, Gefährdung, Schutzmaßnahme des Bauführers, Sicherheitsleistungen, Beweise, Hinterlegung im Namen eines Besitzwerbers) sind Pflichtfelder ohne Voreinstellung; Wertungen (Gefahr, Angemessenheit, Zuspätkommen der Hilfe, Kosten der Wiederherstellung, Sorge der Behörde, Zweifel) sind `Wertung`. Beträge in Cent.

## Nicht modelliert

* Die Frist der Besitzstörungsklage und das Verfahren (§§ 454 ff ZPO, Endbeschluss, einstweilige Verfügung; RS0010311, RS0111569), die Passivlegitimation, Mitbesitzer (RWZ0000240, RWZ0000246) und die Einwendungen (Schikane RWZ0000250, Unterlassungsvergleich RWZ0000241).
* Die Selbsthilfe im Strafrecht (§§ 3, 83 StGB, Notwehr), die Interessenabwägung bei nicht notwehrfähigen Gütern (RS0009029) und besondere Fälle (RS0122592, RS0130259, RS0009052).
* Die Aufgaben der politischen Behörde und des Strafgerichts in § 344 Satz 2 (Organisations- und Verweisnorm; keine Rechenregel). Das Verfahren der gerichtlichen Verwahrung nach §§ 347, 348 und die Prüfung der Rechtsgründe der Besitzwerber durch den Richter (§ 348 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 339 bis 344, 347, 348 ABGB, OGH RS0010300, RS0010318, RS0009026, RS0009032, RS0009031, LG Wien RWZ0000230 | `nur_tatsaechlicher_besitz`, `bauverbot_gdw`, `fortsetzung_bei_sicherheit`, `sicherstellung_braucht_alles`, `lesarten_344_weichen_ab_gdw`, `lesarten_339_weichen_ab`

namespace AustrianLawLean.ABGB.Besitzschutz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 339: Besitzstörung -/

/-- Die Art des Besitzes des Klägers: tatsächlicher Besitz, bloßer Tabularbesitz (Eintragung ohne tatsächlichen Besitz) oder keiner. -/
inductive Besitz where
  /-- Tatsächlicher Besitz (Naturalbesitz). -/
  | tatsaechlich
  /-- Nur eingetragen (Tabularbesitz); nach RS0010111 und RS0010300 kein Besitzschutz. -/
  | nurTabular
  /-- Kein Besitz. -/
  | keiner
  deriving DecidableEq, Repr

/-- Die Beschaffenheit des Besitzes (§ 339: „von was immer für einer Beschaffenheit“). -/
inductive Beschaffenheit where
  /-- Redlich und echt. -/
  | redlichUndEcht
  /-- Unredlich. -/
  | unredlich
  /-- Unecht (§ 345). -/
  | unecht
  deriving DecidableEq, Repr

/-- Die Lesarten zu den Ansprüchen aus § 339 (siehe Spannung im Dateikopf). -/
inductive Lesart339 where
  /-- Wortlaut: Untersagung und Ersatz des erweislichen Schadens. -/
  | wortlaut
  /-- RWZ0000230, RLE0000037 (Landesgerichte): zusätzlich Wiederherstellung unter Bedingungen. -/
  | landesgerichte
  deriving DecidableEq, Repr

/-- Die Ansprüche des Gestörten nach § 339. -/
structure Anspruch339 where
  /-- Untersagung des Eingriffs (§ 339 Satz 2). -/
  untersagung : Bool
  /-- Ersatz des erweislichen Schadens in Cent (§ 339 Satz 2). -/
  schadenersatz : Nat
  /-- Wiederherstellung des früheren Zustands (nur Lesart `landesgerichte`). -/
  wiederherstellung : Wertung
  deriving DecidableEq, Repr

/-- § 339: Die Ansprüche des Gestörten. Sie stehen nur dem tatsächlichen Besitzer zu und nur bei eigenmächtigem Eingriff; die Beschaffenheit des Besitzes ist unerheblich. Die Wiederherstellung gibt es nur in der Lesart `landesgerichte`, wenn die Störung fortwirkt (`stoerungWirktFort`) und die Wiederherstellung nicht mit besonderen Kosten verbunden ist (`ohneBesondereKosten`, Wertung). -/
def anspruch339 (l : Lesart339) (besitz : Besitz) (_beschaffenheit : Beschaffenheit) (eingriffEigenmaechtig : Bool) (erweislicherSchaden : Nat)
    (stoerungWirktFort : Bool) (ohneBesondereKosten : Wertung) : Anspruch339 :=
  if besitz = .tatsaechlich && eingriffEigenmaechtig then
    { untersagung := true, schadenersatz := erweislicherSchaden,
      wiederherstellung := match l with
        | .wortlaut => nein
        | .landesgerichte => und (ofBool stoerungWirktFort) ohneBesondereKosten }
  else
    { untersagung := false, schadenersatz := 0, wiederherstellung := nein }

/-- **Befund (§ 339 Satz 1 „von was immer für einer Beschaffenheit“):** Der Anspruch hängt nicht von der Beschaffenheit des Besitzes ab. -/
theorem beschaffenheit_unerheblich (l : Lesart339) (b b' : Beschaffenheit) (e : Bool) (s : Nat) (f : Bool) (k : Wertung) :
    anspruch339 l .tatsaechlich b e s f k = anspruch339 l .tatsaechlich b' e s f k := rfl

/-- **Befund (§ 339, RS0010111, RS0010300):** Wer nur Tabularbesitzer ist oder keinen Besitz hat, hat keinen Anspruch aus § 339. -/
theorem nur_tatsaechlicher_besitz (l : Lesart339) (b : Beschaffenheit) (e : Bool) (s : Nat) (f : Bool) (k : Wertung) :
    (anspruch339 l .nurTabular b e s f k).untersagung = false ∧ (anspruch339 l .keiner b e s f k).untersagung = false ∧
    (anspruch339 l .nurTabular b e s f k).schadenersatz = 0 := by
  cases l <;> simp [anspruch339]

/-- **Befund (§ 339 Satz 1 „eigenmächtig“):** Ist der Eingriff nicht eigenmächtig (etwa mit Zustimmung), gibt es keinen Anspruch. -/
theorem nicht_eigenmaechtig_kein_anspruch (l : Lesart339) (b : Beschaffenheit) (s : Nat) (f : Bool) (k : Wertung) :
    (anspruch339 l .tatsaechlich b false s f k).untersagung = false := by
  cases l <;> simp [anspruch339]

/-- **Befund (Spannung zu § 339):** Bei fortwirkender Störung ohne besondere Kosten gibt es nach den Landesgerichten die Wiederherstellung, nach dem Wortlaut nicht; Untersagung und Ersatz gibt es in beiden Lesarten. -/
theorem lesarten_339_weichen_ab :
    (anspruch339 .wortlaut .tatsaechlich .redlichUndEcht true 5000 true ja).wiederherstellung = nein ∧
    (anspruch339 .landesgerichte .tatsaechlich .redlichUndEcht true 5000 true ja).wiederherstellung = ja ∧
    (anspruch339 .wortlaut .tatsaechlich .redlichUndEcht true 5000 true ja).schadenersatz = 5000 ∧
    (anspruch339 .landesgerichte .tatsaechlich .redlichUndEcht true 5000 true ja).untersagung = true := ⟨rfl, rfl, rfl, rfl⟩

/-- **Befund (Spannung zu § 339, RLE0000037):** Ist die Störung abgeschlossen, gibt es auch nach den Landesgerichten keine Wiederherstellung. -/
theorem abgeschlossene_stoerung_keine_wiederherstellung (b : Beschaffenheit) (s : Nat) (k : Wertung) :
    (anspruch339 .landesgerichte .tatsaechlich b true s false k).wiederherstellung = nein := by
  cases k <;> rfl

/-! ## §§ 340, 342: Bauverbot -/

/-- Die Maßnahme, die den Besitz gefährdet (§ 340: Neuerung; § 342: Niederreißung). -/
inductive Massnahme where
  /-- Führung eines neuen Gebäudes, Wasserwerkes oder anderen Werkes. -/
  | neuesWerk
  /-- Niederreißung eines alten Gebäudes oder anderen Werkes (§ 342). -/
  | niederreissung
  deriving DecidableEq, Repr

/-- §§ 340, 342: Kann das Bauverbot gefordert werden? Der Kläger muss tatsächlicher Besitzer einer unbeweglichen Sache oder eines dinglichen Rechts sein (`unbeweglichOderDinglich`), in seinen Rechten gefährdet werden (`gefaehrdet`, Wertung) und der Bauführer darf sich nicht nach der Vorschrift der Gerichtsordnung geschützt haben (`bauherrGeschuetzt`). Die Maßnahme (Neuerung oder Niederreißung) macht keinen Unterschied (§ 342). -/
def bauverbot340 (_m : Massnahme) (besitz : Besitz) (unbeweglichOderDinglich : Bool) (gefaehrdet : Wertung) (bauherrGeschuetzt : Bool) : Wertung :=
  und (ofBool (besitz = .tatsaechlich && unbeweglichOderDinglich && !bauherrGeschuetzt)) gefaehrdet

/-- **Befund (§ 342):** Für die Niederreißung gilt dasselbe wie für die Neuerung. -/
theorem niederreissung_wie_neubau (b : Besitz) (u : Bool) (g : Wertung) (s : Bool) :
    bauverbot340 .niederreissung b u g s = bauverbot340 .neuesWerk b u g s := rfl

/-- **Befund (§ 340, RS0010300):** Das Bauverbot steht genau dann fest, wenn tatsächlicher Besitz, Unbeweglichkeit oder dingliches Recht und Gefährdung feststehen und der Bauführer sich nicht geschützt hat. -/
theorem bauverbot_gdw (m : Massnahme) (b : Besitz) (u : Bool) (g : Wertung) (s : Bool) :
    bauverbot340 m b u g s = ja ↔ (b = .tatsaechlich ∧ u = true ∧ g = ja ∧ s = false) := by
  cases m <;> cases b <;> cases u <;> cases g <;> cases s <;> decide

/-- **Befund (§ 340, RS0010300):** Bloßer Tabularbesitz genügt nicht: Auch bei Gefährdung gibt es kein Bauverbot. -/
theorem tabularbesitz_genuegt_nicht (m : Massnahme) (u : Bool) (s : Bool) :
    bauverbot340 m .nurTabular u ja s = nein := by
  cases m <;> cases u <;> cases s <;> rfl

/-! ## § 341: Fortsetzung des Baues bis zur Entscheidung -/

/-- § 341: Ist die einstweilige Fortsetzung des Baues zu bewilligen? In der Regel nicht; ausnahmsweise bei naher offenbarer Gefahr (`naheOffenbareGefahr`, Wertung) oder wenn der Bauführer angemessene Sicherheit leistet und der Verbotsleger keine ähnliche Sicherstellung (`sicherheitBauherr`, `sicherheitVerbotsleger`). -/
def fortsetzungBewilligt341 (naheOffenbareGefahr : Wertung) (sicherheitBauherr sicherheitVerbotsleger : Bool) : Wertung :=
  oder naheOffenbareGefahr (ofBool (sicherheitBauherr && !sicherheitVerbotsleger))

/-- **Befund (§ 341 Satz 1):** In der Regel (keine Gefahr, keine Sicherheit) ist die Fortsetzung nicht zu bewilligen. -/
theorem regel_keine_fortsetzung : fortsetzungBewilligt341 nein false false = nein := rfl

/-- **Befund (§ 341 Satz 2):** Leistet der Bauführer Sicherheit und der Verbotsleger nicht, ist die Fortsetzung zu bewilligen; leistet auch der Verbotsleger Sicherheit, nicht (ohne Gefahr). -/
theorem fortsetzung_bei_sicherheit :
    fortsetzungBewilligt341 nein true false = ja ∧ fortsetzungBewilligt341 nein true true = nein ∧
    fortsetzungBewilligt341 nein false false = nein := ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 341 Satz 2):** Eine feststehende nahe, offenbare Gefahr genügt, auch ohne Sicherheit. Ist sie offen, entscheidet die Sicherheit. -/
theorem gefahr_genuegt (s v : Bool) :
    fortsetzungBewilligt341 ja s v = ja ∧ fortsetzungBewilligt341 offen false false = offen ∧ fortsetzungBewilligt341 offen true false = ja := by
  cases s <;> cases v <;> exact ⟨rfl, rfl, rfl⟩

/-! ## § 343: Sicherstellung bei Einsturzgefahr -/

/-- § 343: Kann der Besitzer eines dinglichen Rechts gerichtlich Sicherstellung verlangen? Er muss die Einsturznähe (`einsturzBewiesen`) und den drohenden offenbaren Schaden (`schadenBewiesen`) beweisen, und die Behörde darf nicht bereits hinlänglich gesorgt haben (`behoerdeHatGesorgt`, Wertung). -/
def sicherstellung343 (besitzerDinglichenRechts einsturzBewiesen schadenBewiesen : Bool) (behoerdeHatGesorgt : Wertung) : Wertung :=
  und (ofBool (besitzerDinglichenRechts && einsturzBewiesen && schadenBewiesen)) (nicht behoerdeHatGesorgt)

/-- **Befund (§ 343):** Die Sicherstellung steht genau dann fest, wenn der Besitzer eines dinglichen Rechts beide Beweise geführt hat und feststeht, dass die Behörde nicht hinlänglich gesorgt hat. -/
theorem sicherstellung_braucht_alles (d e s : Bool) (b : Wertung) :
    sicherstellung343 d e s b = ja ↔ (d = true ∧ e = true ∧ s = true ∧ b = nein) := by
  cases d <;> cases e <;> cases s <;> cases b <;> decide

/-- Das Klagebegehren des Nachbarn (§ 343, RS0010318). -/
inductive Klageziel where
  /-- Gerichtliche Sicherstellung. -/
  | sicherstellung
  /-- Vornahme von Vorkehrungen zur Verhütung des Einsturzes. -/
  | vorkehrungen
  deriving DecidableEq, Repr

/-- § 343 mit RS0010318: Welches Begehren ist zulässig? Sicherstellung ja, Vorkehrungen nein. -/
def klagebegehren343 : Klageziel → Bool
  | .sicherstellung => true
  | .vorkehrungen => false

/-- **Befund (§ 343, RS0010318):** Der Nachbar kann auf Sicherstellung dringen, nicht aber auf Vornahme von Vorkehrungen klagen. -/
theorem nur_sicherstellung : klagebegehren343 .sicherstellung = true ∧ klagebegehren343 .vorkehrungen = false := ⟨rfl, rfl⟩

/-! ## § 344: Selbsthilfe -/

/-- Die Lesarten zur Art der Selbsthilfe (siehe Spannung im Dateikopf). -/
inductive Lesart344 where
  /-- Wortlaut: „Gewalt mit angemessener Gewalt abzutreiben“. -/
  | wortlaut
  /-- RS0009026: auch angriffsweise Selbsthilfe zur Wiederherstellung. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Art der Selbsthilfe. -/
inductive Selbsthilfeart where
  /-- Abwehr eines Angriffs (defensive Selbsthilfe). -/
  | abwehr
  /-- Angriffsweise Herstellung des rechtmäßigen Zustands (offensive Selbsthilfe). -/
  | wiederherstellung
  deriving DecidableEq, Repr

/-- § 344: Ist die Selbsthilfe erlaubt? Die Art muss nach der Lesart zulässig sein, die richterliche (behördliche) Hilfe muss zu spät kommen (`hilfeZuSpaet`) und die Gewalt muss angemessen sein (`angemessen`). -/
def selbsthilfe344 (l : Lesart344) (art : Selbsthilfeart) (hilfeZuSpaet angemessen : Wertung) : Wertung :=
  und (ofBool (match l, art with | .wortlaut, .wiederherstellung => false | _, _ => true)) (und hilfeZuSpaet angemessen)

/-- **Befund (§ 344, RS0009019, RS0009026):** Ohne zu späte Hilfe oder ohne angemessene Gewalt ist die Selbsthilfe in keiner Lesart und bei keiner Art erlaubt. -/
theorem selbsthilfe_braucht_beides (l : Lesart344) (a : Selbsthilfeart) (h g : Wertung) :
    (h = nein ∨ g = nein) → selbsthilfe344 l a h g = nein := by
  intro hh
  cases l <;> cases a <;> cases h <;> cases g <;> simp_all [selbsthilfe344, Wertung.und, ofBool]

/-- **Befund (Spannung zu § 344):** Die Lesarten gehen genau bei der Wiederherstellung (und feststehender zu später Hilfe und angemessener Gewalt) auseinander: Der Wortlaut sagt `nein`, die Rechtsprechung `ja`. -/
theorem lesarten_344_weichen_ab_gdw (a : Selbsthilfeart) :
    selbsthilfe344 .wortlaut a ja ja ≠ selbsthilfe344 .rechtsprechung a ja ja ↔ a = .wiederherstellung := by
  cases a <;> decide

/-- **Befund (§ 344, Richtung der Lesarten):** Bei der Wiederherstellung verneint der Wortlaut die Selbsthilfe, die Rechtsprechung bejaht sie; bei der Abwehr bejahen beide. -/
theorem selbsthilfe_richtung_der_lesarten :
    selbsthilfe344 .wortlaut .wiederherstellung ja ja = nein ∧ selbsthilfe344 .rechtsprechung .wiederherstellung ja ja = ja ∧
    selbsthilfe344 .wortlaut .abwehr ja ja = ja ∧ selbsthilfe344 .rechtsprechung .abwehr ja ja = ja := ⟨rfl, rfl, rfl, rfl⟩

/-- § 344 mit RS0009031: Ist der durch Selbsthilfe geschaffene Zustand auf Dauer rechtmäßig? Nur, wenn geeignete gerichtliche Schritte eingeleitet wurden. -/
def aufrechterhaltungRechtmaessig344 (gerichtlicheSchritteEingeleitet : Bool) : Bool := gerichtlicheSchritteEingeleitet

/-- **Befund (§ 344, RS0009031):** Ohne gerichtliche Schritte ist die Aufrechterhaltung rechtswidrig. -/
theorem aufrechterhaltung_ohne_schritte_rechtswidrig :
    aufrechterhaltungRechtmaessig344 false = false ∧ aufrechterhaltungRechtmaessig344 true = true := ⟨rfl, rfl⟩

/-! ## §§ 347, 348: Verwahrung bei Zweifel und bei mehreren Besitzwerbern -/

/-- Wo die streitverfangene Sache bleibt (§ 347). -/
inductive Verbleib where
  /-- § 347 greift nicht ein (es ist gleich klar, wer im echten Besitz ist). -/
  | nichtGeregelt
  /-- In der Gewahrsame des Gerichts oder eines Dritten bis zur Entscheidung. -/
  | inGewahrsame
  /-- Die Verwahrung endet, der Streit ist entschieden. -/
  | verwahrungEndet
  deriving DecidableEq, Repr

/-- § 347: `gleichKlar`: Es zeigt sich gleich auf der Stelle, wer im echten Besitz ist; `entschieden`: Der Streit über den Besitz ist verhandelt und entschieden. -/
def verbleib347 (gleichKlar entschieden : Bool) : Verbleib :=
  if gleichKlar then .nichtGeregelt else if entschieden then .verwahrungEndet else .inGewahrsame

/-- **Befund (§ 347):** Bei Zweifel kommt die Sache in Gewahrsame bis zur Entscheidung; danach endet die Verwahrung. -/
theorem verwahrung_bis_entscheidung :
    verbleib347 false false = .inGewahrsame ∧ verbleib347 false true = .verwahrungEndet ∧ verbleib347 true false = .nichtGeregelt := ⟨rfl, rfl, rfl⟩

/-- Wem die Sache übergeben wird (§ 348). -/
inductive Uebergabe where
  /-- Vorzüglich dem Besitzwerber, in dessen Namen sie aufbewahrt wurde; die Übergabe wird den Übrigen bekannt gemacht. -/
  | anHinterleger
  /-- In die Gewahrsame des Richters oder eines Dritten. -/
  | inGewahrsameDesRichters
  deriving DecidableEq, Repr

/-- § 348: Wird der Inhaber von mehreren Besitzwerbern zugleich angegangen (`werber`), so geht die Sache an den, in dessen Namen sie aufbewahrt wurde (`einerImNamenAufbewahrt`), sonst in die Gewahrsame des Richters. Bei höchstens einem Besitzwerber regelt § 348 nichts (`none`). -/
def uebergabe348 (werber : Nat) (einerImNamenAufbewahrt : Bool) : Option Uebergabe :=
  if werber < 2 then none
  else if einerImNamenAufbewahrt then some .anHinterleger else some .inGewahrsameDesRichters

/-- **Befund (§ 348):** Bei mehreren Besitzwerbern geht die Sache vorzüglich an den Hinterleger; kommt dieser Umstand keinem zugute, an den Richter; bei einem Besitzwerber regelt § 348 nichts. -/
theorem vorzug_des_hinterlegers :
    uebergabe348 2 true = some .anHinterleger ∧ uebergabe348 2 false = some .inGewahrsameDesRichters ∧
    uebergabe348 1 true = none ∧ uebergabe348 3 true = some .anHinterleger := ⟨rfl, rfl, rfl, rfl⟩

end AustrianLawLean.ABGB.Besitzschutz
