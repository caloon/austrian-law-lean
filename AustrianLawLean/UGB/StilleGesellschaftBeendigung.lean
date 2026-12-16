import AustrianLawLean.UGB.RechnungslegungFristen

/-!
# Stille Gesellschaft: Kündigung, Auflösung, Auseinandersetzung, Insolvenz (§§ 184 bis 188 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 184 (`NOR40233276`), § 185 (`NOR40181515`), § 186 (`NOR40181516`), § 187 (`NOR40181517`), § 188 (`NOR40181518`).

Zitate:
* **§ 184 UGB:**
  * § 184 Abs 1 Satz 1: „Auf die Kündigung der Gesellschaft durch einen Gesellschafter oder nach § 339 Abs. 1 EO finden die Vorschriften der §§ 132 und 134 entsprechende Anwendung.“
  * § 184 Abs 1 Satz 2: „Wenn ein wichtiger Grund vorliegt, kann jeder Gesellschafter die Gesellschaft, mag sie auch auf bestimmte Zeit eingegangen sein, ohne Einhaltung einer Frist jederzeit kündigen.“
  * § 184 Abs 1 Satz 3: „Eine Vereinbarung, durch die dieses Kündigungsrecht ausgeschlossen oder beschränkt wird, ist nichtig.“
  * § 184 Abs 2: „Durch den Tod des stillen Gesellschafters wird die Gesellschaft nicht aufgelöst.“
* **§ 185 UGB:**
  * § 185 Abs 1: „Wird der vereinbarte Zweck erreicht oder seine Erreichung unmöglich, so endet die stille Gesellschaft, auch wenn sie auf bestimmte Zeit eingegangen worden und diese Zeit noch nicht abgelaufen ist.“
  * § 185 Abs 2 Satz 1: „Die stille Gesellschaft wird ferner durch die Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters und, wenn der Gesellschaftsvertrag nichts anderes bestimmt, durch den Tod des Inhabers des Unternehmens oder Vermögens aufgelöst.“
  * § 185 Abs 2 Satz 2: „§ 136 über die Fürsorgepflicht beim Tod oder Konkurs eines Gesellschafters ist sinngemäß anzuwenden.“
* **§ 186 UGB:**
  * § 186 Abs 1: „Nach der Auflösung der Gesellschaft hat sich der Inhaber des Unternehmens oder Vermögens mit dem stillen Gesellschafter auseinanderzusetzen und dessen Guthaben in Geld zu berichtigen.“
  * § 186 Abs 2 Satz 1: „Die zur Zeit der Auflösung schwebenden Geschäfte werden von dem Inhaber des Unternehmens oder Vermögens abgewickelt.“
  * § 186 Abs 2 Satz 2: „Der stille Gesellschafter nimmt teil an dem Gewinn oder Verlust, der sich aus diesen Geschäften ergibt.“
  * § 186 Abs 3: „Er kann am Schluß jedes Geschäftsjahrs Rechenschaft über die inzwischen beendigten Geschäfte, Auszahlung des ihm gebührenden Betrags und Auskunft über den Stand der noch schwebenden Geschäfte verlangen.“
* **§ 187 UGB:**
  * § 187 Abs 1: „Wird über das Vermögen des Inhabers des Unternehmens oder Vermögens das Konkursverfahren eröffnet, so kann der stille Gesellschafter wegen der Einlage, soweit sie den Betrag des auf ihn fallenden Anteils am Verlust übersteigt, seine Forderung als Insolvenzgläubiger geltend machen.“
  * § 187 Abs 2: „Ist die Einlage zum Zeitpunkt der Eröffnung des Konkursverfahrens noch nicht zur Gänze geleistet worden, so hat sie der stille Gesellschafter bis zu dem Betrag, welcher zur Deckung seines Anteils am Verlust erforderlich ist, zur Insolvenzmasse einzuzahlen.“
