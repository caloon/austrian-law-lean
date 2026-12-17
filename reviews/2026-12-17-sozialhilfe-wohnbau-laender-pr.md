Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten nach dem Standard der semantischen Prüfung.

# Review: Sozialhilfe (sechs Länder) und Wohnbauförderung (vier Länder), Module und Fragen

Prüfgegenstand: `BgldSHG/Ersatz`, `NOeSHAG/Ersatz`, `SbgSHG/Ersatz`, `TMSG/Anspruch`, `TMSG/Leistungen`, `OoeSHG/Anspruch`,
`KtnSHG/Anspruch`, `KtnSHG/Lebensunterhalt`, `TirWFG/Foerderungswerber`, `KtnWBFG/Foerderungswerber`,
`VbgWBFG/Foerderungswerber`, `SbgWFG/Foerderungswerber` und die Dateien `Fragen/SozialhilfeLaender`, `Fragen/SozialhilfeLaender3`,
`Fragen/WohnbaufoerderungVier` (alle unter `AustrianLawLean/`).

Quellen: die Gesetzestexte (RIS, Fassung 14./15. 12. 2026, als Textdateien) und die Dateiköpfe. Kein Netz, kein Build, kein RIS-Abruf. Die
Aussagen zu Rechtssätzen (VwGH Ra 2017/01/0013) konnte ich nicht gegen einen Zwischenspeicher prüfen, er enthält den Text nicht.

Verfahrenshinweis: Ich habe die früheren Reviews zu diesen Gesetzen nicht gelesen. Bei einem Suchlauf nach der ECLI von Ra 2017/01/0013 im Repository
sind mir zwei Trefferzeilen aus `reviews/2026-12-15-wbf-vier-laender.md` angezeigt worden (Mietwohnung und das Zitat „soziale Leistung“). Beides hatte ich
vorher schon selbst am Code bzw. am Wortlaut gesehen (Fund 3.2 und 4.6); mehr habe ich daraus nicht übernommen.

Gesamteindruck: Die Fristen- und Grenzfälle sind überwiegend sauber (Operatoren, beidseitige Sätze, „feststehend schlägt offen“ wird eingehalten, keine
stillen Bool-Defaults, Wertungen meist als `Wertung`). Die Funde betreffen vor allem (a) eine verdrehte Richtung in der Prosa, (b) Ergebnistypen, die mehr
sagen als der Text (Anspruch statt Befugnis, Begünstigung für Nicht-Natürliche), (c) Tatsachen-`Bool`s, hinter denen Wertungen oder Ermessen stehen,
(d) hart verdrahtete Lesarten, die der Kopf selbst als offen nennt, und (e) Fragen mit Antworten, die über die modellierten Annahmen hinausgehen.

## Klasse 1: Verdrehte Richtung

### 1.1 `KtnSHG/Lebensunterhalt.lean`: „steigt nie“ statt „sinkt nie“ (Prosa gegen Satz)

* Dateikopf, Befund „Mehr Personen, mehr Geld (`haushalt_steigt`)“: „Die Summe steigt nie, wenn eine erwachsene Person dazukommt.“
* Docstring `haushalt_steigt`: „Mehr erwachsene Personen im Haushalt: die Summe steigt nie.“ Docstring `zuschlag_steigt`: „Der Zuschlag … steigt mit der
  Zahl der Kinder nie.“
* Satz: `haushaltErwachsenPct n ≤ haushaltErwachsenPct (n + 1)`, `alleinerziehendZuschlagPct k ≤ alleinerziehendZuschlagPct (k + 1)`.
* Richtungstest: Die Sätze besagen, dass die Summe beim Hinzukommen einer Person **nie sinkt** (schwach monoton, Beispiel 70 ≤ 140 ≤ 185). Der Text sagt
  das Gegenteil („steigt nie“ hieße „bleibt gleich oder fällt“). Der Befundtitel („mehr Geld“) und der Name stimmen, die Begründungssätze nicht.
  Vorschlag: „sinkt nie“ bzw. „fällt nie“.

## Klasse 2: Direkte Widersprüche zwischen Text, Code und Prosa

### 2.1 `KtnWBFG/Foerderungswerber.lean`: „48 000,01 Euro nicht mehr zulässig“ widerspricht dem eigenen Ergebnis

* Befund „Die Grenze ist scharf auf den Cent (`einkommen_grenze_scharf`)“: „48 000,00 Euro noch zulässig, 48 000,01 Euro nicht mehr“; Docstring des Satzes
  ebenso („zulässig bis 48 000,00 Euro, nicht mehr ab 48 000,01 Euro“).
* Der Satz beweist `kuerzungProzent (hoechstEinkommenCent 1) 4800001 = some 25`, und `Fragen/WohnbaufoerderungVier.frage_ktn_cent` antwortet
  ausdrücklich „Ja, mit einer Kürzung von 25 %“ (§ 5a Abs 1: „stellt dies keinen Versagungsgrund … dar“).
* Gegenbeispiel: `ausgang .eigentum beispielPersonCentUeber = .gefoerdert 25`. Wer den Befund liest, versteht „48 000,01 Euro: keine Förderung“. Richtig ist: Die
  Grenze des § 5 Z 21 lit e ist scharf, die Rechtsfolge ändert sich dort von „ungekürzt“ auf „um 25 % gekürzt“. Der Befund und der Docstring müssen das
  sagen (und gelten nur für Eigentum und Ersterwerb, nicht für die Sanierung).

### 2.2 `KtnSHG/Anspruch.lean`: `anspruch` nennt eine Befugnis „Anspruch“

* Wortlaut § 6 Abs 7: „Im Einzelfall dürfen abweichend von Abs. 3 oder 4 Leistungen … erbracht werden, wenn dies … geboten erscheint.“ Abs 8: Leistungen nach
  Abs 7 „im Wege der Privatwirtschaftsverwaltung zuzuerkennen“.
* Code: `anspruch` liefert für `.fremd` bzw. `.gleichstellbar` ohne fünf Jahre `ausnahme p`, also bei `haerteAusnahme = ja` das Ergebnis `ja`. Name und Docstring
  („der Anspruch“) sagen „Anspruch“; Satz `ausnahme_offen_bleibt` (`… haerteAusnahme := ja } = ja`) und `Fragen`-Texte folgen dem.
* Der Text gibt hier eine Möglichkeit (`dürfen`, Privatrecht), keinen Rechtsanspruch. Dass die Gleichstellung nach Abs 4 dagegen (zwingend geboten) einen
  Anspruch trägt, ist etwas anderes. Das Modell vermischt beides in einer `Wertung` mit dem Namen `anspruch`. `OoeSHG.Anspruch.form` trennt es richtig
  (`privatrechtlich`), `TMSG.Anspruch` führt Abs 3 als „kein Anspruch“. Vorschlag: eigener Ausgang (`darfGeleistetWerden`/privatrechtlich) für den Weg
  über Abs 7.

### 2.3 `TirWFG/Foerderungswerber.lean`: Begünstigung gilt im Code für alle Werber, im Gesetz nur für natürliche Personen

