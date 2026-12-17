Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten, nur die Lean-Aussagen.

# Review: Sozialhilfe und Wohnbauförderung der Länder (nur Lean-Aussagen)

Gegenstand: die neuen Module im Diff gegen `upstream/main` unter `AustrianLawLean/` (BgldSHG/Ersatz, NOeSHAG/Ersatz, SbgSHG/Ersatz,
OoeSHG/Anspruch, KtnSHG/Anspruch, KtnSHG/Lebensunterhalt, TMSG/Anspruch, TMSG/Leistungen, TirWFG/Foerderungswerber,
KtnWBFG/Foerderungswerber, SbgWFG/Foerderungswerber, VbgWBFG/Foerderungswerber, Fragen/SozialhilfeLaender, Fragen/SozialhilfeLaender3,
Fragen/WohnbaufoerderungVier). Auftrag: `task-lean.md`. Kein Netz, kein `lake`; gelesen wurden Quelltext, Docstrings und die
Zitate im Dateikopf. Gegen das RIS wurde nicht geprüft; wo ein Fund vom Wortlaut abhängt, steht das dabei.

Positiv vorweg: Keine `Bool := true/false`- und keine `Wertung := …`-Voreinstellungen in `structure`-Feldern (alle Tatsachen sind
Pflichtfelder, Voreinstellungen nur in `muster*`/`beispiel*`). Die Beweise sind Allsätze, wo der Name es verspricht
(`grundbuch_ohne_frist`, `kredit_ohne_grund_nein`, `ueber_30_prozent_versagt`, `flaeche_monoton`, `ohne_staatsbuerger_nein` in SbgWFG),
und die Fristgrenzen haben meist beide Seiten. Es gibt keine leere Voraussetzung (alle Hypothesen sind erfüllbar) und kein `…_gdw`
für eine bloße Implikation.

## Klasse 1: verdrehte Richtung

**K1-1. `KtnSHG/Lebensunterhalt.lean`, `haushalt_steigt` und `zuschlag_steigt` (Docstring und Befund).**
Docstring: „Mehr erwachsene Personen im Haushalt: die Summe steigt nie.“ und „Der Zuschlag … steigt mit der Zahl der Kinder nie.“
Befund: „Die Summe steigt nie, wenn eine erwachsene Person dazukommt (ab zwei Personen …)“. Der Satz beweist
`pct n ≤ pct (n + 1)`, also „sinkt nie“ (schwach steigend; tatsächlich streng steigend: 70, 140, 185, 230). „Steigt nie“ heißt das
Gegenteil und widerspricht der Überschrift des Befunds („Mehr Personen, mehr Geld“). Zusätzlich sagt der Befund „ab zwei Personen“,
der Satz gilt für alle `n` einschließlich 0 und 1. Der Lean-Satz ist richtig, die Prosa steht verkehrt. Korrektur: „sinkt nie“ und
Klammer streichen. Zahlenprobe: n = 2 → 140, n = 3 → 185, die Summe steigt, die Prosa sagt „nie“.

## Klasse 2: direkte Widersprüche

**K2-1. `TMSG/Anspruch.lean` und `KtnSHG/Anspruch.lean`: Status `.fremd` gegen Gleichstellung (Satz 2 bzw. Abs 4).**
`musterFremd` heißt in beiden Modulen „Drittstaatsangehörige“ (Docstring) und hat `status := .fremd`; `anspruch` liefert für `.fremd` vor
Ablauf der Frist `nein` (TMSG) bzw. nur die Härte-Ausnahme (KtnSHG), die Gleichstellung (`zwingendGeboten`) wird für `.fremd` nie
gefragt. Der zitierte Wortlaut (§ 3 Abs 1 Satz 2 MSG Tir, § 6 Abs 4 K-SHG) nennt „aufenthaltsberechtigte … Drittstaatsangehörige“ in
der Gleichstellung, es gibt also keinen Drittstaatsangehörigen, für den die Gleichstellungsfrage von vornherein ausscheidet. Das
Modell entscheidet die Wertung über den Eingabetyp: wer als `.fremd` eingegeben wird, bekommt `nein` statt `offen`. Den Widerspruch
zeigt `Fragen/SozialhilfeLaender3.lean`, `frage_tirol_fuenf_jahre`: Dieselbe Drittstaatsangehörige wird dort als `.gleichstellbar`
eingegeben, nicht als `.fremd`. Befund `fremd_erst_nach_60_monaten` („hat mit 59 Monaten keinen Anspruch“) hängt daran.
Gegenbeispiel: `{ musterFremd 59 with zwingendGeboten := ja }` gibt `nein`, `{ musterGleichstellbar 59 with zwingendGeboten := ja }` gibt `ja`,
für dieselbe Person (Drittstaatsangehörige). Vorschlag: `.fremd` streichen oder auf Personen beschränken, für die Satz 2 ausdrücklich
nicht greift, und die Zugehörigkeit zum Kreis des Satzes 2 als Tatsache führen.