* **§ 188 UGB:**
  * § 188 Abs 1 Satz 1: „Ist auf Grund einer in dem letzten Jahr vor der Eröffnung des Insolvenzverfahrens zwischen dem Inhaber des Unternehmens oder Vermögens und dem stillen Gesellschafter getroffenen Vereinbarung diesem die Einlage ganz oder teilweise zurückgewährt oder sein Anteil an dem entstandenen Verlust ganz oder teilweise erlassen worden, so kann die Rückgewähr oder der Erlaß vom Masse- oder Sanierungsverwalter angefochten werden.“
  * § 188 Abs 1 Satz 2: „Es begründet keinen Unterschied, ob die Rückgewähr oder der Erlaß unter Auflösung der Gesellschaft stattgefunden hat oder nicht.“
  * § 188 Abs 2: „Die Anfechtung ist ausgeschlossen, wenn das Insolvenzverfahren in Umständen seinen Grund hat, die erst nach der Vereinbarung der Rückgewähr oder des Erlasses eingetreten sind.“
  * § 188 Abs 3: „Die Vorschriften der Insolvenzordnung über die Geltendmachung der Anfechtung und deren Wirkung finden Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 184 (2 Treffer), § 185 (2), § 186 (0), § 187 (1), § 188 (0).
Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm ist im RIS (Justiz) nichts verzeichnet.

* **OGH RS0131532** (`ECLI:AT:OGH0002:2017:RS0131532`, 6 Ob 91/17a, 29. 5. 2017), zu § 184 Abs 2: »Durch den Tod des stillen Gesellschafters wird die Gesellschaft nicht aufgelöst. Vielmehr geht das stille Gesellschaftsverhältnis zuerst auf den ruhenden Nachlass und mit der Einantwortung auf den bzw die Erben über; mit der Einantwortung mehrerer Erben entstehen so viele Gesellschaften wie Erben vorhanden sind.«
  Der Satz bestätigt den Wortlaut; das Modell übernimmt die Folge für die Gesellschafter (`Tod.stillerGesellschafter`) und nicht die Rechnung mit den Erben (nicht modelliert).
* **OGH RS0131533** (`ECLI:AT:OGH0002:2017:RS0131533`, 6 Ob 91/17a, 29. 5. 2017), zu § 185 Abs 1: »Unter dem in § 185 Abs 1 UGB geregelten Fall, dass die Erreichung des Gesellschaftszwecks unmöglich wird, werden nur (seltene) Fälle verstanden, in denen etwa dem Unternehmen die zum Unternehmensbetrieb notwendigen öffentlich‑rechtlichen Bewilligungen entzogen oder das Unternehmen aufgrund eines Katastrophenereignisses zerstört wurde; andere Fälle wesentlicher Veränderungen, wie etwa gewichtige wirtschaftliche oder persönliche Änderungen in der Person des Unternehmensinhabers lösen nach herrschender Auffassung ebenso bloß ein außerordentliches Kündigungsrecht aus wie die nachhaltige Unrentabilität des Unternehmens. Durch den Tod des stillen Gesellschafters wird die Gesellschaft nicht aufgelöst.«
  Das Modell führt die Unmöglichkeit als Wertung `zweckUnmoeglich`; die Fälle des Rechtssatzes (Entzug der Bewilligung, Zerstörung) sind Beispiele für `ja`, die übrigen Veränderungen führen zu einem außerordentlichen Kündigungsrecht (§ 184 Abs 1 Satz 2, wichtiger Grund), nicht zur Auflösung.
* **OGH RS0102971** (`ECLI:AT:OGH0002:1996:RS0102971`, 8 Ob 2124/96b u. a., 26. 9. 2017), zu § 187: »Dem am Erfolg und der Substanz einer Gesellschaft mit beschränkter Haftung & Co Kommanditgesellschaft beteiligten Kommanditisten und atypisch stillen Gesellschafter der insolventen Kommanditgesellschaft kommt auch im Konkurs der Komplementär-Gesellschaft mit beschränkter Haftung nicht die Stellung eines Konkursgläubigers zu.«
  Das Modell führt diese Konstellation als eigene Stellung (`Stellung.atypischKommanditist`); alle anderen atypisch Stillen sind offen.
* **Gestrichen:** OGH RS0124599 (zu § 184) und RS0124598 (zu § 185) betreffen die Überlassung von Urheberrechten an Zahlungs statt im Verlassenschaftsverfahren
  und tragen zu den Bestimmungen nichts bei (der RIS-Treffer entsteht über die Entscheidung 6 Ob 91/17a, die auch RS0131532 und RS0131533 enthält).

## Spannungen

### Auflösung bei Unmöglichkeit des Zwecks und außerordentliche Kündigung gehen auseinander
**Art:** Höchstgericht

**Wortlaut:** § 185 Abs 1 UGB: „Wird der vereinbarte Zweck erreicht oder seine Erreichung unmöglich, so endet die stille Gesellschaft, auch wenn sie auf bestimmte Zeit eingegangen worden und diese Zeit noch nicht abgelaufen ist.“

