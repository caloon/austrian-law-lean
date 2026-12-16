import AustrianLawLean.Grundlagen.Wertung

/-!
# Unternehmensbezogene Geschäfte: einseitige Geschäfte, Gebräuche, Sorgfalt, Gesamtschuld, Schadenersatz, Verkürzung über die Hälfte, Verzugszinsen (§§ 345 bis 349, 351, 353 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 345 (`NOR40069958`), § 346 (`NOR40069959`), § 347 (`NOR40069960`), § 348 (`NOR40069961`), § 349 (`NOR40069962`), § 351 (`NOR40069963`), § 353 (`NOR40069965`).

Viertes Buch, Erster Abschnitt „Allgemeine Vorschriften“ (Handelsgeschäfte unter Unternehmern). Modelliert sind die Reichweite des Vierten Buchs bei einseitig unternehmensbezogenen Geschäften (§ 345), die Rücksicht auf Gebräuche im Geschäftsverkehr samt den Rechtssätzen zur Tatfrage, zur Berufung auf einen Brauch und zur Vertragslücke (§ 346), der Sorgfaltsmaßstab des ordentlichen Unternehmers (§ 347), die Gesamtschuld mehrerer Unternehmer im Zweifel (§ 348), der entgangene Gewinn unter Unternehmern (§ 349), der vertragliche Ausschluss der Verkürzung über die Hälfte zulasten eines Unternehmers (§ 351) und die Unanwendbarkeit von § 1335 ABGB auf Geldforderungen gegen Unternehmer (§ 353). Das ABGB steht in anderen Modulen (zu § 1335 siehe `ABGB.Verzugszinsen`) und wird hier nur genannt. Wo der Text „im Zweifel“ oder „soweit sich aus diesen Vorschriften nicht ein anderes ergibt“ sagt, ist das Ergebnis eine Auslegungsregel: Ergibt sich ein anderes, sagt die Norm nichts mehr (`none` oder `offen`), nie das Gegenteil.

Zitate:
* **§ 345 UGB:**
  * § 345: „Auf ein Rechtsgeschäft, das für einen der beiden Teile ein unternehmensbezogenes Geschäft ist, kommen die Vorschriften des Vierten Buchs für beide Teile zur Anwendung, soweit sich aus diesen Vorschriften nicht ein anderes ergibt.“
* **§ 346 UGB:**
  * § 346: „Unter Unternehmern ist in Hinblick auf die Bedeutung und Wirkung von Handlungen und Unterlassungen auf die im Geschäftsverkehr geltenden Gewohnheiten und Gebräuche Rücksicht zu nehmen.“
* **§ 347 UGB:**
  * § 347: „Wer aus einem Geschäft, das auf seiner Seite unternehmensbezogen ist, einem anderen zur Sorgfalt verpflichtet ist, hat für die Sorgfalt eines ordentlichen Unternehmers einzustehen.“
* **§ 348 UGB:**
  * § 348: „Verpflichten sich mehrere Unternehmer gemeinschaftlich zu einer teilbaren Leistung, so haften sie im Zweifel als Gesamtschuldner.“

* **§ 349 UGB:**
  * § 349: „Unter Unternehmern umfasst der zu ersetzende Schaden auch den entgangenen Gewinn.“
* **§ 351 UGB:**
  * § 351: „Zulasten eines Unternehmers kann die Anwendung des § 934 ABGB vertraglich ausgeschlossen werden.“