**K2-2. `OoeSHG/Anspruch.lean`, Befund `asylwerber_privat`.**
„Ein Asylwerber ist nicht vom Leistungsanspruch im öffentlichen Recht ausgeschlossen, sondern nur in dieser Form beschränkt (Abs 3).“
Der Satz `asylwerber_privat` und `form` (Asylwerber: nie `.oeffentlichRechtlich`) beweisen das Gegenteil: Asylwerber bekommen Hilfe nur
privatrechtlich. Die Aussage ist in sich widersprüchlich („nicht ausgeschlossen, sondern in dieser Form beschränkt“) und widerspricht
dem Titel des Befunds.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile, fest verdrahtete Lesarten

**K3-1. `KtnWBFG/Foerderungswerber.lean`, Befund und Docstring `einkommen_grenze_scharf`.**
Docstring und Befund: „bei einer Person zulässig bis 48 000,00 Euro, nicht mehr ab 48 000,01 Euro“. Der Satz zeigt aber
`kuerzungProzent … 4800001 = some 25`, also Förderung mit 25 % Kürzung. Das steht im selben Modul im nächsten Befund und in
`Fragen/WohnbaufoerderungVier.lean`, `frage_ktn_cent` („die Grenze selbst ist kein Versagungsgrund“). „Nicht mehr zulässig“ ist
missverständlich; gemeint ist „nicht mehr ohne Kürzung“. Außerdem ist die „scharfe“ Grenze nur für Haushaltsgröße 1 gezeigt.

**K3-2. `KtnWBFG/Foerderungswerber.lean`, `ausgang`: Scheinparameter `_art : Foerderart`.**
Der Parameter wird nie gelesen; `.eigentum` und `.ersterwerb` geben immer dasselbe Ergebnis. Die Nutzfläche (§ 22 Abs 1 Z 5, § 15 Abs 3)
geht nicht in `ausgang` ein, steht nur als eigene Funktion daneben. Das Modul zeigt also keine Förderart-Unterscheidung, obwohl Typ,
Befund und Fragen sie nahelegen. Entweder die Art lesen (Nutzfläche beim Ersterwerb) oder den Parameter entfernen.

**K3-3. `KtnWBFG/Foerderungswerber.lean`, `Person.volljaehrigOderAusnahme`; `SbgWFG/Foerderungswerber.lean`, `Fall.volljaehrigOderWichtigerGrund`
und `Fall.aufgabeEntfaelltAbs3`.**
Tatsache und Ermessen bzw. unbestimmter Rechtsbegriff sind in einem `Bool` vermischt („in begründeten Ausnahmefällen abgesehen werden
kann“, „aus wichtigen Gründen abgesehen werden kann“, „Ebenso kann von dieser Voraussetzung abgesehen werden“). Der Docstring von
`aufgabeEntfaelltAbs3` räumt es ein (die Tatsache wird „als gegeben eingegeben, auch wenn der Gesetzestext … ‚kann‘ sagt“). Ein
`false` wirkt dann in `ergebnis` bzw. `ausgang` wie ein feststehendes `nein`, wo der Text eine offene Wertung lässt. Die Kernlogik-Regeln
verlangen hier eine `Wertung` je Merkmal (Altersgrenze als Tatsache, Ausnahme als getrennte Wertung). Ähnlich `KtnWBFG.Person.bedarf`
(„nachweisen kann“) und `SbgWFG.Fall.wohnbedarf`.

**K3-4. `KtnSHG/Anspruch.lean` und `TMSG/Anspruch.lean`, `anspruch` liefert `ja` für den Personenkreis.**
Abs 3 K-SHG „Leistungen sind … ausschließlich österreichischen Staatsbürgern … zu gewähren“ und § 3 Abs 1 Satz 1 MSG Tir nennen den
Kreis als notwendige Bedingung. `anspruch … = ja` für Staatsbürger bedeutet im Modell aber „Anspruch“, ohne Notlage (§ 2 Abs 1 MSG Tir,
im Kopf als „nicht geprüft“ vermerkt, im Docstring von `anspruch` und im Namen nicht). `Fragen/SozialhilfeLaender3.lean`,
`frage_tirol_fuenf_jahre` antwortet „Ja“ auf „Habe ich Anspruch?“ ohne die Annahme „Notlage gegeben“. Der Name `anspruch` und die
Antwort sollten sagen, dass es nur der persönliche Kreis ist. Dazu KtnSHG: § 6 Abs 7 sagt „dürfen … erbracht werden“ (Befugnis), das
Modell macht aus `haerteAusnahme := ja` einen `anspruch … = ja`.

**K3-5. `KtnSHG/Anspruch.lean` und `OoeSHG/Anspruch.lean`: Fünfjahresregel und der Bezug des Relativsatzes.**
Abs 4 Oö. SHG: „nur an österreichische Staatsbürger … und Asylberechtigte sowie dauerhaft niedergelassene Fremde geleistet werden, die sich
seit mindestens fünf Jahren … aufhalten“. Ob der Relativsatz nur die Fremden oder alle drei Gruppen betrifft, ist am Satzbau nicht
eindeutig. `fuenfJahreFuer1819` verdrahtet die enge Lesart (Staatsbürger und Asylberechtigte ohne Wartezeit); der Docstring nennt als
„Lesart“ nur die 60 Monate. Nach der Regel zu offenen Lesarten braucht es `.offen` oder eine ausgewiesene Lesart samt Satz, der den
Unterschied an einem Beispiel zeigt. (In KtnSHG Abs 3 ist „im Übrigen“ eindeutig, dort kein Fund.)
Außerdem liefert `fuenfJahreFuer1819` ein `Bool` für eine „nur …“-Bedingung; `true` heißt nicht „Hilfe nach §§ 18, 19“.

