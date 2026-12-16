import AustrianLawLean.Grundlagen.Wertung

/-!
# Fruchtnießung: Gegenstand, Ertrag, Lasten, Erhaltung, Beschreibung und Ende (§§ 510 bis 513, 518, 519 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 510 (`NOR12018237`), § 511 (`NOR12018238`), § 512 (`NOR12018239`), § 513 (`NOR12018240`), § 518 (`NOR12018245`), § 519 (`NOR12018246`). Die Bauführungen und Verbesserungen des Fruchtnießers (§§ 514 bis 517) stehen in `ABGB.FruchtniessungBauten`, der Gebrauch und die Wohnung in `ABGB.Dienstbarkeiten`, das Recht des Eigentümers bei der Wohnung (§ 522) in `ABGB.WohnungsrechtEigentuemer`.

Zitate:
* **§ 510 ABGB:** „Verbrauchbare Sachen sind an sich selbst kein Gegenstand des Gebrauches oder der Fruchtnießung, sondern nur ihr Werth. Mit dem baren Gelde kann der Berechtigte nach Belieben verfügen; Wird aber ein bereits anliegendes Capital zum Fruchtgenusse oder Gebrauche bewilliget; so kann der Berechtigte nur die Zinsen fordern.“
* **§ 511 ABGB:** „Der Fruchtnießer hat ein Recht auf den vollen, sowohl gewöhnlichen als ungewöhnlichen, Ertrag; ihm gehört daher auch die mit Beobachtung der bestehenden Bergwerksordnung erhaltene reine Ausbeute von Bergwerksantheilen, und das forstmäßig geschlagene Holz. Auf einen Schatz, welcher in dem zur Fruchtnießung bestimmten Grunde gefunden wird, hat er keinen Anspruch.“
* **§ 512 ABGB:** „Als ein reiner Ertrag kann aber nur das angesehen werden, was nach Abzug aller nöthigen Auslagen übrig bleibt. Der Fruchtnießer übernimmt also alle Lasten, welche zur Zeit der bewilligten Fruchtnießung mit der dienstbaren Sache verbunden waren, mithin auch die Zinsen der darauf eingetragenen Capitalien. Auf ihn fallen alle ordentliche und außerordentliche, von der Sache zu leistende Schuldigkeiten, in so fern sie aus den während der Dauer der Fruchtnießung gezogenen Nutzungen bestritten werden können; er trägt auch die Kosten, ohne welche die Früchte nicht erzielet werden.“
* **§ 513 ABGB:** „Der Fruchtnießer ist verbunden, die dienstbare Sache als ein guter Haushälter in dem Stande, in welchem er sie übernommen hat, zu erhalten, und aus dem Ertrage die Ausbesserungen, Ergänzungen und Herstellungen zu besorgen. Wird dessen ungeachtet der Werth der dienstbaren Sache bloß durch den rechtmäßigen Genuß ohne Verschulden des Fruchtnießers verringert; so ist er dafür nicht verantwortlich.“
* **§ 518 ABGB:** „Zur Erleichterung des Beweises der gegenseitigen Forderungen, sollen der Eigenthümer und der Fruchtnießer eine beglaubte Beschreibung aller dienstbaren Sachen aufnehmen lassen. Ist sie unterlassen worden; so wird vermuthet, daß der Fruchtnießer die Sache sammt allen zur ordentlichen Benützung derselben erforderlichen Stücken in brauchbarem Zustande von mittlerer Beschaffenheit erhalten habe.“
* **§ 519 ABGB:** „Nach geendigter Fruchtnießung gehören die noch stehenden Früchte dem Eigenthümer; doch muß er die auf deren Erzielung verwendeten Kosten dem Fruchtnießer oder dessen Erben, gleich einem redlichen Besitzer, ersetzen. Auf andere Nutzungen haben der Fruchtnießer oder dessen Erben den Anspruch nach Maß der Dauer der Fruchtnießung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 510 (1 Treffer), § 511 (17 Treffer, die ersten zehn gelesen, die übrigen sieben nicht abgefragt), § 512 (9 Treffer, alle gelesen), § 513 (14 Treffer, die ersten zehn gelesen, die übrigen vier nicht abgefragt), § 518 (1 Treffer, gelesen, betrifft Pacht und Nachkriegsrecht, nicht modelliert), § 519 (2 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH.
* **§ 511, OGH RS0011877** (`ECLI:AT:OGH0002:1987:RS0011877`, zuletzt 2025): »Dem Fruchtnießer stehen als Rechtsbesitzer alle Nutzungsbefugnisse und Verwaltungsbefugnisse und damit auch das Recht zur Vermietung und Verpachtung der Sache zu.« **RS0011849** (`ECLI:AT:OGH0002:1948:RS0011849`): Mit der Begründung des Fruchtgenusses trete der Fruchtnießer in bestehende Bestandverträge ein. Beides nicht modelliert (Bestandrecht, `ABGB.Bestandvertrag`).
* **§ 511, OGH RS0015307** (`ECLI:AT:OGH0002:1960:RS0015307`, zuletzt 1998): »Zum Begriff des "forstmäßig geschlagenen Holzes" im § 511 ABGB. Der Wert des im Raubbau, dh nicht forstmäßig gewonnenen und verwendeten Holzes ist dem Eigentümer gemäß § 1041 ABGB zu ersetzen.« Das Modell führt es als Lesart (`holzraubbauAnspruch`). **RS0011863** (`ECLI:AT:OGH0002:1988:RS0011863`): Der dem Fruchtnießer gleichgestellte Vorerbe habe ein Recht auf das forstmäßig geschlagene Holz, zu einer Rodung, die eine Widmungsänderung bedeute, sei er nicht berechtigt. **RS0109495:** Zur Frage, ob Schlägern und Entasten eine substanzschädigende Maßnahme ist. Nicht modelliert.
* **§ 511, OGH RS0011870, RS0011860, RS0011855, RS0011879, RS0015266** (je gelesen): Abwehrrechte des Fruchtnießers (RS0011870, RS0011860), Fruchtnießer eines ideellen Teils (RS0011855, RS0015266), Vermietung durch den Wohnungseigentümer (RS0011879). Nicht modelliert.
* **§ 512, OGH RS0011885** (`ECLI:AT:OGH0002:1984:RS0011885`): »Auch bei vereinbarter Unentgeltlichkeit des Fruchtgenußrechts hat der Berechtigte die Auslagen insoweit gem § 512 ABGB zu tragen, als sie in den Erträgnissen Deckung finden.« Das trägt die Höchstgrenze der Tragung (`ausNutzungenGetragen`, `tragung_hoechstens_nutzungen`).
* **§ 512, OGH RS0122435** (`ECLI:AT:OGH0002:2007:RS0122435`, 2007): »Für erst nach seinem Rechtserwerb begründete bücherliche Lasten haftet der Fruchtnießer selbst bei Vorrangeinräumung weder dem Vortretenden noch dem Eigentümer.« Siehe Spannungen.
* **§ 512, OGH RS0011887** (`ECLI:AT:OGH0002:1989:RS0011887`): Ob der Fruchtnießer die geernteten Früchte verkaufe oder selbst verbrauche, mache keinen Unterschied; bei der Berechnung des reinen Ertrages sei der Geldbetrag einzusetzen, den der Berechtigte bei Veräußerung erzielt hätte. **RS0111162** (`ECLI:AT:OGH0002:1998:RS0111162`): Der Fruchtnießer hafte für die ihm obliegenden Leistungen nur dem Eigentümer, nicht dessen Gläubigern (außer bei vereinbarter Schuldübernahme). **RS0011858:** »Die Bestimmung der §§ 511, 512 ABGB sind dispositiver Art.« **RS0015362, RS0015285, RS0015135, RS0036882** (je gelesen): Erträgnisse neuer Anlagen, Reallast, Vermögensteuer. Nicht modelliert.
* **§ 513, OGH RS0011900** (`ECLI:AT:OGH0002:1968:RS0011900`, zuletzt 2025): »Nach dieser Gesetzesstelle hat der Fruchtnießer die Erhaltungsarbeiten nur aus den Erträgen zu besorgen, während er aus eigenem hiezu nicht aufwenden muß.« Das Modell führt es (`ausNutzungenGetragen`). **RS0011903:** »§ 513 ABGB enthält dispositives Recht.« **RS0011889:** »Eine umfassende Erneuerung des Gebäudes stellt keine, dem Fruchtnießer gemäß § 513 ABGB obliegende Instandhaltung dar.«
* **§ 513, OGH RS0011917** (`ECLI:AT:OGH0002:1978:RS0011917`, zuletzt 2021): Der Fruchtnießer dürfe keine Veränderung vornehmen, welche das Wesen der dienstbaren Sache umgestalte, und müsse auf Verlangen des Eigentümers den früheren Zustand wiederherstellen. **RS0011906:** Der Eigentümer könne den Fruchtnießer wegen Substanzverletzungen auch auf Unterlassung belangen. **RS0126595:** Die dreijährige Frist für den Schadenersatz wegen Verletzung der Instandhaltungspflicht beginne nicht vor der Rückstellung der Sache. **RS0135340, RS0011890, RS0011908** (je gelesen): Erhaltung durch den Eigentümer, Mietrecht, Teilung des Aufwands. Nicht modelliert.
* **§ 519, OGH RS0015332** (Nacherben, Früchte ab dem Nacherbfall) und **RS0015276** (Bestandzinsminderung nach Ablauf des Fruchtgenussrechts, `ECLI:AT:OGH0002:1956:RS0015276`): gelesen, nicht modelliert.

## Spannungen

### § 512: Lasten, die erst nach der Bewilligung eingetragen werden
**Art:** Ergänzung

**Wortlaut:** § 512 „Der Fruchtnießer übernimmt also alle Lasten, welche zur Zeit der bewilligten Fruchtnießung mit der dienstbaren Sache verbunden waren, mithin auch die Zinsen der darauf eingetragenen Capitalien.“ (`NOR12018239`)

**Rechtsprechung:** OGH RS0122435 (3 Ob 153/07g, 16. 8. 2007): »Für erst nach seinem Rechtserwerb begründete bücherliche Lasten haftet der Fruchtnießer selbst bei Vorrangeinräumung weder dem Vortretenden noch dem Eigentümer.«

**Modell:** Der Wortlaut nennt die Lasten zur Zeit der bewilligten Fruchtnießung und sagt zu späteren Lasten nichts; `uebernimmtLast` gibt dafür nach dem Wortlaut `offen`, nach dem Rechtssatz `nein`, soweit es sich um bücherliche Lasten handelt (`lesarten_weichen_ab`). Für nicht bücherliche spätere Lasten bleibt auch die Rechtsprechungslesart `offen` (der Rechtssatz nennt nur bücherliche Lasten).

### § 511: Holz aus Raubbau
**Art:** Ergänzung

**Wortlaut:** § 511 „ihm gehört daher auch […] das forstmäßig geschlagene Holz.“ (`NOR12018238`)

**Rechtsprechung:** OGH RS0015307 (6 Ob 8/60, zuletzt 1 Ob 302/97m, 24. 2. 1998): »Der Wert des im Raubbau, dh nicht forstmäßig gewonnenen und verwendeten Holzes ist dem Eigentümer gemäß § 1041 ABGB zu ersetzen.«

**Modell:** Der Wortlaut nennt nur das forstmäßig geschlagene Holz und sagt zum Holz aus Raubbau nichts (`holzraubbauAnspruch` mit `Lesart511.wortlaut` gibt `offen`); der Rechtssatz ordnet den Wert dem Eigentümer zu (`Lesart511.rechtsprechung` gibt `nein` für den Fruchtnießer). Beide gehen genau beim Raubbau auseinander (`lesarten_511_weichen_beim_raubbau_ab`).

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 510 sagt nicht, was „Gebrauch“ oder „Fruchtnießung“ an Geld über das „nach Belieben verfügen“ und über die „Zinsen“ hinaus bedeutet; das Modell führt nur die Berechtigung als Aufzählung.
* § 512 Satz 3 sagt „in so fern sie aus den … Nutzungen bestritten werden können“: Gemeint sein kann, dass jede Schuldigkeit ganz oder gar nicht auf den Fruchtnießer fällt, oder dass er bis zur Höhe der Nutzungen trägt. Das Modell folgt der zweiten Lesart, die RS0011885 stützt (»insoweit … als sie in den Erträgnissen Deckung finden«); wer den Rest trägt, sagt § 512 nicht (`ungedeckterRest` ist nur der Betrag).
* § 512 Satz 4 sagt „er trägt auch die Kosten, ohne welche die Früchte nicht erzielet werden“, ohne die Wendung „in so fern“ des Satzes 3; ob auch diese Kosten nur bis zur Höhe der Nutzungen getragen werden, sagt der Wortlaut nicht. Das Modell führt Satz 4 nur als Frage, ob die Kosten zu tragen sind (`traegtErzielungskosten`), nicht als Höchstgrenze. Die Erzielungskosten für zum Ende der Fruchtnießung noch stehende Früchte ersetzt der Eigentümer nach § 519 Satz 1.
* § 513 Satz 2 sagt „bloß durch den rechtmäßigen Genuß ohne Verschulden“; was ein rechtmäßiger Genuss ist und wann Verschulden vorliegt, regelt der Wortlaut nicht. Das Modell führt beides als Eingabe, das Verschulden als Wertung.
* § 518 sagt „vermuthet“, nicht, ob die Vermutung widerlegbar ist. Das Modell gibt nur die Beweisgrundlage an (`beweisgrundlage`), nicht das Gegenbeweisrecht.
* § 518 Satz 1 sagt „sollen … aufnehmen lassen“; die Norm knüpft nur die Vermutung des Satzes 2 an das Unterlassen, keine eigene Rechtsfolge (Sollvorschrift, Zweck: Beweiserleichterung). Das Modell führt die Pflicht nicht als eigene Aussage (siehe Nicht modelliert).
* § 519 sagt „nach Maß der Dauer“, nicht, auf welchen Zeitraum die Dauer zu beziehen ist (Kalenderjahr, Erntejahr, Zahlungsperiode); das Modell nimmt Dauer und Gesamtdauer als Eingabe.

## Befunde

* **§ 510: Verbrauchbare Sachen sind nie Gegenstand von Gebrauch und Fruchtnießung, nur ihr Wert (`verbrauchbar_nie_gegenstand`); bares Geld steht zur Verfügung, anliegendes Kapital liefert nur Zinsen (`berechtigung_bargeld_kapital`).**
* **§ 511: Gewöhnlicher und ungewöhnlicher Ertrag, die Bergwerksausbeute bei Beachtung der Bergwerksordnung und das forstmäßig geschlagene Holz gehören dem Fruchtnießer, der Schatz nie (`schatz_nie`, `ertrag_gehoert_gdw`, `ertrag_offen_nein_gdw`).**
* **§ 512 und § 513: Der Fruchtnießer trägt Schuldigkeiten und Erhaltung nur aus den Nutzungen, nie mehr als die Nutzungen und nie mehr als die Schuldigkeit; sind die Nutzungen gleich null, trägt er nichts (`tragung_hoechstens_nutzungen`, `tragung_hoechstens_betrag`, `tragung_gdw`, `ohne_nutzungen_keine_tragung`, `rest_plus_tragung`).**
* **§ 512 Satz 4: Die Kosten, ohne die die Früchte nicht erzielt werden, trägt der Fruchtnießer; sonst sagt der Satz nichts, er spricht den Fruchtnießer nie frei (`erzielungskosten_gdw`, `erzielungskosten_nie_nein`).**
* **§ 513 Satz 2: Eine Wertminderung bloß durch rechtmäßigen Genuss ohne Verschulden hat der Fruchtnießer nie zu verantworten; die Norm sagt sonst nichts (`nie_ja_verantwortlich`, `genuss_ohne_verschulden_keine_verantwortung`, `ohne_genuss_keine_aussage`).**
* **§ 518 Satz 2: Ohne beglaubte Beschreibung gilt die Vermutung des brauchbaren Zustands von mittlerer Beschaffenheit, mit Beschreibung nicht (`beispiele_518`).**
* **§ 519: Der Anspruch auf andere Nutzungen wächst mit der Dauer, ist nie größer als die gesamten Nutzungen und deckt sie bei voller Dauer ganz ab (`anteil_hoechstens_gesamt`, `anteil_volle_dauer`, `anteil_ohne_dauer`, `anteil_monoton`).**
* **Nicht-Leerheit:** `beispiele_tragung`, `beispiele_erzielungskosten`, `beispiele_ertrag` und `beispiele_anteil` erreichen jeden Ausgang ihrer Entscheidungsfunktionen.

**Annahmen:** (1) Beträge sind ganze Cent; die Teilung in § 519 rundet ab. (2) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (3) Die Lesart zu § 512 Satz 3 ist die der Höchstgrenze (siehe Wortlautfragen).

## Nicht modelliert

* § 510: die Höhe der Zinsen, die Begründung der Fruchtnießung an Forderungen und Wertpapieren (RS0105021, Rechtssatz des Reichsgerichts von 1940, hier nicht modelliert), die Frage, ob eine Sache verbrauchbar ist (§ 301).
* § 511: Bergwerksordnung und Forstrecht, Eintritt in Bestandverträge (RS0011849), Vermietungsrecht (RS0011877), Abwehrrechte (RS0011870).
* § 512: Satz 2 zweiter Halbsatz („mithin auch die Zinsen der darauf eingetragenen Capitalien“) ist eine Erläuterung der übernommenen Lasten, kein eigener Tatbestand; die eingetragene Last und ihre Zinsen sind im Modell eine Last (Feld bücherlich), die Tilgung des Kapitals selbst nennt der Satz nicht. Das Ergebnis, wer den ungedeckten Rest trägt, die Berechnung des reinen Ertrags bei Eigenverbrauch (RS0011887) und die Haftung gegenüber Gläubigern des Eigentümers (RS0111162).
* § 513 Satz 1: das Gebot, die Sache „als ein guter Haushälter in dem Stande, in welchem er sie übernommen hat“ zu erhalten, ist ein unbestimmter Maßstab ohne messbare Eingabe; modelliert ist nur die Kostentragung „aus dem Ertrage“. Die Instandhaltung im Einzelnen (RS0011889), Substanzverletzung und Unterlassungsklage (RS0011917, RS0011906), die Verjährung des Schadenersatzes (RS0126595).
* § 518 Satz 1: die Sollvorschrift an Eigentümer und Fruchtnießer, eine beglaubte Beschreibung aufnehmen zu lassen; sie hat keine eigene Rechtsfolge (nur die Vermutung des Satzes 2 knüpft am Unterlassen an). Die förmliche Beschreibung selbst (Beglaubigung) und ihre Beweiskraft.
* § 519: Früchte und Nutzungen im Einzelnen (Unterscheidung, Zeitpunkt der Ernte), die Berechnung des Kostenersatzes „gleich einem redlichen Besitzer“ (§§ 330 ff), die Nacherbschaft (RS0015332).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 510 bis 513, 518, 519 ABGB (Fruchtgenuss: Berechtigung, Ertrag, Lasten, Wertminderung, Beweis, Ende), OGH RS0122435 | `verbrauchbar_nie_gegenstand`, `berechtigung_bargeld_kapital`, `schatz_nie`, `ertrag_gehoert_gdw`, `tragung_hoechstens_nutzungen`, `tragung_hoechstens_betrag`, `tragung_gdw`, `ohne_nutzungen_keine_tragung`, `rest_plus_tragung`, `nie_ja_verantwortlich`

namespace AustrianLawLean.ABGB.FruchtniessungErtragLasten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 510: Gegenstand von Gebrauch und Fruchtnießung -/

/-- Woran Gebrauch oder Fruchtnießung bewilligt wird (§ 510). -/
inductive GegenstandArt where
  /-- Eine verbrauchbare Sache, die kein bares Geld ist (§ 510 Satz 1). -/
  | verbrauchbareSache
  /-- Bares Geld (§ 510 Satz 2 Halbsatz 1). -/
  | bareGeld
  /-- Ein bereits anliegendes Kapital (§ 510 Satz 2 Halbsatz 2). -/
  | anliegendesKapital
  /-- Eine nicht verbrauchbare Sache: gewöhnlicher Gegenstand von Gebrauch und Fruchtnießung. -/
  | nichtVerbrauchbareSache
  deriving DecidableEq, Repr

/-- Was der Berechtigte erhält. -/
inductive Berechtigung where
  /-- „nur ihr Werth“: Gegenstand ist der Wert, nicht die Sache selbst. -/
  | nurWert
  /-- „nach Belieben verfügen“. -/
  | verfuegungNachBelieben
  /-- „nur die Zinsen fordern“. -/
  | nurZinsen
  /-- Gebrauch oder Fruchtnießung an der Sache selbst. -/
  | gebrauchOderFruchtgenuss
  deriving DecidableEq, Repr

/-- § 510: Die Berechtigung nach Art des Gegenstands. -/
def fruchtgenussBerechtigung : GegenstandArt → Berechtigung
  | .verbrauchbareSache => .nurWert
  | .bareGeld => .verfuegungNachBelieben
  | .anliegendesKapital => .nurZinsen
  | .nichtVerbrauchbareSache => .gebrauchOderFruchtgenuss

/-- **Befund (§ 510 Satz 1):** Eine verbrauchbare Sache ist nie Gegenstand von Gebrauch oder Fruchtnießung; der Berechtigte hat nur ihren Wert. -/
theorem verbrauchbar_nie_gegenstand (g : GegenstandArt) (h : g = .verbrauchbareSache) :
    fruchtgenussBerechtigung g = .nurWert := by
  subst h; rfl

/-- **Befund (§ 510 Satz 2):** Am baren Geld hat der Berechtigte die freie Verfügung, am anliegenden Kapital nur die Zinsen. -/
theorem berechtigung_bargeld_kapital :
    fruchtgenussBerechtigung .bareGeld = .verfuegungNachBelieben ∧
    fruchtgenussBerechtigung .anliegendesKapital = .nurZinsen := by
  decide

/-- **Befund (§ 510, Gegenprobe):** Gebrauch oder Fruchtnießung an der Sache selbst gibt es nur bei der nicht verbrauchbaren Sache. -/
theorem sache_selbst_nur_unverbrauchbar (g : GegenstandArt) :
    fruchtgenussBerechtigung g = .gebrauchOderFruchtgenuss ↔ g = .nichtVerbrauchbareSache := by
  cases g <;> decide

/-- **Beispiele (§ 510, jeder Ausgang):** Vier Gegenstände, vier Berechtigungen. -/
theorem beispiele_510 :
    fruchtgenussBerechtigung .verbrauchbareSache ≠ fruchtgenussBerechtigung .bareGeld ∧
    fruchtgenussBerechtigung .bareGeld ≠ fruchtgenussBerechtigung .anliegendesKapital ∧
    fruchtgenussBerechtigung .anliegendesKapital ≠ fruchtgenussBerechtigung .nichtVerbrauchbareSache := by
  decide

/-! ## § 511: Der Ertrag des Fruchtnießers -/

/-- Eine Art von Ertrag oder Fund aus der dienstbaren Sache (§ 511). -/
inductive ErtragArt where
  /-- Gewöhnlicher Ertrag. -/
  | gewoehnlich
  /-- Ungewöhnlicher Ertrag. -/
  | ungewoehnlich
  /-- Reine Ausbeute von Bergwerksanteilen bei Beobachtung der Bergwerksordnung. -/
  | bergwerksausbeuteMitBeachtung
  /-- Ausbeute ohne Beobachtung der Bergwerksordnung: der Wortlaut sagt nichts. -/
  | bergwerksausbeuteOhneBeachtung
  /-- Forstmäßig geschlagenes Holz. -/
  | holzForstmaessig
  /-- Holz aus Raubbau, also nicht forstmäßig gewonnen. -/
  | holzRaubbau
  /-- Ein Schatz, der im Grund gefunden wird. -/
  | schatz
  deriving DecidableEq, Repr

/-- § 511 nach dem Wortlaut: Gehört der Ertrag dem Fruchtnießer? Was der Wortlaut nicht nennt (Ausbeute ohne Beachtung der Bergwerksordnung, Holz aus Raubbau), ist `offen`. -/
def ertragGehoert : ErtragArt → Wertung
  | .gewoehnlich => ja
  | .ungewoehnlich => ja
  | .bergwerksausbeuteMitBeachtung => ja
  | .bergwerksausbeuteOhneBeachtung => offen
  | .holzForstmaessig => ja
  | .holzRaubbau => offen
  | .schatz => nein

/-- **Befund (§ 511 Satz 2):** Auf einen Schatz im Grund hat der Fruchtnießer keinen Anspruch. -/
theorem schatz_nie : ertragGehoert .schatz = nein := rfl

/-- **Befund (§ 511 Satz 1):** Der Ertrag gehört dem Fruchtnießer feststehend genau dann, wenn er gewöhnlich oder ungewöhnlich, Bergwerksausbeute mit Beachtung der Bergwerksordnung oder forstmäßig geschlagenes Holz ist. -/
theorem ertrag_gehoert_gdw (e : ErtragArt) :
    ertragGehoert e = ja ↔
      (e = .gewoehnlich ∨ e = .ungewoehnlich ∨ e = .bergwerksausbeuteMitBeachtung ∨ e = .holzForstmaessig) := by
  cases e <;> decide

/-- **Befund (§ 511):** Unentschieden (`offen`) ist der Anspruch genau bei der Bergwerksausbeute ohne Beachtung der Bergwerksordnung und beim Holz aus Raubbau, `nein` genau beim Schatz. -/
theorem ertrag_offen_nein_gdw (e : ErtragArt) :
    (ertragGehoert e = offen ↔ (e = .bergwerksausbeuteOhneBeachtung ∨ e = .holzRaubbau)) ∧
    (ertragGehoert e = nein ↔ e = .schatz) := by
  cases e <;> decide

/-- Lesarten zum Holz aus Raubbau (siehe Spannungen). -/
inductive Lesart511 where
  /-- Wortlaut: § 511 nennt nur das forstmäßig geschlagene Holz. -/
  | wortlaut
  /-- OGH RS0015307: Der Wert des Raubbauholzes ist dem Eigentümer zu ersetzen. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Gehört der Wert des Holzes aus Raubbau dem Fruchtnießer? Wortlaut: offen; Rechtsprechung: nein. Alle übrigen Arten richten sich nach dem Wortlaut. -/
def holzraubbauAnspruch (l : Lesart511) (e : ErtragArt) : Wertung :=
  match l, e with
  | .rechtsprechung, .holzRaubbau => nein
  | _, e => ertragGehoert e

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau beim Raubbauholz auseinander. -/
theorem lesarten_511_weichen_beim_raubbau_ab (e : ErtragArt) :
    holzraubbauAnspruch .wortlaut e ≠ holzraubbauAnspruch .rechtsprechung e ↔ e = .holzRaubbau := by
  cases e <;> decide

/-- **Beispiele (§ 511, jeder Ausgang):** `ja`, `nein` und `offen` kommen vor. -/
theorem beispiele_ertrag :
    ertragGehoert .gewoehnlich = ja ∧ ertragGehoert .schatz = nein ∧ ertragGehoert .holzRaubbau = offen ∧
    holzraubbauAnspruch .rechtsprechung .holzRaubbau = nein ∧ holzraubbauAnspruch .wortlaut .holzForstmaessig = ja := by
  decide

/-! ## § 512: Lasten, Schuldigkeiten und reiner Ertrag -/

/-- § 512 Satz 1: Reiner Ertrag ist, „was nach Abzug aller nöthigen Auslagen übrig bleibt“ (ganze Cent, nie unter null). -/
def reinerErtrag (ertrag auslagen : Nat) : Nat := ertrag - auslagen

/-- **Befund (§ 512 Satz 1):** Der reine Ertrag und die Auslagen ergeben höchstens den Ertrag, und sind die Auslagen nicht größer, genau ihn. -/
theorem reinerErtrag_plus_auslagen (e a : Nat) (h : a ≤ e) : reinerErtrag e a + a = e := by
  unfold reinerErtrag; omega

/-- **Befund (§ 512 Satz 1, Grenzfall):** Übersteigen die Auslagen den Ertrag, ist der reine Ertrag null, nie negativ. -/
theorem reinerErtrag_null (e a : Nat) (h : e ≤ a) : reinerErtrag e a = 0 := by
  unfold reinerErtrag; omega

/-- § 512 Satz 3 und § 513 Satz 1: Der Fruchtnießer trägt einen Betrag (Schuldigkeit oder Erhaltungsaufwand) nur, „in so fern“ er „aus den während der Dauer der Fruchtnießung gezogenen Nutzungen bestritten werden“ kann (RS0011885, RS0011900): bis zur Höhe der Nutzungen. -/
def ausNutzungenGetragen (nutzungen betrag : Nat) : Nat := min nutzungen betrag

/-- Der Rest, den die Tragung aus den Nutzungen nicht deckt; wer ihn trägt, sagt § 512 nicht. -/
def ungedeckterRest (nutzungen betrag : Nat) : Nat := betrag - ausNutzungenGetragen nutzungen betrag

/-- **Befund (RS0011885, RS0011900):** Der Fruchtnießer trägt nie mehr als die Nutzungen. -/
theorem tragung_hoechstens_nutzungen (n b : Nat) : ausNutzungenGetragen n b ≤ n := by
  unfold ausNutzungenGetragen; omega

/-- **Befund (§ 512 Satz 3):** Er trägt nie mehr als den Betrag selbst. -/
theorem tragung_hoechstens_betrag (n b : Nat) : ausNutzungenGetragen n b ≤ b := by
  unfold ausNutzungenGetragen; omega

/-- **Befund (§ 512 Satz 3, beide Seiten der Grenze):** Reichen die Nutzungen, trägt er den ganzen Betrag; reichen sie nicht, genau die Nutzungen. -/
theorem tragung_gdw (n b : Nat) :
    (b ≤ n → ausNutzungenGetragen n b = b) ∧ (n < b → ausNutzungenGetragen n b = n) := by
  unfold ausNutzungenGetragen; constructor <;> intro h <;> omega

/-- **Befund (RS0011900):** Ohne Nutzungen trägt der Fruchtnießer nichts; er muss „aus eigenem“ nicht aufwenden. -/
theorem ohne_nutzungen_keine_tragung (b : Nat) : ausNutzungenGetragen 0 b = 0 := by
  unfold ausNutzungenGetragen; omega

/-- **Befund (§ 512):** Tragung und ungedeckter Rest ergeben den Betrag. -/
theorem rest_plus_tragung (n b : Nat) : ausNutzungenGetragen n b + ungedeckterRest n b = b := by
  unfold ungedeckterRest ausNutzungenGetragen; omega

/-- § 512 Satz 4: Trägt der Fruchtnießer „die Kosten, ohne welche die Früchte nicht erzielet werden“? `ja`, wenn feststeht, dass die Früchte ohne diese Kosten nicht erzielt werden (Wertung); sonst sagt der Satz nichts (`offen`, auch bei feststehendem Gegenteil: Dann sind es keine Kosten im Sinn des Satzes). Ob die Höchstgrenze des Satzes 3 (Nutzungen) auch hier gilt, sagt der Wortlaut nicht (siehe Wortlautfragen). -/
def traegtErzielungskosten (ohneKostenKeineFruechte : Wertung) : Wertung :=
  match ohneKostenKeineFruechte with
  | ja => ja
  | _ => offen

/-- **Befund (§ 512 Satz 4):** Der Fruchtnießer trägt die Erzielungskosten feststehend genau dann, wenn feststeht, dass die Früchte ohne sie nicht erzielt werden; sonst sagt der Satz nichts. -/
theorem erzielungskosten_gdw (w : Wertung) :
    traegtErzielungskosten w = ja ↔ w = ja := by
  cases w <;> decide

/-- **Befund (§ 512 Satz 4, Grenze):** Der Satz spricht den Fruchtnießer nie frei: Das Ergebnis ist nie `nein`. -/
theorem erzielungskosten_nie_nein (w : Wertung) : traegtErzielungskosten w ≠ nein := by
  cases w <;> decide

/-- **Beispiele (§ 512 Satz 4, jeder Ausgang):** Feststehend notwendige Erzielungskosten `ja`; sonst `offen`. -/
theorem beispiele_erzielungskosten :
    traegtErzielungskosten ja = ja ∧ traegtErzielungskosten nein = offen ∧ traegtErzielungskosten offen = offen := by
  decide

/-- Lesarten zu den Lasten, die erst nach der Bewilligung entstehen (siehe Spannungen). -/
inductive Lesart512 where
  /-- Wortlaut: § 512 nennt nur Lasten „zur Zeit der bewilligten Fruchtnießung“. -/
  | wortlaut
  /-- OGH RS0122435: Für später begründete bücherliche Lasten haftet der Fruchtnießer nicht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Eine Last der dienstbaren Sache. -/
structure Last where
  /-- Die Last war zur Zeit der bewilligten Fruchtnießung mit der Sache verbunden. -/
  bestandBeiBewilligung : Bool
  /-- Es ist eine bücherliche (im Grundbuch eingetragene) Last. -/
  buecherlich : Bool
  deriving DecidableEq, Repr

/-- § 512 Satz 2: Übernimmt der Fruchtnießer die Last? Bestand sie bei der Bewilligung, `ja`. Später begründet: Wortlaut `offen`; Rechtsprechung `nein` bei bücherlichen Lasten (RS0122435), sonst `offen`. -/
def uebernimmtLast (l : Lesart512) (x : Last) : Wertung :=
  if x.bestandBeiBewilligung then ja
  else match l with
    | .wortlaut => offen
    | .rechtsprechung => if x.buecherlich then nein else offen

/-- **Befund (§ 512 Satz 2):** Eine Last, die bei der Bewilligung bestand, übernimmt der Fruchtnießer in beiden Lesarten. -/
theorem bestandene_last_uebernommen (l : Lesart512) (b : Bool) :
    uebernimmtLast l ⟨true, b⟩ = ja := by
  cases l <;> simp [uebernimmtLast]

/-- **Befund (Spannung Ergänzung):** Die Lesarten gehen genau bei später begründeten bücherlichen Lasten auseinander. -/
theorem lesarten_weichen_ab (x : Last) :
    uebernimmtLast .wortlaut x ≠ uebernimmtLast .rechtsprechung x ↔ (x.bestandBeiBewilligung = false ∧ x.buecherlich = true) := by
  obtain ⟨a, b⟩ := x
  cases a <;> cases b <;> decide

/-- **Beispiele (§ 512, jeder Ausgang):** Bestehende Last `ja`, später begründete bücherliche Last nach der Rechtsprechung `nein`, nach dem Wortlaut `offen`. -/
theorem beispiele_tragung :
    uebernimmtLast .wortlaut ⟨true, true⟩ = ja ∧ uebernimmtLast .rechtsprechung ⟨false, true⟩ = nein ∧
    uebernimmtLast .wortlaut ⟨false, true⟩ = offen ∧ uebernimmtLast .rechtsprechung ⟨false, false⟩ = offen ∧
    ausNutzungenGetragen 100 80 = 80 ∧ ausNutzungenGetragen 80 100 = 80 ∧ ungedeckterRest 80 100 = 20 := by
  decide

/-! ## § 513 Satz 2: Wertminderung durch rechtmäßigen Genuss -/

/-- Eine Wertminderung der dienstbaren Sache (§ 513 Satz 2). Keine Voreinstellungen. -/
structure Wertminderung where
  /-- Der Wert ist „bloß durch den rechtmäßigen Genuß“ verringert worden. -/
  nurDurchRechtmaessigenGenuss : Bool
  /-- Verschulden des Fruchtnießers (Wertung). -/
  verschulden : Wertung

/-- § 513 Satz 2: Ist der Fruchtnießer für die Wertminderung verantwortlich? `nein` genau bei bloßem rechtmäßigem Genuss ohne Verschulden. Sonst trifft die Norm keine Aussage (`offen`); die Verantwortung folgt dann den allgemeinen Regeln, die dieses Modul nicht führt. Das Ergebnis ist nie `ja`. -/
def verantwortlichFuerWertminderung (w : Wertminderung) : Wertung :=
  if w.nurDurchRechtmaessigenGenuss then
    (match w.verschulden with
      | .nein => nein
      | _ => offen)
  else offen

/-- **Befund (§ 513 Satz 2):** Das Modell gibt für die Verantwortung nie `ja`: Die Norm befreit nur. -/
theorem nie_ja_verantwortlich (w : Wertminderung) : verantwortlichFuerWertminderung w ≠ ja := by
  obtain ⟨a, v⟩ := w
  cases a <;> cases v <;> decide

/-- **Befund (§ 513 Satz 2):** Bloß rechtmäßiger Genuss ohne Verschulden: nicht verantwortlich. -/
theorem genuss_ohne_verschulden_keine_verantwortung :
    verantwortlichFuerWertminderung ⟨true, nein⟩ = nein := rfl

/-- **Befund (§ 513 Satz 2, Gegenprobe):** Ohne rechtmäßigen Genuss trifft die Norm keine Aussage, auch wenn das Verschulden feststeht. -/
theorem ohne_genuss_keine_aussage (v : Wertung) : verantwortlichFuerWertminderung ⟨false, v⟩ = offen := by
  simp [verantwortlichFuerWertminderung]

/-- **Beispiele (§ 513, jeder Ausgang, Grenzen beidseitig):** Genuss ohne Verschulden `nein`; mit Verschulden und bei offenem Verschulden `offen`; ohne Genuss `offen`. -/
theorem beispiele_wertminderung :
    verantwortlichFuerWertminderung ⟨true, nein⟩ = nein ∧ verantwortlichFuerWertminderung ⟨true, ja⟩ = offen ∧
    verantwortlichFuerWertminderung ⟨true, offen⟩ = offen ∧ verantwortlichFuerWertminderung ⟨false, nein⟩ = offen := by
  decide

/-! ## § 518: Beweis durch beglaubte Beschreibung -/

/-- Worauf sich der Beweis über den Zustand bei der Übernahme stützt. -/
inductive Beweisgrundlage where
  /-- Eine beglaubte Beschreibung wurde aufgenommen. -/
  | beglaubteBeschreibung
  /-- Sie wurde unterlassen: Es wird „brauchbarem Zustande von mittlerer Beschaffenheit“ vermutet. -/
  | vermutungMittlereBeschaffenheit
  deriving DecidableEq, Repr

/-- § 518: Die Beweisgrundlage, je nachdem, ob die Beschreibung aufgenommen wurde. -/
def beweisgrundlage (beschreibungAufgenommen : Bool) : Beweisgrundlage :=
  if beschreibungAufgenommen then .beglaubteBeschreibung else .vermutungMittlereBeschaffenheit

/-- **Beispiele (§ 518 Satz 2, beide Seiten):** Mit beglaubter Beschreibung gilt sie, ohne sie die Vermutung eines brauchbaren Zustands von mittlerer Beschaffenheit. -/
theorem beispiele_518 :
    beweisgrundlage true = .beglaubteBeschreibung ∧ beweisgrundlage false = .vermutungMittlereBeschaffenheit := by
  decide

/-! ## § 519: Ende der Fruchtnießung -/

/-- Auf welche Nutzung sich das Ende bezieht (§ 519). -/
inductive NutzungAnEnde where
  /-- „noch stehende Früchte“. -/
  | stehendeFrucht
  /-- „andere Nutzungen“. -/
  | andereNutzung
  deriving DecidableEq, Repr

/-- Wem die Nutzung zusteht. -/
inductive Zuordnung where
  /-- Dem Eigentümer, der die Kosten der Erzielung ersetzen muss. -/
  | eigentuemerMitKostenersatz
  /-- Fruchtnießer oder Erben nach Maß der Dauer. -/
  | anteiligNachDauer
  deriving DecidableEq, Repr

/-- § 519: Zuordnung der Nutzung nach dem Ende der Fruchtnießung. -/
def zuordnungAmEnde : NutzungAnEnde → Zuordnung
  | .stehendeFrucht => .eigentuemerMitKostenersatz
  | .andereNutzung => .anteiligNachDauer

/-- § 519 Satz 2: Anteil des Fruchtnießers oder seiner Erben an den Nutzungen einer Gesamtdauer „nach Maß der Dauer der Fruchtnießung“ (ganze Cent, abgerundet; Gesamtdauer null ergibt null). -/
def anteilNachDauer (nutzungenGesamt dauer gesamtdauer : Nat) : Nat := nutzungenGesamt * dauer / gesamtdauer

/-- **Befund (§ 519 Satz 2):** Der Anteil ist nie größer als die gesamten Nutzungen, solange die Dauer nicht über die Gesamtdauer hinausgeht. -/
theorem anteil_hoechstens_gesamt (n d g : Nat) (h : d ≤ g) : anteilNachDauer n d g ≤ n := by
  unfold anteilNachDauer
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm g n]
  exact Nat.mul_le_mul_left n h