**Rechtsprechung:** OGH 6 Ob 91/17a (RS0131533): »… werden nur (seltene) Fälle verstanden, in denen etwa dem Unternehmen die zum Unternehmensbetrieb notwendigen öffentlich‑rechtlichen Bewilligungen entzogen oder das Unternehmen aufgrund eines Katastrophenereignisses zerstört wurde; andere Fälle wesentlicher Veränderungen … lösen nach herrschender Auffassung ebenso bloß ein außerordentliches Kündigungsrecht aus …«

**Modell:** `aufloesungsgrundZweck` führt die Unmöglichkeit als Wertung; ob eine wesentliche Veränderung „unmöglich“ im Sinn des Abs 1 ist, entscheidet der Aufrufer. Der Rechtssatz engt den Begriff ein; `fristloseKuendigungNachSatz2` bleibt dafür offen (wichtiger Grund).

**Weitere Wortlautfragen (ohne Rechtsprechungsfund):**
* § 184 Abs 1 Satz 2 sagt „kann … jederzeit kündigen“ bei wichtigem Grund; was gilt ohne wichtigen Grund, regelt der Verweis in Satz 1 (§§ 132 und 134), der in diesem Paket nicht modelliert ist. Das Modell antwortet bei fehlendem wichtigen Grund `nein` im Sinn von „kein Recht nach Satz 2“, nicht „keine Kündigung“.
* § 185 Abs 2 Satz 1 spricht vom „Konkursverfahren“, § 187 und § 188 vom „Insolvenzverfahren“ und der „Insolvenzmasse“; das Modell behandelt sie als dasselbe Verfahren.
* § 187 Abs 2: Der „Betrag, welcher zur Deckung seines Anteils am Verlust erforderlich ist“, ist nach dem Wortlaut nicht näher bestimmt; das Modell rechnet den Verlustanteil abzüglich der bereits geleisteten Einlage (**Lesart**, ohne Rechtsprechung).
* § 188 Abs 1: „in dem letzten Jahr vor der Eröffnung“ ist eine rückgerechnete Frist; zwei Lesarten (`RechnungslegungFristen.fruehesterTag`), dazwischen `offen`.

## Befunde

* **Ein wichtiger Grund genügt für die fristlose Kündigung, auch bei bestimmter Zeit (`kuendigung_befristung_unerheblich`, `kuendigung_wichtiger_grund`):** § 184 Abs 1 Satz 2.
* **Abreden über das Kündigungsrecht sind nichtig (`abrede_nichtig`):** Satz 3: Ausschluss und Beschränkung, nicht „keine Abrede“.
* **Tod des stillen Gesellschafters löst nicht auf, Tod des Inhabers schon (`tod_stiller_loest_nicht_auf`, `tod_inhaber_loest_auf`):** § 184 Abs 2, § 185 Abs 2 Satz 1; der Vertrag kann beim Tod des Inhabers anderes bestimmen.
* **Zweck erreicht oder unmöglich beendet auch die befristete Gesellschaft (`zweck_erreicht_beendet`, `zweck_unmoeglich`):** § 185 Abs 1.
* **Rechnung der Einlage im Insolvenzverfahren (`forderung_und_verlust_decken_geleistete_einlage`, `einzahlung_deckt_verlust`):** § 187 Abs 1 und Abs 2.
* **Anfechtung (`anfechtung_ohne_rueckgewaehr`, `anfechtung_aufloesung_unerheblich`, `anfechtung_ausschluss_spaetere_umstaende`, `anfechtung_jahresgrenze`, `anfechtung_berechtigte`):** § 188; ob § 188 Abs 1 Satz 1 eine abschließende Aufzählung der Anfechtungsgründe ist, sagt der Text nicht; das Modell verneint die Anfechtbarkeit **nach § 188** und lässt andere Anfechtungstatbestände der Insolvenzordnung offen.

**Annahmen:** Beträge in ganzen Cent, Anteile in Promille. Die Teilnahme an Gewinn oder Verlust aus schwebenden Geschäften (§ 186 Abs 2) ist in Tausendstel Cent gerechnet, damit keine Rundung nötig ist; der Text nennt keine. „Auflösung“ meint das Ende der stillen Gesellschaft. Der Inhaber des Unternehmens ist nicht der stille Gesellschafter.

## Nicht modelliert