**K3-6. `OoeSHG/Anspruch.lean`, `form`: Asylwerber ohne Härte.**
Abs 3 sagt „kann … nur auf der Grundlage des Privatrechtes und nur soweit geleistet werden, als eine vergleichbare Leistung nicht …“.
Das Modell setzt dafür `.privatrechtlich` ohne Härtewertung und ohne Prüfung des Aufenthalts (Abs 2 verlangt „soweit dies zur Vermeidung
besonderer Härten erforderlich ist“). Ob Abs 2 für Asylwerber mitgilt, lässt der Wortlaut offen; das Modell entscheidet es still.
Dasselbe Bild: `.privatrechtlich` steht für ein „kann“ (Befugnis), nicht für eine Leistung. Als Lesart auszuweisen.

**K3-7. `OoeSHG/Anspruch.lean`, `form`: Ergebnistyp `Form` mit Offen-Ausgang ohne Schnittstelle.**
Neue Fach-Ergebnistypen mit offenem Ausgang bekommen `Verfeinerbar` und einen `Monoton`-Satz (AGENTS 3.2). In keinem der neuen Module
gibt es das; für `Form.offen` fehlt es. Außerdem sind alle Sätze von `OoeSHG` `decide`-Beispiele auf `musterFremd`, kein Allsatz,
obwohl die Befunde allgemein formuliert sind („Asylwerber bekommen nur Privatrecht, und nur wenn …“, „Ohne rechtmäßigen Aufenthalt nur
auf Härte, und dann privatrechtlich“). Die Touristeneinreise-Verzweigung von `form` ist gar nicht getestet.

**K3-8. `KtnSHG/Lebensunterhalt.lean`, `wohnbedarf_viertel`: Befund als Allsatz, Beweis ein Zahlenbeispiel.**
Befund: „Der Wohnbedarf ist ein Viertel der Summe“. Satz und Name beweisen nur `wohnbedarf (summe 100000 (haushaltErwachsenPct 2)) = 35000`
und die Differenz 105 000. Ein Allsatz wäre `wohnbedarf s * 4 ≤ s` (nur mit Rundungshinweis, da `s * 25 / 100` abrundet). Der Docstring von
`summe` sagt „ohne Rundung“, `Nat`-Division rundet aber ab (der Lebensunterhalt als Rest wird damit aufgerundet); die Beispiele
nehmen durch 100 teilbare Beträge, ein nicht aufgehender Fall fehlt.

**K3-9. `TMSG/Leistungen.lean`, `zuweisung`: Eingabe `mietMonate` zu grob, `0` als Sentinel.**
Satz 2 spricht von einem „kürzeren Zeitraum“; ein Mietverhältnis von drei Wochen fällt in `mietMonate = 0` („kein Mietverhältnis“,
Lesart) und ergibt `ja` ohne Wertung. Die kleinste vom Text unterschiedene Einheit ist hier nicht Monate (Regel „Eingaben in der
kleinsten Einheit“), und „0 heißt kein Mietverhältnis“ vermischt „keines“ mit „kürzer als ein Monat“. Das ändert das Ergebnis
(`ja` statt Wertung `nicht beruecksichtigungswuerdig`).

**K3-10. `TMSG/Leistungen.lean`, `erloschen`: Frist von Hand gerechnet.**
„binnen vier Wochen ab der Zuweisung“ ist als `28 < tageNachZuweisung` mit eigener Zählweise („der Tag der Zuweisung zählt nicht mit
(nicht geregelt)“) gerechnet. Der Docstring nennt die Lücke und entscheidet sie trotzdem. Die Kernlogik-Regel verlangt Fristende über
die Bausteine mit Kalender und kein Ergebnis, das ein Feiertag am 28. Tag festlegt. `sperreMonate := 6` ist nur eine Konstante, kein
Modell (steht im Befund offen da, zählt aber nicht als Aussage).

**K3-11. `TMSG/Leistungen.lean`, `kautionUebernehmbar`: Name sagt mehr als das `Bool`.**
`true` heißt nach dem Befund nur „nicht ausgeschlossen“ (zwischen 100 und 115 % „nur anteilig“). Der Name verspricht „übernehmbar“.
Die Frage `frage_tirol_kaution` antwortet „Bis 115 Prozent ist sie nur anteilig zu übernehmen“; im zitierten Wortlaut steht „anteilig“ nicht
(das Zitat ist an der Stelle mit […] gekürzt), es kommt nur in „Nicht modelliert“ vor. Vor der Übernahme gegen das RIS prüfen oder
das Bool in `…NichtAusgeschlossen` umbenennen.