* Wortlaut § 18 Abs 1: „Natürlichen Personen wird eine Förderung für die von ihnen selbst zu benützende Wohnung nur gewährt, wenn sie … begünstigte Personen sind.“
* Code `ergebnis`: Nach `feststehendAusgeschlossen` wird `f.beguenstigt` für jeden `Werber` ausgewertet, auch für `.sonstiger` (Gemeinde, Bauvereinigung,
  Körperschaft). Gegenbeispiel: `{ beispielEigenheim with werber := .sonstiger, beguenstigt := .offen }` ergibt `.offen`, `beguenstigt := .nein` ergibt `.nein`,
  obwohl § 18 Abs 1 für sie nichts verlangt. `VbgWBFG.ergebnis` macht es richtig (`.anderer, _ => .ja`).
* Folge: Der Ausgang `ja` für sonstige Werber ist unerreichbar, wenn die Wertung nicht entschieden ist.

## Klasse 3: Überzogene Behauptungen, Lesarten im Code entschieden, Tatsachen-Bool statt Wertung

### 3.1 `TirWFG/Foerderungswerber.lean`: `Eigenheim` und „verdichtete Bauweise“ als Gegensätze verdrahtet

* § 7: Satz 1 verlangt Eigenmittel für „Wohnhäuser und … Wohnungen in verdichteter Bauweise“, Satz 2 nimmt „Eigenheime“ aus. § 17 Abs 2 lit d Z 1 kennt aber
  „Eigenheime in verdichteter Bauweise“. Für diese Überschneidung sagt § 7 nichts Eindeutiges.
* Code: `Vorhaben.eigenheim` und `.verdichteteWohnung` schließen sich aus; `eigenmittelNoetig` entscheidet damit still, dass ein Eigenheim in verdichteter
  Bauweise keine Eigenmittel braucht. Der Kopf nennt das nicht als Lesart.
  Nach der Regel zu offenen Lesarten: Eingabe mit `.offen` oder ein Satz, der den Unterschied zeigt.
* Ebenso `Wohnheim`: § 7 Satz 1 nennt nur die Errichtung. Das Modell behandelt den Ersterwerb eines Wohnheims über `istErrichtungOderErsterwerb = true` als
  Errichtung und verlangt dort Eigenmittel. Das ist im Kopf (Nicht modelliert) offen genannt, aber die Funktion liefert trotzdem ein festes `true`, wo der Text
  schweigt. Dort wäre `none`/`offen` ehrlicher.

### 3.2 `VbgWBFG/Foerderungswerber.lean`: Lesart zu § 4 Abs 2 Satz 2 hart verdrahtet

* Wortlaut: „Dies gilt nicht für Förderungen zur Errichtung und zum Ersterwerb von Mietwohnungen.“ Bezug: ganzer Abs 2 (lit a und b) oder nur lit b?
* Der Kopf nennt beide Lesarten (Abschnitt Lesarten), `neubauFeststehendAusgeschlossen` entscheidet aber „beide entfallen“ (`f.vorhaben ≠ .mietwohnung &&
  !f.bedarfDringend`), und `mietwohnung_ohne_einkommensgrenze` sowie `frage_vbg_mietwohnung` zeigen nur diese Lesart. Es gibt keinen Satz, der den Unterschied zur
  anderen Lesart an einem Beispiel zeigt. Nach den Kernlogik-Regeln muss die offene Lesart als Eingabe (Voreinstellung `.offen`) geführt werden, solange der
  Wortlaut beides trägt.

### 3.3 `SbgWFG/Foerderungswerber.lean`: Ermessen als Tatsache

* § 8 Abs 3: Satz 1 („ist … abzusehen“, Dienstnehmerwohnung) ist zwingend, Satz 2 („kann … abgesehen werden“, Miteigentum, Austragwohnung) ist Ermessen.
* Code: Ein einziges `aufgabeEntfaelltAbs3 : Bool` (Docstring: „auch wenn der Gesetzestext bei Miteigentum und Austragwohnung ‚kann‘ sagt“), `fristWertung`
  liefert dann `.ja`. Das Ermessen wird damit als erfüllt entschieden. Es braucht zwei Felder: Dienstnehmerwohnung (Tatsache) und Absehen nach Satz 2 (`Wertung`).
* Ähnlich `volljaehrigOderWichtigerGrund` (§ 8 Abs 2: „kann aus wichtigen Gründen abgesehen werden“) und `hauptwohnsitzAbsicht` („erweisliche oder aus den
  Umständen hervorgehende Absicht“): Beides sind Wertungen als `Bool`; `persoenlichFestAusgeschlossen` macht aus einem `false` ein hartes `nein`.
* Gleiches Muster: `KtnWBFG.Person.volljaehrigOderAusnahme` (§ 5 Z 21 lit a: „begründeten Ausnahmefällen“), `bedarf`, `hauptwohnsitzAbsicht`;
  `ausgang` liefert dann `versagt`. Außerdem fehlen bei lit d die Ausnahmen („Ausnahmen gelten bei Bezug einer Dienstnehmerwohnung und sind darüber hinaus
  mit Zustimmung des Landes zulässig …“): `altwohnungAufgabe = false` ergibt hart `versagt`, auch bei Dienstnehmerwohnung. Diese Ausnahme steht nirgends unter
  „Nicht modelliert“.

### 3.4 `TirWFG/Foerderungswerber.lean`: Sammelwertung und fehlende Voraussetzungen

* `beguenstigt : Wertung` fasst § 18 Abs 2 lit a (Absicht, ausschließlich selbst zu nutzen) und lit b (Einkommen unter der Richtlinienhöhe **und** Finanzierbarkeit
  unter Ausschöpfung aller Förderungsmöglichkeiten) in einer Wertung zusammen. Regel: eine Wertung je Merkmal.
* § 17 Abs 2 lit a verlangt „volljährigen und entscheidungsfähigen österreichischen Staatsbürgern“; Volljährigkeit und Entscheidungsfähigkeit (mit Ausnahme
  nach Abs 6) kommen weder als Feld noch unter „Nicht modelliert“ vor. Das Gesetz nennt sie im selben Satz wie die Staatsbürgerschaft.
* `ergebnis` ist für jeden `Fall` definiert, auch für `istErrichtungOderErsterwerb = false` (Sanierung). Dort würde `grundstueckOk` und `staatsbuergerFehlt` ein `nein`
  liefern, obwohl § 17 Abs 1 Satz 2 und Abs 3 für Sanierungszuschüsse gerade Mieter ohne Eigentum und Nicht-Staatsbürger zulassen. Der Kopf nimmt die
  Sanierung zwar aus („nicht modelliert“), der Ergebnistyp tut es nicht.
* Befund „Eigenmittel fehlen nur bei Errichtung …“ (`eigenmittel_pflicht`): Titel verdreht (gemeint: werden nur dann verlangt) und der Satz beweist drei Beispiele, keinen
  Allsatz („nur“).

### 3.5 `KtnSHG/Anspruch.lean`: „nein“ gilt nur für §§ 12 bis 17, steht aber ohne Geltungsbereich

* § 6 Abs 7 Halbsatz 2: Leistungen nach §§ 18 bis 20 dürfen „abweichend von Abs. 1 bis 5“ erbracht werden (also auch ohne Hauptwohnsitz und gegen die Ausschlüsse).
* Code: `anspruch` hat keinen Parameter für die Leistungsart und liefert für Asylwerber, subsidiär Schutzberechtigte oder Personen ohne Kärntner Wohnsitz ein
  uneingeschränktes `nein` (Satz `subsidiaer_ausgeschlossen`, `asylwerber_bleibt_ausgeschlossen`). Nur Befund und „Nicht modelliert“ schränken auf §§ 12 bis 17 ein.
  Der Ergebnistyp sollte die Leistungsart tragen oder für §§ 18 bis 20 „nicht modelliert“ ausgeben.
