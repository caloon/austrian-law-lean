import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# NÖ Jagdgesetz 1974: Jagdkarte und Jagdgastkarte (§§ 58, 59, 61, 62)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). NÖ Jagdgesetz 1974 (Kurztitel; im RIS-Feld
`Abkuerzung` steht „NÖ JG“), Gesetzesnummer 20000559: § 58 (`LNO40085768`), § 59 (`LNO40085769`), § 61
(`LNO40035284`), § 62 (`LNO40003921`).

Zitate:
* **§ 58 Abs 1 Satz 1:** „Wer die Jagd ausübt, hat 1. eine auf seinen Namen lautende, mit Lichtbild versehene gültige
  niederösterreichische Jagdkarte, 2. eine Jagdgastkarte in Verbindung mit einer gültigen Jagdkarte eines anderen
  Bundeslandes oder eines anderen Staates (§ 59 Abs. 1) oder 3. eine gültige Jagdkarte eines anderen Bundeslandes,
  sofern diese von der Landesregierung mit Verordnung als gleichwertig erklärt wurde, mit sich zu führen und diese
  auf Verlangen den Jagdaufsehern und den Organen der öffentlichen Sicherheit vorzuweisen.“
* **§ 58 Abs 2 Satz 1:** „Die Jagdkarte ist nicht übertragbar und gibt keine Berechtigung, ohne Erlaubnis des
  Jagdausübungsberechtigten zu jagen.“
* **§ 58 Abs 3:** „Voraussetzung für die Erlangung einer Jagdkarte ist 1. die Entrichtung der Jagdkartenabgabe
  einschließlich des Verbandsbeitrages zum NÖ Landesjagdverband, 2. die jagdliche Eignung des Bewerbers, 3. daß kein
  Verweigerungsgrund (§ 61) vorliegt.“
* **§ 58 Abs 5 und 6 Satz 1:** „Bei erstmaliger Bewerbung um eine Jagdkarte hat der Bewerber den Nachweis der jagdlichen
  Eignung durch die erfolgreiche Ablegung einer Prüfung vor einer bei der Bezirksgeschäftsstelle des NÖ
  Landesjagdverbandes (§ 125 Abs. 4) oder am Sitz des NÖ Landesjagdverbandes einzurichtenden Prüfungskommission zu
  erbringen (Jagdprüfung). Diese Prüfung darf nicht länger als zwanzig Jahre zurückliegen.“ und „Der Nachweis der
  jagdlichen Eignung gilt auch als erbracht, wenn der Bewerber in den der Bewerbung vorausgegangenen zwanzig Jahren
  wenigstens einmal im Besitze einer gültigen Jagdkarte eines Bundeslandes war oder ist, in dem für die erstmalige
  Ausstellung einer Jagdkarte die Ablegung einer Jagdprüfung erforderlich ist.“
* **§ 59 Abs 1 Satz 1 und 2:** „An Jagdgäste, die im Besitze einer gültigen Jagdkarte gleichgültig, welchen
  Bundeslandes – sind, können Jagdgastkarten ausgegeben werden. Jagdgastkarten können auch an Staatsangehörige eines
  EU- oder EWR-Mitgliedstaates oder der Schweizerischen Eidgenossenschaft ausgegeben werden, die ihren Wohnsitz
  ausschließlich im Ausland haben, wenn diese im Besitz einer gültigen Jagdkarte eines EU- oder EWR-Mitgliedstaates
  oder der Schweizerischen Eidgenossenschaft sind.“
* **§ 59 Abs 1 Satz 3 und 4:** „Weiters können Jagdgastkarten auch an andere Staatsangehörige ausgegeben werden, die
  ihren Wohnsitz ausschließlich im Ausland haben. Diese müssen einen Nachweis, der zur Jagdausübung in ihrem
  Wohnsitzstaat berechtigt, und eine Bestätigung über eine abgeschlossene Jagdversicherung, die zumindest den
  Voraussetzungen des § 126 Abs. 3 entspricht, jeweils in beglaubigter Übersetzung, besitzen.“
* **§ 59 Abs 3 Satz 1:** „Jagdgastkarten sind entweder für einen Zeitraum von drei oder vierzehn Tagen, gerechnet vom
  Zeitpunkt der Ausfolgung an den Jagdgast, auszustellen.“
* **§ 59 Abs 5:** „Die Bezirksverwaltungsbehörde hat die Ausstellung von Jagdgastkarten für einen angemessenen
  Zeitraum, längstens jedoch für die Dauer von drei Jahren, zu untersagen oder bereits ausgestellte Jagdgastkarten
  einzuziehen, wenn der Jagdausübungsberechtigte – bei Jagdgesellschaften der Jagdleiter – wegen Übertretung der
  Vorschriften über die Jagdgastkarte rechtskräftig bestraft worden ist.“
* **§ 61 Abs 1 (Auszug):** „Die Ausstellung der Jagdkarte ist Personen zu verweigern: 1. denen eine der im § 58
  geforderten Voraussetzungen fehlt, 2. denen der Besitz von Waffen nach den waffenrechtlichen Vorschriften verboten
  wurde auf die Dauer des Verbotes, 2a. denen nach § 5 Abs. 5 des Zivildienstgesetzes 1986, BGBl. Nr. 679/1986 i.d.F.
  BGBl. I Nr. 32/2018, der Erwerb und der Besitz von genehmigungspflichtigen Waffen sowie das Führen von
  Schußwaffen verboten wurde, auf die Dauer des Verbotes, 3. die das 16. Lebensjahr noch nicht vollendet haben, 4. vom
  vollendeten 16. bis zum vollendeten 18. Lebensjahr, die ohne Zustimmung des gesetzlichen Vertreters ansuchen und eine
  nach den waffenrechtlichen Vorschriften erforderliche Ausnahmebewilligung zum Besitz von Jagdwaffen und
  Jagdmunition nicht besitzen, 5. die durch ein körperliches Gebrechen unfähig sind, mit Jagdwaffen sachgemäß
  umzugehen, solange keine Heilung nachgewiesen ist, 6. die trunksüchtig oder dem Mißbrauch eines Suchtmittels ergeben
  sind, solange keine Heilung nachgewiesen ist, 7. die geisteskrank oder geistesschwach sind, solange keine Heilung
  nachgewiesen ist, 8. deren bisheriges Verhalten besorgen läßt, daß sie Jagdwaffen mißbräuchlich oder leichtfertig
  verwenden werden oder daß sie mit Jagdwaffen unvorsichtig und unsachgemäß umgehen werden oder daß sie Jagdwaffen
  nicht sorgfältig verwahren werden, 9. wenn Tatsachen die Annahme rechtfertigen, daß sie Jagdwaffen an Personen
  überlassen werden, die zum Besitz dieser Waffen nicht berechtigt sind, 10. denen die Jagdkarte in Niederösterreich
  oder einem anderen Bundesland entzogen wurde, auf die Dauer der Entziehung, 11. die wegen einer gerichtlich
  strafbaren Handlung rechtskräftig verurteilt worden sind, sofern und solange dies wegen der Art der strafbaren
  Handlung und der Persönlichkeit des Verurteilten erforderlich erscheint. Die Ausstellung der Jagdkarte kann bis zur
  Tilgung der Verurteilung verweigert werden, 12. die wegen einer Übertretung dieses Gesetzes oder einer dazu
  erlassenen Verordnung, einer Natur- oder Tierschutzbestimmung rechtskräftig bestraft worden sind, wenn durch diese
  Übertretung gegen die Weidgerechtigkeit verstoßen wurde oder die Tat sonst in verabscheuungswürdiger Weise begangen
  wurde, oder Personen, die wiederholt wegen anderer Übertretungen des Jagdgesetzes oder einer dazu erlassenen
  Verordnung, einer Natur- oder Tierschutzbestimmung rechtskräftig bestraft worden sind, wenn die Schwere der Delikte
  dies erfordert, für längstens fünf Jahre ab Rechtskraft der letzten Bestrafung, 13. die nach ihrem bisherigen
  Verhalten keine Gewähr für eine den gesetzlichen Vorschriften entsprechende Ausübung der Jagd bieten, für längstens
  fünf Jahre, 14. die aufgrund eines rechtskräftigen Disziplinarerkenntnisses aus dem NÖ Landesjagdverband
  ausgeschlossen wurden, auf die Dauer des Ausschlusses.“