* § 184 Abs 1 Satz 1 (Verweis auf §§ 132, 134 und § 339 EO): Die Kündigungsfristen und -termine der OG regeln §§ 132 und 134 (Kündigung der Gesellschaft); sie stehen im Paket zur offenen Gesellschaft und sind hier nicht wiederholt.
* § 185 Abs 2 Satz 2 (sinngemäße Anwendung des § 136, Fürsorgepflicht beim Tod oder Konkurs eines Gesellschafters): Verweis auf eine Bestimmung der OG; die Rechtsfolge steht dort.
* § 188 Abs 3 (Vorschriften der Insolvenzordnung über die Geltendmachung der Anfechtung und deren Wirkung): Verweis auf die Insolvenzordnung.
* Die Einantwortung an mehrere Erben und das Entstehen mehrerer Gesellschaften (RS0131532).
* Wie der Inhaber das „Guthaben“ des stillen Gesellschafters berechnet (§ 186 Abs 1): Das Gesetz nennt keine Rechnung; das Modell prüft nur die Art der Leistung.

@nicht-modelliert 10001702/p184/abs1/satz1: Verweis auf §§ 132 und 134 (Kündigung der OG, anderes Paket) und § 339 EO; keine eigene Rechenregel.
@nicht-modelliert 10001702/p185/abs2/satz2: Verweis auf § 136 (Fürsorgepflicht der OG, anderes Paket).
@nicht-modelliert 10001702/p188/abs3: Verweis auf die Insolvenzordnung (Geltendmachung und Wirkung der Anfechtung).

## Mutationstest

Dokumentationssätze für ignorierte Parameter: `kuendigung_befristung_unerheblich` und `anfechtung_aufloesung_unerheblich` (das Gesetz sagt, dass das Merkmal nichts ändert; `unterAufloesung` und `aufBestimmteZeit` bleiben ohne Wirkung); ein Mutant der Parameter ist daher gleichwertig. `kuendigung_wichtiger_grund` testet die Wertungsfälle. Der Mutant der Grenze `≤` zu `<` in `imLetztenJahr` wird von `anfechtung_tag_der_eroeffnung` getötet. Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.StilleGesellschaftBeendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.RechnungslegungFristen (fruehesterTag nichtFrueherAls)

/-! ## § 184: Kündigung, Tod des stillen Gesellschafters -/

/-- Satz 2: Ob ein Gesellschafter kraft Satz 2 jederzeit ohne Frist kündigen kann (`ja` bei wichtigem Grund). Ohne wichtigen Grund
    gibt Satz 2 kein Recht (`nein`, ohne Aussage über die Kündigung nach Satz 1); ob die Gesellschaft auf bestimmte Zeit eingegangen ist,
    spielt keine Rolle („mag sie auch auf bestimmte Zeit eingegangen sein“).
    @key 10001702/p184/abs1/satz2 -/
def fristloseKuendigungNachSatz2 (wichtigerGrund : Wertung) (_aufBestimmteZeit : Bool) : Wertung := wichtigerGrund

/-- Eine Abrede über das Kündigungsrecht nach Satz 2. -/
inductive Abrede where
  /-- Keine Abrede. -/
  | keine
  /-- Das Kündigungsrecht ist ausgeschlossen. -/
  | ausgeschlossen
  /-- Das Kündigungsrecht ist beschränkt. -/
  | beschraenkt
  deriving DecidableEq, Repr

/-- Satz 3: Eine Vereinbarung, die das Kündigungsrecht ausschließt oder beschränkt, ist nichtig. Keine Abrede ist keine Vereinbarung.
    @key 10001702/p184/abs1/satz3 -/
def abredeNichtig : Abrede → Bool
  | .keine => false
  | .ausgeschlossen => true
  | .beschraenkt => true

/-- Wessen Tod oder Insolvenz gemeint ist. -/
inductive Tod where
  /-- Der stille Gesellschafter. -/
  | stillerGesellschafter
  /-- Der Inhaber des Unternehmens oder Vermögens. -/
  | inhaber
  deriving DecidableEq, Repr

/-- Ob der Tod einen Auflösungsgrund bildet: der Tod des stillen Gesellschafters nie (§ 184 Abs 2), der des Inhabers, wenn der Gesellschaftsvertrag
    nichts anderes bestimmt (§ 185 Abs 2 Satz 1). Bestimmt der Vertrag anderes, ist der Tod des Inhabers kein Grund (`nein`); ob etwas anderes gilt, ist nicht Gegenstand des Satzes.
    @key 10001702/p184/abs2, 10001702/p185/abs2/satz1 -/
def todAufloesungsgrund (wer : Tod) (vertragBestimmtAnderes : Bool) : Wertung :=
  match wer with
  | .stillerGesellschafter => .nein
  | .inhaber => if vertragBestimmtAnderes then .nein else .ja