**K3-12. `TMSG/Leistungen.lean`, `zwoelf_monate_gleich_einmal`: Satz ohne Bezug zur Definition.**
`12 * (a * 15) = a * 180` ist reine Arithmetik und nennt weder `monatlichZulaessig` noch `einmalZulaessig`. Der Befund räumt „reine
Rechnung“ ein; trotzdem steht er unter den Befunden mit eigenem Titel. Er bricht auch keine Mutation der Funktionen. Entweder als
Aussage über `monatlichZulaessig`/`einmalZulaessig` fassen (zwölf Monatsleistungen an der Grenze sind einmalig zulässig) oder aus den
Befunden nehmen.

**K3-13. `TMSG/Anspruch.lean`, `anspruch_fremd_bleibt_nach_frist`: Docstring allgemeiner als der Satz.**
Docstring: „wer nach 60 Monaten Anspruch hat, behält ihn bei jeder längeren Aufenthaltsdauer“. Bewiesen ist es nur für `musterFremd m`
(ein festes Muster), nicht für jede `Person`. `fuenfJahre_mono` ist dagegen allgemein, aber für `fuenfJahre`, nicht für `anspruch`.

**K3-14. `VbgWBFG/Foerderungswerber.lean`, Befund zu den Neubau-Voraussetzungen.**
Der Befund nennt „Eigenheim und Eigentumswohnung … Staatsbürgerschaft, Eigentum oder Baurecht und Finanzierung“ mit
`neubau_ohne_grund_nein` und `neubau_ohne_staatsbuerger_nein`. Der zweite Satz gilt nur für `f.vorhaben = .eigenheim` (Eigentumswohnung
nicht bewiesen), für die fehlende Finanzierung gibt es keinen Satz (`neubauFeststehendAusgeschlossen` liest sie, kein Satz und kein
Beispiel bricht eine Mutation von `!f.finanzierungGesichert`). Der Docstring von `neubau_ohne_grund_nein` sagt „natürlichen Person“, der
Satz gilt für jeden Werber.

**K3-15. `VbgWBFG/Foerderungswerber.lean`, Lesart zu § 4 Abs 2 Satz 2 ohne Beispiel.**
Das Modell liest „Dies gilt nicht für … Mietwohnungen“ als Ausnahme von Bedarf und Einkommen; die Lesart „nur lit b“ ist im Kopf
genannt. Die Regel verlangt dann einen Satz, der den Unterschied zeigt. Das Beispiel `beispielMietwohnungOffen` hat
`bedarfDringend := true` (geerbt von `beispielEigenheim`) und `haushaltseinkommenInGrenze := .nein`, zeigt also nur die Einkommensseite.
Ein Fall mit `bedarfDringend := false` und Ergebnis `ja` fehlt. Der Name `…Offen` passt nicht (Einkommen ist `.nein`, nicht offen), und
`frage_vbg_mietwohnung` hängt daran.

**K3-16. `VbgWBFG/Foerderungswerber.lean`, `wohnbeihilfe_fallend`: versteckte Annahme „fester Hundertsatz“.**
Befund: „Wohnbeihilfe nimmt mit dem Einkommen ab … Mehr Einkommen heißt also nie mehr Beihilfe.“ Der Satz hält `prozent` fest. § 16 Abs 3
sagt nur, der zumutbare Aufwand sei „in einem Hundertsatz des Haushaltseinkommens festzusetzen“, wobei Haushaltsgröße und
berücksichtigungswürdige Umstände zu berücksichtigen sind; ein gestaffelter Satz ist damit nicht ausgeschlossen. Die Aussage gilt unter der
Annahme eines einheitlichen Satzes; die Annahme fehlt im Befund. Ferner: Der Befund-Titel „… und ist nie negativ“ stützt sich auf
`wohnbeihilfe_nie_negativ`; der Satz sagt `anrechenbar ≤ zumutbar → Höhe = 0` (Entfaltung der abgeschnittenen Subtraktion, im Docstring
ausgewiesen), „nie negativ“ ist bei `Nat` ohnehin Typ. Das Modul listet § 15 (Voraussetzungen der Wohnbeihilfe: Staatsbürgerschaft, ständiger
dringender Wohnbedarf, unzumutbare Belastung) in der Modultabelle, modelliert sie aber nicht und führt sie auch nicht unter „Nicht modelliert“.

**K3-17. `TirWFG/Foerderungswerber.lean`, Befund `ohne_staatsbuerger_nein`.**
Befund: Bei Förderungskrediten für natürliche Personen sei der Ausschluss „bei jedem Vorhaben“ feststehend, weil § 17 Abs 2 lit a „alle
Vorhaben (Eigenheime, Wohnungen, Wohnheime, Sanierung)“ den Staatsbürgern vorbehalte. Das Zitat im Kopf nennt nur „1. für die Errichtung,
den Erwerb und die Vergrößerung von Eigenheimen und Wohnungen“; Wohnheime und Sanierung stehen im gezeigten Wortlaut nicht. Der Satz
gilt für jedes `Vorhaben` (inklusive `.wohnheim`, `.mietwohnbau`), der Docstring von `staatsbuergerFehlt` nur für „Eigenheime und
Wohnungen“. Gegen das RIS zu prüfen; solange nicht belegt, ist der Satz für Wohnheim und Mietwohnbau eine Lesart.