* `Fragen/SozialhilfeLaender3.frage_ktn_subsidiaer` beantwortet „Bekomme ich Sozialhilfe?“ mit einem allgemeinen „Nein“ und ohne diesen Vorbehalt. Der Zusatz
  „Im Tiroler Mindestsicherungsgesetz … gilt die Fünfjahresregel des Wortlauts“ ist außerdem mit `TMSG.Anspruch` nicht stimmig (siehe 3.6).

### 3.6 `TMSG/Anspruch.lean`: Status `fremd` ist leer, und sein `nein` übergeht den Vorbehalt des Satzes 1

* § 3 Abs 1 Satz 2 stellt „aufenthaltsberechtigte Unionsbürger, EWR-Angehörige, Schweizer und Drittstaatsangehörige“ vor Fristablauf unter Wertungsvorbehalt gleich; das
  sind praktisch alle Fremden, auch subsidiär Schutzberechtigte (Drittstaatsangehörige). Der Kopf („Nicht modelliert“) ordnet Letztere aber dem Status `fremd` zu
  („brauchen die Fünfjahresfrist“), und `anspruch` gibt für `.fremd` unter fünf Jahren hart `nein`, ohne Wertung. Dann wäre `fremd` mit weniger als 60 Monaten eine
  Antwort, wo der Text (Satz 1: „unbeschadet zwingender völkerrechtlicher oder unionsrechtlicher Verpflichtungen“) offen lässt. Mindestens: `fremd` ebenfalls über
  `zwingendGeboten` führen oder den Status streichen.
* `ausgeschlossen`: lit b (Grundversorgungsgesetz) und lit c (ausreisepflichtig) nennen „Fremde“; ein `Status.staatsbuerger` mit `grundversorgung = true` wird
  trotzdem ausgeschlossen. Als Eingabekombination nicht sinnvoll, aber nicht ausgeschlossen.
* `Fragen/SozialhilfeLaender3.frage_tirol_fuenf_jahre`: Die Antwort „Nach 59 Monaten Nein“ beruht auf der angenommenen Wertung `zwingendGeboten := nein`. Das steht
  im Text („hier nicht zwingend geboten“), aber ohne die übrigen Annahmen (Wohnsitz in Tirol, keine Ausschlüsse nach Abs 4, Notlage).

### 3.7 `TMSG/Leistungen.lean`: `flaecheAusreichend`, Frist und Konstante

* § 6 Abs 1 Satz 5: Die Nutzfläche muss ausreichen, „um den Wohnbedarf … unter Zugrundelegung einfacher Wohnverhältnisse angemessen abdecken zu können“: ein
  unbestimmter Rechtsbegriff. Das Feld ist ein `Bool` (Tatsache), und `zuweisung` macht aus `false` ein hartes `nein`. Nach AGENTS.md eine `Wertung`.
* `erloschen (tageNachZuweisung) (angenommen)`: Der Text knüpft das Erlöschen an die **Nichtannahme binnen vier Wochen**. `angenommen` hat keinen Zeitbezug; wer am
  Tag 35 annimmt, ist mit `angenommen = true` „nicht erloschen“ (`erloschen 35 true = false`), obwohl die Annahme verspätet ist. Die Frist ist außerdem von Hand
  als `28 < Tage` gerechnet, ohne die Bausteine mit Kalender (`Grundlagen/Fristende.lean`) und ohne Parameter für die Verschiebung (§ 33 Abs 2 AVG o. Ä.).
* `sperreMonate := 6` ist eine Konstante ohne Funktion, `kautionObergrenze` ein Beispiel ohne Satz: Das ist kein Modell (Befund räumt es ein, die Modultabelle
  nicht).
* `kautionUebernehmbar`: Name und Docstring („Übernehmbar ist also, was höchstens 115 v. H. … beträgt“) sagen mehr als bewiesen. Zwischen 100 und 115 v. H. ist
  nach Satz 1 nur „anteilsmäßig“ zu übernehmen; die Funktion sagt nur „nicht ausgeschlossen“. Passender Name: `…NichtAusgeschlossen`. Dazu passt die Antwort in
  `Fragen/SozialhilfeLaender3.frage_tirol_kaution` („Nein“ als Absolutum): § 14 Abs 2 und Abs 3a erlauben bei besonderen Härtefällen Leistungen über die Höchstbeträge
  bzw. höhere Kautionen; beide Absätze stehen nicht unter „Nicht modelliert“.
* `zwoelf_monate_gleich_einmal` (`12 * (a * 15) = a * 180`) berührt keine Definition des Moduls; der Name und der Befund weisen es als „reine Rechnung“ aus, trotzdem ist
  es kein Satz über das Modell.
* `einmalZulaessig` hat keinen eigenen Grenzsatz (nur die monatliche Grenze und die Kaution sind beidseitig abgesichert).

### 3.8 `OoeSHG/Anspruch.lean`: Gleichstellung nur ausgeklammert, nicht offen gelassen

* § 6 Abs 4 Satz 2 stellt EU-/EWR-Bürger, Schweizer und Drittstaatsangehörige vor Fristablauf wertungsabhängig gleich. `fuenfJahreFuer1819` ist ein `Bool` und liefert für
  alle `.fremd` unter 60 Monaten `false`. Der Kopf räumt ein, für diese Gruppe sei die Antwort „nicht richtig“; richtiger wäre ein offener Ausgang (wie in
  `TMSG.Anspruch` und `KtnSHG.Anspruch` mit `zwingendGeboten`).
* Befund `fuenf_jahre_nur_18_19`: Die Folgerung „Ein Fremder mit zwei Jahren … bekommt … weder Hilfe zur Arbeit noch einmalige Hilfen“ nennt als Annahme nur Notlage und
  Bereitschaft, nicht die Gleichstellung und den Vorbehalt „unbeschadet zwingender … Verpflichtungen“. `Fragen/SozialhilfeLaender3.frage_ooe_zwei_jahre_18_19` antwortet
  „Nein“ ohne Statusangabe in der Frage und erwähnt den Vorbehalt nur nebenbei.
* `form`: § 6 Abs 3 sagt „nur soweit“ (teilweise Deckung durch eine vergleichbare Leistung). `form` kennt nur `keine` oder `privatrechtlich`
  (`vergleichbarAnderswo : Bool`). `frage_ooe_asylwerber` antwortet „bekommen Sie nichts von diesem Gesetz“. Bei teilweiser Deckung ist das falsch;
  „soweit“ gehört in den Kopf als Annahme (Ganz-oder-nichts-Lesart) oder in einen Ausgang „teilweise“.

### 3.9 Ersatzmodule: Lesart des Grundbucheinwands und Erben

* `NOeSHAG/Ersatz.nochGeltendZuMachen`: § 35 Abs 1 ist eine Präklusion („können nicht mehr geltend gemacht werden“), Abs 2 nimmt grundbücherlich gesicherte Ansprüche
  von der „Verjährung“ aus. Das Modell setzt beides gleich (`grundbuch || …`), ohne es als Lesart zu nennen. Der Befund trägt den Titel „Grundbuch ohne Verjährung“,
  die Funktion sagt „keine Frist“.