/-! ## § 185: Auflösungsgründe -/

/-- Abs 1: Ob der Zweck-Grund vorliegt: Zweck erreicht (feststehend) oder seine Erreichung unmöglich (Wertung, RS0131533: nur seltene Fälle). Die Frist
    spielt keine Rolle. `ja`: Die stille Gesellschaft endet.
    @key 10001702/p185/abs1 -/
def aufloesungsgrundZweck (zweckErreicht : Bool) (zweckUnmoeglich : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool zweckErreicht) zweckUnmoeglich

/-- Abs 2 Satz 1: Ob die Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters den Grund bildet. -/
def aufloesungsgrundKonkurs (konkursUeberGesellschafter : Bool) : Wertung :=
  Wertung.ofBool konkursUeberGesellschafter

/-! ## § 186: Auseinandersetzung -/

/-- Die Art, in der der Inhaber das Guthaben berichtigt. -/
inductive Leistung where
  /-- In Geld. -/
  | geld
  /-- In anderer Form (Sachleistung, Leistung an Zahlungs statt). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Abs 1: Der Inhaber hat das Guthaben „in Geld zu berichtigen“. Die Berichtigung in Geld erfüllt die Pflicht (`ja`); ob eine andere Leistung sie erfüllt, sagt der Text nicht (`offen`).
    @key 10001702/p186/abs1 -/
def guthabenErfuellt : Leistung → Wertung
  | .geld => .ja
  | .sonstige => .offen

/-- Abs 2: Der Anteil des stillen Gesellschafters am Ergebnis der schwebenden Geschäfte, in Tausendstel Cent (Ergebnis in Cent mal Anteil in Promille); ein
    Verlust ist negativ.
    @key 10001702/p186/abs2/satz1, 10001702/p186/abs2/satz2 -/
def anteilSchwebende (ergebnis : Int) (promille : Nat) : Int := ergebnis * promille

/-- Der Zeitpunkt, zu dem der stille Gesellschafter Rechenschaft, Auszahlung und Auskunft verlangt. -/
inductive Zeitpunkt where
  /-- Der Schluss eines Geschäftsjahrs. -/
  | geschaeftsjahresschluss
  /-- Jeder andere Zeitpunkt. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Abs 3: Ob der stille Gesellschafter zum Zeitpunkt Rechenschaft über beendigte Geschäfte, Auszahlung und Auskunft über schwebende Geschäfte verlangen kann:
    zum Schluss jedes Geschäftsjahrs `ja`, sonst sagt der Text nichts (`offen`).
    @key 10001702/p186/abs3 -/
def rechenschaftVerlangbar : Zeitpunkt → Wertung
  | .geschaeftsjahresschluss => .ja
  | .sonstiger => .offen

/-! ## § 187: Konkurs des Inhabers -/

/-- Die Einlage des stillen Gesellschafters bei Eröffnung des Verfahrens, in Cent. -/
structure Einlage where
  /-- Die vereinbarte Einlage. -/
  vereinbart : Nat
  /-- Der bis zur Eröffnung geleistete Teil. -/
  geleistet : Nat
  /-- Der auf ihn fallende Anteil am Verlust. -/
  verlustanteil : Nat
  deriving DecidableEq, Repr

/-- Abs 1: Die Forderung als Insolvenzgläubiger: die geleistete Einlage, soweit sie den Verlustanteil übersteigt.
    @key 10001702/p187/abs1 -/
def forderungInsolvenz (e : Einlage) : Nat := e.geleistet - e.verlustanteil

/-- Abs 2: Der Betrag, der zur Deckung des Verlustanteils zur Masse einzuzahlen ist: der Verlustanteil, soweit ihn die geleistete Einlage nicht deckt, höchstens der noch nicht
    geleistete Teil (**Lesart**: „erforderlich“ ist der Verlustanteil abzüglich des Geleisteten).
    @key 10001702/p187/abs2 -/
def einzahlungMasse (e : Einlage) : Nat := min (e.vereinbart - e.geleistet) (e.verlustanteil - e.geleistet)

/-- Die Stellung des stillen Gesellschafters für die Frage des Abs 1 (RS0102971). -/
inductive Stellung where
  /-- Typisch stiller Gesellschafter. -/
  | typisch
  /-- Kommanditist und atypisch stiller Gesellschafter einer insolventen KG, am Erfolg und an der Substanz beteiligt (RS0102971, Konkurs der Komplementär-GmbH). -/
  | atypischKommanditist
  /-- Ein anderer atypisch stiller Gesellschafter: nicht entschieden. -/
  | sonstigerAtypischer
  deriving DecidableEq, Repr

