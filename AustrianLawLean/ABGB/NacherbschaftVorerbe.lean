import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-!
# Nacherbschaft: Einsetzung, Überrest, Umdeutung, Zeitgenossen und Rechte des Vorerben (§§ 608 bis 613 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Zehntes Hauptstück (Ersatz- und Nacherbschaft): § 608 (`NOR40172873`, „Nacherbschaft“), § 609 (`NOR40172874`, „Nacherbschaft auf den Überrest“), § 610 (`NOR40172875`, „Umdeutung von Testieranordnungen“), § 611 (`NOR40172876`, „Nacherbschaft bei Zeitgenossen“), § 612 (`NOR40172877`, „Einschränkung der Nacherbschaft“), § 613 (`NOR40172878`, „Rechte des Vorerben“). Die Ersatzerbschaft (§§ 604 bis 607) steht in `ABGB.ErsatzerbschaftRegeln` (dort die Zweifelsregel), Auslegung und Erlöschen (§§ 614 bis 617) in `ABGB.NacherbschaftAuslegungErloeschen`, das Nachvermächtnis (§ 652) in `ABGB.VermaechtnisGattungWahl`. Der Fruchtgenuss (§§ 509 ff) wird nur genannt.

Zitate:
* **§ 608 ABGB:** „(1) Der letztwillig Verfügende kann einen Erben so einsetzen, dass dieser erst nach einem anderen Erben erbt. Der Nacherbe ist im Zweifel auch Ersatzerbe. (2) Hat der Verstorbene nichts anderes verfügt, so tritt der Nacherbfall mit dem Tod des Vorerben ein.“
* **§ 609 ABGB:** „Eine Nacherbschaft auf den Überrest liegt vor, wenn der Nacherbe nach dem Willen des Verstorbenen nur das erhalten soll, was beim Ableben des Vorerben noch übrig ist.“
* **§ 610 ABGB:** „(1) Hat der letztwillig Verfügende dem Erben verboten oder zugunsten einer bestimmten Person geboten, über die Verlassenschaft zu testieren, so ist dies im Zweifel in eine Nacherbschaft auf den Überrest umzudeuten, und zwar im Fall des Verbots zugunsten der gesetzlichen Erben, im Fall des Gebots zugunsten der bestimmten Person. (2) Das Verbot, eine Sache zu veräußern, schließt im Zweifel das Recht, darüber letztwillig zu verfügen, nicht aus.“
* **§ 611 ABGB:** „Wenn die Nacherben Zeitgenossen des letztwillig Verfügenden sind, kann er sie ohne zahlenmäßige Beschränkung als Nacherben einsetzen. Zeitgenossen sind natürliche Personen, die zum Zeitpunkt der Errichtung der Nacherbschaft bereits gezeugt (§ 22) oder geboren sind.“
* **§ 612 ABGB:** „Sind die Nacherben im Zeitpunkt der Errichtung der letztwilligen Verfügung noch keine Zeitgenossen des Verfügenden, so ist die Nacherbschaft bei Geld und anderen beweglichen Sachen auf zwei Nacherbfälle, bei unbeweglichen Sachen auf einen Nacherbfall beschränkt.“
* **§ 613 ABGB:** „(1) Bis zum Eintritt der Nacherbschaft kommt dem eingesetzten Vorerben das eingeschränkte Eigentumsrecht mit den Rechten und Verbindlichkeiten eines Fruchtnießers zu. (2) Verfügungen über Sachen der von der Nacherbschaft erfassten Verlassenschaft sind mit der Zustimmung des Nacherben zulässig, sonst nur zur Erfüllung von Verbindlichkeiten der Verlassenschaft, zur Vermeidung von Schäden an derselben oder soweit sie im Rahmen der ordentlichen Verwaltung erfolgen. (3) Erlangt der Vorerbe durch die Verfügung über eine Sache der von der Nacherbschaft erfassten Verlassenschaft Geld oder eine andere Sache, so wird diese Ersatzsache im Zweifel Teil der Verlassenschaft. (4) Ist jedoch die angeordnete Nacherbschaft eine solche auf den Überrest, so kann der Vorerbe wie jeder Eigentümer über Sachen der Verlassenschaft unter Lebenden verfügen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 608 (80 Treffer), § 612 (12 Treffer) und § 613 (95 Treffer): je die ersten zehn gelesen; § 609 (1 Treffer), § 610 (8 Treffer) und § 611 (1 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 613, OGH RS0012549** (`ECLI:AT:OGH0002:1986:RS0012549`, 17 Entscheidungen, zuletzt 2026): »Dem Vorerben kommt nur ein eingeschränktes Eigentumsrecht mit den Rechten und Verbindlichkeiten eines Fruchtnießers zu. […] immer ist davon auszugehen, dass der Vorerbe nicht mehr frei über die Liegenschaft verfügen kann.« **RS0012535** (`ECLI:AT:OGH0002:1978:RS0012535`, 10 Entscheidungen, zuletzt 2022): »Bei einer Substitution auf den Überrest hingegen ist der Vorerbe von allen aus der Stellung eines Fruchtnießers sich ergebenden Beschränkungen seines Erbrecht befreit.« Das Modell führt es als Verfügungsbefugnis (`ueberrest_nie_strenger`).
* **§ 613, OGH RS0012564** (`ECLI:AT:OGH0002:1992:RS0012564`, 10 Entscheidungen, zuletzt 2026): »Der Nacherbe ist - wie der Vorerbe - Erbe und damit Gesamtrechtsnachfolger des Erblassers, nicht aber des Vorerben.« **RS0116351** (`ECLI:AT:OGH0002:2002:RS0116351`): »Zusammen haben Vorerbe und Nacherbe die Rechte eines freien (Voll-)Eigentümers.« **RS0012536** (`ECLI:AT:OGH0002:1974:RS0012536`, zuletzt 2024): Auch bei einer Substitution auf den Überrest erlange der Nacherbe schon mit dem (Vor-)Erbfall ein veräußerliches und vererbliches Anwartschaftsrecht. Nicht modelliert.
* **§ 613, OGH RS0133655** (`ECLI:AT:OGH0002:2021:RS0133655`, 2Ob165/20h, 2Ob136/24z, 2024): Der Nacherbe habe in der Verlassenschaftsabhandlung vor dem Nacherbfall Parteistellung, soweit zur Wahrung und Sicherung seiner Rechte erforderlich. **RS0007905**, **RS0007939**: Erbserklärung und Einantwortung bei Nacherbschaft. **RS0012558**: Pflichtteilsansprüche seien Nachlassschulden und nur gegen den Vorerben geltend zu machen. **RS0012541**: Der Vorerbe sei zur Vertretung des durch die Nacherbschaft erfassten Vermögens berufen. **RS0010431**, **RS0012539**, **RS0083797**: zeitlich beschränktes Eigentum, Besitznachfolgerecht, Grundbuch. Gelesen, nicht modelliert (Verfahren, Grundbuch).
* **§ 610, OGH RS0012351** (`ECLI:AT:OGH0002:1988:RS0012351`, 1988): »Ein Testiergebot ist ungültig; gemäß dem sinngemäß anzuwendenden § 610 ABGB ist es aber in eine fideikommissarische Substitution zugunsten der zu bedenkenden Personen umzudeuten.« **RS0120034** (`ECLI:AT:OGH0002:2005:RS0120034`): Eine Auflage, mit der außerhalb einer fideikommissarischen Substitution eine Nacherbschaft angeordnet werde, sei wegen Eingriffs in die Testierfreiheit des Vorerben ungültig. **RS0012542** (`ECLI:AT:OGH0002:1973:RS0012542`): Habe der Erblasser den eingesetzten Erben eine Verfügung über das Nachlassvermögen unter Lebenden und von Todes wegen mit Ausnahme zugunsten ihrer Nachkommen untersagt, liege eine stillschweigende Nacherbfolge nach § 610 zugunsten der Kinder der Testamentserben vor. **RS0010780**: Ein Belastungs- und Veräußerungsverbot hindere nicht die erst mit dem Tod wirksam werdende Eigentumsübertragung (zu § 610 Abs 2: gelesen, nicht modelliert). **RS0005997**: Strittige Einordnung als Nacherbschaft, Nachvermächtnis oder unverbindlicher Wunsch nur auf dem Rechtsweg.
* **§ 612, OGH RS0012543** (`ECLI:AT:OGH0002:1965:RS0012543`, 1965): »Sind Zeitgenossen des Erblassers und solche Personen, die es nicht sind, vermischt berufen, so sind die Zeitgenossen nicht etwa als ein Grad, sondern sie sind im Sinne des § 611 ABGB überhaupt nicht als Grad zu zählen.« **RS0012544** (`ECLI:AT:OGH0002:1982:RS0012544`, 1982): »Unter ‚Grad‘ im Sinne des § 612 ABGB ist nur ein Nacherbe zu verstehen, weil der Institut nicht als erster Grad gilt; den Instituten mitgerechnet, kommt es bei unbeweglichen Gütern zu zwei Erbfolgefällen.« **RS0012546** (`ECLI:AT:OGH0002:1933:RS0012546`): Eine im Testament begründete Stiftung könne nicht als Zeitgenossin angesehen werden; die Beschränkung für unbewegliches Vermögen gelte auch, wenn an dessen Stelle ein Kapital tritt. **RS0041403** (`ECLI:AT:OGH0002:1995:RS0041403`): Noch nicht Gezeugte als unmittelbare Erben würden durch ihre Geburt bedingt berufen, soweit nach § 612 zulässig. **RS0041417**, **RS0041420**: Substitutions- oder Posteritätskurator (nicht modelliert). **RS0115508**, **RS0125304**: Fruchtgenuss als Grunddienstbarkeit, zeitliche Beschränkung nach den Wertungen des § 612 (siehe `ABGB.Dienstbarkeiten`).
* **§ 608, OGH RS0012394** (`ECLI:AT:OGH0002:1960:RS0012394`, 11 Entscheidungen, zuletzt 2014): »Der Erblasser kann die Auswahl des Nacherben nicht dem Vorerben überlassen. Tut er es dennoch, dann liegt in dieser Verfügung nur eine Auflage.« **RS0012532**, **RS0012528**, **RS0012536**, **RS0108326** (Legat über eine Liegenschaft unter Substitution auf den Überrest: Vermächtnis einer fremden Sache, siehe `ABGB.VermaechtnisFremdeSacheSchuld`): gelesen.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 608 Abs 1 Satz 2 „im Zweifel“: Der Wortlaut sagt nicht, was im Zweifel ist; das Modell führt die Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (ein feststehender Wille geht vor).
* § 608 Abs 2 „nichts anderes verfügt“: Der Wortlaut nennt keine anderen Zeitpunkte; das Modell nimmt den verfügten Zeitpunkt als Eingabe.
* § 609 „nach dem Willen des Verstorbenen“: Wie dieser Wille festgestellt wird, regelt § 614 (`ABGB.NacherbschaftAuslegungErloeschen`); das Modell nimmt ihn als Eingabe.
* § 610 Abs 1 „im Zweifel“ und „über die Verlassenschaft zu testieren“: Der Wortlaut nennt Verbote und Gebote, die die ganze Verlassenschaft betreffen; ob auch Teile gemeint sind, sagt er nicht.
* § 610 Abs 1 „zugunsten einer bestimmten Person“: Der Wortlaut erfasst das Gebot nur, wenn es zugunsten einer bestimmten Person ergeht; ein Gebot ohne bestimmte Person nennt er nicht (das Modell gibt dafür keine Aussage; RS0012351 deutet ein Testiergebot sinngemäß in eine Substitution »zugunsten der zu bedenkenden Personen« um, der Rechtssatz sagt nicht, ob darüber hinaus etwas verlangt wird).
* § 609 „nach dem Willen des Verstorbenen nur das erhalten soll, was beim Ableben des Vorerben noch übrig ist“: § 609 definiert die Nacherbschaft auf den Überrest; das Modell führt die Art der Nacherbschaft als Eingabe (voll oder Überrest) und prüft den Tatbestand nicht; der Wille wird nach § 614 festgestellt.
* § 611 gegen § 612 „Zeitpunkt“: § 611 spricht vom „Zeitpunkt der Errichtung der Nacherbschaft“, § 612 vom „Zeitpunkt der Errichtung der letztwilligen Verfügung“; ob beide Zeitpunkte dasselbe meinen, sagt der Wortlaut nicht. Das Modell nimmt beide als denselben Zeitpunkt.
* § 611 „bereits gezeugt (§ 22) oder geboren“: Der Wortlaut sagt nicht, ob der Tag der Zeugung oder der Errichtung selbst zählt; das Modell führt den Tag der Zeugung und den der Errichtung als Zahlen und zählt Gleichheit als Zeitgenossenschaft.
* § 612 „Nacherbfälle“: RS0012544 spricht noch von „Grad“ und „Erbfolgefällen“ und zählt den Instituten (Erstberufenen) mit; das Modell zählt nur die Nacherben, die keine Zeitgenossen sind, und folgt damit RS0012543 und RS0012544.
* § 612 „Geld und anderen beweglichen Sachen“ gegen „unbeweglichen Sachen“: Der Wortlaut sagt nichts über Ersatzsachen; RS0012546 hält Kapital an Stelle unbeweglichen Vermögens in der Grenze für unbewegliche Sachen. Das Modell führt es als eigenen Fall (Gut612).
* § 613 Abs 2 „Verfügungen“: Der Wortlaut spricht von Verfügungen allgemein, Abs 4 für den Überrest ausdrücklich von Verfügungen „unter Lebenden“. Ob Abs 4 auch Verfügungen von Todes wegen erlaubt, sagt der Wortlaut nicht. Das Modell gibt für eine Verfügung von Todes wegen bei der Nacherbschaft auf den Überrest, die weder Zustimmung noch einen Zweck des Abs 2 hat, keine Aussage (`none`); bei der vollen Nacherbschaft sind nach Abs 2 („sonst nur“) nur Zustimmung und die drei Zwecke zulässig.
* § 613 Abs 1 „das eingeschränkte Eigentumsrecht mit den Rechten und Verbindlichkeiten eines Fruchtnießers“: Das Modell bildet nur ab, wie weit Verfügungen des Vorerben reichen (Abs 2, 4); die Rechte und Verbindlichkeiten eines Fruchtnießers im Einzelnen (§§ 509 ff, auch RS0012549) sind nicht modelliert.
* § 613 Abs 3 „im Zweifel“: wie bei § 608 Abs 1.
* § 613 Abs 2 „ordentliche Verwaltung“, „Schäden“: unbestimmte Begriffe; das Modell nimmt den Zweck als Eingabe.

## Befunde

* **§ 608: Der Nacherbfall tritt mit dem Tod des Vorerben ein, wenn der Verstorbene nichts anderes verfügt hat (`nacherbfall_ist_tod_im_zweifel`, `nacherbfall_verfuegt_geht_vor`); der Nacherbe ist im Zweifel auch Ersatzerbe (`nacherbe_im_zweifel_ersatzerbe`).**
* **§ 610: Ein Testierverbot wird im Zweifel in eine Nacherbschaft auf den Überrest zugunsten der gesetzlichen Erben umgedeutet, ein Testiergebot zugunsten einer bestimmten Person in eine zugunsten dieser Person (`umdeutung610_im_zweifel`, `umdeutung610_nur_im_zweifel`); ein Gebot ohne bestimmte Person erfasst der Wortlaut nicht (`gebot_ohne_person_keine_aussage`); ein Veräußerungsverbot schließt das Testieren im Zweifel nicht aus (`veraeusserungsverbot_schliesst_testieren_nicht_aus`).**
* **§§ 611, 612: Zeitgenossen können unbeschränkt eingesetzt werden (`zeitgenossen_unbeschraenkt`); sind die Nacherben keine Zeitgenossen, sind zwei Nacherbfälle bei beweglichen Sachen und einer bei unbeweglichen Sachen zulässig (`beweglich_zwei_grade`, `unbeweglich_ein_grad`); Zeitgenossen zählen dabei nicht (`zeitgenossen_zaehlen_nicht`); der Tag der Errichtung selbst zählt als Zeitgenossenschaft (`zeitgenosse_grenze`).**
* **§ 613: Der Vorerbe darf über Sachen der Verlassenschaft nur mit Zustimmung des Nacherben oder zu den genannten Zwecken verfügen (`voll_nur_mit_zustimmung_oder_zweck`, `zustimmung_genuegt`); bei einer Nacherbschaft auf den Überrest darf er unter Lebenden wie jeder Eigentümer verfügen (`ueberrest_unter_lebenden_frei`), für Verfügungen von Todes wegen ohne Zustimmung und Zweck trifft § 613 dort keine Aussage (`ueberrest_von_todes_wegen_keine_aussage`); der Überrest ist nie strenger als die volle Nacherbschaft (`ueberrest_nie_strenger`), aber er ist großzügiger (`ueberrest_grosszuegiger`); die Ersatzsache wird im Zweifel Teil der Verlassenschaft (`ersatzsache_im_zweifel_nachlass`).**

**Annahmen:** (1) Zeitpunkte sind ganze Zahlen (Tage); die Personen der Kette der Nacherben werden nur als „Zeitgenosse oder nicht“ geführt. (2) Zweck und Zustimmung bei Verfügungen des Vorerben, der verfügte Zeitpunkt des Nacherbfalls und der Wille des Verstorbenen sind Tatsachen und Eingaben ohne Voreinstellung. (3) „Im Zweifel“ folgt der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln`; der Wille wird dort immer auf die Rechtsfolge bezogen, die die Funktion mit `true` ausweist (hier: der Nacherbe ist auch Ersatzerbe, das Testieren trotz Veräußerungsverbot ist erlaubt, die Ersatzsache wird Teil der Verlassenschaft, es wird auf den Überrest umgedeutet). (4) Eine Nacherbschaft ist „voll“ (volle fideikommissarische Substitution) oder „auf den Überrest“. (5) Die Zahl der Nacherbfälle wird als Zahl der Nacherben gezählt, die keine Zeitgenossen sind.

## Nicht modelliert

* § 608 Abs 1 Satz 1: Die Ermächtigung, einen Erben so einzusetzen, dass er erst nach einem anderen erbt, ist die Begriffsbestimmung der Nacherbschaft; das Modell führt die Nacherbschaft als gegeben. § 608: Die Rechtsstellung des Nacherben im Verlassenschaftsverfahren (RS0133655, RS0007905, RS0007939), Gesamtrechtsnachfolge (RS0012564), Anwartschaftsrecht (RS0012536).
* § 609: Der Tatbestand der Nacherbschaft auf den Überrest („nach dem Willen des Verstorbenen nur das erhalten soll, was beim Ableben des Vorerben noch übrig ist“) ist eine Begriffsbestimmung; das Modell führt die Art der Nacherbschaft als Eingabe (Nacherbschaft auf den Überrest) und prüft den Willen nicht, seine Feststellung im Einzelfall ist § 614.
* § 610: Umdeutung bei Teilverboten, das Gebot ohne bestimmte Person über den Wortlaut hinaus (RS0012351), Veräußerungsverbote und Verbücherung (RS0010780).
* § 611: Die Zeitgenossenschaft juristischer Personen (RS0012546 zur Stiftung: nur gelesen).
* § 612: Posteritätskurator, Geburt als Bedingung (RS0041403, RS0041417, RS0041420).
* § 613: Abs 1 (das eingeschränkte Eigentumsrecht mit den Rechten und Verbindlichkeiten eines Fruchtnießers, §§ 509 ff, RS0012549) im Einzelnen, Pflichtteilsansprüche (RS0012558), Vertretung (RS0012541), Grundbuch (RS0083797, RS0012539), Ersatzsachen im Einzelnen, Verfügungen von Todes wegen beim Überrest (Abs 4 schweigt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 608 bis 613 ABGB | `zeitgenosse_grenze`, `beweglich_zwei_grade`, `voll_nur_mit_zustimmung_oder_zweck`, `ueberrest_nie_strenger`

namespace AustrianLawLean.ABGB.NacherbschaftVorerbe

open AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-! ## Nacherbschaft und Nacherbfall (§ 608 ABGB) -/

/-- § 608 Abs 1 Satz 2: Der Nacherbe ist im Zweifel auch Ersatzerbe (`true`). `w` ist der Wille des Verstorbenen, dass der Nacherbe auch Ersatzerbe ist. -/
def nacherbeAuchErsatzerbe (w : WilleZweifel) : Bool := folgeImZweifel true w

/-- **Befund (§ 608 Abs 1):** Bei unklarem Willen ist der Nacherbe auch Ersatzerbe; ein ausdrücklicher Wille geht vor. -/
theorem nacherbe_im_zweifel_ersatzerbe :
    nacherbeAuchErsatzerbe .unklar = true ∧ nacherbeAuchErsatzerbe .gegenFolge = false ∧ nacherbeAuchErsatzerbe .fuerFolge = true := by
  decide

/-- § 608 Abs 2: Der Zeitpunkt des Nacherbfalls: der verfügte Zeitpunkt, sonst der Tod des Vorerben (Tage als Zahl). -/
def nacherbfall (verfuegt : Option Nat) (todVorerbe : Nat) : Nat :=
  match verfuegt with
  | some t => t
  | none => todVorerbe

/-- **Befund (§ 608 Abs 2):** Ohne andere Verfügung tritt der Nacherbfall mit dem Tod des Vorerben ein. -/
theorem nacherbfall_ist_tod_im_zweifel (tod : Nat) : nacherbfall none tod = tod := rfl

/-- **Befund (§ 608 Abs 2):** Ein verfügter Zeitpunkt geht vor, auch wenn er mit dem Tod des Vorerben nicht zusammenfällt. -/
theorem nacherbfall_verfuegt_geht_vor (t tod : Nat) : nacherbfall (some t) tod = t := rfl

/-! ## Überrest und Umdeutung (§§ 609, 610 ABGB) -/

/-- Art der Nacherbschaft (§ 609). -/
inductive Nacherbschaft where
  /-- Volle Nacherbschaft (fideikommissarische Substitution): der Vorerbe ist wie ein Fruchtnießer beschränkt. -/
  | voll
  /-- Nacherbschaft auf den Überrest: Der Nacherbe erhält nur, was beim Ableben des Vorerben übrig ist. -/
  | ueberrest
  deriving DecidableEq, Repr

/-- Anordnungen über das Testieren (§ 610 Abs 1). -/
inductive Testieranordnung where
  /-- Der Erbe darf über die Verlassenschaft nicht testieren. -/
  | testierverbot
  /-- Der Erbe muss testieren; `bestimmtePerson`: zugunsten einer bestimmten Person (Wortlaut des Abs 1). -/
  | testiergebot (bestimmtePerson : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis einer Umdeutung (§ 610 Abs 1). -/
inductive Umdeutung where
  /-- Nacherbschaft auf den Überrest zugunsten der gesetzlichen Erben (Fall des Verbots). -/
  | ueberrestFuerGesetzlicheErben
  /-- Nacherbschaft auf den Überrest zugunsten der bestimmten Person (Fall des Gebots). -/
  | ueberrestFuerBestimmtePerson
  /-- Keine Umdeutung, weil der Wille anders feststeht. -/
  | keineUmdeutung
  /-- § 610 Abs 1 trifft keine Aussage (Gebot ohne bestimmte Person). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 610 Abs 1: Ein Testierverbot oder ein Testiergebot zugunsten einer bestimmten Person wird im Zweifel in eine Nacherbschaft auf den Überrest umgedeutet
    (`true`; `w` ist der Wille, dass umgedeutet wird). Ein Gebot ohne bestimmte Person nennt der Wortlaut nicht (`keineAussage`). -/
def umdeutung610 (a : Testieranordnung) (w : WilleZweifel) : Umdeutung :=
  match a with
  | .testiergebot false => .keineAussage
  | _ =>
    if folgeImZweifel true w then
      match a with
      | .testierverbot => .ueberrestFuerGesetzlicheErben
      | .testiergebot _ => .ueberrestFuerBestimmtePerson
    else .keineUmdeutung

/-- **Befund (§ 610 Abs 1):** Im Zweifel wird das Verbot zugunsten der gesetzlichen Erben, das Gebot zugunsten der bestimmten Person umgedeutet
    (OGH RS0012351, `ECLI:AT:OGH0002:1988:RS0012351`, für das Gebot). -/
theorem umdeutung610_im_zweifel :
    umdeutung610 .testierverbot .unklar = .ueberrestFuerGesetzlicheErben ∧
    umdeutung610 (.testiergebot true) .unklar = .ueberrestFuerBestimmtePerson := by
  decide

/-- **Befund (§ 610 Abs 1):** Eine Umdeutung findet nur im Zweifel statt: Ist der gegenteilige Wille erkennbar, bleibt sie aus. -/
theorem umdeutung610_nur_im_zweifel :
    umdeutung610 .testierverbot .gegenFolge = .keineUmdeutung ∧ umdeutung610 (.testiergebot true) .gegenFolge = .keineUmdeutung := by
  decide

/-- **Befund (§ 610 Abs 1):** Ein Testiergebot ohne bestimmte Person nennt der Wortlaut nicht: keine Aussage, was auch immer der Wille ist. -/
theorem gebot_ohne_person_keine_aussage (w : WilleZweifel) : umdeutung610 (.testiergebot false) w = .keineAussage := by
  cases w <;> rfl

/-- § 610 Abs 2: Das Verbot, eine Sache zu veräußern, schließt im Zweifel das Recht, letztwillig darüber zu verfügen, nicht aus. Ergebnis: Darf der
    Erbe letztwillig verfügen (`true`)? `w` ist der Wille, dass er es darf. -/
def darfTestierenTrotzVeraeusserungsverbot (w : WilleZweifel) : Bool := folgeImZweifel true w

/-- **Befund (§ 610 Abs 2):** Im Zweifel schließt das Veräußerungsverbot das Testieren nicht aus, ein gegenteiliger Wille schon. -/
theorem veraeusserungsverbot_schliesst_testieren_nicht_aus :
    darfTestierenTrotzVeraeusserungsverbot .unklar = true ∧ darfTestierenTrotzVeraeusserungsverbot .gegenFolge = false := by
  decide

/-! ## Zeitgenossen und Grenzen der Nacherbschaft (§§ 611, 612 ABGB) -/

/-- § 611: Zeitgenosse ist, wer zum Zeitpunkt der Errichtung bereits gezeugt oder geboren ist (Tage als Zahl, der Tag der Errichtung zählt). -/
def zeitgenosse (gezeugtAm errichtetAm : Nat) : Bool := gezeugtAm ≤ errichtetAm

/-- **Befund (§ 611):** Grenze beidseitig: Am Tag der Errichtung gezeugt: Zeitgenosse; einen Tag später: nicht. -/
theorem zeitgenosse_grenze :
    zeitgenosse 100 100 = true ∧ zeitgenosse 101 100 = false ∧ zeitgenosse 99 100 = true := by
  decide

/-- Art der von der Nacherbschaft erfassten Sachen (§ 612). -/
inductive Gut612 where
  /-- Geld und andere bewegliche Sachen. -/
  | beweglich
  /-- Unbewegliche Sachen. -/
  | unbeweglich
  /-- Kapital, das an die Stelle unbeweglichen Vermögens getreten ist (OGH RS0012546). -/
  | kapitalFuerUnbewegliches
  deriving DecidableEq, Repr

/-- § 612: Höchstzahl der Nacherbfälle, wenn die Nacherben keine Zeitgenossen sind. -/
def hoechstzahl612 : Gut612 → Nat
  | .beweglich => 2
  | .unbeweglich => 1
  | .kapitalFuerUnbewegliches => 1

/-- Zahl der zu zählenden Nacherbfälle: die Nacherben, die keine Zeitgenossen sind (`true` = Zeitgenosse; OGH RS0012543). -/
def grade612 (kette : List Bool) : Nat :=
  (kette.filter fun z => !z).length

/-- §§ 611, 612: Ist die Kette der Nacherben (in der Reihenfolge ihrer Berufung, `true` = Zeitgenosse) für die Art der Sache zulässig? -/
def zulaessig612 (kette : List Bool) (g : Gut612) : Bool :=
  decide (grade612 kette ≤ hoechstzahl612 g)

/-- **Befund (§ 611):** Eine Kette von Zeitgenossen ist unbeschränkt zulässig, gleich wie lang sie ist und welche Art von Sache betroffen ist. -/
theorem zeitgenossen_unbeschraenkt (n : Nat) (g : Gut612) : zulaessig612 (List.replicate n true) g = true := by
  have h : grade612 (List.replicate n true) = 0 := by
    induction n with
    | zero => rfl
    | succ k ih => simp [grade612, List.replicate_succ]
  simp [zulaessig612, h]

/-- **Befund (§ 612):** Bei beweglichen Sachen sind zwei Nacherbfälle zulässig, ein dritter nicht. -/
theorem beweglich_zwei_grade :
    zulaessig612 [false, false] .beweglich = true ∧ zulaessig612 [false, false, false] .beweglich = false := by
  decide

/-- **Befund (§ 612):** Bei unbeweglichen Sachen (auch bei Kapital an deren Stelle, RS0012546) ist ein Nacherbfall zulässig, ein zweiter nicht. -/
theorem unbeweglich_ein_grad :
    zulaessig612 [false] .unbeweglich = true ∧ zulaessig612 [false, false] .unbeweglich = false ∧
    zulaessig612 [false] .kapitalFuerUnbewegliches = true ∧ zulaessig612 [false, false] .kapitalFuerUnbewegliches = false := by
  decide

/-- **Rechtsprechung (OGH RS0012543, `ECLI:AT:OGH0002:1965:RS0012543`):** Sind Zeitgenossen und Personen, die es nicht sind, vermischt berufen, sind die
    Zeitgenossen überhaupt nicht als Grad zu zählen. -/
theorem zeitgenossen_zaehlen_nicht (k1 k2 : List Bool) :
    grade612 (k1 ++ true :: k2) = grade612 (k1 ++ k2) := by
  simp [grade612, List.filter_append]

/-- Nicht-Leerheit: Ein Zeitgenosse in der Mitte einer Kette verbraucht keinen der zwei Nacherbfälle bei beweglichen Sachen. -/
theorem gemischte_kette_beispiel :
    zulaessig612 [false, true, false] .beweglich = true ∧ zulaessig612 [false, true, false] .unbeweglich = false := by
  decide

/-! ## Rechte des Vorerben (§ 613 ABGB) -/

/-- Zweck einer Verfügung des Vorerben (§ 613 Abs 2). Die Einordnung („ordentliche Verwaltung“, „Schäden“ sind unbestimmte Rechtsbegriffe) ist Eingabe des Aufrufers; `sonstiger` heißt: keiner der drei Zwecke steht fest. Das Modell hat dafür keinen eigenen Offen-Ausgang. -/
inductive Zweck613 where
  /-- Erfüllung von Verbindlichkeiten der Verlassenschaft. -/
  | verbindlichkeitErfuellen
  /-- Vermeidung von Schäden an der Verlassenschaft. -/
  | schadenVermeiden
  /-- Ordentliche Verwaltung. -/
  | ordentlicheVerwaltung
  /-- Ein anderer Zweck. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Eine Verfügung des Vorerben über eine Sache der von der Nacherbschaft erfassten Verlassenschaft. Keine Voreinstellungen. -/
structure Verfuegung613 where
  /-- Der Nacherbe stimmt zu. -/
  nacherbeStimmtZu : Bool
  /-- Der Zweck der Verfügung. -/
  zweck : Zweck613
  /-- Die Verfügung erfolgt unter Lebenden (Abs 4); sonst von Todes wegen. -/
  unterLebenden : Bool
  deriving DecidableEq, Repr

/-- § 613 Abs 2: Mit Zustimmung des Nacherben oder zu einem der drei genannten Zwecke. -/
def Verfuegung613.nachAbsatz2 (v : Verfuegung613) : Bool :=
  v.nacherbeStimmtZu || decide (v.zweck ≠ .sonstiger)

/-- § 613 Abs 2 und 4: Ist die Verfügung des Vorerben zulässig? Bei der vollen Nacherbschaft gilt Abs 2 („sonst nur“): zulässig nur mit Zustimmung oder zu einem
    der drei Zwecke. Bei der Nacherbschaft auf den Überrest darf er unter Lebenden wie jeder Eigentümer verfügen (Abs 4); eine Verfügung von Todes wegen ist
    dort zulässig, wenn Abs 2 sie deckt, sonst trifft § 613 keine Aussage (`none`). -/
def zulaessigVerfuegung (art : Nacherbschaft) (v : Verfuegung613) : Option Bool :=
  match art with
  | .voll => some v.nachAbsatz2
  | .ueberrest => if v.unterLebenden || v.nachAbsatz2 then some true else none

/-- **Befund (§ 613 Abs 2):** Bei der vollen Nacherbschaft ist die Verfügung nur mit Zustimmung des Nacherben oder zu einem der drei Zwecke zulässig. -/
theorem voll_nur_mit_zustimmung_oder_zweck (v : Verfuegung613) :
    zulaessigVerfuegung .voll v = some true ↔ v.nacherbeStimmtZu = true ∨ v.zweck ≠ .sonstiger := by
  cases v with
  | mk a z u => cases a <;> cases z <;> simp [zulaessigVerfuegung, Verfuegung613.nachAbsatz2]

/-- **Befund (§ 613 Abs 2):** Die Zustimmung des Nacherben genügt für jeden Zweck. -/
theorem zustimmung_genuegt (art : Nacherbschaft) (z : Zweck613) (u : Bool) :
    zulaessigVerfuegung art ⟨true, z, u⟩ = some true := by
  cases art <;> simp [zulaessigVerfuegung, Verfuegung613.nachAbsatz2]

/-- **Befund (§ 613 Abs 4):** Bei der Nacherbschaft auf den Überrest darf der Vorerbe unter Lebenden wie jeder Eigentümer verfügen, auch ohne Zustimmung und
    ohne die Zwecke des Abs 2. -/
theorem ueberrest_unter_lebenden_frei (a : Bool) (z : Zweck613) :
    zulaessigVerfuegung .ueberrest ⟨a, z, true⟩ = some true := by
  simp [zulaessigVerfuegung]

/-- **Befund (§ 613 Abs 4 gegen Abs 2):** Bei der Nacherbschaft auf den Überrest trifft § 613 für eine Verfügung von Todes wegen ohne Zustimmung und ohne
    einen der Zwecke des Abs 2 keine Aussage. -/
theorem ueberrest_von_todes_wegen_keine_aussage :
    zulaessigVerfuegung .ueberrest ⟨false, .sonstiger, false⟩ = none := by
  decide

/-- **Rechtsprechung (OGH RS0012535, `ECLI:AT:OGH0002:1978:RS0012535`):** Beim Überrest ist der Vorerbe von den Beschränkungen des Fruchtnießers befreit: Was
    bei der vollen Nacherbschaft zulässig ist, ist es auch beim Überrest. -/
theorem ueberrest_nie_strenger (v : Verfuegung613) (h : zulaessigVerfuegung .voll v = some true) :
    zulaessigVerfuegung .ueberrest v = some true := by
  have h' : v.nachAbsatz2 = true := by simpa [zulaessigVerfuegung] using h
  simp [zulaessigVerfuegung, h']

/-- Der Überrest ist großzügiger: Es gibt eine Verfügung, die dort zulässig, bei der vollen Nacherbschaft aber unzulässig ist. -/
theorem ueberrest_grosszuegiger :
    zulaessigVerfuegung .ueberrest ⟨false, .sonstiger, true⟩ = some true ∧ zulaessigVerfuegung .voll ⟨false, .sonstiger, true⟩ = some false := by
  decide

/-- Nicht-Leerheit: die vier Zwecke bei der vollen Nacherbschaft ohne Zustimmung (Grenze beidseitig: nur der sonstige Zweck ist unzulässig); beim Überrest
    ohne Zweck und von Todes wegen keine Aussage. -/
theorem zweck613_beispiele :
    zulaessigVerfuegung .voll ⟨false, .verbindlichkeitErfuellen, false⟩ = some true ∧
    zulaessigVerfuegung .voll ⟨false, .schadenVermeiden, false⟩ = some true ∧
    zulaessigVerfuegung .voll ⟨false, .ordentlicheVerwaltung, false⟩ = some true ∧
    zulaessigVerfuegung .voll ⟨false, .sonstiger, false⟩ = some false ∧
    zulaessigVerfuegung .ueberrest ⟨false, .schadenVermeiden, false⟩ = some true ∧
    zulaessigVerfuegung .ueberrest ⟨false, .sonstiger, false⟩ = none := by
  decide

/-- § 613 Abs 3: Die Ersatzsache wird im Zweifel Teil der Verlassenschaft (`true`). `w` ist der Wille, dass sie Teil der Verlassenschaft wird. -/
def ersatzsacheTeilDerVerlassenschaft (w : WilleZweifel) : Bool := folgeImZweifel true w

/-- **Befund (§ 613 Abs 3):** Im Zweifel wird die Ersatzsache Teil der Verlassenschaft; ein gegenteiliger Wille geht vor. -/
theorem ersatzsache_im_zweifel_nachlass :
    ersatzsacheTeilDerVerlassenschaft .unklar = true ∧ ersatzsacheTeilDerVerlassenschaft .gegenFolge = false := by
  decide

end AustrianLawLean.ABGB.NacherbschaftVorerbe