* `BgldSHG/Ersatz.nochGeltendZuMachen`: Für `.erbe` bleibt `grundbuch` unbeachtet. Satz 3 nimmt grundbücherlich gesicherte Ansprüche und Ansprüche gegen Erben von der
  Dreijahresfrist aus, Satz 4 setzt die Fünfjahresgrenze nur für „Ersatzansprüche gegenüber den Erben“ fest. Ob ein grundbücherlich gesicherter Anspruch gegen Erben
  der Fünfjahresgrenze unterliegt, sagt der Text nicht ausdrücklich. Das Modell entscheidet ja, ohne es zu nennen.
* `BgldSHG`/`NOeSHAG`/`SbgSHG`: `erbenhaftung = min nachlass kosten` macht aus einer Obergrenze („nur bis zur Höhe des Wertes des Nachlasses“) einen Wert. Der Satz
  beweist nur die beiden Schranken; der Name `erbenhaftung` sollte „Höchstbetrag“ sagen.
* `SbgSHG`: Die Monatszählung der Zurechenbarkeit (§ 43 Abs 1 Satz 3, „Zeitraum, in dem Sozialhilfe gewährt wurde“) setzt einen zusammenhängenden Hilfezeitraum voraus; bei
  unterbrochener Hilfe sagt der Text nichts. § 43 Abs 1 Satz 2 (Bemessung nach Kalendermonaten unter Berücksichtigung des zur Zeit der Hilfeleistung zur Verfügung stehenden
  Einkommens) steht weder im Modell noch unter „Nicht modelliert“.

### 3.10 `NOeSHAG/Ersatz.lean`: Geschenkfenster am Rand

* § 33 Abs 1: „innerhalb des letzten Jahres vor Beginn“ und „drei Jahre nach der Hilfeleistung“. Das Modell zählt ganze Monate: `beginn ≤ monat + 12` und `monat ≤ ende + 36`.
  Ein Geschenk im Monat `beginn − 12` liegt, je nach Tag, innerhalb oder außerhalb des Jahres; ebenso am anderen Ende (`ende + 36`). Der Kopf nennt „monatsgenau“ als
  Lesart, der Randmonat wird aber als `true` entschieden. Dort wäre `offen` angemessen; ein Satz zeigt den Unterschied nicht. Hinweis: Dieselbe Eigenheit haben
  `TMSG` (Dreimonatsfrist in ganzen Monaten) und `SbgWFG` (Übergabe vor „zwölf Monaten“ in ganzen Monaten); die Regel „Eingaben in der kleinsten Einheit, die der Text
  unterscheidet“ (Tage) wird in allen genannten Modulen nur als Lesart im Kopf erfüllt.
* `Fragen/SozialhilfeLaender.geschenk_mai_2025`: Die Antwort „Ja“ nennt die Voraussetzung „Rechtsanspruch“ (§ 31 Abs 1) nicht, obwohl der Befund im Modul sie als
  zusätzliche Voraussetzung ausweist; die Antwort nennt nur die Ausnahme nach § 7 Abs 2 Z 4.

### 3.11 `KtnWBFG/Foerderungswerber.lean`: Grundbetrag, Scheinparameter

* § 5 Z 22 Satz 2: Die Beträge „vermindern oder erhöhen sich entsprechend den Änderungen“ des VPI 2005 (Basis Dezember 2015), sobald die Änderung 10 % überschreitet, und
  werden durch Verordnung kundgemacht. Seit Dezember 2015 liegt der Index mit hoher Wahrscheinlichkeit weit über +10 %. Der Kopf nennt die Anpassung unter „Lesarten“ als
  nicht modelliert, die Funktion heißt aber `hoechstEinkommenCent` und der Befund sowie `Fragen.frage_ktn_kuerzung` („Die Grenze für vier Personen liegt bei 88 000
  Euro“) behandeln die Grundbeträge als geltende Grenze. Nach SKILL, Punkt 2.6, braucht ein angepasster Betrag Grundbetrag und geltenden Wert mit Fundstelle der
  Verordnung. Mindestens: Name `grundbetrag…`, Hinweis in Frage und Antwort. Die Antworten „Ja, aber gekürzt um 50 Prozent“ und „Ja, mit 25 %“ stehen und fallen
  mit der Stufe.
* `ausgang (_art : Foerderart)` liest `_art` nicht (Scheinparameter). § 5a unterscheidet nicht nach Eigentum und Ersterwerb, das ist also richtig, aber dann gibt es keinen
  Grund für den Parameter; er verleitet zur Annahme, die Sanierung (die § 5a nur für § 25 Abs 2 Z 8 erfasst) sei durch eine dritte Ausprägung erreichbar.
* `foerderbareNutzflaecheM2` und `ersterwerbNutzflaecheGrenzeM2` hängen an keiner Entscheidungsfunktion (kein `ausgang`, keine Zulässigkeitsprüfung). Der Befund „Die
  Nutzfläche der Förderung hängt an derselben Haushaltsgröße wie die Einkommensgrenze“ beruht allein auf Zahlenbeispielen; `Fragen.frage_ktn_nutzflaeche` beweist nur
  `140 ≤ 130 = false` gegen die Tabelle. Die Spannung zwischen Z 5 (130 m²) und Z 12 (förderbare Nutzfläche nach § 15 Abs 3: 105 m² für fünf Personen) ist im Kopf als „nicht
  modelliert“ genannt, die Antwort sagt trotzdem ein absolutes „Nein“.

### 3.12 `VbgWBFG/Foerderungswerber.lean`: Sätze, Anwendungsbereich, Zitat

* Befund „Eigenheim und Eigentumswohnung für natürliche Personen: Staatsbürgerschaft …“ nennt `neubau_ohne_staatsbuerger_nein`; der Satz verlangt `h2 : f.vorhaben = .eigenheim`
  und deckt Eigentumswohnung und Mietwohnung nicht mit (der Name „neubau_“ verspricht mehr). Ein Satz ohne `h2` ist beweisbar (`staatsbuergerOderGleichgestellt = false` gibt
  in `neubauFeststehendAusgeschlossen` für `werber = natuerlichePerson` immer `true`).
* § 15 (Wohnbeihilfe) verlangt „Staatsbürgerschaft oder Gleichstellung“ und einen „ständigen, dringenden Wohnbedarf“; `wohnbeihilfeHoehe` prüft keines von beiden und der Kopf
  führt sie nicht unter „Nicht modelliert“. Titel und Quelle nennen § 15.
* `ergebnis` für `.erneuerung`: § 10 Abs 1 lit b, c und d (Vereinbarkeit mit Flächenwidmung, wirtschaftliche Vertretbarkeit, Bedarf) sind weder Eingabe noch unter „Nicht
  modelliert“ genannt (nur § 4 Abs 1 lit b bis d). Ein `ja` für Erneuerung sagt also weniger, als es aussieht; bei `selbstBewohnt = false` wird ohne weitere Prüfung `ja`.
* Befund „Wohnbeihilfe nimmt mit dem Einkommen ab“ gilt für festen `prozent`. § 16 Abs 3 lässt den Hundertsatz von der Haushaltsgröße und besonderen Umständen abhängen; die
  Annahme „gleicher Hundertsatz“ steht nicht im Befund.