* **§ 61 Abs 2 Satz 1:** „Die Verweigerung oder Entziehung der Jagdkarte hat – ausgenommen die Fälle des Abs. 1 Z 2, 2a,
  3, 4, 5, 6, 7, 10, 11 und 14 – mindestens auf ein Jahr zu erfolgen.“
* **§ 62:** „Wenn Tatsachen, derentwegen die Ausstellung einer Jagdkarte zu verweigern ist, erst nach der Ausstellung
  eintreten oder der Behörde nachträglich bekannt werden, ist sie verpflichtet, die Jagdkarte für ungültig zu erklären
  und unter Festsetzung der Entziehungsdauer einzuziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "JagdG NÖ 1974 §61" --gericht Vwgh` (52 Treffer, die ersten zehn gesichtet; die
Norm heißt im RIS „JagdG NÖ 1974“, mit dem Titel „NÖ Jagdgesetz 1974“ gibt es keine Treffer).
* **VwGH Ra 2016/03/0022** (26. 2. 2016, ECLI:AT:VWGH:2016:RA2016030022.L02, Rechtssatz): „Der Entzug der Jagdkarte nach §
  62 iVm § 61 Abs 1 Z 2 NÖ JagdG 1974 bedarf keiner zusätzlichen Verlässlichkeitsprüfung.“ Im selben Rechtssatz: Es
  reiche, dass das Waffenverbot vollzogen werden kann; erst seine Aufhebung beseitige den Entzugsgrund. Im Modell:
  `waffenverbot_entzieht_immer`.
* **VwGH Ra 2020/03/0167** (22. 1. 2021, ECLI:AT:VWGH:2021:RA2020030167.L01): Eine Bindung an die Entscheidung über das
  Waffenverbot bestehe nur für Z 2; der Grund der Z 11 setze „ausschließlich an der rechtskräftigen Verurteilung wegen
  einer gerichtlich strafbaren Handlung“ an.
* **VwGH 2013/03/0071** (23. 10. 2013, ECLI:AT:VWGH:2013:2013030071.X01, Stammrechtssatz): Für die zweite Alternative der
  Z 12 reichten Bestrafungen wegen zweier selbständig zu beurteilender Straftaten aus. Das Modell setzt das nicht um,
  sondern nimmt das Ergebnis der Prüfung als Parameter `weidgerechtigkeitVerletzt`.
* **Z 11 Satz 2, Höchstdauer bis zur Tilgung** (Paket H1, Entscheidung 13. 12. 2026, #844; `ris.py judikatur "JagdG NÖ 1974 §61"
  --gericht Vwgh --anzahl 50 --text`, Rechtssätze gelesen): **VwGH 2007/03/0178** (15. 11. 2007; ECLI:AT:VWGH:2007:2007030178.X03,
  Rechtssatz): Weil nach § 61 Abs 1 Z 11 „ausdrücklich vorgesehen ist, dass die Ausstellung der Jagdkarte bis zur Tilgung der Verurteilung
  verweigert werden kann“, gelte für diesen Fall nicht die Höchstdauer von fünf Jahren (Z 13); das lasse sich „schon auf Grund der im
  Tilgungsgesetz je nach Strafausmaß teilweise auch deutlich längeren Tilgungsfristen nicht nachvollziehen“. Im Rechtssatz
  ECLI:AT:VWGH:2007:2007030178.X04 spricht der VwGH von der „höchstzulässigen Entzugsdauer nach § 61 Abs 1 Z 11 NÖ Jagdgesetz 1974“ und
  ihrer Anknüpfung „an der Tilgungsfrist“; es könne erforderlich sein, die Ausstellung „während der gesamten Tilgungsfrist“ zu verweigern.
  Satz 2 bestimmt also die **Höchstdauer** der Verweigerung nach Satz 1, nicht einen eigenen Grund. Ob Satz 2 ein eigenes Ermessen
  ohne die Voraussetzung des Satzes 1 gibt, beantworten die Rechtssätze nicht; das Modell liest Satz 2 nur als Höchstdauer
  (Annahme, unter „Nicht modelliert“ die Tilgungsfrist selbst).

## Befunde

* **Waffenverbot entzieht ohne weitere Prüfung (`waffenverbot_entzieht_immer`):** Besteht ein Waffenverbot, ist die
  Jagdkarte nie auszustellen und bei Inhabern zu entziehen, gleich wie die übrigen Tatsachen liegen (§ 61 Abs 1 Z 2,
  § 62; VwGH Ra 2016/03/0022).
* **Unter 16 nie, 16 bis 17 nur mit Zustimmung oder Ausnahmebewilligung (`unter_sechzehn_nie`, `jugendliche_zustimmung`):**
  Wer das 16. Lebensjahr nicht vollendet hat, bekommt nie eine Jagdkarte; wer es vollendet hat, aber noch nicht das
  18., nur, wenn der gesetzliche Vertreter zustimmt oder eine waffenrechtliche Ausnahmebewilligung vorliegt (Z 4).
* **Mindest- und Höchstdauer (`mindestdauer_nie_ueber_hoechstdauer`):** Wo das Gesetz eine Mindestdauer von einem Jahr
  (Abs 2) und eine Höchstdauer von fünf Jahren (Z 12 und Z 13) nennt, widersprechen sie einander nie.
* **Gastkarte, drei oder 14 Tage (`gastkarte_nach_vierzehn_tagen_ungueltig`):** Auch die längste Karte gilt nur 14 Tage ab
  Ausfolgung; Gäste mit Jagdkarte irgendeines Bundeslandes können sie bekommen (§ 59 Abs 1).

* **„Erforderlich erscheint“ (Z 11) ist eine Wertung (AP 209c, `grundW_wie_bisher`, `grundW_monoton_exakt`,
  `jagdkarte_offen_beispiele`):** Dass jemand rechtskräftig verurteilt wurde, ist eine Tatsache (`rechtskraeftigVerurteilt`); ob die
  Verweigerung „wegen der Art der strafbaren Handlung und der Persönlichkeit des Verurteilten erforderlich erscheint“, ist eine
  Wertung (`verurteilungErforderlich`). Früher stand beides in einem einzigen `Bool := false` (stillschweigend „nicht erforderlich“);
  jetzt sind Tat- und Rechtsfrage getrennt, die Wertung steht auf `offen`. Der Grund Z 11 ist die Kleene-Verbindung beider
  (`z11W`): ohne Verurteilung `nein`, auch bei offener Erforderlichkeit. Ob **ein** Verweigerungsgrund vorliegt, ist `grundW`: `ja`,
  sobald ein anderer Grund feststeht (feststehend schlägt offen, `grundW_feststehend_schlaegt_offen`); bei offener Z 11 und sonst
  keinem Grund `offen`, nie „ausstellbar“ (`ausstellbarW`, `entziehenW`). Der Rechtssatz VwGH Ra 2020/03/0167 (oben) sagt, die Z 11
  setze „ausschließlich an der rechtskräftigen Verurteilung“ an, und grenzt sie damit von der Bindung an das Waffenverbot (Z 2) ab; zur
  Klausel „sofern und solange dies … erforderlich erscheint“ äußert er sich nicht, sie bleibt Teil des Wortlauts.

* **Z 11 Satz 2 ist die Höchstdauer, nicht Teil von `ausstellbarW` (Paket H1, #844):** `z11W`, `grundW`, `ausstellbarW` und `entziehenW`
  setzen Z 11 **Satz 1** um („sofern und solange dies wegen der Art der strafbaren Handlung und der Persönlichkeit des Verurteilten erforderlich
  erscheint“). Satz 2 („kann bis zur Tilgung der Verurteilung verweigert werden“) sagt, wie lange die Verweigerung nach Satz 1 höchstens
  dauern kann (VwGH 2007/03/0178, Rechtsprechung oben); die Tilgungsfrist (TilgG) ist nicht modelliert. `rechtskraeftigVerurteilt` ist ein
  Pflichtfeld: Wer die Verurteilung nicht angibt, bekommt einen Fehler, nicht still »nicht verurteilt«.

* **Die Gründe als Liste `(festgestellt, offen)` (Paket F2, Issue #843, `gruendeW`, `gruendeW_fest_gdw`, `gruendeW_monoton`,
  `gruendeW_exakt`, `gruendeW_beispiele`):** `gruendeOhneZ11` lässt den Wertungsgrund Z 11 weg; ob die Liste leer ist, sagt deshalb nicht,
  ob ein Verweigerungsgrund vorliegt. `gruendeW` ergänzt die Liste zu einem Paar: die festgestellten Gründe (`gruendeOhneZ11` und Z 11,
  wenn `z11W` `ja` ist) und die offenen (Z 11, wenn `z11W` `offen` ist). `grundW` ist `ja` genau dann, wenn die erste Liste nicht leer ist, `nein`,
  wenn beide leer sind, `offen`, wenn nur die zweite nicht leer ist (`grundW_ja_gdw`). Im Gitter des Pakets (Geburtsjahr 2000 oder 2011, zwei
  Werte je für Abgabe, Waffenverbot, Gebrechen, Entziehung, Disziplinarausschluss und Verurteilung, drei für die Erforderlichkeit: 384
  Eingaben) ist Z 11 in 64 Fällen offen; in 63 davon steht daneben ein anderer Grund fest (`grundW` ist `ja`, die Liste der offenen
  Gründe enthält Z 11 trotzdem), in 1 ist `grundW` `offen`, in keinem `nein`.
  Regel dazu: AGENTS.md 3.2; dieselbe Form in `PassG.Versagung.gruendeW`.

**Annahmen:** Alle Tatsachen der Z 5 bis 9, 11 bis 14 (Gebrechen, Sucht, Verhalten, Verurteilung, Bestrafung usw.) sind
Parameter des Sachverhalts; „solange keine Heilung nachgewiesen ist“ steckt im Parameter (wahr = Zustand liegt vor und
Heilung ist nicht nachgewiesen). Die Lebensjahre folgen § 903 ABGB (`Lebensalter`, Analogie; keine Rechtsprechung dazu
abgefragt). „Gerechnet vom Zeitpunkt der Ausfolgung“ (§ 59 Abs 3) ist als „Ausfolgungstag ist Tag 0“ gelesen
(Lesart, ohne Rechtsprechung; wie in `Fischerkarte.Gastkarte`).

## Nicht modelliert

* Die Gleichwertigkeits-Verordnung für Jagdkarten anderer Länder (§ 58 Abs 1 Z 3), Jagdkartenabgabe und Verbandsbeitrag
  im Einzelnen (§ 63), Jagdprüfung im Einzelnen (§ 60), Zuständigkeit und Mitteilungen (§ 58 Abs 8, § 61 Abs 2 Satz 2),
  Überprüfung alle fünf Jahre (§ 61 Abs 3), Wirkung für Ausländer (§ 58 Abs 7), Jagdgastkarten-Ausstellung durch den
  Landesjagdverband und Eintragungen (§ 59 Abs 2, 4).
* Ob ein Verweigerungsgrund der Z 5 bis 14 vorliegt (Würdigung des Einzelfalls); Dauer innerhalb der Grenzen (Behörde).
* Die Tilgungsfrist der Verurteilung als Höchstdauer der Verweigerung nach Z 11 (Satz 2; Tilgungsgesetz 1972, die Frist hängt vom Strafausmaß
  ab) und ein eigenes Ermessen aus Satz 2 ohne die Voraussetzung des Satzes 1.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58, 59, 61, 62 NÖ Jagdgesetz 1974, VwGH Ra 2016/03/0022, Ra 2020/03/0167, 2013/03/0071 | `unter_sechzehn_nie`, `jugendliche_zustimmung`, `waffenverbot_entzieht_immer`, `mindestdauer_nie_ueber_hoechstdauer`, `gastkarte_nach_vierzehn_tagen_ungueltig`, `grundW_wie_bisher`, `grundW_monoton_exakt` (Erforderlichkeit der Verurteilung als Wertung), `gruendeW` (Gründe als Liste festgestellt und offen), `gruendeW_exakt` (Z 11 Satz 2 als Höchstdauer bis zur Tilgung, VwGH 2007/03/0178; `rechtskraeftigVerurteilt` ist Pflichtfeld)

namespace AustrianLawLean.NOeJagdG.Jagdkarte

open Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 61 Abs 1 Z 3: Mindestalter für die Jagdkarte (vollendetes 16. Lebensjahr). -/
def mindestalter : Nat := 16

/-- § 61 Abs 1 Z 4: Grenze der Volljährigkeit für die Zustimmungsregel (vollendetes 18. Lebensjahr). -/
def zustimmungBis : Nat := 18

/-- Angaben zur Bewerberin oder zum Bewerber. Wahr bedeutet jeweils: Der Umstand liegt vor. Die Voreinstellung
    ist der unauffällige Bewerber mit bezahlter Abgabe und nachgewiesener Eignung; die rechtskräftige Verurteilung (Z 11) ist eine
    Tatsache **ohne Voreinstellung** (Pflichtfeld, Paket H1), die Erforderlichkeit der Verweigerung nach Z 11 eine Wertung und steht auf
    `offen`. -/
structure Bewerber where
  /-- Geburtsdatum. -/
  geb : Datum
  /-- § 58 Abs 3 Z 1: Jagdkartenabgabe samt Verbandsbeitrag entrichtet. -/
  abgabeEntrichtet : Bool := true
  /-- § 58 Abs 3 Z 2: jagdliche Eignung nachgewiesen (siehe `eignungNachgewiesen`). -/
  eignung : Bool := true
  /-- § 61 Abs 1 Z 2: Waffenverbot nach den waffenrechtlichen Vorschriften besteht. -/
  waffenverbot : Bool := false
  /-- § 61 Abs 1 Z 2a: Waffenverbot nach § 5 Abs 5 Zivildienstgesetz 1986 besteht. -/
  zivildienstWaffenverbot : Bool := false
  /-- § 61 Abs 1 Z 4: der gesetzliche Vertreter stimmt dem Ansuchen zu. -/
  zustimmungVertreter : Bool := false
  /-- § 61 Abs 1 Z 4: waffenrechtliche Ausnahmebewilligung zum Besitz von Jagdwaffen und Jagdmunition vorhanden. -/
  ausnahmebewilligung : Bool := false
  /-- Z 5: körperliches Gebrechen, Heilung nicht nachgewiesen. -/
  gebrechen : Bool := false
  /-- Z 6: trunksüchtig oder dem Missbrauch eines Suchtmittels ergeben, Heilung nicht nachgewiesen. -/
  sucht : Bool := false
  /-- Z 7: geisteskrank oder geistesschwach, Heilung nicht nachgewiesen. -/
  geistigeErkrankung : Bool := false
  /-- Z 8: Verhalten lässt missbräuchliche oder leichtfertige Verwendung, unsachgemäßen Umgang oder mangelhafte
      Verwahrung besorgen. -/
  waffenverhalten : Bool := false
  /-- Z 9: Tatsachen rechtfertigen die Annahme, dass Jagdwaffen an nicht Berechtigte überlassen werden. -/
  ueberlassung : Bool := false
  /-- Z 10: Die Jagdkarte wurde in Niederösterreich oder einem anderen Bundesland entzogen, Entziehungsdauer läuft. -/
  entzogen : Bool := false
  /-- Z 11 Satz 1: wegen einer gerichtlich strafbaren Handlung rechtskräftig verurteilt (Tatsache; Pflichtfeld ohne Voreinstellung). Die
      Tilgung der Verurteilung (Satz 2, Höchstdauer) ist nicht modelliert: Wer getilgt ist, gibt `false` an. -/
  rechtskraeftigVerurteilt : Bool
  /-- Z 11: Die Verweigerung erscheint wegen der Art der strafbaren Handlung und der Persönlichkeit des Verurteilten erforderlich.
      Eine Wertung, kein Faktum; Voreinstellung offen (ohne Verurteilung ohne Wirkung). -/
  verurteilungErforderlich : Wertung := .offen
  /-- Z 12: Weidgerechtigkeit verletzt oder Tat verabscheuungswürdig, oder wiederholte Bestrafung, wenn die
      Schwere der Delikte es erfordert (Ergebnis der Würdigung, innerhalb von fünf Jahren seit Rechtskraft). -/
  weidgerechtigkeitVerletzt : Bool := false
  /-- Z 13: keine Gewähr für gesetzmäßige Jagdausübung. -/
  keineGewaehr : Bool := false
  /-- Z 14: aus dem NÖ Landesjagdverband durch Disziplinarerkenntnis ausgeschlossen. -/
  disziplinarAusschluss : Bool := false
  deriving DecidableEq, Repr

/-- Die Verweigerungsgründe des § 61 Abs 1 (Z 1 steht für das Fehlen einer Voraussetzung nach § 58 Abs 3 Z 1 und 2). -/
inductive Grund where
  | z1 | z2 | z2a | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z12 | z13 | z14
  deriving DecidableEq, Repr

/-- § 61 Abs 1: Die Gründe aus Tatsachen, die bei `b` am `stichtag` vorliegen, **ohne Z 11** (die Erforderlichkeit der Verweigerung
    ist eine Wertung, siehe `z11W`). Z 3: das 16. Lebensjahr ist nicht vollendet; Z 4: es ist vollendet, das 18. nicht, und weder
    Zustimmung des gesetzlichen Vertreters noch Ausnahmebewilligung liegen vor. -/
def gruendeOhneZ11 (b : Bewerber) (stichtag : Datum) : List Grund :=
  (if !b.abgabeEntrichtet || !b.eignung then [Grund.z1] else []) ++
  (if b.waffenverbot then [Grund.z2] else []) ++
  (if b.zivildienstWaffenverbot then [Grund.z2a] else []) ++
  (if !Datum.vollendetAmAnfang b.geb stichtag mindestalter then [Grund.z3] else []) ++
  (if Datum.vollendetAmAnfang b.geb stichtag mindestalter && !Datum.vollendetAmAnfang b.geb stichtag zustimmungBis
      && !b.zustimmungVertreter && !b.ausnahmebewilligung then [Grund.z4] else []) ++
  (if b.gebrechen then [Grund.z5] else []) ++
  (if b.sucht then [Grund.z6] else []) ++
  (if b.geistigeErkrankung then [Grund.z7] else []) ++
  (if b.waffenverhalten then [Grund.z8] else []) ++
  (if b.ueberlassung then [Grund.z9] else []) ++
  (if b.entzogen then [Grund.z10] else []) ++
  (if b.weidgerechtigkeitVerletzt then [Grund.z12] else []) ++
  (if b.keineGewaehr then [Grund.z13] else []) ++
  (if b.disziplinarAusschluss then [Grund.z14] else [])

/-- § 61 Abs 1 Z 11: rechtskräftig verurteilt (Tatsache) und die Verweigerung erscheint erforderlich (Wertung), Kleene-`und`. Ohne
    Verurteilung `nein`, auch bei offener Erforderlichkeit. -/
def z11W (b : Bewerber) : Wertung :=
  Wertung.und (Wertung.ofBool b.rechtskraeftigVerurteilt) b.verurteilungErforderlich

/-- § 61 Abs 1: Liegt ein Verweigerungsgrund vor? Ein Grund aus Tatsachen (Z 1 bis 10, 12 bis 14) oder Z 11 (Wertung), Kleene-`oder`:
    `ja`, wenn ein Grund feststeht, `nein`, wenn keiner vorliegt, `offen`, wenn nur die Erforderlichkeit der Z 11 offen ist. Steht ein
    anderer Grund fest, ist das Ergebnis `ja`, auch bei offener Wertung. -/
def grundW (b : Bewerber) (stichtag : Datum) : Wertung :=
  Wertung.oder (Wertung.ofBool !(gruendeOhneZ11 b stichtag).isEmpty) (z11W b)

/-- § 58 Abs 3 mit § 61 Abs 1 **nach Satz 1 der Z 11**: Die Jagdkarte darf ausgestellt werden, wenn kein Verweigerungsgrund vorliegt
    (die Voraussetzungen des § 58 Abs 3 Z 1 und 2 sind Grund Z 1). `ja` ausstellbar, `nein` nicht, `offen` hängt an der
    Erforderlichkeit der Z 11 (nie „ausstellbar“). Satz 2 der Z 11 („kann bis zur Tilgung der Verurteilung verweigert werden“) ist die
    Höchstdauer der Verweigerung nach Satz 1 (VwGH 2007/03/0178) und nicht modelliert: Die Antwort gilt, solange die Verurteilung nicht
    getilgt ist (`rechtskraeftigVerurteilt` ist dann `false`). -/
def ausstellbarW (b : Bewerber) (stichtag : Datum) : Wertung := Wertung.nicht (grundW b stichtag)

/-- § 62: Die Behörde hat die Jagdkarte einer Inhaberin oder eines Inhabers zu entziehen (für ungültig zu erklären und
    einzuziehen), wenn Gründe vorliegen, derentwegen die Ausstellung zu verweigern ist. `ja` zu entziehen, `nein` nicht, `offen`
    hängt an der Erforderlichkeit der Z 11 (nie „keine Entziehung“). -/
def entziehenW (b : Bewerber) (stichtag : Datum) : Wertung := grundW b stichtag

/-- § 61 Abs 2 Satz 1: Mindestdauer der Verweigerung oder Entziehung in Jahren. `some 1` für Z 8, 9, 12 und 13; `some 0` für die
    in Abs 2 ausgenommenen Fälle (Z 2, 2a, 3, 4, 5, 6, 7, 10, 11, 14); `none` für Z 1: Abs 2 nimmt sie nicht aus, die
    Anwendung auf das bloße Fehlen einer Voraussetzung ist nicht modelliert. -/
def mindestdauer : Grund → Option Nat
  | .z1 => none
  | .z8 | .z9 | .z12 | .z13 => some 1
  | _ => some 0

/-- § 61 Abs 1 Z 12 und Z 13: Höchstdauer fünf Jahre (Z 12 ab Rechtskraft der letzten Bestrafung); die anderen Gründe
    haben keine Höchstdauer in Jahren im Gesetz (`none`; Z 2, 2a, 10 und 14: Dauer des Verbots, der Entziehung, des Ausschlusses; Z 11
    Satz 2: bis zur Tilgung der Verurteilung, eine Frist nach dem Tilgungsgesetz, die vom Strafausmaß abhängt und hier nicht modelliert
    ist; kein Wert von fünf Jahren: VwGH 2007/03/0178). -/
def hoechstdauer : Grund → Option Nat
  | .z12 | .z13 => some 5
  | _ => none

/-- § 58 Abs 5 und 6 Satz 1: Eignung nachgewiesen, wenn die Jagdprüfung nicht länger als 20 Jahre zurückliegt
    (`pruefungVorJahren`) oder man in den vorausgegangenen 20 Jahren wenigstens einmal eine gültige Jagdkarte eines Landes
    mit Jagdprüfung hatte (`kartenbesitzVorJahren`, Jahre seit dem letzten Besitz). Die Bildungsabschlüsse nach Abs 6 Satz 2
    und Ausländer (Abs 7) sind nicht modelliert. -/
def eignungNachgewiesen (pruefungVorJahren kartenbesitzVorJahren : Option Nat) : Bool :=
  (match pruefungVorJahren with | some j => decide (j ≤ 20) | none => false) ||
  (match kartenbesitzVorJahren with | some j => decide (j ≤ 20) | none => false)

/-- Staatsangehörigkeit und Wohnsitz des Jagdgastes, soweit § 59 Abs 1 sie unterscheidet. -/
inductive Staat where
  /-- EU- oder EWR-Mitgliedstaat oder Schweizerische Eidgenossenschaft. -/
  | euEwrCh
  /-- Anderer Staat. -/
  | anderer
  deriving DecidableEq, Repr

/-- Der Jagdgast. -/
structure Gast where
  /-- Staatsangehörigkeit (§ 59 Abs 1 Satz 2 und 3). -/
  staat : Staat
  /-- Wohnsitz ausschließlich im Ausland. -/
  wohnsitzNurAusland : Bool
  /-- Gültige Jagdkarte irgendeines österreichischen Bundeslandes (Satz 1). -/
  jagdkarteBundesland : Bool := false
  /-- Gültige Jagdkarte eines EU- oder EWR-Mitgliedstaates oder der Schweiz (Satz 2). -/
  jagdkarteEuEwrCh : Bool := false
  /-- Nachweis der Berechtigung zur Jagdausübung im Wohnsitzstaat, übersetzt (Satz 4). -/
  nachweisWohnsitzstaat : Bool := false
  /-- Bestätigung über eine Jagdversicherung nach § 126 Abs 3, übersetzt (Satz 4). -/
  versicherung : Bool := false
  deriving DecidableEq, Repr

/-- § 59 Abs 1: Kann an den Gast eine Jagdgastkarte ausgegeben werden? Satz 1: gültige Jagdkarte irgendeines Bundeslandes.
    Satz 2: EU-, EWR- oder Schweizer Staatsangehörige mit Wohnsitz ausschließlich im Ausland und gültiger Jagdkarte
    eines dieser Staaten. Satz 3 und 4: andere Staatsangehörige mit Wohnsitz ausschließlich im Ausland mit Nachweis und
    Versicherung. (Ob die Behörde oder der Landesjagdverband ausstellt, ist nicht modelliert; „können“ heißt: zulässig.) -/
def gastkarteZulaessig (g : Gast) : Bool :=
  g.jagdkarteBundesland ||
  (g.staat == .euEwrCh && g.wohnsitzNurAusland && g.jagdkarteEuEwrCh) ||
  (g.staat == .anderer && g.wohnsitzNurAusland && g.nachweisWohnsitzstaat && g.versicherung)

/-- § 59 Abs 3 Satz 1: Dauer der Jagdgastkarte. -/
inductive Dauer where
  | dreiTage
  | vierzehnTage
  deriving DecidableEq, Repr

/-- Zahl der Tage der Gastkarte. -/
def Dauer.tage : Dauer → Nat
  | .dreiTage => 3
  | .vierzehnTage => 14

/-- § 59 Abs 3: Ist die Gastkarte `tage` Tage nach der Ausfolgung (Ausfolgungstag = 0) noch gültig? (Lesart.) -/
def gastkarteGueltig (d : Dauer) (tage : Nat) : Bool := decide (tage < d.tage)

/-- § 59 Abs 5: Höchstdauer der Untersagung der Ausstellung in Jahren. -/
def hoechstdauerUntersagung : Nat := 3

/-- Ein unauffälliger Bewerber, geboren am 1. 1. 2000. -/
def beispiel : Bewerber := { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false }

/-- Stichtag der Beispiele. -/
def stichtag : Datum := ⟨2026, 12, 5⟩

/-- Hilfssatz: Eine nichtleere Liste ist nicht leer. -/
theorem isEmpty_false_of_mem {l : List Grund} {g : Grund} (h : g ∈ l) : l.isEmpty = false := by
  cases l with
  | nil => simp at h
  | cons _ _ => rfl

/-- Beispiele: Der unauffällige Bewerber (ohne Verurteilung) bekommt die Karte; fehlende Abgabe, Waffenverbot oder Alter 15
    verhindern sie. -/
example :
    ausstellbarW beispiel stichtag = .ja ∧
    ausstellbarW { beispiel with abgabeEntrichtet := false } stichtag = .nein ∧
    ausstellbarW { beispiel with waffenverbot := true } stichtag = .nein ∧
    ausstellbarW { beispiel with geb := ⟨2011, 6, 1⟩ } stichtag = .nein ∧
    gruendeOhneZ11 { beispiel with geb := ⟨2011, 6, 1⟩ } stichtag = [.z3] ∧
    gruendeOhneZ11 { beispiel with geb := ⟨2010, 6, 1⟩ } stichtag = [.z4] ∧
    entziehenW { beispiel with entzogen := true } stichtag = .ja := by
  decide

/-- Befund (§ 61 Abs 1 Z 3): Wer am Stichtag das 16. Lebensjahr nicht vollendet hat, bekommt nie eine Jagdkarte,
    gleich wie die übrigen Angaben lauten. -/
theorem unter_sechzehn_nie (b : Bewerber) (st : Datum)
    (h : Datum.vollendetAmAnfang b.geb st 16 = false) : ausstellbarW b st = .nein := by
  have hm : Grund.z3 ∈ gruendeOhneZ11 b st := by simp [gruendeOhneZ11, h, mindestalter]
  simp [ausstellbarW, grundW, isEmpty_false_of_mem hm, Wertung.oder, Wertung.ofBool, Wertung.nicht]

/-- Befund (§ 61 Abs 1 Z 4): Wer das 16., aber nicht das 18. Lebensjahr vollendet hat und sonst keinen Verweigerungsgrund
    bietet, bekommt die Jagdkarte genau dann, wenn der gesetzliche Vertreter zustimmt oder eine waffenrechtliche
    Ausnahmebewilligung vorliegt. Geboren am 1. 6. 2010, Stichtag 5. 12. 2026: 16 Jahre. -/
theorem jugendliche_zustimmung (z a : Bool) :
    ausstellbarW { geb := ⟨2010, 6, 1⟩, rechtskraeftigVerurteilt := false, zustimmungVertreter := z, ausnahmebewilligung := a } stichtag
      = Wertung.ofBool (z || a) := by
  cases z <;> cases a <;> decide

/-- Befund (§ 61 Abs 1 Z 2 und § 62; VwGH Ra 2016/03/0022): Besteht ein Waffenverbot, ist die Jagdkarte nie auszustellen und
    zu entziehen, gleich wie die übrigen Tatsachen liegen (keine zusätzliche Verlässlichkeitsprüfung). -/
theorem waffenverbot_entzieht_immer (b : Bewerber) (st : Datum) (h : b.waffenverbot = true) :
    ausstellbarW b st = .nein ∧ entziehenW b st = .ja := by
  have hm : Grund.z2 ∈ gruendeOhneZ11 b st := by simp [gruendeOhneZ11, h]
  simp [entziehenW, ausstellbarW, grundW, isEmpty_false_of_mem hm, Wertung.oder, Wertung.ofBool, Wertung.nicht]

/-- Befund (§ 61 Abs 2, Z 12, Z 13): Wo eine Mindestdauer und eine Höchstdauer genannt sind, liegt die Mindestdauer nicht über
    der Höchstdauer. -/
theorem mindestdauer_nie_ueber_hoechstdauer (g : Grund) (m h : Nat)
    (hm : mindestdauer g = some m) (hh : hoechstdauer g = some h) : m ≤ h := by
  cases g <;> simp_all [mindestdauer, hoechstdauer] <;> omega

/-- Die Dauern nach dem Gesetz, Grund für Grund (§ 61 Abs 1 Z 12 und Z 13: höchstens fünf Jahre; Z 11 Satz 2: bis zur Tilgung, also **keine**
    Höchstdauer in Jahren und vor allem nicht fünf, VwGH 2007/03/0178; Abs 2: Mindestdauer ein Jahr für Z 8, 9, 12 und 13, für Z 11 und die
    anderen ausgenommenen Fälle keine). `none` heißt »nicht modelliert«, nicht »unbegrenzt«; Z 1 hat keine Mindestdauer im Modell. -/
theorem dauern_beispiele :
    hoechstdauer .z12 = some 5 ∧ hoechstdauer .z13 = some 5 ∧ hoechstdauer .z11 = none ∧ hoechstdauer .z8 = none ∧
    hoechstdauer .z2 = none ∧ hoechstdauer .z10 = none ∧ hoechstdauer .z14 = none ∧
    mindestdauer .z8 = some 1 ∧ mindestdauer .z9 = some 1 ∧ mindestdauer .z12 = some 1 ∧ mindestdauer .z13 = some 1 ∧
    mindestdauer .z11 = some 0 ∧ mindestdauer .z10 = some 0 ∧ mindestdauer .z14 = some 0 ∧ mindestdauer .z1 = none := by
  decide

/-- Altersgrenze der Zustimmung beidseitig (§ 61 Abs 1 Z 4): Wer am Stichtag (5. 12. 2026) genau 18 Jahre alt ist (geboren am 5. 12. 2008),
    braucht keine Zustimmung mehr; wer erst 17 ist (geboren am 6. 12. 2008), braucht sie (mit Zustimmung kein Grund). -/
theorem zustimmung_grenze_achtzehn :
    gruendeOhneZ11 { beispiel with geb := ⟨2008, 12, 5⟩ } stichtag = [] ∧
    gruendeOhneZ11 { beispiel with geb := ⟨2008, 12, 6⟩ } stichtag = [.z4] ∧
    gruendeOhneZ11 { beispiel with geb := ⟨2008, 12, 6⟩, zustimmungVertreter := true } stichtag = [] := by
  decide

/-- Beispiele für die Eignung: Prüfung vor 20 Jahren genügt, vor 21 nicht; Kartenbesitz vor 15 Jahren genügt dann. -/
example :
    eignungNachgewiesen (some 20) none = true ∧ eignungNachgewiesen (some 21) none = false ∧
    eignungNachgewiesen (some 21) (some 15) = true ∧ eignungNachgewiesen none none = false := by
  decide

/-- Beispiele für die Jagdgastkarte: Bayer mit bayerischer Karte ja, Gast mit Jagdkarte eines Bundeslandes ja, Gast aus
    einem anderen Staat ohne Versicherung nein, mit Nachweis und Versicherung ja; Dauer 3 und 14 Tage. -/
example :
    gastkarteZulaessig { staat := .euEwrCh, wohnsitzNurAusland := true, jagdkarteEuEwrCh := true } = true ∧
    gastkarteZulaessig { staat := .anderer, wohnsitzNurAusland := false, jagdkarteBundesland := true } = true ∧
    gastkarteZulaessig { staat := .anderer, wohnsitzNurAusland := true, nachweisWohnsitzstaat := true } = false ∧
    gastkarteZulaessig { staat := .anderer, wohnsitzNurAusland := true, nachweisWohnsitzstaat := true, versicherung := true } = true ∧
    gastkarteGueltig .dreiTage 2 = true ∧ gastkarteGueltig .dreiTage 3 = false ∧
    gastkarteGueltig .vierzehnTage 13 = true := by
  decide

/-- Befund (§ 59 Abs 3): Nach 14 Tagen ist auch die längste Jagdgastkarte nicht mehr gültig. -/
theorem gastkarte_nach_vierzehn_tagen_ungueltig (d : Dauer) (tage : Nat) (h : 14 ≤ tage) :
    gastkarteGueltig d tage = false := by
  cases d <;> exact decide_eq_false (by simp only [Dauer.tage]; omega)

/-! ## Offene Wertung: Erforderlichkeit der Verweigerung (§ 61 Abs 1 Z 11) -/

/-- **Satz (Verhalten wie bisher):** Ist die Wertung entschieden, rechnet `grundW` wie die frühere Bool-Fassung
    (`verurteilungErforderlich : Bool`, Verurteilung und Erforderlichkeit in einem Feld, `ja` als `true`): Ein Grund aus
    Tatsachen oder Z 11 (verurteilt und erforderlich) verweigert die Karte. -/
theorem grundW_wie_bisher (b : Bewerber) (st : Datum) (h : b.verurteilungErforderlich ≠ .offen) :
    grundW b st = Wertung.ofBool
      (!(gruendeOhneZ11 b st).isEmpty || (b.rechtskraeftigVerurteilt && decide (b.verurteilungErforderlich = .ja))) := by
  unfold grundW z11W
  cases hw : b.verurteilungErforderlich <;> rw [hw] at h <;> try exact absurd rfl h
  all_goals
    cases (!(gruendeOhneZ11 b st).isEmpty) <;> cases b.rechtskraeftigVerurteilt <;>
      simp [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen, § 61 Abs 1):** Steht ein Grund aus Tatsachen fest, liegt ein Verweigerungsgrund vor, auch bei
    offener Erforderlichkeit (`ja`). Ohne rechtskräftige Verurteilung spielt Z 11 keine Rolle: Dann entscheiden allein die
    Tatsachen. -/
theorem grundW_feststehend_schlaegt_offen (b : Bewerber) (st : Datum) :
    (gruendeOhneZ11 b st ≠ [] → grundW b st = .ja) ∧
    (b.rechtskraeftigVerurteilt = false → grundW b st = Wertung.ofBool !(gruendeOhneZ11 b st).isEmpty) := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have : (!(gruendeOhneZ11 b st).isEmpty) = true := by
      cases hl : gruendeOhneZ11 b st with
      | nil => exact absurd hl h
      | cons _ _ => rfl
    simp [grundW, this, Wertung.oder, Wertung.ofBool]
  · simp [grundW, z11W, h, Wertung.und, Wertung.ofBool, Wertung.oder]
    cases (!(gruendeOhneZ11 b st).isEmpty) <;> rfl

/-- **Satz:** Die Entziehung (§ 62) ist die Verneinung der Ausstellbarkeit: `entziehenW` und `ausstellbarW` sind einander
    entgegengesetzt, bei `offen` beide offen. -/
theorem entziehenW_eq_nicht_ausstellbarW (b : Bewerber) (st : Datum) :
    entziehenW b st = Wertung.nicht (ausstellbarW b st) := by
  unfold entziehenW ausstellbarW
  rw [Wertung.nicht_nicht]

/-- Die Angaben als Eingabe: `b'` verfeinert `b`, wenn es sich nur in der Wertung `verurteilungErforderlich` unterscheidet und diese
    verfeinert; entschieden heißt: sie ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Bewerber :=
  ⟨fun b b' => ∃ w, b' = { b with verurteilungErforderlich := w } ∧ Wertung.Verfeinert b.verurteilungErforderlich w,
   fun b => b.verurteilungErforderlich ≠ .offen⟩