/-- **Befund (§ 519 Satz 2, Grenze oben):** Bei voller Dauer stehen dem Fruchtnießer die gesamten Nutzungen zu. -/
theorem anteil_volle_dauer (n g : Nat) (hg : 0 < g) : anteilNachDauer n g g = n := by
  unfold anteilNachDauer; exact Nat.mul_div_cancel n hg

/-- **Befund (§ 519 Satz 2, Grenze unten):** Ohne Dauer gibt es keinen Anteil. -/
theorem anteil_ohne_dauer (n g : Nat) : anteilNachDauer n 0 g = 0 := by
  unfold anteilNachDauer; simp

/-- **Befund (§ 519 Satz 2):** Je länger die Fruchtnießung dauerte, desto mehr (nie weniger) steht zu. -/
theorem anteil_monoton (n d1 d2 g : Nat) (h : d1 ≤ d2) : anteilNachDauer n d1 g ≤ anteilNachDauer n d2 g := by
  unfold anteilNachDauer
  exact Nat.div_le_div_right (Nat.mul_le_mul_left n h)

/-- **Befund (§ 519 Satz 1 und 2):** Die stehenden Früchte gehören dem Eigentümer, andere Nutzungen werden nach der Dauer verteilt. -/
theorem stehende_fruechte_eigentuemer :
    zuordnungAmEnde .stehendeFrucht = .eigentuemerMitKostenersatz ∧ zuordnungAmEnde .andereNutzung = .anteiligNachDauer := by
  decide

/-- **Beispiele (§ 519, jeder Ausgang):** Halbe Dauer ergibt die Hälfte, volle Dauer alles, keine Dauer nichts; ungerade Beträge werden abgerundet. -/
theorem beispiele_anteil :
    anteilNachDauer 1000 6 12 = 500 ∧ anteilNachDauer 1000 12 12 = 1000 ∧ anteilNachDauer 1000 0 12 = 0 ∧
    anteilNachDauer 1001 6 12 = 500 ∧ anteilNachDauer 1000 1 3 = 333 := by
  decide

end AustrianLawLean.ABGB.FruchtniessungErtragLasten