* Zitatform und Reichweite: Im Befund „Wohnbeihilfe ist nach dem Rechtssatz keine Sozialhilfe“ steht „soziale Leistung“ in „…“ mit dem Zusatz „(so der Rechtssatz)“. „…“ ist
  im Hausstil dem Normwortlaut vorbehalten; wörtliche Rechtsprechung steht in »…«. Der im Kopf zitierte Auszug enthält die Wendung nicht; ich konnte sie mangels
  Zwischenspeicher nicht gegen den Rechtssatz prüfen. Zudem sagt der Kopf, der Rechtssatz sei „im Modell nicht verwendet“, der Befund aber „Im Modell bedeutet das nur …“.
  Auch das Etikett „Rechtsprechungssatz“ passt nicht zu einem Rechtssatz ohne Lean-Satz.

### 3.13 `SbgSHG/Ersatz.lean`: Reichweite der Frist

* `geltendmachungsfrist`: § 45 Abs 1 spricht von „bei der Hilfegewährung nach § 17“. Das Modell liest daraus „nur bei Unterbringung gilt die Frist, sonst `nichtGeregelt`“.
  Das ist eine mögliche Lesart; der Text lässt auch zu, dass „bei der Hilfegewährung“ nur die Zuständigkeit (Behörde) beschreibt. Der Befund nennt „nach ihrem Wortlaut“;
  es ist eine Lesart und gehört als solche in den Kopf („Annahmen“).
* Satz `frist_frueher_nie_spaeter` hat eine nicht benutzte Hypothese (`_hj : j ≤ k'`).
* `kostenersatz_entfaellt_eltern_kind`: Befund „Kinder müssen ihren Eltern gegenüber nie Ersatz leisten“ gilt im Modell; im Text steht „Der Kostenersatz im Rahmen der
  Sozialhilfe entfällt: a) für Kinder gegenüber Eltern“. Die Richtung (wer ersatzpflichtig ist) ist eine Lesart und im Kopf nicht genannt.

### 3.14 Fragen: Antworten, die weiter gehen als die Annahmen

* `Fragen/WohnbaufoerderungVier.frage_sbg_uebergabe`: „Nein“ ohne den Hinweis auf die Ausnahme für den Erstmieter (§ 21 Abs 2 Z 3 lit a, im Modell `erstmieterErwerb`); die Frage nennt den
  Käufer nicht als Erstmieter.
* `frage_sbg_grundstueck`: Die Frage setzt Grundstücksfläche mit „Grundstücksbedarf“ gleich. § 21 Abs 2 Z 4 nimmt Aufschließungs- und Nebenflächen aus; die Antwort „Nein“
  braucht diese Annahme.
* `frage_tirol_eigenmittel` (siehe 3.1): Bei „Wohnhaus mit verdichteter Bauweise“ kann auch ein Eigenheim in verdichteter Bauweise gemeint sein.
* `Fragen/SozialhilfeLaender3.frage_ktn_haushalt`: Alle drei Erwachsenen werden als leistungsberechtigt angenommen (Z 2 lit b: „ab der dritten leistungsberechtigten Person“);
  die Annahme steht nicht in der Antwort.

## Klasse 4: Kleinere Unschärfen

* 4.1 `BgldSHG/Ersatz` Befund „Kinder für Eltern nur im Pflegebereich“: „Außerhalb dieser Fälle ist das Kind zum ausgenommen“ ist ein abgebrochener Satz.
* 4.2 `SbgSHG`, `BgldSHG`: Der Befundtitel `grundbuch_ohne_frist` sagt „ohne Frist“; bewiesen ist „ohne die Dreijahresfrist“ (für Erben gilt die Fünfjahresgrenze weiter).
* 4.3 Beidseitige Absicherung fehlt bei `TMSG/Leistungen.einmalZulaessig` (180 v. H.), `kautionObergrenze` und `TMSG.Anspruch` Grenze `dauerhaftNiedergelassen`.
* 4.4 `KtnSHG/Lebensunterhalt`: § 12 Abs 4 (gleichmäßige Aufteilung der Summe der Z 2 auf alle volljährigen Leistungsberechtigten, Ausgangsbetrag für Zuschläge) ist weder
  modelliert noch unter „Nicht modelliert“ genannt. Der Satz `wohnbedarf_viertel` beweist ein Zahlenbeispiel (Name verspricht den Allsatz); `summe` und `wohnbedarf` runden ab, das
  Gesetz regelt keine Rundung (der Kopf sagt es).
* 4.5 `SbgWFG/Foerderungswerber`: `ergebnis` für § 21 Abs 1 („kann … eine Förderung gewährt werden“) sollte im Docstring sagen, dass `ja` nur „zulässig“ heißt;
  § 21 Abs 3 (Vollendungsanzeige, Bauträger, 66 Jahre) ist nur unter „Nicht modelliert“ genannt, obwohl es dieselbe Förderung (Abs 1 Z 1) voraussetzt. `wohnnutzflaecheM2`
  gilt ohne § 11 Abs 2 und 3 nicht für wachsende Familien und Alleinerzieher (dort „abweichend“ andere Werte); die Überschrift des Befunds („wächst mit der Personenzahl“) gilt nur
  für die Tabelle des Abs 1. Der Satz `frist_zwoelf_monate` hat keinen Docstring, und der Befund lässt die Hypothese `aufgabeEntfaelltAbs3 = false` weg („darüber nie“).
* 4.6 Hausstil „…“: In Fragen und Befunden stehen eigene Wörter in „…“ (`„nein“`, `„ja“` in `Fragen/WohnbaufoerderungVier`, `„Wohnungsaufwand“`). Nach AGENTS.md sind das ‚…‘-Stellen.
* 4.7 `VbgWBFG`: `beispielMietwohnungOffen` heißt „…Offen“, setzt aber `haushaltseinkommenInGrenze := .nein`. Für Mietwohnungen ist das Feld unerheblich; der Name irreführt.
  `Werber.anderer` mit `Vorhaben.eigenheim` ist eine Kombination, die das Gesetz nicht kennt (§ 3 Abs 2 lit b bis f nennen andere Vorhaben); `ergebnis` liefert dafür `ja`.
* 4.8 `TirWFG`: § 7 nennt „Wohnhäuser“; `Vorhaben` kennt kein Wohnhaus außer Eigenheim und Mietwohnbau. Der Fall „Eigentumswohnhaus“ ist weder eingabefähig noch erwähnt.
* 4.9 `NOeSHAG.ersatzgrund`: § 32 Abs 1 beginnt „wenn und insoweit“. Das Modell liefert ein `Bool`; „insoweit“ (Teilersatz) ist nirgends als nicht modelliert genannt
  (anders im Sbg-Modul).
* 4.10 Mehrere Befunde zu Fristen zählen Jahre statt Tage (Bgld, NÖ, Sbg: Kalenderjahr; Tir, OÖ, Ktn: 60 Monate). Das ist im Kopf jeweils als Lesart genannt; ohne Satz zum Unterschied.

## Was ich geprüft und für richtig befunden habe (Auswahl)

