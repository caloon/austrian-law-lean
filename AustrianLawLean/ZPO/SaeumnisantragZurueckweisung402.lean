import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Säumnis und Beweis, Zurückweisung des Antrags auf Versäumungsurteil (§§ 401, 402, 403 ZPO)

Das Modul erfasst, was bei Säumnis einer Partei trotzdem gilt (§ 401: die von Amts wegen zu berücksichtigenden Umstände und die Beweisaufnahme), und die Gründe, aus denen der Antrag auf Versäumungsurteil zurückzuweisen ist (§ 402: fehlender Ladungsnachweis, offenkundiges Hindernis, nicht beschaffbare Nachweisung, einheitliche Streitgenossenschaft), mit dem Vorbehalt der Urteilsfällung, der Achttagesfrist nach dem Zustellnachweis und der Erstreckung der Tagsatzung, sowie die Folge der Aufhebung der Zurückweisung (§ 403). Ob ein Hindernis offenkundig ist, ist eine Wertung der Eingabe; feststehende Gründe schlagen offene. Die Prüfung der Schlüssigkeit selbst steht im Modul zu §§ 396 bis 400.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 401 (`NOR12020538`), § 402 (`NOR40030259`), § 403 (`NOR12020540`).

Zitate:
* **§ 401 ZPO:**
  * § 401 Abs 1: „Der Umstand, dass die Tagsatzung von einer Partei versäumt wird, ändert nichts an der Anwendung der Bestimmungen, welche festsetzen, was das Gericht von amtswegen zu berücksichtigen hat, und enthebt auch den Gegner nicht der Verpflichtung, diejenigen Nachweisungen zu liefern, welche in Betreff der von amtswegen zu berücksichtigenden Umstände erforderlich sind.“
  * § 401 Abs 2: „Desgleichen steht die Säumnis einer Partei der Aufnahme von Beweisen vor dem erkennenden Gerichte, sowie dem Vortrage der Ergebnisse einer nicht vor dem erkennenden Gerichte erfolgten Beweisaufnahme nicht entgegen.“
* **§ 402 ZPO:**
  * § 402 Abs 1 Satz 1: „Der Antrag, wegen Säumnis einer Partei das Urtheil zu fällen (§ 396), ist zurückzuweisen:“
  * § 402 Abs 1 Z 1 Satz 1: „wenn der Nachweis fehlt, daß die nicht erschienene Partei zur Tagsatzung ordnungsmäßig geladen wurde.“
  * § 402 Abs 1 Z 1 Satz 2: „Der Richter kann sich jedoch auf Antrag der erschienenen Partei die Urteilsfällung bis zu einem von ihm zu bestimmenden Tage vorbehalten und die Verhandlung schließen.“
  * § 402 Abs 1 Z 1 Satz 3: „Ergibt sich aus dem innerhalb der bestimmten Frist einlangenden Zustellungsscheine oder aus den Erhebungen über die Zustellung, daß die Ladung der säumigen Partei so rechtzeitig zugestellt wurde, daß sie zur Verhandlung erscheinen konnte, so ist binnen acht Tagen nach Einlangen des Zustellungsscheines oder nach Abschluß der Erhebungen über die Zustellung das Versäumungsurteil zu fällen.“
  * § 402 Abs 1 Z 2: „wenn es bei Gericht offenkundig ist, dass die nicht erschienene Partei durch Naturereignisse oder andere unabwendbare Zufälle am Erscheinen gehindert ist;“
  * § 402 Abs 1 Z 3: „wenn die erschienene Partei die wegen eines von amtswegen zu berücksichtigenden Umstandes vom Gerichte geforderte Nachweisung bei der Tagsatzung nicht zu beschaffen vermag.“
  * § 402 Abs 2 Satz 1: „Der Antrag, gegen Streitgenossen wegen Säumnis das Urtheil zu fällen, ist bei dem Vorhandensein einer nach §.“
  * § 402 Abs 2 Satz 2: „14 zu beurtheilenden Streitgenossenschaft zurückzuweisen, wenn auch nur betreffs eines der Streitgenossen der Nachweis der Ladung fehlt oder eines der in Z 2 angeführten Hindernisse obwaltet.“
  * § 402 Abs 3: „Wenn dem Antrage, wegen Säumnis einer Partei das Urtheil zu fällen, nicht stattgegeben wird, ist die Tagsatzung von amtswegen auf angemessene Zeit zu erstrecken und auch die säumige Partei zur neuen Tagsatzung wieder zu laden.“