**K3-18. `BgldSHG/Ersatz.lean`, Befund `kind_ausgenommen_nur_im_pflegebereich` ist die Definition.**
Der Satz ist `decide` über die zwei Zeilen von `vomErsatzDritterAusgenommen`; als „Befund“ verkauft er die Definition. Er sollte als
Entfaltung ausgewiesen sein. Außerdem fehlt ein Satz, dass `weitlaeufigVerwandt` unabhängig vom Pflegebereich ausgenommen ist
(`grossangehoerige_ausgenommen` zeigt nur `false`).

**K3-19. `SbgSHG/Ersatz.lean`, `einkommenZurechenbar` und Befund `zurechenbar_grenze`.**
Befund: „Einkommen, das nach dem Zeitraum der Hilfe zufließt, begründet keinen Ersatz“. § 43 Abs 1 Satz 3 sagt, der Ersatz dürfe nur
verlangt werden, „wenn das nachträglich hervorgekommene Einkommen einem Zeitraum zugerechnet werden kann, in dem Sozialhilfe gewährt
wurde“. „Zugerechnet werden kann“ ist eine Wertung (und „nachträglich hervorgekommen“ ist etwas anderes als „nachträglich zugeflossen“);
das Modell macht daraus Monatsintervall `[hilfeVon, hilfeBis]` und nimmt einen einzigen zusammenhängenden Hilfezeitraum an. Der Satz
beweist nur die Intervallgrenze, nicht „begründet keinen Ersatz“ (dazu fehlen die übrigen Voraussetzungen). Die Lesart ist unter
„Annahmen“ angedeutet, nicht als Unterschied am Beispiel gezeigt. Zudem hat `voraussetzungenErfuellt` (§ 43 Abs 1) keinen Satz, nur
ein Beispiel; `false` heißt „nicht alle modellierten“, der Name klingt nach „Voraussetzungen erfüllt/nicht erfüllt“.

**K3-20. `NOeSHAG/Ersatz.lean`, Befund zu `frist_drei_jahre_grenze`.**
Der Befund behauptet die Frist „auch gegenüber den Erben (§ 32) und dem Geschenknehmer (§ 33)“. `nochGeltendZuMachen` hat keinen
Parameter für den Ersatzpflichtigen; die Aussage folgt nur aus der Signatur, kein Satz oder Beispiel unterscheidet die Gruppen.
`geschenkfristOffen`: Die Monatszählung „innerhalb des letzten Jahres vor Beginn“ ist eine fest verdrahtete Lesart (Monat 88 bei Beginn 100
noch im Fenster); der Kopf nennt sie, aber ein Satz, der den Unterschied zur Tageszählung zeigt, fehlt.

**K3-21. Fragen: Antworten ohne die Annahme, die der Satz setzt.**
- `Fragen/SozialhilfeLaender3.lean`, `frage_ooe_zwei_jahre_18_19`: Die Frage sagt „seit zwei Jahren rechtmäßig“, der Satz benutzt
  `musterFremd 24` (Status `.fremd`, `dauerhaftNiedergelassen := true`). Ein Staatsbürger oder Asylberechtigter in der Lage der Frage
  hätte die Hilfe; die Antwort „Nein“ gilt nur für Fremde. Die Annahme fehlt.
- `Fragen/WohnbaufoerderungVier.lean`, `frage_sbg_uebergabe`: Die Antwort „Nein“ übergeht die modellierte Erstmieter-Ausnahme
  (`erstmieterErwerb`), die Annahme `false` wird nicht genannt.
- `Fragen/WohnbaufoerderungVier.lean`, `frage_sbg_flaeche`: Frage „Darf ich eine geförderte Wohnung mit 90 m² bekommen?“, bewiesen ist
  nur `wohnnutzflaecheM2 4 = 90`, nicht die Frage „darf eine Wohnung mit 90 m² gefördert werden“ (Obergrenze als `≤`-Aussage fehlt).
- `Fragen/SozialhilfeLaender.lean`, `geschenk_mai_2025`: Antwort „Ja“ auf „Kann das Land von mir Ersatz verlangen?“ steht über einem
  Satz, der nur das Zeitfenster prüft (Monat liegt 2 Monate vor Beginn, nicht an der Grenze); Rechtsanspruch (§ 31 Abs 1) und
  Verwertungsausnahme sind im Text als „sofern …“ erwähnt, Rechtsanspruch nicht.
- `Fragen/SozialhilfeLaender3.lean`, `frage_ktn_subsidiaer`: Der zweite Halbsatz („im Tiroler Gesetz … gilt die Fünfjahresregel“) ist
  durch keinen Satz gedeckt (nur Kärnten ist bewiesen).

## Klasse 4: kleinere Unschärfen