* Operatoren und Grenzen: Bgld Dreijahres- und Fünfjahresfrist (J+3, J+5 einschließlich, nach „mehr als“/„nach … Jahren vom Ablauf des Jahres“), NÖ § 35 Abs 1 (J+3),
  Sbg § 45 Abs 1 (J+5, „längstens innerhalb von fünf Jahren nach Ablauf des Kalenderjahres“), Tir § 6 Abs 1 (drei Monate, `3 ≤ mietMonate`), Tir § 14 (`≤ 15 v. H.`, `≤ 180 v. H.`,
  Kaution `> 115 v. H.` schließt aus), Ktn § 5a (`≤ 10/20/30 v. H.`, über 30 % kein Satz 2 des Abs 1), Ktn § 5 Z 22 (`nicht übersteigt`, 48 000/74 000/+7 000), § 15 Abs 3 (50/65/75/90/105/115/125),
  § 22 Abs 1 Z 5 (130 m², 150 bei mehr als fünf), Sbg § 11 (55/65/80/90, +10 je weiterer Person, 150 m²; Deckel bei zehn Personen), Sbg § 21 (12 Monate, `<` 400 m²),
  Vbg § 10 Abs 1 lit a (mindestens 20 Jahre), Tir § 17 Abs 1 (mindestens 50 Jahre).
* Rechnung: Ktn § 12 Abs 2 Z 4 (12/21/27/30 kumuliert), Z 1 + Z 3 + Z 4 (163 v. H. für zwei Kinder), Monate in `geschenk_mai_2025` (0-basiert, Mai 2025 liegt zwei Monate vor Juli 2025).
* „Feststehend schlägt offen“ ist in allen `ergebnis`-/`anspruch`-Funktionen vor der Wertung ausgewertet (Ausnahme: 2.3); es gibt keine neuen `Bool := true/false`-Voreinstellungen in
  `structure`-Feldern, kein `sorry`, kein `axiom`, kein `native_decide` (per Suche).

## Empfohlene Reihenfolge der Behebung

1. 1.1 (Prosa), 2.1 (Befundtext) und 2.3 (Code) sind schnell und eindeutig.
2. 2.2 und 3.5 (Ausgänge von `KtnSHG.anspruch`), 3.6 und 3.8 (Wertung statt hartem `nein`).
3. 3.1 bis 3.4, 3.7, 3.11, 3.12 (Eingaben als Wertungen oder offene Lesarten, Scheinparameter, Namen).
4. Fragen (3.14, 3.8, 3.5, 3.11) mit Annahmen versehen, sobald die Module stehen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

Gebaut mit `--wfail` (alle berührten Module und Fragen). Verhalten geändert: `TirWFG.ergebnis` (2.3), `SbgWFG` (3.3). Zitat im Kopf `VbgWBFG`: Rechtssatz in »…« unverändert gelassen.

| Fund | verifiziert | Erledigung |
|---|---|---|
| 1.1 | ja | wie Lean-Review K1-1: Prosa auf „sinkt nie“. |
| 2.1 | ja | Befund und Docstring von `einkommen_grenze_scharf`: Kürzung statt Versagung; gilt für Eigentum und Ersterwerb; Allsatz `einkommen_grenze_scharf_allgemein`. |
| 2.2 | ja | `KtnSHG.anspruch`: Docstring und Befund sagen, dass der Weg über Abs 7 eine Befugnis (Abs 8 Privatwirtschaftsverwaltung) ist; neu `aufAnspruch` und Satz `haerte_ist_befugnis_kein_anspruch`. Ergebnistyp bleibt `Wertung` (eigener Ausgang nicht eingeführt; offen für ein größeres Paket). |
| 2.3 | ja | `TirWFG.ergebnis`: sonstige Werber ergeben `.ja`, die Begünstigung zählt nur für natürliche Personen (Definition geändert); Sätze `sonstiger_beguenstigung_unerheblich`, `beguenstigung_offen_bleibt` mit `hw`; Beispiel. |
| 3.1 | ja | Lesart zu Eigenheim/verdichtete Bauweise und Wohnheim-Ersterwerb im Kopf (Tir); kein `offen`-Eingang (offen). |
| 3.2 | ja | Satz `lesarten_mietwohnung_bedarf` und Beispiel ohne Bedarf zeigen den Unterschied (Vbg); Eingabe mit `.offen` nicht eingeführt. |
| 3.3 | ja | `SbgWFG` Ermessen und Volljährigkeitsausnahme als `Wertung`; Ktn: Annahme und fehlende lit-d-Ausnahmen unter „Nicht modelliert“; Bool-Felder `bedarf`, `hauptwohnsitzAbsicht` als entschiedene Eingaben ausgewiesen. |
| 3.4 | ja | Sammelwertung, Volljährigkeit/Entscheidungsfähigkeit, Beschränkung auf Förderungskredite im Kopf und Docstring (Tir); Befundtitel Eigenmittel korrigiert, Allsatz `eigenmittel_nur_bei_verdichtet_oder_wohnheim`. Aufspaltung der Sammelwertung offen. |
| 3.5 | ja | Geltungsbereich §§ 12 bis 17 im Docstring von `KtnSHG.anspruch` und in der Frage; kein Parameter für die Leistungsart (offen). |
| 3.6 | teilweise | `.fremd` als Eingabe über den Kreis des Satzes 2 definiert, Satz `fremd_gegen_gleichstellbar`; Frage mit Annahmen. Dass `.fremd` leer sein könnte, ist als Modellentscheidung dokumentiert (Alternative: `.fremd` streichen, Harald). Staatsbürger mit `grundversorgung` unverändert. |
| 3.7 | ja | `flaecheAusreichend` als entschiedene Eingabe ausgewiesen; `erloschen`/`angenommen` und Kalenderfrist dokumentiert; `kautionNichtAusgeschlossen` umbenannt, § 14 Abs 2 unter „Nicht modelliert“, Frage mit Vorbehalt; Satz `zwoelf_monate_einmal_zulaessig`. Offen: `flaecheAusreichend` als `Wertung`, Grenzsatz `einmalZulaessig`. |
| 3.8 | ja | `fuenfJahreFuer1819`-Lesart und `…Weit`; Frage mit Annahme „sonstige Fremde“; Gleichstellung bleibt „nicht modelliert“ (kein offener Ausgang, offen); „soweit“ (Teildeckung) nicht ergänzt. |
| 3.9 | ja | Lesarten (Grundbuch/Präklusion NÖ, Erben Bgld) im Kopf/Befund; Satz `erbe_grundbuch_unerheblich`; § 43 Abs 1 Satz 2 Sbg unter „Nicht modelliert“. Umbenennung `erbenhaftung` nicht gemacht. |
| 3.10 | ja | Randmonat als Lesart im Befund; `offen` am Rand nicht eingeführt; Frage mit Annahmen ergänzt. |
| 3.11 | ja | Kopf, Befund und Frage nennen Grundbetrag ohne VPI-Anpassung; Scheinparameter durch Satz `ausgang_art_unerheblich` ausgewiesen; Nutzflächen-Frage grenzt Z 5 gegen Z 12 ab. Offen: Funktion für die Nutzflächenprüfung. |
| 3.12 | ja | Satz für jeden Neubau, § 15 und § 10 lit b bis d unter „Nicht modelliert“, Annahme „einheitlicher Hundertsatz“; Befund zum Rechtssatz in ‚…‘/Quelle umformuliert (nicht „Rechtsprechungssatz“); der Rechtssatz im Kopf unverändert. |
| 3.13 | ja | Lesart zur Reichweite der Frist im Befund; ungenutzte Hypothese entfernt; Richtung bei Kinder/Eltern als Lesart genannt. |
| 3.14 | ja | Annahmen in allen vier Antworten ergänzt (Erstmieter, Grundstücksbedarf, Eigenheim in verdichteter Bauweise, drei Leistungsberechtigte). |
| Klasse 4 | teilweise | Behoben: 4.1, 4.2, 4.4 (Allsatz `wohnbedarf_hoechstens_viertel`), 4.5 (`ja` heißt zulässig), 4.7 (Beispielname), 4.9 (insoweit). Offen: 4.3, 4.6, 4.8, 4.10 und die restlichen Beispiele (reine Abdeckung, keine Fehler). |