/-- Ob dem stillen Gesellschafter die Stellung eines Insolvenzgläubigers zukommt: der typisch stille ja (Abs 1), der atypische Kommanditist nicht (RS0102971), sonst offen.
    @key 10001702/p187/abs1 -/
def insolvenzglaeubigerStellung : Stellung → Wertung
  | .typisch => .ja
  | .atypischKommanditist => .nein
  | .sonstigerAtypischer => .offen

/-! ## § 188: Anfechtung im Insolvenzverfahren -/

/-- Wer anficht. -/
inductive Anfechter where
  | masseverwalter
  | sanierungsverwalter
  /-- Jemand anderer, etwa ein Gläubiger: nicht Gegenstand des Satzes. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Eine Rückgewähr der Einlage oder ein Erlass des Verlustanteils. -/
structure Rueckgewaehr where
  /-- Tag der Vereinbarung. -/
  vereinbarung : Datum
  /-- Tag der Eröffnung des Insolvenzverfahrens. -/
  eroeffnung : Datum
  /-- Die Einlage ist ganz oder teilweise zurückgewährt oder der Verlustanteil ganz oder teilweise erlassen worden. -/
  rueckgewaehrOderErlass : Bool
  /-- Die Rückgewähr oder der Erlass geschah unter Auflösung der Gesellschaft (Satz 2: unerheblich). -/
  unterAufloesung : Bool
  /-- Abs 2: Hat das Insolvenzverfahren seinen Grund in Umständen, die erst nach der Vereinbarung eingetreten sind? (Wertung) -/
  grundErstNachVereinbarung : Wertung
  deriving DecidableEq, Repr

/-- Ob die Vereinbarung in dem letzten Jahr vor der Eröffnung liegt: zwei Lesarten der Rückrechnung (`RechnungslegungFristen.fruehesterTag`), und die Vereinbarung nicht nach der Eröffnung. -/
def imLetztenJahr (r : Rueckgewaehr) : Wertung :=
  Wertung.und (Wertung.ofBool (r.vereinbarung.toTag ≤ r.eroeffnung.toTag)) (nichtFrueherAls (fruehesterTag r.eroeffnung 12) r.vereinbarung)

/-- Ob die Rückgewähr oder der Erlass **nach § 188** anfechtbar ist: Rückgewähr oder Erlass, in dem letzten Jahr vor der Eröffnung vereinbart, und der Ausschluss des Abs 2
    greift nicht. `nein` heißt: nicht nach § 188 anfechtbar; andere Anfechtungstatbestände der Insolvenzordnung sind nicht Gegenstand.
    @key 10001702/p188/abs1/satz1, 10001702/p188/abs1/satz2, 10001702/p188/abs2 -/
def anfechtbarNachParagraph188 (r : Rueckgewaehr) : Wertung :=
  Wertung.und (Wertung.ofBool r.rueckgewaehrOderErlass)
    (Wertung.und (imLetztenJahr r) (Wertung.nicht r.grundErstNachVereinbarung))

/-- Satz 1: Wer anfechten kann: der Masse- oder Sanierungsverwalter; bei anderen sagt der Text nichts.
    @key 10001702/p188/abs1/satz1 -/
def anfechtungsberechtigt : Anfechter → Wertung
  | .masseverwalter => .ja
  | .sanierungsverwalter => .ja
  | .sonstiger => .offen

/-! ## Sätze -/

/-- Satz 2: Das Kündigungsrecht hängt am wichtigen Grund; ein wichtiger Grund gibt es, eine Befristung ändert nichts. -/
theorem kuendigung_wichtiger_grund :
    fristloseKuendigungNachSatz2 .ja true = .ja ∧ fristloseKuendigungNachSatz2 .nein true = .nein ∧
    fristloseKuendigungNachSatz2 .offen true = .offen := by decide

/-- Satz 2: Ob die Gesellschaft auf bestimmte Zeit eingegangen ist, ist unerheblich. -/
theorem kuendigung_befristung_unerheblich (w : Wertung) :
    fristloseKuendigungNachSatz2 w true = fristloseKuendigungNachSatz2 w false := by
  simp [fristloseKuendigungNachSatz2]