- **`BgldSHG/Ersatz.lean`, Befund zu Kinder und Eltern:** „Außerhalb dieser Fälle ist das Kind zum ausgenommen“ ist verstümmelt; gemeint
  ist „nicht ausgenommen“. Der Befund-Titel („nur im Pflegebereich“) und die Aufteilung auf zwei Docstrings sind sonst stimmig.
- **`BgldSHG/Ersatz.lean`, `nochGeltendZuMachen .erbe`:** Der Parameter `grundbuch` wird im Zweig `.erbe` nicht gelesen. Das ist durch
  Satz 3 begründet, aber ein Satz „Erben: `grundbuch` ist unerheblich“ (`f … true = f … false`) fehlt. Wirkt der Parameter nicht, soll es
  ein Satz zeigen. Dasselbe `Bezug von „davon“` in Satz 3 (Verjährung oder Satz 2) ist nicht ausgewiesen.
- **`SbgSHG/Ersatz.lean`, `frist_frueher_nie_spaeter`:** Die Hypothese `_hj : j ≤ k'` wird nicht gebraucht (der Satz gilt auch ohne sie);
  „in jedem früheren Jahr“ im Befund-Text ist weiter als „ab dem Hilfejahr“. Der Titel „Frist läuft rückwärts nicht aus“ ist
  schwer lesbar. `kostenersatz_entfaellt_eltern_grenze` zeigt nur die zwei Werte von `kindGrossjaehrig`, „bleibt ersatzpflichtig“ (Docstring
  zu `.sonstige`) sagt mehr, als `kostenersatzEntfaellt = false` heißt („entfällt nicht nach Abs 2“).
- **`TirWFG/Foerderungswerber.lean`, Befund-Titel „Eigenmittel fehlen nur bei Errichtung oder Ersterwerb …“:** verkehrt, gemeint ist
  „Eigenmittel sind nur … nötig“. `eigenmittel_pflicht` zeigt `istErrichtungOderErsterwerb = false` (Sanierung) nicht; der Zweig ist
  ohne Beispiel. `ergebnis`/`feststehendAusgeschlossen` sprechen vom „Förderungskredit“, Beihilfen (§ 17 Abs 4) sind nicht modelliert.
- **`TMSG/Anspruch.lean`:** Der Kopf und der Docstring zu `ausgeschlossen` sprechen von § 3 Abs 4 lit a bis d, der Code liest auch
  `tourist` (lit e) und `studierendOhneErwerb` (lit f), die im Zitat fehlen. Für lit b, c, e, f und `tatsaechlichInTirol` gibt es kein
  Beispiel (nur `strafhaft`); Mutationen daran überleben. Dasselbe in `KtnSHG/Anspruch.lean` für `ausreisepflichtig`,
  `anderweitigVersorgt`, `stationaer`, `dauerhaftNiedergelassen = false`; dort sind außerdem die Zweige `.subsidiaer => nein` und
  `.asylwerber => nein` von `anspruch` unerreichbar (schon in `ausgeschlossen` abgefangen).
- **`OoeSHG/Anspruch.lean`, `fuenf_jahre_nur_18_19`:** Die Grenze ist nur mit 24 und 60 Monaten gezeigt, 59 Monate fehlen (beidseitig
  abgesichert wäre 59/60). `Person.rechtmaessig` ist für Staatsbürger Pflichtfeld; `rechtmaessig := false` bei einem Staatsbürger führt in
  die Härteprüfung, was der Text nicht vorsieht.
- **`KtnWBFG/Foerderungswerber.lean`:** `nutzflaeche_stufen` (Docstring nennt 1, 6 und 7 Personen, der Satz beweist 2 bis 5; die anderen
  stehen in `nutzflaeche_grenzen`, das keinen Docstring hat). Es gibt keine Prüffunktion „Nutzfläche nicht übersteigt“, nur die
  Grenzwerte; ein Beispiel auf beiden Seiten (130/131 m²) fehlt, `frage_ktn_nutzflaeche` rechnet ad hoc. Das Beispiel zu `grenze_monoton`
  (zwei Personen mit 74 000 Euro bekommen, eine Person nicht) beweist nur die erste Hälfte (`beispielZweiPersonen`); die zweite Hälfte steht
  nirgends. Der Abschnitt „## Modell“ im Kopf („Wer die Voraussetzungen erfüllt, ist in diesem Modell begünstigt“) passt nicht zu
  `ausgang` (versagt bei > 30 %).
- **`SbgWFG/Foerderungswerber.lean`:** Kein Beispiel für `wohnbedarf`, `hauptwohnsitzAbsicht`, `eigentumErworben`,
  `dreiWohnungenOderBaulandModell` und den Erstmieter-Zweig von `uebergabeOk` (Mutanten überleben). `frist_zwoelf_monate` hat keinen
  Docstring; der Befund sagt „darüber nie“ ohne die Hypothese `aufgabeEntfaelltAbs3 = false` zu nennen. Die Übergabefrist ist monatsgenau
  („12 Monate zulässig, 13 nicht“): Eine Übergabe vor zwölf Monaten und einem Tag ist damit nicht unterscheidbar (kleinste Einheit).