## Nachtrag: Endprüfung (17. 12. 2026)

Eine weitere Prüfung (Claude, ohne Gemini) hat die Entscheidungsfunktionen aller zehn Module gegen die RIS-Texte im Zwischenspeicher
gelesen und diese Punkte selbst behoben:

* **TirWFG und VbgWBFG, sonstige Förderungswerber (Klasse 2):** `TirWFG.Foerderungswerber.ergebnis` gab für einen sonstigen Werber und
  `VbgWBFG.Foerderungswerber.ergebnis` für einen anderen Werber ohne feststehenden Ausschluss `ja`, obwohl § 17 Abs 2 lit b bis h TWFG 1991
  bzw. § 3 Abs 2 lit b bis f WBFG Vorarlberg jedem dieser Werber nur bestimmte Vorhaben erlauben (etwa Unternehmungen in Vorarlberg nur
  Dienstnehmerwohnungen) und das Modell diese Zuordnung nicht kennt. Jetzt `offen` (`sonstiger_beguenstigung_unerheblich`,
  `sanierung_und_sonstiger`, neu `anderer_neubau_offen`; `mietwohnung_ohne_einkommensgrenze` gilt nur noch für natürliche Personen).
  Die nicht modellierten Annahmen (Volljährigkeit, § 18 Abs 3 TWFG; § 4 Abs 1 lit b bis d WBFG) stehen jetzt im Docstring von `ergebnis`.
* **NOeSHAG, Geschenkfenster (Klasse 2):** Die Randmonate des § 33 Abs 1 (genau zwölf Monate vor dem ersten, genau 36 Monate nach dem
  letzten Monat der Hilfe) entschied das Modell als ‚im Fenster‘, obwohl es dort auf den Tag ankommt. `imGeschenkfenster` (vorher
  `geschenkfristOffen`, `Bool`) gibt dort `offen`; neu `geschenkfenster_innen_aussen` (Allsatz für innen und außen).
* **OoeSHG, Gleichstellung nach § 6 Abs 4 Satz 2 (Klasse 2):** `fuenfJahreFuer1819` gab für Fremde vor Ablauf der Frist `false`, auch
  wenn die Gleichstellung nach Satz 2 in Betracht kommt (nicht modelliert hieß dort nein). Jetzt `personenkreis1819` und
  `personenkreis1819Weit` mit der Wertung `gleichstellungAbs4`; der Befund und die Frage `frage_ooe_zwei_jahre_18_19` sagen das.
* **TMSG.Leistungen, Vierwochenfrist (Klasse 3, AGENTS „Fristen nie von Hand rechnen“):** `erloschen` zählte Tage ohne Kalender. Jetzt
  `annahmeRechtzeitig`/`erloschen` über `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung` (ob ein Ende an einem freien Tag
  rückt, ist offen); Beispiele an einem Werktag und am 8. 12. 2026 (`erlischt_nach_vier_wochen`, `erloschen_feiertag`).
* **KtnSHG:** `aufAnspruch` vergleicht eine Wertung mit `ja` und heißt jetzt `aufAnspruchFestgestellt` (AGENTS 3.2).
* **Rechtsprechung:** Für OoeSHG, KtnSHG (§§ 6, 12) und TMSG § 6 stand ‚nicht abgefragt‘; die Abfragen sind nachgeholt und im Kopf
  vermerkt (keine Rechtssätze zu den modellierten Stellen; die VwGH-Rechtssätze zu § 6 MSG Tir betreffen eine frühere Fassung).
* **site/befunde.md:** Salzburg „sonst keine Frist im Gesetz“ zu „für andere Hilfe nennt § 45 Abs 1 keine Frist (Lesart)“.

Offen gelassen (Klasse 3, unverändert): die `Bool`-Felder für Wertungen in `KtnWBFG.Foerderungswerber.Person` (als entschieden eingegeben,
im Docstring von `ausgang` ausgewiesen), die Sammelwertung `beguenstigt` in TirWFG und die fehlende `Verfeinerbar`-Instanz für
`OoeSHG.Anspruch.Form`.

## Review und Fix (18. 12. 2026)

Anlass: Review des PR #1163 (`reviews/2026-12-17-pr1163-review.md`, 31 Befunde: Klasse 1 keine, Klasse 2 zehn, Klasse 3 zehn, Klasse 4 elf;
Urteil „nach Fix mergen“). Alle Befunde der Klassen 2 bis 4 sind in einem Review-Commit behoben. Gebaut mit `tools/begrenzt.sh lake build`
(alle 15 berührten Module und Fragen, ohne Warnung), kein Gate, kein Vollbau.

### Kärntner Verordnung zur Indexanpassung (Befund 1)

RIS-Abfrage vom 18. 12. 2026 (Landesrecht Kärnten, konsolidiert): Es gibt genau eine Verordnung nach § 5 Z 22 K-WBFG 2017, die
**Kärntner Wohnbauförderungsverordnung 2025** (LGBl. Nr. 77/2025, `LKT40020750`, Gesetzesnummer 20001007, in Kraft seit 11. 12. 2025):
53 000 Euro (eine Person), 82 000 Euro (zwei), je weitere Person 8 000 Euro. Eingebaut als `verordnung2025`/`geltend`
(`KtnWBFG.Foerderungswerber.Grenzen`), die Grundbeträge des Gesetzes bleiben als `grundbetraege` zum Vergleich (`grenzen_unterscheiden_sich`).
Zahlen in Beispielen, Fragen (`frage_ktn_kuerzung`: 100 000 Euro bei vier Personen jetzt Kürzung um 25 %, mit den Grundbeträgen 50 %) und
`site/befunde.md` nachgezogen. Neuer Stand-Eintrag `stand/Kaerntner-Wohnbaufoerderungsverordnung-2025-20001007.json` (ohne Hash: das
Werkzeug findet für den einzigen Paragraphen „§ 0“ keinen Normtext). Offen: Eine spätere Verordnung wäre eine weitere `Grenzen`-Eingabe; ob die
Verordnung 2025 für Ansuchen vor dem 11. 12. 2025 gilt, ist nicht entschieden.

### Klasse 2

