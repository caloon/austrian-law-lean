import AustrianLawLean.Grundlagen.Wertung

/-!
# Erneuerung und Berichtigung der Grenzen (§§ 850 bis 853a ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 850 (`NOR12018574`), § 851 (`NOR12018575`), § 852 (`NOR12018576`), § 853 (`NOR40052794`), § 853a (`NOR12018578`). Die Grenzzeichen bei der Teilung von Grundstücken (§ 845) stehen im Modul `ABGB.TeilungDienstbarkeitUrkunden`, die Scheidewände (§§ 854 bis 858) im Modul `ABGB.ScheidewandGrenzeinrichtung` (beide nur im Text erwähnt, kein `import`).

Zitate:
* **§ 850 ABGB:** „Wenn die Grenzzeichen zwischen zwei Grundstücken durch was immer für Umstände so verletzt worden sind, daß sie ganz unkenntlich werden könnten, oder wenn die Grenzen wirklich unkennbar oder streitig sind, so hat jeder der Nachbarn das Recht, die gerichtliche Erneuerung oder Berichtigung der Grenze zu verlangen. Zu diesem Behufe sind die Nachbarn zu einer Verhandlung im Verfahren außer Streitsachen mit dem Bedeuten zu laden, daß trotz Ausbleibens des Geladenen die Grenze festgesetzt und vermarkt werden wird.“
* **§ 851 ABGB:** „(1) Sind die Grenzen wirklich unkennbar geworden oder streitig, so werden sie nach dem letzten ruhigen Besitzstande festgesetzt. Läßt sich dieser nicht feststellen, so hat das Gericht die streitige Fläche nach billigem Ermessen zu verteilen. (2) Jeder Partei bleibt es vorbehalten, ihr besseres Recht im Prozeßweg geltend zu machen.“
* **§ 852 ABGB:** „Die wichtigsten Behelfe bey einer Gränzberichtigung sind: die Ausmessung und Beschreibung, oder auch die Abzeichnung des streitigen Grundes; dann, die sich darauf beziehenden öffentlichen Bücher und andere Urkunden; endlich, die Aussagen sachkündiger Zeugen, und das von Sachverständigen nach vorgenommenem Augenscheine gegebene Gutachten.“
* **§ 853 ABGB:** „(1) Die Kosten des Verfahrens sind von den Nachbarn nach Maß ihrer Grenzlinien zu bestreiten. Der Antragsteller hat die Kosten des Verfahrens zu tragen, wenn sich aus der Verhandlung ergibt, daß die Grenzerneuerung oder Grenzberichtigung nicht notwendig war, weil die Grenze nicht bestritten oder hinlänglich kenntlich gewesen ist, oder weil die anderen Beteiligten zur außergerichtlichen Vermarkung bereit waren. (2) Wenn das Verfahren durch Störung des ruhigen Besitzes veranlaßt wurde, kann das Gericht die Kosten ganz oder teilweise der Partei auferlegen, die den Streit veranlaßt hat.“
* **§ 853a ABGB:** „Für Grenzen von Grundstücken, die im Grenzkataster enthalten sind, finden die Bestimmungen der §§ 850 bis 853 keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 850 (19 Treffer, die ersten zehn gelesen, **9 nicht gelesen**), § 851 (22 Treffer, die ersten zehn gelesen, **12 nicht gelesen**), § 852 (0 Treffer), § 853 (2 Treffer, beide gelesen, nur Rechtssätze von Landesgerichten), § 853a (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§§ 850, 851, OGH RS0013882** (`ECLI:AT:OGH0002:1981:RS0013882`, 1 Ob 624/81 u. a.; zuletzt 1 Ob 180/25i, 8. 4. 2026): »Für die Abgrenzung der Verfahrensarten bei Grenzstreitigkeiten ist entscheidend, ob nach den Behauptungen des Antragstellers (Klägers) die unkenntliche Grenze nach dem letzten ruhigen Besitzstand, allenfalls nach billigem Ermessen festzusetzen ist, weil auch der Antragsteller (Kläger) nicht zu behaupten und zu beweisen vermag, wo die richtige Grenze verläuft, oder aber ob eine bestimmte Grenze als richtig behauptet wird und deren Verlauf festgestellt werden soll. In diesem Fall muss in der Klage die nach Meinung des Klägers richtige Grenze eindeutig bezeichnet sein.« Der Rechtssatz fährt fort, im streitigen Verfahren sei auch über den Anspruch auf Feststellung der richtigen Grenze zu entscheiden, die aus welchen Gründen immer strittig sei.
* **§ 850, OGH RS0130738** (`ECLI:AT:OGH0002:2016:RS0130738`, 8 Ob 143/15k u. a.; zuletzt 6 Ob 85/25f, 18. 12. 2025): »Sind die Grundstücksgrenzen nicht im Grenzkataster eingetragen und besteht zwischen den Grundnachbarn keine Einigkeit, so bestimmt sich der eigentumsrechtliche Grenzverlauf nach unbedenklichen objektiven Grenzzeichen (Grenzsteine, Metallmarken, Grenzpflöcke) oder nach der Naturgrenze (Mauern, Zäune, Bäume, Böschungskanten, natürliche Grenzlinien, langjähriger ruhiger Besitzstand).« **RS0011310** (`ECLI:AT:OGH0002:1985:RS0011310`, 1 Ob 583/85 u. a.; 18. 12. 2025): »Ersitzung schafft zwar originär Eigentum, läßt aber nicht einen ersessenen Grundstreifen dem Grundstück des Ersitzers zuwachsen; der Grenzverlauf zwischen zwei Grundstücken kann nur durch einen bücherlichen Eigentumswechsel oder durch eine Berichtigung der strittigen Grenze geändert werden.« **RS0011312** (`ECLI:AT:OGH0002:1991:RS0011312`, 1 Ob 17/91 u. a.; 28. 5. 2025): Durch einvernehmliches Versetzen von Grenzsteinen durch die Nachbarn trete Eigentumsverschiebung nur ein, wenn die Voraussetzungen für ein Verfahren nach den §§ 850 f ABGB gegeben waren, nicht aber, wenn dadurch bloß die Durchführung eines Tausch- oder Kaufvertrages angestrebt war. **RS0017298** (`ECLI:AT:OGH0002:1953:RS0017298`, 1 Ob 986/53 u. a.; zuletzt 6 Ob 219/15x, 26. 11. 2015): »Im außerstreitigen Verfahren zur Grenzberichtigung sind Revisionsrekurse ausgeschlossen.« **RS0015852** (`ECLI:AT:OGH0002:1969:RS0015852`, 4 Ob 540/69 u. a.; 8. 10. 2008): »Wird die Klage auf eine einverständliche Grenzfestsetzung gestützt, finden die Vorschriften der §§ 850 ff ABGB kein Anwendung. Ein solcher Anspruch ist im Streitverfahren auszutragen.« Weitere gelesene Rechtssätze (RS0013880 zur Beweislast des klagenden Eigentümers, RS0132874 zur Naturgrenze bei Bodenbewegungen, RS0013888 zur Rechtskraft, RS0029911 zum Revisionsrekurs) sind nicht modelliert.
* **§ 851, OGH RS0013885** (`ECLI:AT:OGH0002:1985:RS0013885`, 3 Ob 582/85 u. a.; 18. 12. 2025): »Die Klage nach § 851 ABGB ist als Eigentumsklage besonderer Art aufzufassen. Das Begehren dieser Klage muss die Feststellung der Grenze zum Gegenstand haben.« **RS0011001** (`ECLI:AT:OGH0002:1984:RS0011001`, 7 Ob 579/83 u. a.; 18. 12. 2025): »Der Kläger muss im Prozessweg den Nachweis der vor ihm behaupteten Grenze oder wenigstens eines zwischen dieser und der im außerstreitigen Verfahren festgesetzten Grenze gelegene Grenzverlaufes erbringen. Das bessere Recht kann Eigentum oder publizianischer Besitz sein.« **RS0109157** (`ECLI:AT:OGH0002:1997:RS0109157`, 3 Ob 12/98f u. a.; 8. 4. 2026): »Bildet die richtige Grenze eine Vorfrage in einem streitigen Verfahren, so ist über sie im Prozeß zu entscheiden (so schon SZ 69/187).« **RS0049554** (`ECLI:AT:OGH0002:1957:RS0049554`, 7 Ob 650/56 u. a.; 28. 5. 2025): »Der Mappendarstellung kommt nicht die Bedeutung einer bücherlichen Eintragung zu. Sie ist nur dazu bestimmt, die Lage der Liegenschaften zu veranschaulichen.« Weitere gelesene Rechtssätze (RS0109156 zum Eigentumserwerb nach der Grundbuchsmappe, RS0013881 zur Einigung nach der Katastralmappe als Vergleich, RS0131681 zum Feststellungsbegehren) sind nicht modelliert.
* **§ 853, Landesgerichte:** RWE0000018 (LG Wels, 22 R 15/07y, 31. 1. 2007, `ECLI:AT:LG00519:2007:RWE0000018`) lautet nur »Zur Kostenentscheidung im Grenzberichtigungsverfahren«. RSP0000025 (LG St. Pölten, 36 R 121/99h, 2. 7. 1999, `ECLI:AT:LG00199:1999:RSP0000025`) betrifft die Kosten eines für nichtig erklärten Außerstreitverfahrens nach Überweisung ins streitige Verfahren (§ 40a JN) und ist nicht modelliert. Rechtssätze des OGH zu § 853 sind nicht gefunden.
* **§ 853a, OGH RS0038025** (`ECLI:AT:OGH0002:1977:RS0038025`, 2 Ob 547/77 u. a.; 22. 1. 2015): »Sind die Grundstücksgrenzen bereits in dem auf Grund des VermG 1968 anzulegenden Grenzkataster enthalten, so sind die Bestimmungen der §§ 850 bis 863 ABGB nicht mehr anwendbar und ist die Zuständigkeit der Vermessungsbehörden gegeben.« **RS0038022** (`ECLI:AT:OGH0002:1987:RS0038022`, 6 Ob 656/87 u. a.; 26. 4. 2007): »Sind Grundstücke im Grenzkataster eingetragen, ist für eine Klage, mit der die Unrichtigkeit der Grenze behauptet wird, der Rechtsweg unzulässig.«
* **§ 852:** Keine Rechtssätze gefunden.

## Spannungen

### Eine streitige Grenze ist nach dem Wortlaut im Verfahren außer Streitsachen zu berichtigen; nach der Rechtsprechung gehört sie ins streitige Verfahren, wenn der Antragsteller eine bestimmte Grenze als richtig behauptet
**Art:** Einschränkung

**Wortlaut:** § 850 ABGB: „… oder wenn die Grenzen wirklich unkennbar oder streitig sind, so hat jeder der Nachbarn das Recht, die gerichtliche Erneuerung oder Berichtigung der Grenze zu verlangen. Zu diesem Behufe sind die Nachbarn zu einer Verhandlung im Verfahren außer Streitsachen … zu laden …“ (`NOR12018574`). § 851 Absatz 1: „Sind die Grenzen wirklich unkennbar geworden oder streitig, so werden sie nach dem letzten ruhigen Besitzstande festgesetzt.“ (`NOR12018575`).

**Rechtsprechung:** OGH RS0013882 (zuletzt 1 Ob 180/25i, 8. 4. 2026): Entscheidend sei, ob nach den Behauptungen des Antragstellers die unkenntliche Grenze nach dem letzten ruhigen Besitzstand, allenfalls nach billigem Ermessen festzusetzen sei, weil auch er nicht zu behaupten vermag, wo die richtige Grenze verläuft, »oder aber ob eine bestimmte Grenze als richtig behauptet wird und deren Verlauf festgestellt werden soll.« Dann gehöre der Anspruch auf Feststellung der richtigen Grenze, auch wenn sie strittig ist, ins streitige Verfahren.

**Modell:** `verfahrensart` hat zwei Lesarten: `wortlaut` (unkennbare oder streitige Grenze: Verfahren außer Streitsachen) und `rechtsprechung` (bei unkennbarer oder streitiger Grenze: streitiges Verfahren, wenn der Antragsteller eine bestimmte Grenze als richtig behauptet, sonst Verfahren außer Streitsachen). Ist die Grenze weder unkennbar noch streitig, sagt keine Lesart etwas (`none`). Beispiel: `beispiel_verfahrensart`, Unterschied: `lesarten_verfahrensart_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 850 Satz 1 „so verletzt worden sind, daß sie ganz unkenntlich werden könnten“, „wirklich unkennbar“ und „hinlänglich kenntlich“ (§ 853) sind unbestimmte Begriffe und `Wertung`en. „Streitig“ ist dort ebenfalls als `Wertung` geführt, weil der Wortlaut nicht sagt, ob schon die Behauptung eines Nachbarn genügt. Sind alle drei Anlässe verneint, sagt der Satz nichts (`none`, kein Umkehrschluss: kein Recht).
* § 850 Satz 2 „sind … zu laden“: Der Wortlaut sagt nicht, welche Folge eine unterlassene Ladung oder ein unterlassenes Bedeuten hat. Die Folge „trotz Ausbleibens des Geladenen die Grenze festgesetzt und vermarkt“ liest das Modell aus dem Bedeuten (Auslegung): Sie wird für den Fall ausgesagt, dass ordnungsgemäß geladen wurde.
* § 851 Absatz 1: „nach dem letzten ruhigen Besitzstande“ ist kein Rechtsbegriff mit eigenem Wertungsparameter; das Modell führt nur, ob sich der Besitzstand feststellen lässt (`Bool`, Beweisfrage). Dass „billiges Ermessen“ das Gericht zur Verteilung „der streitigen Fläche“ ermächtigt, ist als Festsetzungsart geführt, nicht der Inhalt der Verteilung. Das Wort „wirklich“ ist Teil der Wertung.
* § 853 Absatz 1 Satz 1 „nach Maß ihrer Grenzlinien“: Der Wortlaut sagt nicht, wie bei mehr als zwei Nachbarn oder bei Teilgrenzen zu rechnen ist; das Modell teilt die Kosten im Verhältnis der Grenzlänge zur Summe der Grenzlängen und rundet ab. Satz 2 „wenn sich aus der Verhandlung ergibt“ ist als eigene Tatsache geführt; „nicht bestritten oder hinlänglich kenntlich … oder weil die anderen Beteiligten … bereit waren“ als Oder-Verknüpfung (der Wortlaut sagt „oder“ zweimal).
* § 853 Absatz 2 „kann das Gericht … ganz oder teilweise“: Ermessen. Das Modell sagt nur, dass das Gericht die Kosten der Partei auferlegen kann, die den Streit veranlasst hat (`some true`), nicht in welchem Umfang.
* § 853a nennt „§§ 850 bis 853“; RS0038025 spricht von „§§ 850 bis 863“. Das Modell folgt dem Wortlaut (§§ 850 bis 853). Zu den Grenzzeichen im Grenzkataster und zum Rechtsweg (RS0038022) sagt das Modell nichts.

## Befunde

* **Recht auf Erneuerung (`im_grenzkataster_kein_recht`, `anlass_gibt_recht`, `ohne_anlass_keine_aussage`):** Bei Verletzung der Grenzzeichen, unkennbaren oder streitigen Grenzen hat jeder Nachbar das Recht auf gerichtliche Erneuerung oder Berichtigung; im Grenzkataster gilt das nicht.
* **Ladung (`ladung_vollstaendig_festsetzung`, `ohne_ladung_keine_aussage`):** Wer ordnungsgemäß im Außerstreitverfahren mit Bedeuten geladen ist, kann die Festsetzung auch durch Ausbleiben nicht verhindern.
* **Festsetzung (`besitzstand_zuerst`, `ohne_besitzstand_billiges_ermessen`, `ohne_unkennbarkeit_keine_festsetzung`):** Festgesetzt wird nach dem letzten ruhigen Besitzstand, sonst nach billigem Ermessen.
* **Verfahrensart (`wortlaut_ausserstreit`, `lesarten_verfahrensart_weichen_ab_gdw`):** Wortlaut und Rechtsprechung weichen ab, wenn die Grenze unkennbar oder streitig ist und der Antragsteller eine bestimmte Grenze behauptet.
* **Kosten (`kostenanteil_hoechstens_kosten`, `ganze_grenzlinie_ganze_kosten`, `antragsteller_traegt_alles_bei_nicht_notwendig`, `nicht_notwendig_offen_bleibt_offen`, `regel_nach_grenzlinien`):** Die Kosten tragen die Nachbarn nach Maß der Grenzlinien, der Antragsteller allein, wenn das Verfahren nicht notwendig war.
* **Kostenauferlegung (`stoerung_gericht_kann_auferlegen`):** Das Gericht kann die Kosten der Partei auferlegen, die den Streit durch Störung des ruhigen Besitzes veranlasst hat.
* **Grenzkataster (`grenzkataster_bestimmungen_unanwendbar`, `ausserhalb_grenzkataster_keine_aussage`):** Für Grenzen im Grenzkataster sind §§ 850 bis 853 nicht anwendbar.

**Annahmen:** (1) Tatsachen (Grenzkataster, Ladung, Besitzstand feststellbar, Verfahren notwendig, Bereitschaft zur Vermarkung, Bestreiten) sind Pflichtfelder ohne Voreinstellung; Wertungen („unkenntlich werden könnten“, „unkennbar“, „streitig“, „hinlänglich kenntlich“) sind `Wertung` ohne Voreinstellung. (2) Die Kostenanteile werden in ganzen Einheiten abgerundet. (3) Bei einer `Wertung` als Ergebnis heißt `offen`: Das Modell trifft keine Aussage. (4) § 853a nimmt Grenzen im Grenzkataster von §§ 850 bis 853 insgesamt aus; er ist nur in `rechtAufErneuerung` und `bestimmungenAnwendbar` ausgewertet, die übrigen Funktionen (Ladung, Festsetzung, Verfahrensart, Kosten) beschreiben das Verfahren nach § 850 und setzen voraus, dass dieses Verfahren nach § 853a eröffnet ist, tragen also keinen eigenen Grenzkataster-Parameter.

## Nicht modelliert

§ 852 (Aufzählung der „wichtigsten Behelfe“ bei einer Grenzberichtigung: Ausmessung, Beschreibung, Abzeichnung, öffentliche Bücher und Urkunden, sachkundige Zeugen, Sachverständigengutachten; der Satz ist eine Beweismittelaufzählung ohne Rechtsfolge und wird nur zitiert; er ist durch das Wort „wichtigsten“ nicht abschließend), § 851 Absatz 2 (Vorbehalt des besseren Rechts im Prozessweg; zum Inhalt RS0013885, RS0011001, RS0109157), die Inhalte der Festsetzung, der Vermarkung und der Verteilung nach billigem Ermessen, die Beweislast des klagenden Eigentümers (RS0013880), die Bestimmung des Grenzverlaufs außerhalb des Grenzkatasters (RS0130738, RS0132874, RS0049554, RS0109156), die Rechtsmittel (RS0017298, RS0029911), die Rechtskraft (RS0013888), die Wirkung einvernehmlichen Versetzens von Grenzsteinen und der Ersitzung (RS0011312, RS0011310, RS0015852, RS0013881), die Kosten des für nichtig erklärten Verfahrens (RSP0000025), der Umfang der Kostenauferlegung nach § 853 Absatz 2 und das Vermessungsrecht (Vermessungsgesetz). Nicht gelesen sind die 9 übrigen Rechtssätze zu § 850 und die 12 übrigen zu § 851.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 850, 851, 852, 853, 853a ABGB, OGH RS0013882, RS0038025 | `im_grenzkataster_kein_recht`, `anlass_gibt_recht`, `besitzstand_zuerst`, `lesarten_verfahrensart_weichen_ab_gdw`, `kostenanteil_hoechstens_kosten`, `antragsteller_traegt_alles_bei_nicht_notwendig`

namespace AustrianLawLean.ABGB.GrenzverfahrenGrenzzeichen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 853a: Grenzkataster -/

/-- § 853a: Finden die Bestimmungen der §§ 850 bis 853 Anwendung? Für Grenzen von Grundstücken, die im Grenzkataster enthalten sind, nicht (`some false`); sonst sagt § 853a nichts (`none`). -/
def bestimmungenAnwendbar (imGrenzkataster : Bool) : Option Bool :=
  if imGrenzkataster then some false else none

/-- **Befund (§ 853a):** Für Grenzen im Grenzkataster sind die §§ 850 bis 853 nicht anwendbar. -/
theorem grenzkataster_bestimmungen_unanwendbar : bestimmungenAnwendbar true = some false := rfl

/-- **Befund (§ 853a, Annahme):** Für Grenzen außerhalb des Grenzkatasters sagt § 853a nichts. -/
theorem ausserhalb_grenzkataster_keine_aussage : bestimmungenAnwendbar false = none := rfl

/-! ## § 850: Recht auf Erneuerung oder Berichtigung, Ladung -/

/-- § 850 Satz 1: Hat jeder der Nachbarn das Recht, die gerichtliche Erneuerung oder Berichtigung der Grenze zu verlangen? Im Grenzkataster nicht (§ 853a, `some false`). Sonst ja (`some true`), wenn die Grenzzeichen so verletzt sind, dass sie ganz unkenntlich werden könnten (`verletzt`), oder die Grenzen wirklich unkennbar (`unkennbar`) oder streitig (`streitig`) sind (Kleene-`oder` der drei Wertungen); sind alle drei Anlässe verneint oder offen, sagt § 850 nichts (`none`). -/
def rechtAufErneuerung (imGrenzkataster : Bool) (verletzt unkennbar streitig : Wertung) : Option Bool :=
  if imGrenzkataster then some false
  else
    match oder (oder verletzt unkennbar) streitig with
    | ja => some true
    | _ => none

/-- **Befund (§ 850 Satz 1 mit § 853a):** Im Grenzkataster besteht das Recht nicht, was immer der Anlass ist. -/
theorem im_grenzkataster_kein_recht (v u s : Wertung) : rechtAufErneuerung true v u s = some false := rfl

/-- **Befund (§ 850 Satz 1):** Ist einer der drei Anlässe feststehend gegeben, hat jeder Nachbar das Recht. -/
theorem anlass_gibt_recht (v u s : Wertung) (h : v = ja ∨ u = ja ∨ s = ja) : rechtAufErneuerung false v u s = some true := by
  rcases h with h | h | h
  · subst h; cases u <;> cases s <;> rfl
  · subst h; cases v <;> cases s <;> rfl
  · subst h; cases v <;> cases u <;> rfl

/-- **Befund (§ 850 Satz 1, Annahme):** Ohne gegebenen Anlass sagt der Satz nichts (`none`), auch bei verneinten Anlässen. -/
theorem ohne_anlass_keine_aussage : rechtAufErneuerung false nein nein nein = none ∧ rechtAufErneuerung false offen nein nein = none := ⟨rfl, rfl⟩

/-- § 850 Satz 2: Kann trotz Ausbleibens des Geladenen die Grenze festgesetzt und vermarkt werden? Wenn die Nachbarn zu einer Verhandlung im Verfahren außer Streitsachen (`ausserstreit`) geladen sind (`geladen`) und das Bedeuten erteilt ist (`bedeutenErteilt`): `some true`; sonst sagt der Satz nichts (`none`). -/
def festsetzungTrotzAusbleiben (geladen ausserstreit bedeutenErteilt : Bool) : Option Bool :=
  if geladen && ausserstreit && bedeutenErteilt then some true else none

/-- **Befund (§ 850 Satz 2):** Mit ordnungsgemäßer Ladung und Bedeuten kann die Grenze trotz Ausbleibens festgesetzt und vermarkt werden. -/
theorem ladung_vollstaendig_festsetzung : festsetzungTrotzAusbleiben true true true = some true := rfl

/-- **Befund (§ 850 Satz 2, Annahme):** Fehlt die Ladung, das Verfahren außer Streitsachen oder das Bedeuten, sagt der Satz nichts. -/
theorem ohne_ladung_keine_aussage (a b : Bool) :
    festsetzungTrotzAusbleiben false a b = none ∧ festsetzungTrotzAusbleiben true false b = none ∧ festsetzungTrotzAusbleiben true a false = none := by
  cases a <;> cases b <;> simp [festsetzungTrotzAusbleiben]

/-! ## § 851 Absatz 1: Festsetzung der Grenze -/

/-- Wie die Grenze festgesetzt wird (§ 851 Absatz 1). -/
inductive Festsetzung where
  /-- Nach dem letzten ruhigen Besitzstand. -/
  | nachBesitzstand
  /-- Das Gericht verteilt die streitige Fläche nach billigem Ermessen. -/
  | billigesErmessen
  deriving DecidableEq, Repr

/-- § 851 Absatz 1: Wie wird die Grenze festgesetzt, wenn sie wirklich unkennbar geworden oder streitig ist (`unkennbarOderStreitig`)? Nach dem letzten ruhigen Besitzstand; lässt sich dieser nicht feststellen (`besitzstandFeststellbar`), nach billigem Ermessen. Ist die Voraussetzung nicht feststehend gegeben, sagt der Absatz nichts (`none`). -/
def festsetzung (unkennbarOderStreitig : Wertung) (besitzstandFeststellbar : Bool) : Option Festsetzung :=
  match unkennbarOderStreitig with
  | ja => if besitzstandFeststellbar then some .nachBesitzstand else some .billigesErmessen
  | _ => none

/-- **Befund (§ 851 Absatz 1 Satz 1):** Lässt sich der letzte ruhige Besitzstand feststellen, wird danach festgesetzt. -/
theorem besitzstand_zuerst : festsetzung ja true = some .nachBesitzstand := rfl

/-- **Befund (§ 851 Absatz 1 Satz 2):** Lässt er sich nicht feststellen, verteilt das Gericht die streitige Fläche nach billigem Ermessen. -/
theorem ohne_besitzstand_billiges_ermessen : festsetzung ja false = some .billigesErmessen := rfl

/-- **Befund (§ 851 Absatz 1, Annahme):** Sind die Grenzen nicht feststehend unkennbar oder streitig, sagt der Absatz nichts. -/
theorem ohne_unkennbarkeit_keine_festsetzung (b : Bool) : festsetzung nein b = none ∧ festsetzung offen b = none := by
  cases b <;> exact ⟨rfl, rfl⟩

/-! ## Spannung: Verfahrensart -/

/-- Die Lesarten zur Verfahrensart (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Verfahren außer Streitsachen. -/
  | wortlaut
  /-- RS0013882: Behauptet der Antragsteller eine bestimmte Grenze als richtig, ist es das streitige Verfahren. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Verfahrensart bei Grenzstreitigkeiten. -/
inductive Verfahrensart where
  /-- Verfahren außer Streitsachen (§ 850 Satz 2). -/
  | ausserstreit
  /-- Streitiges Verfahren (Klage). -/
  | streitig
  deriving DecidableEq, Repr

/-- Welches Verfahren gilt bei feststehend unkennbarer oder streitiger Grenze (`unkennbarOderStreitig`, Wertung wie bei `festsetzung`)? Wortlaut: das Verfahren außer Streitsachen. Rechtsprechung: das streitige Verfahren, wenn der Antragsteller eine bestimmte Grenze als richtig behauptet (`bestimmteGrenzeBehauptet`), sonst das Verfahren außer Streitsachen. Ist die Grenze nicht feststehend unkennbar oder streitig, sagen beide Lesarten nichts (`none`). -/
def verfahrensart (l : Lesart) (unkennbarOderStreitig : Wertung) (bestimmteGrenzeBehauptet : Bool) : Option Verfahrensart :=
  match unkennbarOderStreitig with
  | ja =>
    (match l with
     | .wortlaut => some .ausserstreit
     | .rechtsprechung => if bestimmteGrenzeBehauptet then some .streitig else some .ausserstreit)
  | _ => none

/-- **Befund (Spannung zu §§ 850, 851, Wortlaut):** Nach dem Wortlaut gilt bei unkennbarer oder streitiger Grenze immer das Verfahren außer Streitsachen. -/
theorem wortlaut_ausserstreit (b : Bool) : verfahrensart .wortlaut ja b = some .ausserstreit := rfl

/-- **Befund (Spannung zu §§ 850, 851, RS0013882):** Die Lesarten weichen genau dann ab, wenn die Grenze unkennbar oder streitig ist und der Antragsteller eine bestimmte Grenze behauptet. -/
theorem lesarten_verfahrensart_weichen_ab_gdw (u : Wertung) (b : Bool) :
    verfahrensart .wortlaut u b ≠ verfahrensart .rechtsprechung u b ↔ (u = ja ∧ b = true) := by
  cases u <;> cases b <;> simp [verfahrensart]

/-- Nicht-Leerheit: Alle Ausgänge der Rechtsprechungslesart und die abweichende Wortlautlesart. -/
theorem beispiel_verfahrensart :
    verfahrensart .rechtsprechung ja true = some .streitig ∧ verfahrensart .rechtsprechung ja false = some .ausserstreit ∧
    verfahrensart .wortlaut ja true = some .ausserstreit ∧ verfahrensart .rechtsprechung nein true = none ∧ verfahrensart .rechtsprechung offen true = none := by
  decide

/-! ## § 853: Kosten des Verfahrens -/

/-- § 853 Absatz 1 Satz 1: Anteil an den Kosten eines Nachbarn „nach Maß ihrer Grenzlinien“: Kosten mal eigene Grenzlinie durch alle Grenzlinien, abgerundet (Annahme: ganze Einheiten, bei Gesamtlänge 0 ist der Anteil 0). -/
def kostenanteil (kosten eigeneGrenzlinie alleGrenzlinien : Nat) : Nat :=
  kosten * eigeneGrenzlinie / alleGrenzlinien

/-- **Befund (§ 853 Absatz 1 Satz 1):** Der Kostenanteil eines Nachbarn ist nie höher als die Gesamtkosten, wenn seine Grenzlinie nicht länger ist als alle Grenzlinien zusammen. -/
theorem kostenanteil_hoechstens_kosten (k e g : Nat) (h : e ≤ g) : kostenanteil k e g ≤ k := by
  unfold kostenanteil
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm g k]
  exact Nat.mul_le_mul_left k h

/-- **Befund (§ 853 Absatz 1 Satz 1):** Bildet die Grenzlinie eines Nachbarn alle Grenzlinien, trägt er die ganzen Kosten. -/
theorem ganze_grenzlinie_ganze_kosten (k g : Nat) (h : 0 < g) : kostenanteil k g g = k := by
  unfold kostenanteil
  exact Nat.mul_div_cancel k h

/-- Wer die Kosten trägt (§ 853 Absatz 1). -/
inductive Kostentragung where
  /-- Beide Nachbarn nach Maß ihrer Grenzlinien (Satz 1). -/
  | nachGrenzlinien
  /-- Der Antragsteller trägt alle Kosten (Satz 2). -/
  | antragstellerAlles
  deriving DecidableEq, Repr

/-- § 853 Absatz 1: Wer trägt die Kosten des Verfahrens? `ergibtSichAusVerhandlung`: Es ergibt sich aus der Verhandlung, dass die Grenzerneuerung oder -berichtigung nicht notwendig war, weil die Grenze nicht bestritten (`nichtBestritten`) oder hinlänglich kenntlich (`hinlaenglichKenntlich`, Wertung) gewesen ist, oder weil die anderen Beteiligten zur außergerichtlichen Vermarkung bereit waren (`bereitZurVermarkung`). Ist einer dieser Gründe feststehend gegeben und ergibt sich das aus der Verhandlung, trägt der Antragsteller alle Kosten; sind alle Gründe feststehend verneint oder ergibt es sich nicht aus der Verhandlung, gilt Satz 1. Ist ein Grund offen und keiner gegeben, bleibt es offen (`none`). -/
def kostentragung (ergibtSichAusVerhandlung nichtBestritten bereitZurVermarkung : Bool) (hinlaenglichKenntlich : Wertung) : Option Kostentragung :=
  if ergibtSichAusVerhandlung then
    (match oder (oder (ofBool nichtBestritten) hinlaenglichKenntlich) (ofBool bereitZurVermarkung) with
     | ja => some .antragstellerAlles
     | nein => some .nachGrenzlinien
     | offen => none)
  else some .nachGrenzlinien

/-- **Befund (§ 853 Absatz 1 Satz 2):** War das Verfahren nach der Verhandlung nicht notwendig, weil die Grenze nicht bestritten war, trägt der Antragsteller alle Kosten (ebenso bei hinlänglich kenntlicher Grenze oder Bereitschaft zur Vermarkung). -/
theorem antragsteller_traegt_alles_bei_nicht_notwendig (w : Wertung) (b : Bool) :
    kostentragung true true b w = some .antragstellerAlles ∧ kostentragung true false true nein = some .antragstellerAlles ∧
    kostentragung true false false ja = some .antragstellerAlles := by
  cases w <;> cases b <;> exact ⟨rfl, rfl, rfl⟩

/-- **Befund (§ 853 Absatz 1 Satz 2, Wertungsregel):** Ist die Grenze nicht bestritten und nicht feststehend hinlänglich kenntlich und die Bereitschaft offen, sagt der Absatz nichts; ein feststehender Grund entscheidet. -/
theorem nicht_notwendig_offen_bleibt_offen : kostentragung true false false offen = none ∧ kostentragung true false false nein = some .nachGrenzlinien := ⟨rfl, rfl⟩

/-- **Befund (§ 853 Absatz 1 Satz 1):** Ergibt sich nicht aus der Verhandlung, dass das Verfahren nicht notwendig war, tragen die Nachbarn die Kosten nach Maß ihrer Grenzlinien. -/
theorem regel_nach_grenzlinien (n b : Bool) (w : Wertung) : kostentragung false n b w = some .nachGrenzlinien := rfl

/-- § 853 Absatz 2: Kann das Gericht die Kosten ganz oder teilweise der Partei auferlegen, die den Streit veranlasst hat? Wenn das Verfahren durch Störung des ruhigen Besitzes veranlasst wurde: `some true`; sonst sagt der Absatz nichts (`none`). -/
def kannKostenAuferlegen (durchStoerungVeranlasst : Bool) : Option Bool :=
  if durchStoerungVeranlasst then some true else none

/-- **Befund (§ 853 Absatz 2):** Bei Veranlassung durch Störung des ruhigen Besitzes kann das Gericht die Kosten der Partei auferlegen, die den Streit veranlasst hat. -/
theorem stoerung_gericht_kann_auferlegen : kannKostenAuferlegen true = some true ∧ kannKostenAuferlegen false = none := ⟨rfl, rfl⟩

end AustrianLawLean.ABGB.GrenzverfahrenGrenzzeichen