- **`VbgWBFG/Foerderungswerber.lean`:** `Fall.eigentumOderBaurecht` wird laut Docstring auch für die Erneuerung verwendet („bei Erneuerung:
  Eigentum am Wohnhaus“), `ergebnis` liest es im Zweig `.erneuerung` nicht. `erneuerung_20_jahre`: zweiter Teil prüft nur „nicht
  ausgeschlossen“, der Docstring sagt „mit 20 Jahren schon [zulässig]“. „Beihilfe scharf am Hundertsatz“ (`zumutbar_beispiel`) ist ein
  Einzelbeispiel, kein Grenzfall. Die Abrundungs-Lesart (`prozent * einkommen / 100`) hat kein Beispiel mit gebrochenem Betrag; der Befund
  zum Rechtssatz VwGH Ra 2017/01/0013 hat keinen Lean-Satz, und der Kopf sagt selbst, dass der Rechtssatz im Modell nicht verwendet wird
  (dann ist „Rechtsprechungssatz“ im Befund irreführend). `baubewilligungJahre` in ganzen Jahren, „mindestens 20 Jahre zurückliegt“ lässt
  Tage offen.
- **`NOeSHAG/Ersatz.lean`, `ersatzgrund`:** Vier Bool-Argumente hintereinander (`z1 z2 z3 erwerbstaetig`), Vertauschung wird vom Typ nicht
  bemerkt; nur Beispiele, kein Satz für `rechtsanspruch = false` (Allsatz).

## Ohne Befund

Keine verbotenen Konstrukte (`sorry`, `axiom`, `native_decide`) in den gelesenen Dateien. Keine Wertung als `Bool`-Default. Die
Rechtsprechungsabschnitte sind ehrlich („0 Treffer“, „kein Rechtssatz zu den hier modellierten Regeln“). Die Lesarten der Fristen
(„im dritten/fünften Jahr noch rechtzeitig“) sind im Docstring genannt und mit beidseitigen Grenzbeispielen gezeigt (Bgld, NÖ, Sbg).
Gegen den Normtext (RIS) wurde hier nichts geprüft; K3-11 und K3-17 hängen am Wortlaut und sind dort zu bestätigen.

## Erledigung

Geprüft gegen Code und die Gesetzestexte (Dateiköpfe, `.ris-cache/LTI40051022.txt`, Text von § 14 MSG Tir aus dem RIS); gebaut mit `--wfail`:
alle berührten Module und die drei Fragen-Dateien. Geänderte Definitionen (Verhalten): `SbgWFG.fristWertung`/`Fall` (Ermessen als `Wertung`, siehe K3-3) und
`TirWFG.ergebnis` (Begünstigung nur für natürliche Personen, siehe Rechtsreview 2.3); alle anderen Änderungen sind Prosa, Sätze, Beispiele, Namen.