| Befund | Behebung |
|---|---|
| 1 Ktn VPI | siehe oben |
| 2 Tir § 7 Wohnhaus | `Vorhaben.wohnhaus`; Eigenmittel für Wohnhaus und Wohnheim-Ersterwerb `offen` (`eigenmittel_offene_faelle`); Satz und Befundtitel auf „im Modell“ (`eigenmittel_ja_im_modell`) |
| 3 Tir § 18 Abs 1 | Begünstigung nur für die selbst genutzte Wohnung (`Fall.selbstGenutzt`), sonst `offen` (`beguenstigung_nur_selbstgenutzt`); `beguenstigt` ist `Wertung` aus `absichtEigenbedarf` und `einkommenFinanzierbar` (`beguenstigung_beide_noetig`) |
| 4 Tir Wohnheim | Lesart nicht mehr feststehend (siehe 2) |
| 5 Sbg SHG § 45 | außerhalb § 17 `Fristlage.offen`; enge und weite Lesart nebeneinander (`geltendmachungsfristEng`/`Weit`, `lesarten_ausserhalb_heim`, `weite_lesart_grenze`) |
| 6 NÖ § 35 Abs 2 | `nochGeltendZuMachen` gibt `Wertung`; Grundbuchfall nach den drei Jahren `offen` (`grundbuch_nach_frist_offen`, `grundbuch_lesarten`) |
| 7 TMSG/KtnSHG `.fremd` | `.gleichstellbar` entfällt, `.fremd` sind alle Fremden; „fünf Jahre“ als 60 volle Monate, sonst entscheidet die Sammelwertung `zwingendGeboten` (`fremd_nach_60_monaten`, `zwingend_geboten_sammelwertung`); `frage_tirol_fuenf_jahre`: 59 Monate `offen`, mit `zwingendGeboten := nein` → `nein` |
| 8 TMSG `zuweisung` | `Zuweisungslage.mietverhaeltnis` getrennt von den Monaten (kein Mietverhältnis `ja`, ab drei Monaten `nein`, sonst Wertung) |
| 9 TMSG Abs 3a | im Kopf zitiert und unter „Nicht modelliert“; `kautionObergrenze` → `kautionRegelgrenze` |
| 10 Ktn lit a–c | `Wertung` statt `Bool`; `Ausgang.offen` mit `Verfeinerbar`-Instanz; feststehend schlägt offen (`persoenliche_wertungen`, `ausgang_monoton_wertung`) |

### Klasse 3

* **11 Mutationsüberlebende:** Tests ergänzt (KtnSHG: `staatsbuerger_ohne_wartefrist`, `ausschluss_je_grund`, `gleichstellung_vor_frist`,
  `ausnahme_nur_rechtmaessig`; OoeSHG `personenkreis_je_status`; SbgWFG `abs3_je_voraussetzung`, `ausschluss_je_grund`, `ergebnis_je_wertung`;
  TMSG `sperre_grenzen`, `zustimmung_macht_zulaessig`, `einmal_grenze`; VbgWBFG `eigentum_braucht_bedarf`, `erneuerung_abs2`; TirWFG; KtnSHG/Lebensunterhalt
  `prozent_werte`, `summe_steigt`). In SbgWFG ist das Vorab-Nein für Übergabe und Abs 3 entfallen, weil die Kette `Wertung.und` es schon leistet (redundant, daher kein Killer möglich).
* **Sbg WFG:** Übergabe, Abs 3 (36. Monat `offen`), Mindestfremdmittel und Erstnutzung als Wertungen/Tatsachen aufgenommen.
* **17 OoeSHG `fuenf_jahre_nur_18_19`:** jetzt Allsatz (Aufenthaltsmonate wirken nicht auf die Form); die weite Lesart steht nur zum Vergleich („sachlich unplausibel“), „Wortlaut lässt offen“ → „Satzbau erlaubt zwei Lesarten“.
* **18 TMSG `sperreMonate`:** `sperreEnde`/`gesperrt` mit Satz `sperre_grenzen`.
* **19 LVwG-Verweis:** Kopf sagt, dass nur der Verfahrensgang gelesen wurde und die Entscheidung eine frühere Fassung betrifft.
* **20 Fragen:** Annahmen ergänzt (Kärntner Haushaltssumme).

### Klasse 4

21 `geschenk_grenze` (88/146 sind Randmonate, `offen`), 22 „lit a bis f“, 23 „dauerhaft“, 24 `pro_kopf_sinkt` → `pro_kopf_drei_gegen_zwei`
(Zahlenbeispiel) mit Allsätzen, 25 s. 17, 26 Docstring `frist_frueher_nie_spaeter`, 27 Bgld: Docstrings sagen, dass `erbe_grundbuch_unerheblich` nur
die Definition entfaltet, und `erbenhaftung_groesste` ergänzt `erbenhaftung_min`, 28 `_art`/`ausgang_art_unerheblich` entfernt und `haushalt_null_wie_eins`, 29 TMSG:
Text zu subsidiär Schutzberechtigten und 60 Monate, 30 Vbg § 3 Abs 2 lit a Z 4 und 5 unter „Nicht modelliert“, 31 drei Zeilen in
`site/befunde.md` mit allen Vorbehalten (Grundbuch-Ausnahme `offen`, „unbeschadet zwingender Verpflichtungen“, Verordnung 2025, „im Durchschnitt der Gesamtanlage“).

### Mutation der geänderten Module (`tools/mutiere.py -j 2`, Berichte in `/home/hsy/scratch/mut/p1163-fix/`)

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| BgldSHG/Ersatz | 29 | 29 | 0 |
| KtnSHG/Anspruch | 30 | 30 | 0 |
| KtnSHG/Lebensunterhalt | 48 | 48 | 0 |
| KtnWBFG | 99 | 98 | 1 |
| NOeSHAG/Ersatz | 39 | 39 | 0 |
| OoeSHG/Anspruch | 45 | 45 | 0 |
| SbgSHG/Ersatz | 35 | 35 | 0 |
| SbgWFG | 77 | 76 | 1 |
| TMSG/Anspruch | 19 | 19 | 0 |
| TMSG/Leistungen | 51 | 51 | 0 |
| TirWFG | 32 | 31 | 1 |
| VbgWBFG | 39 | 39 | 0 |

(vorher 493 gültig, 65 überlebend.) Die drei Überlebenden sind gleichwertig: Vertauschen der Argumente einer `Wertung.und` (kommutativ) in
`KtnWBFG.persoenlicheWertung`, `SbgWFG.ergebnis` und `TirWFG.beguenstigt`. Ohne brechenden Mutanten bleiben `erbe_grundbuch_unerheblich`
(Entfaltung, ausgewiesen), `ausgang_monoton_wertung` (allgemein über `ausgangMit`) und `flaeche_monoton` (allgemeine Monotonie, vorher schon so).

### Prüfungen

`lake build` der 15 Module ohne Meldung; `tools/hinweise.py` 0 Fehler (kein Hinweis in den berührten Modulen); `tools/zitate.py` OK
(das Verordnungszitat mit „[…]“ vor „Jahreseinkommen“, weil der RIS-Text dort „höchstzulassiges“ liefert); `tools/stand_daten.py pruefen` OK (730 Dateien);
`tools/stellen.py --streng` 0 Fehler; `tools/module_erzeugen.py --pruefen` OK; `verify/test_gesetze.py` OK; `verify/check_sources.sh` OK.
Das Gate lief nicht.

## Gate (18. 12. 2026)

Nach Review-Commit und Merge von `origin/main` grün: alle 19 Prüfungen 0.