* **§ 403 ZPO:**
  * § 403: „Wird der Antrag, wegen Säumnis einer Partei das Urtheil zu fällen, durch Beschluss zurückgewiesen, dieser Beschluss aber infolge Recurses aufgehoben, so kann das Urtheil ohne Anberaumung einer neuen Tagsatzung gefällt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 401 (0 Treffer), § 402 (12 Treffer), § 403 (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 402, OGH **RS0036451** (`ECLI:AT:OGH0002:1936:RS0036451`, 3Ob906/36; 9ObA203/01w; 2001-09-05): »Ergeben sich trotz vorliegendem Zustellungsausweis Bedenken, ob dem Beklagten mit der Klage auch die Ladung zugekommen ist, und können diese Bedenken nicht einwandfrei behoben werden, so ist der Antrag auf Fällung eines Versäumungsurteiles gegen den ausgebliebenen Beklagten zurückzuweisen.« Einordnung: Bleiben trotz Zustellungsausweises Bedenken, ob dem Beklagten auch die Ladung zugekommen ist, und lassen sie sich nicht beheben, ist der Antrag zurückzuweisen; modelliert in `zurueckweisungBeiUnbehobenenBedenken`.
* § 402, OGH **RS0036760** (`ECLI:AT:OGH0002:1975:RS0036760`, 3Ob78/75 (3Ob79/75 - 3Ob82/75); 8Ob510/83; 1983-11-24): »Unterläßt der Kläger den Antrag auf Versäumungsurteil gemäß § 442 in Verbindung mit § 396 ZPO, so tritt Ruhen des Verfahrens ein, sofern ein derartiger Antrag nicht zufolge § 402 ZPO zurückzuweisen wäre.« Einordnung: Unterlässt der Kläger den Antrag auf Versäumungsurteil, tritt Ruhen ein, sofern der Antrag nicht nach § 402 zurückzuweisen wäre; steht in Spannung zu RS0040957 und zum Wortlaut des § 398 Abs 2 (siehe Spannungen im Modul zu §§ 396 bis 400); nicht modelliert.
* § 402, OGH **RS0037755** (`ECLI:AT:OGH0002:1974:RS0037755`, 1Ob37/74; 3Ob165/93; 4Ob40/95; 2Ob109/16t; 8ObA64/21a; 10ObS24/23m; 2023-07-24): »Die Schlüssigkeit einer Klage, bei deren Fehlen das Klagebegehren abzuweisen ist, ist erst zu prüfen, wenn zuvor feststeht, dass überhaupt unter Beachtung prozessualer Gesichtspunkte ein VU gefällt werden darf.« Einordnung: Die Schlüssigkeit wird erst nach den prozessualen Voraussetzungen geprüft; die Prüfreihenfolge steht in `Versaeumungsurteil396.erledigung396`; nicht modelliert.
* § 402, OGH **RS0040884** (`ECLI:AT:OGH0002:1947:RS0040884`, 1Ob80/47; 4Ob71/81; 4Ob27/21f; 2021-03-15): »Der Antrag auf Erlassung des Versäumungsurteiles darf nicht zurückgewiesen werden, wenn der Beklagte angeblich wegen Erkrankung nicht erscheinen kann.« Einordnung: Der Antrag auf Versäumungsurteil darf nicht zurückgewiesen werden, wenn der Beklagte angeblich wegen Erkrankung nicht erscheinen kann; modelliert in `Hindernisse402`, `zurueckweisungWegenHindernis`.
* § 402, OGH **RS0040890** (`ECLI:AT:OGH0002:1947:RS0040890`, 1Ob80/47; 1Ob942/52; 1Ob653/57; 5Ob545/59; 2Ob128/72; 2Ob129/72; 7Ob60/73 (7Ob61/73 - 7Ob62/73); 8Ob181/76; 3Ob99/78; 3Ob45/80; 8Ob531/81; 1Ob48/82; 1982-12-01): »Wenn das Erstgericht den Antrag auf Erlassung des Versäumungsurteiles zurückgewiesen hat, und das Rekursgericht diesen Beschluß ohne Rechtskraftvorbehalt aufgehoben hat, ist der Revisionsrekurs zulässig.« Einordnung: Wurde der Zurückweisungsbeschluss vom Rekursgericht ohne Rechtskraftvorbehalt aufgehoben, ist der Revisionsrekurs zulässig; steht in Spannung zu RS0035691 (siehe Spannungen); Rechtsmittelrecht, nicht modelliert; nicht modelliert.
* § 402, OLG Wien (zweite Instanz, Rechtssatz RW0000001; nicht OGH) **RW0000001** (`ECLI:AT:OLG0009:1995:RW0000001`, 4R117/85; 1995-10-16): »Mangels Antrages der erschienenen Partei bzw. bei Nichterstattung der Berufungsbeantwortung, mangels eines Antrages der klagenden Partei, kann die Urteilsfällung nicht gemäß § 402 Abs 1 Z 1 ZPO vorbehalten werden.« Einordnung: Ohne Antrag der erschienenen Partei kann die Urteilsfällung nicht nach Abs 1 Z 1 vorbehalten werden; modelliert in `urteilsfaellungVorbehalten`.
* § 403, OGH **RS0035691** (`ECLI:AT:OGH0002:1957:RS0035691`, 1Ob653/57; 5Ob545/59; 8Ob531/80; 1980-10-02): »Unzulässigkeit eines Revisionsrekurses gegen den ohne Rechtskraftvorbehalt ergangenen Beschluß des Rekursgerichtes, mit dem der Beschluß des Erstgerichtes, durch den der Antrag des Klägers auf Fällung eines Versäumungsurteiles wegen nicht rechtzeitiger Beibringung der Vollmacht des Beklagtenvertreters (gemäß § 38 ZPO) abgewiesen wurde, aufgehoben wird und dem Erstgericht die neuerliche Entscheidung unter Abstandnahme vom Weisungsgrund nach Prüfung der Schlüssigkeit aufgetragen wird.« Einordnung: Gegen den ohne Rechtskraftvorbehalt ergangenen Beschluss des Rekursgerichts, der die Abweisung des Antrags (Vollmacht des Beklagtenvertreters) aufhebt und neue Entscheidung nach Prüfung der Schlüssigkeit aufträgt, ist der Revisionsrekurs unzulässig; steht in Spannung zu RS0040890 (siehe Spannungen); nicht modelliert; nicht modelliert.
* § 403, OGH **RS0040894** (`ECLI:AT:OGH0002:1956:RS0040894`, 7Ob267/56; 1956-05-30): »Hat die erste Instanz den Antrag auf Fällung eines Versäumungsurteiles mit Beschluß abgewiesen und die zweite Instanz diese Entscheidung mittels Urteil anstatt mittels Beschlusses bestätigt, so ist dagegen trotz der verfehlten Entscheidungsform ein weiteres Rechtsmittel unzulässig.« Einordnung: Bestätigt die zweite Instanz die Abweisung des Antrags in Urteilsform statt als Beschluss, ist ein weiteres Rechtsmittel trotz der verfehlten Form unzulässig; Rechtsmittelrecht, nicht modelliert; nicht modelliert.

Gelesen und als nicht einschlägig gestrichen: Rechtssätze ohne Bezug zum Versäumungsurteil (Unionsrecht und Zugang zum OGH RS0118305, Unterbrechung des Verfahrens über eine einstweilige Verfügung RS0005057, Rechtskraft von Beschlüssen im Provisorialverfahren RS0040881, Rekurs gegen Abweisung eines Anerkenntnisurteils RS0040940).

## Spannungen

### Revisionsrekurs gegen die Aufhebung der Zurückweisung des Antrags auf Versäumungsurteil
**Art:** Höchstgericht

**Wortlaut:** § 403 ZPO (`NOR12020540`): „Wird der Antrag, wegen Säumnis einer Partei das Urtheil zu fällen, durch Beschluss zurückgewiesen, dieser Beschluss aber infolge Recurses aufgehoben, so kann das Urtheil ohne Anberaumung einer neuen Tagsatzung gefällt werden.“

**Rechtsprechung:** OGH RS0040890: »Wenn das Erstgericht den Antrag auf Erlassung des Versäumungsurteiles zurückgewiesen hat, und das Rekursgericht diesen Beschluß ohne Rechtskraftvorbehalt aufgehoben hat, ist der Revisionsrekurs zulässig.« OGH RS0035691: »Unzulässigkeit eines Revisionsrekurses gegen den ohne Rechtskraftvorbehalt ergangenen Beschluß des Rekursgerichtes«

**Modell:** Das Modul bildet das Rechtsmittelrecht nicht ab; beide Rechtssätze sind eingeordnet und im Modul nicht modelliert. Ob sie sich auf verschiedene Sachverhalte beziehen (Weisungsgrund nach § 38 ZPO mit Prüfung der Schlüssigkeit), ist nicht untersucht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Offenkundiges Hindernis (§ 402 Abs 1 Z 2):** „Offenkundig bei Gericht“ ist eine Wertung der Eingabe; nach RS0040884 genügt eine bloß behauptete Erkrankung nicht (`zurueckweisungWegenHindernis`).
* **Bestimmte Frist und Tag des Vorbehalts (§ 402 Abs 1 Z 1 Satz 2 und 3):** Der Text spricht von „einem von ihm zu bestimmenden Tage“ und der „innerhalb der bestimmten Frist“ einlangende Zustellungsschein; Tag und Frist setzt das Richter, sie sind nicht modelliert; die Achttagesfrist nach dem Einlangen wird als gerichtliche Frist mit `Ende.offen` geführt (`urteilsfristEnde`).
* **Angemessene Zeit (§ 402 Abs 3):** Die Erstreckung „auf angemessene Zeit“ bestimmt das Gericht; nicht modelliert (`tagsatzungErstrecken`).

## Befunde

Das Modul `SaeumnisantragZurueckweisung402` bildet § 401, § 402, § 403 in 17 Definitionen und Typen ab; alle 11 Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Säumnis und Beweis (`amtswegigkeit_unabhaengig_von_saeumnis`, `saeumnis_beweis_beispiele`):** Die von Amts wegen zu berücksichtigenden Umstände und die Beweisaufnahme gelten trotz Säumnis; der Gegner bleibt zu den Nachweisen verpflichtet.
* **Zurückweisung (`zurueckweisung_beispiele`, `zurueckweisung_monoton`, `streitgenossen_beispiele`, `streitgenossen_feststehend_schlaegt_offen`):** Ladungsnachweis, nicht beschaffbare Nachweisung und offenkundiges Hindernis; ein feststehender Mangel schlägt die offene Wertung; bei einheitlicher Streitgenossenschaft genügt der Mangel bei einem Streitgenossen.
* **Vorbehalt, Zustellnachweis, Bedenken (`vorbehalt_beispiele`, `zustellnachweis_beispiele`, `bedenken_beispiele`):** Der Vorbehalt der Urteilsfällung nur auf Antrag, die Achttagesfrist mit dem Feiertagsfall Weihnachten 2026, unbehobene Bedenken führen zur Zurückweisung.
* **Erstreckung und Aufhebung (`erstreckung_beispiele`):** Erstreckung und Wiederladung nur bei nicht stattgegebenem Antrag; nach aufgehobener Zurückweisung kann sofort entschieden werden.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Die Offenkundigkeit des Hindernisses ist eine Wertung der Eingabe; die Voreinstellung ist `offen`.
* Die Achttagesfrist des § 402 ist eine gerichtliche Frist (Ordnungsfrist). § 126 Abs 1 nennt gesetzliche und richterliche Fristen, Abs 2 das Ende ‚einer Frist‘ ohne Einschränkung; offen ist nur, ob an das Gericht gerichtete Ordnungsfristen darunter fallen.

## Nicht modelliert

Nicht abgebildet sind die Rechtsmittel gegen die Zurückweisung und ihre Aufhebung (OGH RS0040890, RS0035691, RS0040894) und der Tag des Vorbehalts. Der Rechtssatz zur Schlüssigkeitsprüfung (RS0037755) steht im Modul zu §§ 396 bis 400; der Rechtssatz RS0036760 (Ruhen bei unterlassenem Antrag) steht dort als Spannung. Die Rechtssätze zum Zugang zum OGH im Unionsrecht, zur Unterbrechung des Verfahrens über eine einstweilige Verfügung, zur Rechtskraft von Beschlüssen im Provisorialverfahren und zum Rekurs gegen die Abweisung eines Anerkenntnisurteils sind als nicht einschlägig gestrichen.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 34 Mutanten, 30 gültig, 29 getötet, 1 überlebt, 4 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 11):** `amtswegigkeit_unabhaengig_von_saeumnis`, `zurueckweisung_monoton`, `erkrankung_schliesst_zurueckweisung_aus`. Jeder ist durch mindestens einen Handmutanten gebrochen (Handmutanten der Definitionen ohne gültigen Mutanten oder gezielte Mutanten, siehe unten).
* **Definitionen ohne Killer (0):** –
* **Definitionen ohne gültigen Mutanten (3):** `amtswegigeBeruecksichtigung`, `beweisverwertungTrotzSaeumnis`, `zurueckweisungWegenHindernis`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; `befugnis` und `Ausgang.ausWertung`, `Wertung.und` und `Wertung.oder` gegeneinander tauschen, `Wertung.nicht` und `!` weglassen): 8 gebildet, 6 gültig, 6 getötet, 0 überlebt.
* **Überlebende (1), alle gleichwertig:** 1 Vertauschungen von Ereignistag und Tagesanzahl in `tagesfristEnde` oder `tagesfristEndeOffen` (in `urteilsfristEnde`; beide gehen nur als Summe ein, die Addition ist kommutativ).
* **Gezielte Handmutanten (2, alle getötet):**
  * `zurueckweisungWegenHindernis`: offen entschieden (naturereignis): bricht `streitgenossen_beispiele`, `zurueckweisung_monoton`.
  * grundBeiStreitgenosse im offen-Zweig durch antragZurueckzuweisen ersetzt: bricht `streitgenossen_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 401, 402, 403 ZPO, OGH RS0036451, RS0040884, RW0000001 | `amtswegigkeit_unabhaengig_von_saeumnis`, `saeumnis_beweis_beispiele`, `zurueckweisung_beispiele`, `zurueckweisung_monoton`, `vorbehalt_beispiele`, `zustellnachweis_beispiele`, `bedenken_beispiele`, `streitgenossen_beispiele`, `streitgenossen_feststehend_schlaegt_offen`, `erstreckung_beispiele`

namespace AustrianLawLean.ZPO.SaeumnisantragZurueckweisung402

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEndeOffen)

/-! ## Von Amts wegen zu berücksichtigende Umstände und Beweisaufnahme bei Säumnis (§ 401) -/

/-- **§ 401 Abs 1:** Die Säumnis einer Partei ändert nichts an der Anwendung der Bestimmungen, welche festsetzen, was das Gericht von Amts wegen zu berücksichtigen hat (`besteht`):
    das gilt, ob die Partei säumig ist oder nicht (Satz `amtswegigkeit_unabhaengig_von_saeumnis`; der Parameter gibt an, ob eine Partei die Tagsatzung versäumt hat).
    * @key p401/abs1 -/
def amtswegigeBeruecksichtigung (_saeumnisEinerPartei : Bool) : Ausgang := .besteht

/-- **§ 401 Abs 1:** Der Gegner des Säumigen ist nicht der Verpflichtung enthoben, die Nachweisungen zu liefern, die in Betreff der von Amts wegen zu berücksichtigenden Umstände erforderlich
    sind (`besteht`); betrifft die Frage keinen solchen Umstand, regelt der Absatz nichts.
    * @key p401/abs1 -/
def nachweispflichtDesGegners (umstandVonAmtswegenZuBeruecksichtigen : Bool) : Ausgang :=
  if umstandVonAmtswegenZuBeruecksichtigen then .besteht else .nichtGeregelt

/-- Wo ein Beweis aufgenommen wird. -/
inductive Beweisaufnahme401 where
  /-- Vor dem erkennenden Gericht. -/
  | vorErkennendemGericht
  /-- Nicht vor dem erkennenden Gericht (Vortrag der Ergebnisse). -/
  | ausserhalbDesErkennendenGerichts
  deriving DecidableEq, Repr

/-- **§ 401 Abs 2:** Die Säumnis einer Partei steht der Aufnahme von Beweisen vor dem erkennenden Gericht und dem Vortrag der Ergebnisse einer nicht vor dem erkennenden Gericht erfolgten
    Beweisaufnahme nicht entgegen (`besteht`, die Möglichkeit bleibt).
    * @key p401/abs2 -/
def beweisverwertungTrotzSaeumnis : Beweisaufnahme401 → Ausgang
  | .vorErkennendemGericht => .besteht
  | .ausserhalbDesErkennendenGerichts => .besteht

/-! ## Zurückweisung des Antrags auf Versäumungsurteil (§ 402) -/

/-- Welches Hindernis für das Erscheinen die nicht erschienene Partei behauptet oder das Gericht kennt. -/
inductive Hinderungsgrund where
  /-- Naturereignis. -/
  | naturereignis
  /-- Anderer unabwendbarer Zufall. -/
  | unabwendbarerZufall
  /-- Eine bloß behauptete Erkrankung (OGH RS0040884: kein Zurückweisungsgrund). -/
  | angeblicheErkrankung
  /-- Kein Hindernis bekannt. -/
  | keines
  deriving DecidableEq, Repr

/-- Die Lage bei einem Antrag, wegen Säumnis einer Partei das Urteil zu fällen. -/
structure Hindernisse402 where
  /-- Der Nachweis fehlt, dass die nicht erschienene Partei ordnungsmäßig geladen wurde (Z 1). -/
  ladungsnachweisFehlt : Bool
  /-- Die erschienene Partei vermag die wegen eines von Amts wegen zu berücksichtigenden Umstandes geforderte Nachweisung bei der Tagsatzung nicht zu beschaffen (Z 3). -/
  nachweisNichtBeschaffbar : Bool
  /-- Das behauptete oder bekannte Hindernis (Z 2). -/
  hindernis : Hinderungsgrund
  /-- Ist es bei Gericht offenkundig, dass die nicht erschienene Partei dadurch am Erscheinen gehindert ist (Wertung)? -/
  offenkundig : Wertung := .offen

/-- **§ 402 Abs 1 Z 2:** Zurückzuweisen ist, wenn bei Gericht offenkundig ist, dass die nicht erschienene Partei durch Naturereignisse oder andere unabwendbare Zufälle am Erscheinen gehindert ist.
    Die bloß angebliche Erkrankung ist kein solcher Grund: der Antrag darf deshalb nicht zurückgewiesen werden (OGH RS0040884, `ausgeschlossen`); ohne Hindernis regelt die Ziffer nichts.
    * @key p402/abs1/z2 -/
def zurueckweisungWegenHindernis (g : Hinderungsgrund) (offenkundig : Wertung) : Ausgang :=
  match g with
  | .naturereignis => Ausgang.ausWertung offenkundig
  | .unabwendbarerZufall => Ausgang.ausWertung offenkundig
  | .angeblicheErkrankung => .ausgeschlossen
  | .keines => .nichtGeregelt

/-- **§ 402 Abs 1 Satz 1, Z 1 Satz 1, Z 2, Z 3:** Der Antrag, wegen Säumnis einer Partei das Urteil zu fällen (§ 396), ist zurückzuweisen (`besteht`), wenn der Ladungsnachweis fehlt (Z 1), wenn
    die erschienene Partei den geforderten Nachweis nicht beschaffen kann (Z 3) oder wenn ein offenkundiges Hindernis vorliegt (Z 2). Feststehende Gründe schlagen offene (`besteht` vor `offen`).
    Liegt keiner vor, regelt die Vorschrift nichts.
    * @key p402/abs1/satz1
    * @key p402/abs1/z1/satz1
    * @key p402/abs1/z3 -/
def antragZurueckzuweisen (h : Hindernisse402) : Ausgang :=
  if h.ladungsnachweisFehlt || h.nachweisNichtBeschaffbar then .besteht
  else zurueckweisungWegenHindernis h.hindernis h.offenkundig

/-- **§ 402 Abs 1 Z 1 Satz 2:** Fehlt der Ladungsnachweis, kann sich der Richter auf Antrag der erschienenen Partei die Urteilsfällung bis zu einem von ihm bestimmten Tag vorbehalten und die
    Verhandlung schließen (`besteht`); ohne Antrag der erschienenen Partei nicht (OLG Wien, Rechtssatz RW0000001, zweite Instanz; `ausgeschlossen`); fehlt der Nachweis nicht, regelt der Satz nichts.
    Der Tag des Vorbehalts ist vom Richter zu bestimmen und hier nicht modelliert.
    * @key p402/abs1/z1/satz2 -/
def urteilsfaellungVorbehalten (ladungsnachweisFehlt antragDerErschienenenPartei : Bool) : Ausgang :=
  if !ladungsnachweisFehlt then .nichtGeregelt
  else if antragDerErschienenenPartei then .besteht
  else .ausgeschlossen

/-- **§ 402 Abs 1 Z 1 Satz 3:** Ergibt sich aus dem innerhalb der bestimmten Frist einlangenden Zustellungsschein oder aus den Erhebungen über die Zustellung, dass die Ladung so rechtzeitig
    zugestellt wurde, dass die Partei erscheinen konnte (Wertung), ist binnen acht Tagen nach Einlangen des Scheines oder nach Abschluss der Erhebungen das Versäumungsurteil zu fällen
    (`besteht`). Wurde die Ladung nicht rechtzeitig zugestellt, regelt der Satz nichts; bleibt es offen, ist das Ergebnis offen.
    * @key p402/abs1/z1/satz3 -/
def urteilNachZustellnachweis (nachweisInFristEingelangt : Bool) (ladungRechtzeitigZugestellt : Wertung) : Ausgang :=
  if nachweisInFristEingelangt then Ausgang.ausWertung ladungRechtzeitigZugestellt else .nichtGeregelt

/-- **§ 402 Abs 1 Z 1 Satz 3:** Ende der Achttagesfrist ab dem Einlangen des Zustellungsscheins (oder dem Abschluss der Erhebungen; der Eingangstag zählt nicht mit, § 125 Abs 1). Es ist eine
    gerichtliche Frist (Ordnungsfrist); § 126 Abs 1 nennt gesetzliche und richterliche Fristen, Abs 2 das Ende ‚einer Frist‘ ohne Einschränkung; offen ist nur, ob an das Gericht gerichtete Ordnungsfristen darunter fallen: `Ende.offen` zwischen rechnerischem und verschobenem Ende, wo sie sich unterscheiden.
    * @key p402/abs1/z1/satz3 -/
def urteilsfristEnde (k : Fristkalender) (einlangenOderAbschlussDerErhebungen : Tag) : Ende :=
  tagesfristEndeOffen k einlangenOderAbschlussDerErhebungen 8

/-- Bedenken trotz vorliegenden Zustellungsausweises, ob dem Beklagten mit der Klage auch die Ladung zugekommen ist, die nicht einwandfrei behoben werden können, führen zur Zurückweisung des
    Antrags (OGH RS0036451, `besteht`); sind sie behoben oder gibt es keinen Ausweis, regelt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 402 Abs 1 Z 1. -/
def zurueckweisungBeiUnbehobenenBedenken (zustellungsausweisVorliegt bedenkenBestehen bedenkenEinwandfreiBehoben : Bool) : Ausgang :=
  if zustellungsausweisVorliegt && bedenkenBestehen && !bedenkenEinwandfreiBehoben then .besteht else .nichtGeregelt

/-- Der Grund für die Zurückweisung bei einem Streitgenossen (Z 1 oder Z 2; die Nachweisung nach Z 3 gehört nicht dazu).
    * Keine eigene Stelle; Bestandteil von Abs 2 Satz 2. -/
def grundBeiStreitgenosse (h : Hindernisse402) : Ausgang :=
  if h.ladungsnachweisFehlt then .besteht else zurueckweisungWegenHindernis h.hindernis h.offenkundig

/-- **§ 402 Abs 2 Satz 1 und 2:** Der Antrag, gegen Streitgenossen wegen Säumnis das Urteil zu fällen, ist bei einer einheitlichen Streitgenossenschaft nach § 14 zurückzuweisen, wenn auch nur
    betreffs eines der Streitgenossen der Ladungsnachweis fehlt oder ein Hindernis nach Z 2 obwaltet (`besteht`; feststehend schlägt offen); sonst regelt der Absatz nichts.
    * @key p402/abs2/satz1
    * @key p402/abs2/satz2 -/
def antragGegenStreitgenossenZurueckzuweisen (einheitlicheStreitgenossenschaft : Bool) (streitgenossen : List Hindernisse402) : Ausgang :=
  if !einheitlicheStreitgenossenschaft then .nichtGeregelt
  else if streitgenossen.any (fun h => grundBeiStreitgenosse h == .besteht) then .besteht
  else if streitgenossen.any (fun h => grundBeiStreitgenosse h == .offen) then .offen
  else .nichtGeregelt

/-- **§ 402 Abs 3 Satz 1:** Wird dem Antrag nicht stattgegeben, ist die Tagsatzung von Amts wegen auf angemessene Zeit zu erstrecken (`besteht`); wird ihm stattgegeben, regelt der Absatz nichts.
    Die angemessene Zeit bestimmt das Gericht (Wertung, hier nicht modelliert).
    * @key p402/abs3 -/
def tagsatzungErstrecken (antragNichtStattgegeben : Bool) : Ausgang :=
  if antragNichtStattgegeben then .besteht else .nichtGeregelt

/-- **§ 402 Abs 3:** Auch die säumige Partei ist zur neuen Tagsatzung wieder zu laden (`besteht`), wenn dem Antrag nicht stattgegeben wird.
    * @key p402/abs3 -/
def saeumigeParteiWiederLaden (antragNichtStattgegeben : Bool) : Ausgang :=
  if antragNichtStattgegeben then .besteht else .nichtGeregelt

/-! ## Aufhebung der Zurückweisung (§ 403) -/

/-- **§ 403:** Wird der Antrag durch Beschluss zurückgewiesen, dieser Beschluss aber infolge Rekurses aufgehoben, kann das Urteil ohne Anberaumung einer neuen Tagsatzung gefällt werden
    (`besteht`); sonst regelt die Vorschrift nichts.
    * @key p403/t1 -/
def urteilOhneNeueTagsatzung (zurueckgewiesen aufgehobenInfolgeRekurs : Bool) : Ausgang :=
  if zurueckgewiesen && aufgehobenInfolgeRekurs then .besteht else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Die amtswegige Berücksichtigung hängt nicht davon ab, ob eine Partei säumig ist. -/
theorem amtswegigkeit_unabhaengig_von_saeumnis :
    amtswegigeBeruecksichtigung true = amtswegigeBeruecksichtigung false ∧ amtswegigeBeruecksichtigung true = .besteht := by decide

/-- Nachweispflicht und Beweisaufnahme bei Säumnis. -/
theorem saeumnis_beweis_beispiele :
    nachweispflichtDesGegners true = .besteht ∧ nachweispflichtDesGegners false = .nichtGeregelt ∧
    beweisverwertungTrotzSaeumnis .vorErkennendemGericht = .besteht ∧
    beweisverwertungTrotzSaeumnis .ausserhalbDesErkennendenGerichts = .besteht := by decide

/-- Die Zurückweisung: der Ladungsnachweis und der Nachweis nach Z 3 sind feststehende Gründe, das Hindernis nach Z 2 ist wertungsabhängig; die bloß angebliche Erkrankung nie. -/
theorem zurueckweisung_beispiele :
    antragZurueckzuweisen ⟨true, false, .keines, .nein⟩ = .besteht ∧
    antragZurueckzuweisen ⟨true, false, .keines, .offen⟩ = .besteht ∧
    antragZurueckzuweisen ⟨false, true, .keines, .nein⟩ = .besteht ∧
    antragZurueckzuweisen ⟨false, false, .naturereignis, .ja⟩ = .besteht ∧
    antragZurueckzuweisen ⟨false, false, .unabwendbarerZufall, .offen⟩ = .offen ∧
    antragZurueckzuweisen ⟨false, false, .naturereignis, .nein⟩ = .nichtGeregelt ∧
    antragZurueckzuweisen ⟨false, false, .angeblicheErkrankung, .ja⟩ = .ausgeschlossen ∧
    antragZurueckzuweisen ⟨false, false, .keines, .ja⟩ = .nichtGeregelt := by decide

/-- Die Zurückweisung ist monoton in der Offenkundigkeit. -/
theorem zurueckweisung_monoton (a b : Bool) (g : Hinderungsgrund) :
    Monoton (fun w : Wertung => antragZurueckzuweisen ⟨a, b, g, w⟩) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases a <;> cases b <;> cases g <;> cases z <;> cases z' <;> revert h <;> decide

/-- Eine bloße Erkrankung führt für sich nie zur Zurückweisung wegen Hindernisses, was immer die Wertung ist (RS0040884). Definition ausgesprochen, Beweis `rfl`. -/
theorem erkrankung_schliesst_zurueckweisung_aus (w : Wertung) :
    zurueckweisungWegenHindernis .angeblicheErkrankung w = .ausgeschlossen := by
  cases w <;> rfl

/-- Vorbehalt der Urteilsfällung: nur bei fehlendem Ladungsnachweis, und nur auf Antrag der erschienenen Partei. -/
theorem vorbehalt_beispiele :
    urteilsfaellungVorbehalten true true = .besteht ∧ urteilsfaellungVorbehalten true false = .ausgeschlossen ∧
    urteilsfaellungVorbehalten false true = .nichtGeregelt ∧ urteilsfaellungVorbehalten false false = .nichtGeregelt := by decide

/-- Nach dem Zustellnachweis: Frist einhalten, Wertung der rechtzeitigen Ladung; Beispiel: Schein am 17. 12. 2026 → acht Tage = 25. 12. (Feiertag), verschoben 28. 12.: das Ende ist offen. -/
theorem zustellnachweis_beispiele :
    urteilNachZustellnachweis true .ja = .besteht ∧ urteilNachZustellnachweis true .nein = .nichtGeregelt ∧
    urteilNachZustellnachweis true .offen = .offen ∧ urteilNachZustellnachweis false .ja = .nichtGeregelt ∧
    urteilsfristEnde kalender2026 (tagNr 2026 12 17) = .offen (tagNr 2026 12 25) (tagNr 2026 12 28) ∧
    urteilsfristEnde kalender2026 (tagNr 2026 12 1) = .am (tagNr 2026 12 9) := by decide

/-- Unbehobene Bedenken trotz Zustellungsausweis führen zur Zurückweisung (RS0036451). -/
theorem bedenken_beispiele :
    zurueckweisungBeiUnbehobenenBedenken true true false = .besteht ∧
    zurueckweisungBeiUnbehobenenBedenken true true true = .nichtGeregelt ∧
    zurueckweisungBeiUnbehobenenBedenken true false false = .nichtGeregelt ∧
    zurueckweisungBeiUnbehobenenBedenken false true false = .nichtGeregelt := by decide

/-- Streitgenossen: ein einziger Mangel (Ladungsnachweis oder Hindernis) genügt bei einheitlicher Streitgenossenschaft; ohne einheitliche Streitgenossenschaft regelt der Absatz nichts. -/
theorem streitgenossen_beispiele :
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, false, .keines, .nein⟩, ⟨true, false, .keines, .nein⟩] = .besteht ∧
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, false, .keines, .nein⟩, ⟨false, false, .naturereignis, .ja⟩] = .besteht ∧
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, false, .keines, .nein⟩, ⟨false, false, .naturereignis, .offen⟩] = .offen ∧
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, false, .keines, .nein⟩, ⟨false, false, .keines, .nein⟩] = .nichtGeregelt ∧
    antragGegenStreitgenossenZurueckzuweisen false [⟨true, false, .keines, .nein⟩] = .nichtGeregelt ∧
    antragGegenStreitgenossenZurueckzuweisen true [] = .nichtGeregelt ∧
    -- Nachweisung nach Z 3 gehört nicht zu Abs 2:
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, true, .keines, .nein⟩] = .nichtGeregelt ∧
    -- ein offenes Hindernis nach Z 2 bleibt offen, auch wenn beim selben Streitgenossen die Nachweisung nach Z 3 fehlt:
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, true, .naturereignis, .offen⟩] = .offen := by decide

/-- Feststehend schlägt offen: ein feststehender Mangel eines Streitgenossen entscheidet, auch wenn bei einem anderen das Hindernis offen ist. -/
theorem streitgenossen_feststehend_schlaegt_offen :
    antragGegenStreitgenossenZurueckzuweisen true [⟨false, false, .naturereignis, .offen⟩, ⟨true, false, .keines, .nein⟩] = .besteht := by decide

/-- Erstreckung und Wiederladung nur bei nicht stattgegebenem Antrag; nach aufgehobener Zurückweisung kann sofort entschieden werden. -/
theorem erstreckung_beispiele :
    tagsatzungErstrecken true = .besteht ∧ tagsatzungErstrecken false = .nichtGeregelt ∧
    saeumigeParteiWiederLaden true = .besteht ∧ saeumigeParteiWiederLaden false = .nichtGeregelt ∧
    urteilOhneNeueTagsatzung true true = .besteht ∧ urteilOhneNeueTagsatzung true false = .nichtGeregelt ∧
    urteilOhneNeueTagsatzung false true = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.SaeumnisantragZurueckweisung402