| Fund | verifiziert | Erledigung |
|---|---|---|
| K1-1 | ja | Prosa und Docstrings auf „sinkt nie“ (schwach steigend), „ab zwei Personen“ gestrichen; Befund nennt 70, 140, 185, 230 v. H. |
| K2-1 | ja | `.fremd` ist jetzt im Docstring und Befund als „nicht im Kreis des Satzes 2 / Abs 4“ definiert, `musterFremd` heißt nicht mehr „Drittstaatsangehörige“; Satz `fremd_gegen_gleichstellbar` (TMSG, KtnSHG) zeigt den Unterschied. Verhalten unverändert; `.fremd` bleibt eine Eingabe über den Kreis (Alternative `zwingendGeboten` auch für `.fremd` bewusst nicht gewählt, Harald könnte das entscheiden). |
| K2-2 | ja | Befund `asylwerber_privat` korrigiert; Allsatz `asylwerber_nie_oeffentlich` neu. |
| K3-1 | ja | Befund und Docstring: „scharf“ bezieht sich auf die Rechtsfolge (ungekürzt auf 25 % Kürzung), kein Versagungsgrund; Allsatz `einkommen_grenze_scharf_allgemein`. |
| K3-2 | ja | Parameter bleibt (Lesbarkeit der Aufrufe), Satz `ausgang_art_unerheblich` beweist die Unerheblichkeit, Kommentar im Code. |
| K3-3 | ja | `SbgWFG`: `volljaehrig` + `absehenVolljaehrigkeit : Wertung`, `dienstnehmerwohnung` + `absehenAbs3Satz2 : Wertung` (Definition geändert), Satz `absehen_ist_ermessen`. `KtnWBFG`: Bool-Felder bleiben, Annahme im Docstring von `ausgang` und unter „Nicht modelliert“ ausgewiesen (Umbau auf `Wertung` wäre größeres Paket). `wohnbedarf`/`hauptwohnsitzAbsicht` (Sbg) als entschiedene Eingaben ausgewiesen. |
| K3-4 | ja | Docstrings von `anspruch` (TMSG, KtnSHG): `ja` heißt Personenkreis, Notlage nicht geprüft; KtnSHG `aufAnspruch` und Satz `haerte_ist_befugnis_kein_anspruch`; Frage Tirol mit Annahme „Notlage liegt vor“. |
| K3-5 | ja | `OoeSHG`: Lesart zum Relativsatz im Docstring, weite Lesart `fuenfJahreFuer1819Weit`, Satz `lesarten_abs4_unterschied`; Grenze 59/60 ergänzt; „notwendige Bedingung“ im Docstring. KtnSHG: kein Fund (wie im Review). |
| K3-6 | teilweise | Lesart zu Abs 2/Abs 3 bei Asylwerbern im Docstring von `asylwerber_nie_oeffentlich` ausgewiesen; Modelländerung nicht nötig. |
| K3-7 | ja | Nicht behoben: `Verfeinerbar`/`Monoton` für `Form` ist rückwirkender Zwang (AGENTS 3.2: nur bei Berührung, größeres Paket); Allsatz und Touristeneinreise-Zweig (`touristeneinreise_haerte`) ergänzt. |
| K3-8 | ja | Allsatz `wohnbedarf_hoechstens_viertel`, Rundungsbeispiel `wohnbedarf_rundung`; Docstring von `summe` („rundet ab“); Befund angepasst. |
| K3-9 | ja | Nicht behoben (Eingabe `mietMonate` bleibt): Lesart unter „Nicht modelliert“ ausgewiesen; Umstellung auf Tage ist ein eigenes Paket. |
| K3-10 | ja | Docstring: `angenommen` = rechtzeitig angenommen, keine Kalenderrechnung; „Nicht modelliert“: Fristende mit Kalender, `sperreMonate` nur Konstante. Umbau auf `Fristende`-Bausteine nicht gemacht (eigenes Paket). |
| K3-11 | ja | `kautionUebernehmbar` in `kautionNichtAusgeschlossen` umbenannt (Modul, Fragen); „anteilsmäßig“ steht im RIS-Text von § 14 Abs 3 lit d Satz 1 (Zitat im Kopf ist gekürzt, Wortlaut geprüft); Docstring ergänzt. |
| K3-12 | ja | Satz ersetzt durch `zwoelf_monate_einmal_zulaessig` (Aussage über `monatlichZulaessig` und `einmalZulaessig`), Befund angepasst. |
| K3-13 | ja | Docstring von `anspruch_fremd_bleibt_nach_frist` auf „nur für das Muster“ gekürzt. |
| K3-14 | ja | `neubau_ohne_staatsbuerger_nein` jetzt für jeden Neubau (`h2 : vorhaben ≠ .erneuerung`); neu `neubau_ohne_finanzierung_nein`; Befund und Docstrings angepasst. |
| K3-15 | ja | Beispiel umbenannt `beispielMietwohnungOhneGrenze`, neu `beispielMietwohnungOhneBedarf` und Satz `lesarten_mietwohnung_bedarf` (zeigt den Unterschied der Lesarten). |
| K3-16 | ja | Befund nennt die Annahme eines einheitlichen Hundertsatzes, Titel angepasst; § 15 unter „Nicht modelliert“; `wohnbeihilfe_nie_negativ` als Entfaltung ausgewiesen. |
| K3-17 | ja | Wortlaut geprüft (`LTI40051022`): lit a Z 1 bis 3 nennen Eigenheime, Wohnungen, Sanierung und Wohnheime; Zitat im Kopf ergänzt. Offen bleibt der Mietwohnbau natürlicher Personen (Z 4 „förderbare Vorhaben im Sinn des dritten Abschnittes“ nicht geprüft): als Lesart ausgewiesen. |
| K3-18 | ja | Als Entfaltung ausgewiesen, Satz `weitlaeufig_unabhaengig_vom_pflegebereich` neu. |
| K3-19 | ja | Befund neu formuliert (Intervallgrenze, keine Gesamtaussage, Wertung „zugerechnet werden kann“, zusammenhängender Zeitraum); § 43 Abs 1 Satz 2 unter „Nicht modelliert“; `voraussetzungenErfuellt` = „alle modellierten“. |
| K3-20 | ja | Befund: einheitliche Frist ist Lesart des Wortlauts „nach diesem Abschnitt“; Randmonate als Lesart genannt; Satz zum Unterschied zur Tageszählung nicht ergänzt (Tageszählung nicht modelliert). |
| K3-21 | ja | Alle fünf Antworten mit Annahmen versehen; `frage_ktn_subsidiaer` beweist jetzt auch die Tiroler Hälfte. |
| Klasse 4 | ja | Behoben: Bgld-Satzfehler, `frist_frueher_nie_spaeter` ohne ungenutzte Hypothese, Tir-Befundtitel, `eigenmittel_nur_bei_verdichtet_oder_wohnheim` und Sanierungsbeispiel, `erbe_grundbuch_unerheblich`. Offen (nur Prüf-/Beispielabdeckung, kein Fehler): Mutationsbeispiele für TMSG lit b/c/e/f, KtnSHG Z 3/6/7, `nutzflaeche_stufen`, Sbg-Beispiele `wohnbedarf` u. a., Vbg-Abrundungsbeispiel, `ersatzgrund`-Reihenfolge der Bool-Argumente. |