/-- Hilfssatz: Der Grund `grundW` (und damit `entziehenW`) ist monoton und exakt (aus den Kombinatoren: `Exakt.ofBool_oder`,
    `Exakt.ofBool_und`, `exakt_wertung`, `Exakt.zerlegt`). -/
private theorem grundW_monoton_exakt_aux (st : Datum) :
    Grundlagen.WertungSchnittstelle.Monoton (fun b : Bewerber => grundW b st) ∧
      Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => grundW b st) := by
  have hfix : ∀ b b' : Bewerber, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b' →
      (fun c => Wertung.oder (Wertung.ofBool !(gruendeOhneZ11 b' st).isEmpty)
        (Wertung.und (Wertung.ofBool b'.rechtskraeftigVerurteilt) c)) =
      (fun c => Wertung.oder (Wertung.ofBool !(gruendeOhneZ11 b st).isEmpty)
        (Wertung.und (Wertung.ofBool b.rechtskraeftigVerurteilt) c)) := by
    rintro b _ ⟨w, rfl, _⟩; rfl
  exact ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (b : Bewerber) (c : Wertung) => Wertung.oder (Wertung.ofBool !(gruendeOhneZ11 b st).isEmpty)
        (Wertung.und (Wertung.ofBool b.rechtskraeftigVerurteilt) c))
      (r := fun (b : Bewerber) => b.verurteilungErforderlich)
      (fun b c c' h => Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) h)) hfix
      (by rintro b _ ⟨w, rfl, hw⟩; exact hw),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (b : Bewerber) (c : Wertung) => Wertung.oder (Wertung.ofBool !(gruendeOhneZ11 b st).isEmpty)
        (Wertung.und (Wertung.ofBool b.rechtskraeftigVerurteilt) c))
      (r := fun (b : Bewerber) => b.verurteilungErforderlich)
      (fun b => Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung))
      hfix (fun b c h => ⟨{ b with verurteilungErforderlich := c }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- **Satz (Monotonie, Exaktheit und Vollständigkeit, `grundW`, `entziehenW` und `ausstellbarW`, Schnittstelle):** Entscheidet man die
    Erforderlichkeit der Z 11, verfeinert sich das Ergebnis (`ja` und `nein` bleiben); ist es offen, gibt es zwei Verfeinerungen mit
    `ja` und `nein` (`Grundlagen.WertungSchnittstelle.offen_gdw`); bei entschiedener Wertung ist es nie offen. Der Beweis zerlegt die
    Funktion in die Tatsachen (`Exakt.ofBool_oder`, `Exakt.ofBool_und`) und die Wertung (`exakt_wertung`, `Exakt.zerlegt`); die
    Verneinung (`Exakt.nicht`) gibt `ausstellbarW`. -/
theorem grundW_monoton_exakt (st : Datum) :
    Grundlagen.WertungSchnittstelle.Monoton (fun b : Bewerber => grundW b st) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => grundW b st) ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun b : Bewerber => grundW b st) ∧
    Grundlagen.WertungSchnittstelle.Monoton (fun b : Bewerber => ausstellbarW b st) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => ausstellbarW b st) ∧
    Grundlagen.WertungSchnittstelle.Vollstaendig (fun b : Bewerber => ausstellbarW b st) := by
  obtain ⟨hm, he⟩ := grundW_monoton_exakt_aux st
  have hα : ∀ a a' : Bewerber, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden a →
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert a a' → a' = a := by
    rintro b _ hb ⟨w, rfl, hw⟩; rw [← Wertung.gleich_wenn_bestimmt hw hb]
  have hne : Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => ausstellbarW b st) :=
    Grundlagen.WertungSchnittstelle.Exakt.nicht he
  exact ⟨hm, he, Grundlagen.WertungSchnittstelle.Exakt.vollstaendig hα he,
    fun b b' h => Wertung.nicht_mono (hm b b' h), hne, Grundlagen.WertungSchnittstelle.Exakt.vollstaendig hα hne⟩

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Bewerber` (`grundW_monoton_exakt`). -/
example :
    let b : Bewerber := { geb := ⟨1990, 5, 1⟩, rechtskraeftigVerurteilt := false,
                          verurteilungErforderlich := .nein }
    let st : Datum := ⟨2026, 6, 1⟩
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden b ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (grundW b st) ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (ausstellbarW b st) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ geb := ⟨1990, 5, 1⟩, rechtskraeftigVerurteilt := false,
         verurteilungErforderlich := .nein } : Bewerber) := by
    intro h; cases h
  have hg := grundW_monoton_exakt ⟨2026, 6, 1⟩
  exact ⟨h, hg.2.2.1 _ h, hg.2.2.2.2.2 _ h⟩

/-- **Beispiel (offene Wertung, AP 209c):** Wer rechtskräftig verurteilt ist und dessen Erforderlichkeit (Voreinstellung) offen
    ist, bekommt die Karte weder sicher noch sicher nicht (`offen`), die Karte wird weder sicher entzogen noch sicher behalten.
    Mit `ja` ist sie zu verweigern, mit `nein` nicht. Ohne Verurteilung spielt die Wertung keine Rolle (`ja`, auch bei offener
    Erforderlichkeit); ein anderer feststehender Grund (Waffenverbot) schlägt die offene Wertung (`nein`). -/
theorem jagdkarte_offen_beispiele :
    ({ geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false } : Bewerber).verurteilungErforderlich = .offen ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false } stichtag = .ja ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true } stichtag = .offen ∧
    entziehenW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true } stichtag = .offen ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .ja } stichtag = .nein ∧
    entziehenW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .ja } stichtag = .ja ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .nein } stichtag = .ja ∧
    entziehenW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .nein } stichtag = .nein ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false, verurteilungErforderlich := .ja } stichtag = .ja ∧
    ausstellbarW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, waffenverbot := true } stichtag = .nein ∧
    ausstellbarW { geb := ⟨2011, 6, 1⟩, rechtskraeftigVerurteilt := true } stichtag = .nein := by
  decide

/-! ## Die Gründe als Liste `(festgestellt, offen)` (Paket F2, Bericht A1, Issue #843) -/

/-- Alle Verweigerungsgründe des § 61 Abs 1 in der Reihenfolge des Gesetzes. -/
def alleGruende : List Grund := [.z1, .z2, .z2a, .z3, .z4, .z5, .z6, .z7, .z8, .z9, .z10, .z11, .z12, .z13, .z14]

/-- Jeder Grund steht in `alleGruende`. -/
theorem mem_alleGruende (g : Grund) : g ∈ alleGruende := by
  cases g <;> simp [alleGruende]

/-- Liegt der Verweigerungsgrund `g` vor (§ 61 Abs 1)? Z 11 ist eine Wertung (`z11W`), alle anderen Gründe sind Tatsachen
    (`gruendeOhneZ11`). -/
def grundVorliegtW (b : Bewerber) (st : Datum) (g : Grund) : Wertung :=
  if g = .z11 then z11W b else Wertung.ofBool (decide (g ∈ gruendeOhneZ11 b st))

/-- **Die Gründe als Paar `(festgestellt, offen)` (Paket F2):** Die festgestellten Verweigerungsgründe (`ja`) und die offenen (`offen`),
    jeweils in der Reihenfolge des Gesetzes. Anders als `gruendeOhneZ11` enthält das Paar den Wertungsgrund Z 11: festgestellt bei
    `z11W = ja`, offen bei `z11W = offen`. Ändert kein bestehendes Ergebnis. -/
def gruendeW (b : Bewerber) (st : Datum) : List Grund × List Grund :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen alleGruende (fun b g => grundVorliegtW b st g) b

/-- **Satz (festgestellte Gründe):** Ein Grund steht fest genau dann, wenn er in `gruendeOhneZ11` steht oder Z 11 ist und `z11W` `ja`
    ist. -/
theorem gruendeW_fest_gdw (b : Bewerber) (st : Datum) (g : Grund) :
    g ∈ (gruendeW b st).1 ↔ g ∈ gruendeOhneZ11 b st ∨ (g = .z11 ∧ z11W b = .ja) := by
  unfold gruendeW
  rw [Grundlagen.WertungSchnittstelle.mem_gruendeFestOffen_fest]
  simp only [grundVorliegtW, mem_alleGruende, true_and]
  by_cases h : g = .z11
  · subst h
    have : Grund.z11 ∉ gruendeOhneZ11 b st := by simp [gruendeOhneZ11]
    simp [this]
  · by_cases hm : g ∈ gruendeOhneZ11 b st <;> simp [h, hm, Wertung.ofBool]

/-- **Satz (offene Gründe):** Ein Grund ist offen genau dann, wenn er Z 11 ist und `z11W` `offen` ist. -/
theorem gruendeW_offen_gdw (b : Bewerber) (st : Datum) (g : Grund) :
    g ∈ (gruendeW b st).2 ↔ (g = .z11 ∧ z11W b = .offen) := by
  unfold gruendeW
  rw [Grundlagen.WertungSchnittstelle.mem_gruendeFestOffen_offen]
  simp only [grundVorliegtW, mem_alleGruende, true_and]
  by_cases h : g = .z11
  · subst h; simp
  · by_cases hm : g ∈ gruendeOhneZ11 b st <;> simp [h, hm, Wertung.ofBool]

/-- Hilfssatz: Die Liste der festgestellten Gründe ist genau dann leer, wenn keine Tatsache einen Grund liefert und `z11W` nicht `ja` ist. -/
theorem gruendeW_fest_leer (b : Bewerber) (st : Datum) :
    (gruendeW b st).1 = [] ↔ gruendeOhneZ11 b st = [] ∧ z11W b ≠ .ja := by
  rw [List.eq_nil_iff_forall_not_mem, List.eq_nil_iff_forall_not_mem]
  constructor
  · intro h
    exact ⟨fun g hg => h g ((gruendeW_fest_gdw b st g).2 (Or.inl hg)),
      fun hz => h .z11 ((gruendeW_fest_gdw b st .z11).2 (Or.inr ⟨rfl, hz⟩))⟩
  · rintro ⟨h1, h2⟩ g hg
    rcases (gruendeW_fest_gdw b st g).1 hg with h | ⟨_, h⟩
    · exact h1 g h
    · exact h2 h

/-- Hilfssatz: Die Liste der offenen Gründe ist genau dann leer, wenn `z11W` nicht `offen` ist. -/
theorem gruendeW_offen_leer (b : Bewerber) (st : Datum) : (gruendeW b st).2 = [] ↔ z11W b ≠ .offen := by
  rw [List.eq_nil_iff_forall_not_mem]
  constructor
  · intro h hz
    exact h .z11 ((gruendeW_offen_gdw b st .z11).2 ⟨rfl, hz⟩)
  · intro h g hg
    exact h ((gruendeW_offen_gdw b st g).1 hg).2

/-- **Satz (Sicht und Paar):** `grundW` ist `ja` genau dann, wenn ein Grund festgestellt ist, `nein`, wenn weder ein Grund festgestellt
    noch einer offen ist, und `offen`, wenn keiner festgestellt, aber einer offen ist. Die Leerheit von `gruendeOhneZ11` allein sagt das
    nicht (sie lässt Z 11 aus). -/
theorem grundW_ja_gdw (b : Bewerber) (st : Datum) :
    (grundW b st = .ja ↔ (gruendeW b st).1 ≠ []) ∧
    (grundW b st = .nein ↔ (gruendeW b st).1 = [] ∧ (gruendeW b st).2 = []) ∧
    (grundW b st = .offen ↔ (gruendeW b st).1 = [] ∧ (gruendeW b st).2 ≠ []) := by
  simp only [ne_eq, gruendeW_fest_leer, gruendeW_offen_leer]
  unfold grundW
  cases hl : gruendeOhneZ11 b st <;> cases hz : z11W b <;> simp [Wertung.oder, Wertung.ofBool]

/-- Hilfssatz: Jeder einzelne Grund ist monoton: Entscheidet man die Erforderlichkeit, verfeinert sich die Antwort, ob er vorliegt. -/
theorem grundVorliegtW_monoton (st : Datum) (g : Grund) :
    Grundlagen.WertungSchnittstelle.Monoton (fun b : Bewerber => grundVorliegtW b st g) := by
  rintro b _ ⟨w, rfl, hw⟩
  show Wertung.Verfeinert (grundVorliegtW b st g) (grundVorliegtW { b with verurteilungErforderlich := w } st g)
  unfold grundVorliegtW
  by_cases h : g = .z11
  · simp only [h, ↓reduceIte]
    exact Wertung.und_mono (Wertung.verfeinert_refl _) hw
  · simp only [h, ↓reduceIte]
    exact Wertung.verfeinert_refl _

/-- Hilfssatz: Jeder einzelne Grund ist exakt: Ist die Antwort offen (nur Z 11), gibt es zwei Verfeinerungen mit `ja` und `nein`. -/
theorem grundVorliegtW_exakt (st : Datum) (g : Grund) :
    Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => grundVorliegtW b st g) := by
  by_cases h : g = .z11
  · have hz : Grundlagen.WertungSchnittstelle.Exakt (fun b : Bewerber => z11W b) :=
      Grundlagen.WertungSchnittstelle.Exakt.zerlegt
        (g := fun (b : Bewerber) (c : Wertung) => Wertung.und (Wertung.ofBool b.rechtskraeftigVerurteilt) c)
        (r := fun (b : Bewerber) => b.verurteilungErforderlich)
        (fun b => Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung)
        (by rintro b _ ⟨w, rfl, _⟩; rfl) (fun b c h => ⟨{ b with verurteilungErforderlich := c }, ⟨c, rfl, h⟩, rfl⟩)
    subst h
    simpa [grundVorliegtW] using hz
  · intro b ho
    exfalso
    apply ho
    simp only [grundVorliegtW, h, ↓reduceIte]
    show (Wertung.ofBool _) ≠ .offen
    cases decide (g ∈ gruendeOhneZ11 b st) <;> simp [Wertung.ofBool]

/-- **Satz (Monotonie der Gründe als Paar):** Entscheidet man die Erforderlichkeit der Z 11, wächst die Liste der festgestellten Gründe,
    jeder neu festgestellte Grund war offen, und die Liste der offenen Gründe schrumpft. -/
theorem gruendeW_monoton (st : Datum) {b b' : Bewerber} (h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b')
    (g : Grund) :
    (g ∈ (gruendeW b st).1 → g ∈ (gruendeW b' st).1) ∧
    (g ∈ (gruendeW b' st).1 → g ∈ (gruendeW b st).1 ∨ g ∈ (gruendeW b st).2) ∧
    (g ∈ (gruendeW b' st).2 → g ∈ (gruendeW b st).2) :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_monoton alleGruende (fun b g => grundVorliegtW b st g)
    (grundVorliegtW_monoton st) h g

/-- **Satz (Exaktheit der Gründe als Paar):** Ist ein Grund offen (nur Z 11), gibt es zwei Verfeinerungen: in der einen steht er fest, in
    der anderen liegt er nicht vor (er steht in keiner der beiden Listen). -/
theorem gruendeW_exakt (st : Datum) {b : Bewerber} {g : Grund} (h : g ∈ (gruendeW b st).2) :
    ∃ b1 b2 : Bewerber, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b1 ∧
      Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b2 ∧ g ∈ (gruendeW b1 st).1 ∧
      g ∉ (gruendeW b2 st).1 ∧ g ∉ (gruendeW b2 st).2 :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_exakt alleGruende (fun b g => grundVorliegtW b st g)
    (grundVorliegtW_exakt st) h

/-- **Satz (offen, wenn zwei Verfeinerungen verschieden ausgehen):** Steht ein Grund in einer Verfeinerung fest, in einer anderen nicht,
    ist er offen (die Umkehrung von `gruendeW_exakt`). -/
theorem gruendeW_offen_von_zwei (st : Datum) {b b1 b2 : Bewerber} {g : Grund}
    (h1 : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b1)
    (h2 : Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert b b2)
    (hf1 : g ∈ (gruendeW b1 st).1) (hf2 : g ∉ (gruendeW b2 st).1) : g ∈ (gruendeW b st).2 :=
  Grundlagen.WertungSchnittstelle.gruendeFestOffen_offen_von_zwei alleGruende (fun b g => grundVorliegtW b st g)
    (grundVorliegtW_monoton st) h1 h2 hf1 hf2

/-- **Beispiel (die Gründe als Paar, jeder Ausgang):** Wer rechtskräftig verurteilt ist (Erforderlichkeit offen), hat keinen
    festgestellten, aber einen offenen Grund (Z 11): `grundW` ist `offen`. Mit einem Waffenverbot steht Z 2 fest und Z 11 bleibt offen
    (`grundW` ist `ja`; `gruendeOhneZ11` allein zeigte nur Z 2). Mit `ja` steht Z 11 fest, mit `nein` fehlt er; ohne Verurteilung
    spielt die Wertung keine Rolle; unter 16 steht Z 3 fest. -/
theorem gruendeW_beispiele :
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false } stichtag = ([], []) ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true } stichtag = ([], [.z11]) ∧
    grundW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true } stichtag = .offen ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, waffenverbot := true } stichtag = ([.z2], [.z11]) ∧
    grundW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, waffenverbot := true } stichtag = .ja ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .ja } stichtag = ([.z11], []) ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := true, verurteilungErforderlich := .nein } stichtag = ([], []) ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, rechtskraeftigVerurteilt := false, verurteilungErforderlich := .ja } stichtag = ([], []) ∧
    gruendeW { geb := ⟨2011, 6, 1⟩, rechtskraeftigVerurteilt := false } stichtag = ([.z3], []) ∧
    gruendeW { geb := ⟨2000, 1, 1⟩, abgabeEntrichtet := false, waffenverbot := true, rechtskraeftigVerurteilt := true,
               verurteilungErforderlich := .ja } stichtag = ([.z1, .z2, .z11], []) := by
  decide

end AustrianLawLean.NOeJagdG.Jagdkarte