* **§ 353 UGB:**
  * § 353: „§ 1335 ABGB ist auf Geldforderungen gegen einen Unternehmer nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 345 (0 Treffer), § 346 (3 Treffer, alle gelesen), § 347 (0), § 348 (0), § 349 (0), § 351 (0), § 353 (0). Nicht abgefragt: VwGH und VfGH. Keine Rechtssätze gefunden zu §§ 345, 347, 348, 349, 351, 353 (0 Treffer heißt nur: unter „UGB §…“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* § 346, OGH **RS0042274** (`ECLI:AT:OGH0002:1954:RS0042274`, 2Ob36/54; 5Ob479/58; 5Ob178/61; 6Ob1/62 und weitere bis 3Ob25/26m; 2026-04-29): »Ob ein Handelsbrauch oder eine Usance besteht, ist eine Tatfrage. Das diesbezüglich erst im Rechtsmittelverfahren Vorgebrachte ist also als Neuerung unbeachtlich. Im Übrigen wäre ein solcher Handelsbrauch dann nicht zu beachten, wenn sich jemand darauf beriefe, um sich dadurch einer Vertragsverpflichtung zu entziehen, weil dies gegen Treu und Glauben verstoßen würde.« Im Modell `brauchZuBeachten` und `brauchVorbringenBeachtlich`.
* § 346, OGH **RS0124519** (`ECLI:AT:OGH0002:2009:RS0124519`, 9Ob59/08d; 5Ob85/12d; 2012-06-12): Gelesen, nicht modelliert. Der Rechtssatz betrifft die Einordnung des Vertrags zwischen dem Organisator eines Barter-Pools und dem Teilnehmer als atypischer Vertrag, nicht den Inhalt des § 346.
* § 346, OGH **RS0127772** (`ECLI:AT:OGH0002:2012:RS0127772`, 8Ob31/12k; 2012-03-28): »Im Fall einer Vertragslücke wird ein festgestellter Unternehmensbrauch iSd § 346 UGB als hypothetischer Parteiwille zum Vertragsinhalt, sofern sich nicht aus den übrigen Bestimmungen bzw aus dem Zweck des Geschäfts etwas anderes ergibt. Im österreichischen Kreditwesen besteht eine generelle Usance, dass Kreditzinsen auf Basis von 360 Tagen jährlich berechnet werden. Außerhalb eines Verbraucherkredits (vgl dazu § 33 Abs 4 BWG bzw nunmehr Anlage I zum VKrG) ist die Vereinbarung maßgebend, wobei im Fall einer Vertragslücke auf den Unternehmensbrauch zurückzugreifen und die 30/360-Berechnungsmethode anzuwenden ist.« Im Modell `brauchWirdVertragsinhalt` und `kreditzinsBasis`. Der Rechtssatz steht auch unter § 354 (siehe `EntgeltKontokorrent`, nur im Text).

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 345 sagt „soweit sich aus diesen Vorschriften nicht ein anderes ergibt“; welche Vorschriften des Vierten Buchs nur eine Seite binden, ist Sache der einzelnen Vorschrift. Das Modell führt es als Wertung je Seite.
* § 346 sagt „Rücksicht zu nehmen“, aber nicht, welches Gewicht Gebräuche haben; das Modell sagt nur, ob ein feststehender Brauch zu beachten ist (Tatfrage, `ja`/`nein`/`offen`).
* § 348 sagt „mehrere Unternehmer“; ob alle Verpflichteten Unternehmer sein müssen, sagt der Wortlaut nicht ausdrücklich. Das Modell zählt die verpflichteten Unternehmer (mindestens zwei).
* § 349 sagt nur, der zu ersetzende Schaden umfasse „auch den entgangenen Gewinn“; ob dies vom Verschuldensgrad abhängt (ABGB), steht nicht im Text und ist nicht modelliert.
* § 353 sagt „Geldforderungen gegen einen Unternehmer“; ob der Unternehmer Unternehmer im Sinn des § 1 sein muss oder auch einseitig unternehmensbezogene Geschäfte (§ 345) genügen, sagt der Text nicht; das Modell nimmt die Unternehmereigenschaft des Schuldners als Tatsache.

## Befunde

* **Einseitige Geschäfte (`einseitig_beispiele`):** Ist ein Geschäft für einen Teil unternehmensbezogen, gilt das Vierte Buch für beide Teile, soweit sich nichts anderes ergibt; bei zwei nicht unternehmensbezogenen Seiten sagt § 345 nichts (`none`).
* **Gebräuche (`brauch_beispiele`, `brauch_neuerung_beispiele`, `vertragsluecke_beispiele`, `kreditzins_beispiele`):** Unter Unternehmern ist ein feststehender Brauch zu beachten, nicht aber, wenn man sich darauf beruft, um sich einer Vertragspflicht zu entziehen (RS0042274); erstmals im Rechtsmittelverfahren Vorgebrachtes ist unbeachtlich; in der Vertragslücke wird der festgestellte Brauch Vertragsinhalt, soweit sich nichts anderes ergibt (RS0127772); die Kreditzinsbasis ist 360 Tage, außerhalb des Verbraucherkredits entscheidet zuerst die Vereinbarung.
* **Sorgfalt (`sorgfalt_beispiele`):** Der Maßstab ist der ordentliche Unternehmer, wenn das Geschäft auf der Seite des Verpflichteten unternehmensbezogen ist.
* **Gesamtschuld (`gesamtschuld_beispiele`, `gesamtschuld_grenzen`):** Zwei Unternehmer, die sich gemeinschaftlich zu einer teilbaren Leistung verpflichten, haften im Zweifel als Gesamtschuldner; bei einem Unternehmer, bei nicht gemeinschaftlicher oder unteilbarer Leistung sagt § 348 nichts.
* **Schadenersatz (`schaden_beispiele`):** Unter Unternehmern gehört der entgangene Gewinn zum zu ersetzenden Schaden.
* **Verkürzung über die Hälfte (`laesio_beispiele`):** Zulasten eines Unternehmers kann § 934 ABGB vertraglich ausgeschlossen werden; ein solcher Ausschluss schließt die Anwendung dann aus.
* **Verzugszinsen (`ultra_alterum_tantum_beispiele`):** § 1335 ABGB gilt für Geldforderungen gegen einen Unternehmer nicht.

**Annahmen:**
* Unternehmensbezug und Unternehmereigenschaft sind Tatsachen (`Bool`), die der Aufrufer feststellt; wie sie festgestellt werden, steht in den Modulen zu §§ 1 bis 4 UGB.
* Zahlen in Cent; der entgangene Gewinn ist ein vorgegebener Betrag (seine Berechnung ist nicht modelliert).
* Das Modell prüft, ob die UGB-Norm einen Satz gibt, und lässt die Anwendung des ABGB (Verschulden, Verzugszinsen im Einzelnen) offen.

## Nicht modelliert


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 345 bis 349, 351, 353 UGB, OGH RS0042274, RS0127772 (einseitig unternehmensbezogene Geschäfte, Gebräuche, Sorgfalt des ordentlichen Unternehmers, Gesamtschuld, entgangener Gewinn, § 934 ABGB, § 1335 ABGB) | `einseitig_beispiele`, `brauch_beispiele`, `vertragsluecke_beispiele`, `sorgfalt_beispiele`, `gesamtschuld_grenzen`, `schaden_beispiele`, `laesio_beispiele`, `ultra_alterum_tantum_beispiele`

namespace AustrianLawLean.UGB.UnternehmensbezogeneGeschaefte

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Seite eines Rechtsgeschäfts. -/
inductive Teil where
  | a
  | b
  deriving DecidableEq, Repr

/-- § 345: Ist ein Rechtsgeschäft für einen der beiden Teile unternehmensbezogen, kommen die Vorschriften des Vierten Buchs für beide Teile zur Anwendung, soweit sich aus diesen Vorschriften nicht ein anderes ergibt.
    `abweichend` sagt je Seite, ob eine Vorschrift des Vierten Buchs für diese Seite etwas anderes bestimmt. Ist keine Seite unternehmensbezogen, sagt § 345 nichts (`none`).
    @key 10001702/p345/t1 -/
def viertesBuchGilt (unternehmensbezogenA unternehmensbezogenB : Bool) (abweichend : Teil → Wertung) (t : Teil) : Option Wertung :=
  if unternehmensbezogenA || unternehmensbezogenB then some (Wertung.nicht (abweichend t)) else none

theorem einseitig_beispiele :
    viertesBuchGilt true false (fun _ => .nein) .b = some .ja ∧ viertesBuchGilt true false (fun _ => .nein) .a = some .ja ∧
    viertesBuchGilt false true (fun _ => .nein) .a = some .ja ∧ viertesBuchGilt false false (fun _ => .nein) .a = none ∧
    viertesBuchGilt true true (fun t => if t == .b then .ja else .nein) .b = some .nein ∧
    viertesBuchGilt true true (fun t => if t == .b then .ja else .nein) .a = some .ja ∧
    viertesBuchGilt true false (fun _ => .offen) .b = some .offen := by decide

/-- § 346: Unter Unternehmern ist auf die im Geschäftsverkehr geltenden Gewohnheiten und Gebräuche Rücksicht zu nehmen. Der Brauch ist zu beachten, wenn er feststeht (Tatfrage, RS0042274);
    wer sich auf ihn beruft, um sich einer Vertragsverpflichtung zu entziehen, kann es nicht (Treu und Glauben, RS0042274). Sind nicht beide Seiten Unternehmer, sagt § 346 nichts (`none`).
    @key 10001702/p346/t1 -/
def brauchZuBeachten (beideUnternehmer : Bool) (brauchFeststeht : Wertung) (beruftSichUmVerpflichtungZuEntziehen : Bool) : Option Wertung :=
  if beideUnternehmer then some (if beruftSichUmVerpflichtungZuEntziehen then .nein else brauchFeststeht) else none

/-- RS0042274: Das erst im Rechtsmittelverfahren Vorgebrachte zum Bestehen eines Handelsbrauchs ist als Neuerung unbeachtlich (`some false`: nicht beachtlich). Für früher Vorgebrachtes sagt der Rechtssatz nichts (`none`). -/
def brauchVorbringenBeachtlich (erstImRechtsmittelverfahrenVorgebracht : Bool) : Option Bool :=
  if erstImRechtsmittelverfahrenVorgebracht then some false else none

theorem brauch_beispiele :
    brauchZuBeachten true .ja false = some .ja ∧ brauchZuBeachten true .nein false = some .nein ∧ brauchZuBeachten true .offen false = some .offen ∧
    brauchZuBeachten true .ja true = some .nein ∧ brauchZuBeachten true .offen true = some .nein ∧ brauchZuBeachten false .ja false = none := by decide

theorem brauch_neuerung_beispiele : brauchVorbringenBeachtlich true = some false ∧ brauchVorbringenBeachtlich false = none := by decide

/-- RS0127772: In der Vertragslücke wird ein festgestellter Unternehmensbrauch als hypothetischer Parteiwille zum Vertragsinhalt, sofern sich nicht aus den übrigen Bestimmungen oder dem Zweck des Geschäfts etwas anderes ergibt.
    Ohne Lücke oder ohne festgestellten Brauch sagt der Rechtssatz nichts (`none`).
    @key 10001702/p346/t1 -/
def brauchWirdVertragsinhalt (vertragsluecke brauchFestgestellt : Bool) (anderesAusBestimmungenOderZweck : Wertung) : Option Wertung :=
  if vertragsluecke && brauchFestgestellt then some (Wertung.nicht anderesAusBestimmungenOderZweck) else none

theorem vertragsluecke_beispiele :
    brauchWirdVertragsinhalt true true .nein = some .ja ∧ brauchWirdVertragsinhalt true true .ja = some .nein ∧
    brauchWirdVertragsinhalt true true .offen = some .offen ∧ brauchWirdVertragsinhalt false true .nein = none ∧
    brauchWirdVertragsinhalt true false .nein = none := by decide

/-- RS0127772: Die Kreditzinsen werden im österreichischen Kreditwesen auf Basis von 360 Tagen jährlich berechnet (Usance, 30/360-Methode); außerhalb eines Verbraucherkredits ist die Vereinbarung maßgebend,
    in der Vertragslücke gilt der Unternehmensbrauch. Für den Verbraucherkredit sagt der Rechtssatz nichts (`none`).
    @key 10001702/p346/t1 -/
def kreditzinsBasis (verbraucherkredit : Bool) (vereinbarteTageProJahr : Option Nat) : Option Nat :=
  if verbraucherkredit then none else some (vereinbarteTageProJahr.getD 360)

theorem kreditzins_beispiele :
    kreditzinsBasis false none = some 360 ∧ kreditzinsBasis false (some 365) = some 365 ∧ kreditzinsBasis true none = none ∧
    kreditzinsBasis true (some 365) = none := by decide

/-- Der Maßstab der Sorgfalt nach § 347. -/
inductive Massstab where
  /-- die Sorgfalt eines ordentlichen Unternehmers. -/
  | ordentlicherUnternehmer
  deriving DecidableEq, Repr

/-- § 347: Wer aus einem Geschäft, das auf seiner Seite unternehmensbezogen ist, einem anderen zur Sorgfalt verpflichtet ist, hat für die Sorgfalt eines ordentlichen Unternehmers einzustehen.
    Ist das Geschäft auf seiner Seite nicht unternehmensbezogen, sagt § 347 nichts (`none`).
    @key 10001702/p347/t1 -/
def sorgfaltsmassstab (geschaeftAufSeinerSeiteUnternehmensbezogen : Bool) : Option Massstab :=
  if geschaeftAufSeinerSeiteUnternehmensbezogen then some .ordentlicherUnternehmer else none

theorem sorgfalt_beispiele : sorgfaltsmassstab true = some .ordentlicherUnternehmer ∧ sorgfaltsmassstab false = none := by decide

/-- § 348: Verpflichten sich mehrere Unternehmer gemeinschaftlich zu einer teilbaren Leistung, so haften sie im Zweifel als Gesamtschuldner. „Mehrere“ sind mindestens zwei.
    „Im Zweifel“: Ergibt sich aus dem Parteiwillen ein anderes, sagt § 348 nichts mehr (`none`), nie das Gegenteil.
    @key 10001702/p348/t1 -/
def gesamtschuldImZweifel (anzahlVerpflichteterUnternehmer : Nat) (gemeinschaftlich teilbar : Bool) (parteiwilleAnders : Wertung) : Option Wertung :=
  if 2 ≤ anzahlVerpflichteterUnternehmer && gemeinschaftlich && teilbar then some (Wertung.nicht parteiwilleAnders) else none

theorem gesamtschuld_beispiele :
    gesamtschuldImZweifel 2 true true .nein = some .ja ∧ gesamtschuldImZweifel 2 true true .ja = some .nein ∧
    gesamtschuldImZweifel 2 true true .offen = some .offen ∧ gesamtschuldImZweifel 3 true true .nein = some .ja := by decide

theorem gesamtschuld_grenzen :
    gesamtschuldImZweifel 1 true true .nein = none ∧ gesamtschuldImZweifel 0 true true .nein = none ∧
    gesamtschuldImZweifel 2 false true .nein = none ∧ gesamtschuldImZweifel 2 true false .nein = none := by decide

/-- § 349: Unter Unternehmern umfasst der zu ersetzende Schaden auch den entgangenen Gewinn (Beträge in Cent). Sind nicht beide Seiten Unternehmer, sagt § 349 nichts (`none`).
    @key 10001702/p349/t1 -/
def zuErsetzenderSchaden (unterUnternehmern : Bool) (positiverSchadenCent entgangenerGewinnCent : Nat) : Option Nat :=
  if unterUnternehmern then some (positiverSchadenCent + entgangenerGewinnCent) else none

theorem schaden_beispiele :
    zuErsetzenderSchaden true 10000 2500 = some 12500 ∧ zuErsetzenderSchaden true 0 2500 = some 2500 ∧ zuErsetzenderSchaden true 10000 0 = some 10000 ∧
    zuErsetzenderSchaden false 10000 2500 = none := by decide

/-- § 351: Zulasten eines Unternehmers kann die Anwendung des § 934 ABGB (Verkürzung über die Hälfte) vertraglich ausgeschlossen werden: Ist der Benachteiligte Unternehmer und die Anwendung ausgeschlossen, ist § 934 ABGB nicht anwendbar (`nein`);
    sonst entscheidet das ABGB, das hier nicht modelliert ist (`offen`).
    @key 10001702/p351/t1 -/
def para934Anwendbar (benachteiligterIstUnternehmer ausschlussVereinbart : Bool) : Wertung :=
  if benachteiligterIstUnternehmer && ausschlussVereinbart then .nein else .offen

theorem laesio_beispiele :
    para934Anwendbar true true = .nein ∧ para934Anwendbar true false = .offen ∧ para934Anwendbar false true = .offen ∧ para934Anwendbar false false = .offen := by decide

/-- § 353: § 1335 ABGB (kein Zins über die Hauptschuld hinaus) ist auf Geldforderungen gegen einen Unternehmer nicht anzuwenden. Für andere Forderungen sagt § 353 nichts (`none`).
    @key 10001702/p353/t1 -/
def para1335Anwendbar (geldforderung gegenUnternehmer : Bool) : Option Bool :=
  if geldforderung && gegenUnternehmer then some false else none

theorem ultra_alterum_tantum_beispiele :
    para1335Anwendbar true true = some false ∧ para1335Anwendbar true false = none ∧ para1335Anwendbar false true = none ∧ para1335Anwendbar false false = none := by decide

end AustrianLawLean.UGB.UnternehmensbezogeneGeschaefte