/-- Satz 3: Ausschluss und Beschränkung sind nichtig, keine Abrede ist es nicht. -/
theorem abrede_nichtig :
    abredeNichtig .ausgeschlossen = true ∧ abredeNichtig .beschraenkt = true ∧ abredeNichtig .keine = false := by decide

/-- § 184 Abs 2: Der Tod des stillen Gesellschafters löst die Gesellschaft nicht auf, was der Vertrag auch bestimmt. -/
theorem tod_stiller_loest_nicht_auf (b : Bool) : todAufloesungsgrund .stillerGesellschafter b = .nein := by
  simp [todAufloesungsgrund]

/-- § 185 Abs 2 Satz 1: Der Tod des Inhabers löst auf, wenn der Vertrag nichts anderes bestimmt; bestimmt er anderes, ist der Tod kein Grund. -/
theorem tod_inhaber_loest_auf :
    todAufloesungsgrund .inhaber false = .ja ∧ todAufloesungsgrund .inhaber true = .nein := by decide

/-- § 185 Abs 1: Ist der Zweck erreicht, endet die Gesellschaft, die Unmöglichkeit mag offen oder verneint sein. -/
theorem zweck_erreicht_beendet (w : Wertung) : aufloesungsgrundZweck true w = .ja := by
  cases w <;> decide

/-- § 185 Abs 1: Ist der Zweck nicht erreicht, entscheidet die Unmöglichkeit; offen bleibt offen. -/
theorem zweck_unmoeglich (w : Wertung) : aufloesungsgrundZweck false w = w := by
  cases w <;> decide

/-- § 185 Abs 2 Satz 1: Die Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters ist ein Auflösungsgrund; ohne sie liegt der Grund nicht vor. -/
theorem konkurs_gesellschafter_grund :
    aufloesungsgrundKonkurs true = .ja ∧ aufloesungsgrundKonkurs false = .nein := by decide

/-- § 186 Abs 1: Das Guthaben ist in Geld zu berichtigen; eine andere Leistung ist offen. -/
theorem guthaben_in_geld : guthabenErfuellt .geld = .ja ∧ guthabenErfuellt .sonstige = .offen := by decide

/-- § 186 Abs 2 Satz 2: Der stille Gesellschafter nimmt an Gewinn und Verlust der schwebenden Geschäfte teil: bei 10 000 Cent Gewinn und 300 Promille 3 000 000 Tausendstel Cent,
    bei Verlust negativ. -/
theorem schwebende_geschaefte_beispiel :
    anteilSchwebende 10000 300 = 3000000 ∧ anteilSchwebende (-10000) 300 = -3000000 ∧ anteilSchwebende 10000 0 = 0 := by decide

/-- § 186 Abs 3: Zum Schluss des Geschäftsjahrs kann er Rechenschaft verlangen, zu anderen Zeitpunkten ist es offen. -/
theorem rechenschaft_zum_schluss :
    rechenschaftVerlangbar .geschaeftsjahresschluss = .ja ∧ rechenschaftVerlangbar .sonstiger = .offen := by decide

/-- § 187 Abs 1 und 2: Die geleistete Einlage deckt zuerst den Verlustanteil: Was darüber hinausgeht, ist die Forderung; was vom Verlustanteil
    nicht gedeckt ist, wird (bis zur Resteinlage) eingezahlt. -/
theorem forderung_und_verlust_decken_geleistete_einlage (e : Einlage) :
    forderungInsolvenz e + min e.geleistet e.verlustanteil = e.geleistet := by
  simp only [forderungInsolvenz]; omega

/-- § 187 Abs 2: Beispiele beidseitig: Einlage 1000, geleistet 400, Verlustanteil 700: einzuzahlen 300; Verlustanteil 300 (schon gedeckt): 0; Verlustanteil 2000: nur der Rest 600. -/
theorem einzahlung_deckt_verlust :
    einzahlungMasse ⟨1000, 400, 700⟩ = 300 ∧ einzahlungMasse ⟨1000, 400, 300⟩ = 0 ∧
    einzahlungMasse ⟨1000, 400, 2000⟩ = 600 ∧ einzahlungMasse ⟨1000, 1000, 2000⟩ = 0 ∧
    forderungInsolvenz ⟨1000, 400, 300⟩ = 100 ∧ forderungInsolvenz ⟨1000, 400, 700⟩ = 0 := by decide

/-- RS0102971: Der typisch Stille ist Insolvenzgläubiger, der atypische Kommanditist nicht, andere atypische sind offen. -/
theorem stellung_insolvenzglaeubiger :
    insolvenzglaeubigerStellung .typisch = .ja ∧ insolvenzglaeubigerStellung .atypischKommanditist = .nein ∧
    insolvenzglaeubigerStellung .sonstigerAtypischer = .offen := by decide

/-- Eine Rückgewähr der Einlage am 1. 3. 2027, Eröffnung am 15. 6. 2027, keine Umstände erst danach. -/
def beispielRueckgewaehr : Rueckgewaehr :=
  { vereinbarung := ⟨2027, 3, 1⟩, eroeffnung := ⟨2027, 6, 15⟩, rueckgewaehrOderErlass := true, unterAufloesung := false,
    grundErstNachVereinbarung := .nein }

/-- § 188 Abs 1 Satz 1: Eine Rückgewähr im letzten Jahr ist anfechtbar; ohne Rückgewähr oder Erlass nicht. -/
theorem anfechtung_ohne_rueckgewaehr :
    anfechtbarNachParagraph188 beispielRueckgewaehr = .ja ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with rueckgewaehrOderErlass := false } = .nein := by decide +kernel

/-- § 188 Abs 1 Satz 2: Ob die Gesellschaft dabei aufgelöst wurde, ändert nichts. -/
theorem anfechtung_aufloesung_unerheblich (r : Rueckgewaehr) :
    anfechtbarNachParagraph188 { r with unterAufloesung := true } = anfechtbarNachParagraph188 { r with unterAufloesung := false } := by
  rfl

/-- § 188 Abs 2: Hat das Verfahren seinen Grund in später eingetretenen Umständen, ist die Anfechtung ausgeschlossen; offen bleibt offen. -/
theorem anfechtung_ausschluss_spaetere_umstaende :
    anfechtbarNachParagraph188 { beispielRueckgewaehr with grundErstNachVereinbarung := .ja } = .nein ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with grundErstNachVereinbarung := .offen } = .offen := by decide +kernel

/-- § 188 Abs 1 Satz 1: Die Jahresgrenze beidseitig: Eröffnung 15. 6. 2027. Eine Vereinbarung am 15. 6. 2026 ist noch im letzten Jahr (der entsprechende Tag), am 14. 6. 2026 nicht mehr;
    eine Vereinbarung nach der Eröffnung auch nicht. -/
theorem anfechtung_jahresgrenze :
    anfechtbarNachParagraph188 { beispielRueckgewaehr with vereinbarung := ⟨2026, 6, 15⟩ } = .ja ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with vereinbarung := ⟨2026, 6, 14⟩ } = .nein ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with vereinbarung := ⟨2027, 6, 16⟩ } = .nein := by decide +kernel

/-- § 188 Abs 1 Satz 1: Fällt der gerechnete erste Tag auf einen Sonntag (Eröffnung Montag, 21. 6. 2027; ein Jahr zurück: Sonntag, 21. 6. 2026), ist offen, ob der Sonntag
    oder der Montag (22. 6. 2026) der erste Tag ist: am Sonntag `offen`, am Montag `ja`, am Samstag davor `nein`. -/
theorem anfechtung_sonntag_offen :
    anfechtbarNachParagraph188 { beispielRueckgewaehr with eroeffnung := ⟨2027, 6, 21⟩, vereinbarung := ⟨2026, 6, 21⟩ } = .offen ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with eroeffnung := ⟨2027, 6, 21⟩, vereinbarung := ⟨2026, 6, 22⟩ } = .ja ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with eroeffnung := ⟨2027, 6, 21⟩, vereinbarung := ⟨2026, 6, 20⟩ } = .nein := by
  decide +kernel

/-- § 188 Abs 1 Satz 1: Wer anficht. -/
theorem anfechtung_berechtigte :
    anfechtungsberechtigt .masseverwalter = .ja ∧ anfechtungsberechtigt .sanierungsverwalter = .ja ∧
    anfechtungsberechtigt .sonstiger = .offen := by decide

/-- § 188 Abs 1 Satz 1, Grenze: Eine Vereinbarung am Tag der Eröffnung liegt noch im letzten Jahr; am Tag danach nicht mehr (nach der Eröffnung). -/
theorem anfechtung_tag_der_eroeffnung :
    anfechtbarNachParagraph188 { beispielRueckgewaehr with vereinbarung := ⟨2027, 6, 15⟩ } = .ja ∧
    anfechtbarNachParagraph188 { beispielRueckgewaehr with vereinbarung := ⟨2027, 6, 16⟩ } = .nein := by decide +kernel

end AustrianLawLean.UGB.StilleGesellschaftBeendigung
