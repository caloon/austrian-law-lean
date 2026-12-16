import AustrianLawLean.ZPO.VerhandlungsSchluss193

/-!
# Wiedereröffnung der Verhandlung, Einzelrichter, Rüge von Mängeln (§§ 194 bis 196 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 194 (`NOR12020327`), § 195 (`NOR40030180`), § 196 (`NOR12020329`).

Dieses Modul schließt an `AustrianLawLean.ZPO.VerhandlungsSchluss193` an: Nach dem Schluss der Verhandlung (§ 193) kann der Senat die Verhandlung unter den Voraussetzungen des § 194 wieder eröffnen; § 195 überträgt die Befugnisse der §§ 180 bis 194 auf den Einzelrichter; § 196 regelt, wann die Verletzung einer Verfahrensvorschrift nicht mehr geltend gemacht werden kann.

Zitate:
* **§ 194 ZPO:**
  * § 194 Satz 1: „Der Senat kann die Wiedereröffnung einer bereits geschlossenen Verhandlung anordnen, wenn sich zum Zwecke der Entscheidung eine Aufklärung oder Ergänzung des Vorgebrachten oder die Erörterung über den Beweis einer Thatsache als nothwendig zeigt, welche der Senat erst nach Schluss der Verhandlung als beweisbedürftig erkannt hat, ferner wenn der Senat im Falle des §.“
  * § 194 Satz 2: „193 Absatz 3, nach Einlangen der Beweisaufnahmeacten mit Rücksicht auf die Ergebnisse der Beweisaufnahme oder auf die von den Parteien bei der Beweisaufnahme abgegebenen Erklärungen eine weitere Verhandlung für nothwendig hält.“
* **§ 195 ZPO:**
  * § 195 Satz 1: „Die in den §§.“
  * § 195 Satz 2: „180 bis 194 dem Vorsitzenden des Senates und dem Senate beigelegten Befugnisse kommen im Verfahren vor dem Einzelrichter diesem zu.“
* **§ 196 ZPO:**
  * § 196 Abs 1: „Die Verletzung einer das Verfahren und insbesondere die Form einer Processhandlung regelnden Vorschrift kann von der deshalb zur Beschwerdeführung berechtigten Partei nicht mehr geltend gemacht werden, wenn sich letztere in die weitere Verhandlung der Sache eingelassen hat, ohne diese Verletzung zu rügen, obwohl dieselbe ihr bekannt war oder bekannt sein musste.“
  * § 196 Abs 2: „Diese Bestimmung findet keine Anwendung, wenn eine Vorschrift verletzt wurde, auf deren Befolgung eine Partei nicht wirksam verzichten kann.“
  * § 196 Abs 3: „Erfolgt die Rüge während einer mündlichen Verhandlung und wird derselben nicht gleich bei der Verhandlung durch Behebung der behaupteten Verletzung entsprochen, so ist sie im Protokolle zu bemerken.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 194 (17 Treffer), § 195 (1 Treffer), § 196 (27 Treffer). Nicht abgefragt: die übrigen Treffer zu §§ 194 und 196, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 194, OGH **RS0036979** (`ECLI:AT:OGH0002:1979:RS0036979`, 3Ob179/78; 3Ob99/82; 2Ob589/85; 10ObS307/00w; 2019-01-17): »Die Parteien haben kein Recht auf Wiedereröffnung der Verhandlung, auch nicht im Falle des Verhandlungsschlusses gemäß § 193 Abs 3 ZPO. Eine erst nach Schluss der Verhandlung eingetretene Tatsache bildet keinen Wiedereröffnungsgrund.« Einordnung: Kein Recht der Parteien auf Wiedereröffnung, auch nicht bei Schluss nach § 193 Abs 3; modelliert in `parteienAnspruchAufWiedereroeffnung`.
* § 194, OGH **RS0037011** (`ECLI:AT:OGH0002:1949:RS0037011`, 1Ob445/49; 3Ob324/53; 1Ob560/56; 5Ob149/62; 2016-05-25): »Wiedereröffnung der Verhandlung nur von amtswegen.« Einordnung: Wiedereröffnung nur von Amts wegen; der Wortlaut „kann … anordnen“ nennt keinen Antrag, das Modell kennt keine Eingabe „Antrag“ (`wiedereroeffnung`).
* § 194, OGH **RS0037031** (`ECLI:AT:OGH0002:1982:RS0037031`, 1Ob665/82 (1Ob666/82); 8Ob264/82; 2Ob589/85; 4Ob51/13y; 2018-06-27): »Die Wiedereröffnung dient nur dazu, etwas nachzuholen, was das Gericht versäumte, nicht aber, um den Parteien die Möglichkeit zu geben, das nachzutragen, was sie wahrzunehmen hatten. Eine Wiedereröffnung kann daher insbesondere dann nicht erfolgen, wenn die sie begehrende Partei nur neue Tatsachen vorbringen oder neue Beweismittel anbieten will.« Einordnung: Wiedereröffnung dient dem Nachholen, was das Gericht versäumte; wer nur neue Tatsachen oder Beweismittel vorbringen will, begründet sie nicht; modelliert in `wiedereroeffnungWegenNeuerungen`.
* § 194, OGH **RS0036986** (`ECLI:AT:OGH0002:1963:RS0036986`, 8Ob314/63 (8Ob315/63); 8Ob249/70; 8Ob258/71; 4Ob65/75 (4Ob66/75); 2018-06-27): »Die Wiedereröffnung der Verhandlung kann nicht darauf gestützt werden, dass nach Schluss der Verhandlung bestimmte Ereignisse eingetreten sind, die eine andere Entscheidung rechtfertigen würden, wie ja überhaupt Neuerungen keine Grundlage für einen erfolgversprechenden Wiedereröffnungsantrag sein können.« Einordnung: Ereignisse nach dem Schluss und Neuerungen begründen keinen erfolgversprechenden Wiedereröffnungsantrag; wie RS0037031 (`wiedereroeffnungWegenNeuerungen`).
* § 194, OGH **RS0037018** (`ECLI:AT:OGH0002:1965:RS0037018`, 6Ob131/65; 7Ob541/87; 1987-05-14): »Die Wirkung der Wiedereröffnung gemäß § 194 ZPO ist die Fortsetzung der Verhandlung. Die Parteien können daher neue Tatsachen und Beweise vorbringen.« Einordnung: Wirkung der Wiedereröffnung ist die Fortsetzung der Verhandlung; neue Tatsachen und Beweise sind zulässig; modelliert in `neuesVorbringenNachWiedereroeffnung`.
* § 194, OGH **RS0037029** (`ECLI:AT:OGH0002:1976:RS0037029`, 7Ob47/76; 1Ob601/83; 2Ob180/12b; 10Ob30/26y; 2026-06-30): »Die Ablehnung der Wiedereröffnung eines geschlossenen Verfahrens trotz Vorliegens der Voraussetzungen des § 194 ZPO ist der gesetzwidrigen Schließung eines Verfahrens gleichzuhalten. Entspricht die Schließung nicht dem Gesetz, weil sie vor Spruchreife erklärt wurde, ist das Verfahren mangelhaft.« Einordnung: Wer die Wiedereröffnung trotz der Voraussetzungen ablehnt, begeht einen Verfahrensmangel; modelliert in `ablehnungVerfahrensmangel`.
* § 194, OGH **RS0125622** (`ECLI:AT:OGH0002:2009:RS0125622`, 2Ob108/09k; 9ObA127/13m; 4Ob91/15h; 1Ob101/16h; 2025-02-13): »Die Wiedereröffnung einer Verhandlung iSd § 194 ZPO kann daher schon begrifflich keinen Verfahrensmangel darstellen.« Einordnung: Eine Wiedereröffnung kann begrifflich keinen Verfahrensmangel bilden; modelliert in `wiedereroeffnungAlsMangel`.
* § 194, gelesen, nicht verwertet: RS0041614 und RS0037005 (Anfechtbarkeit nicht abgesondert anfechtbarer Beschlüsse, nur mit der Endentscheidung) betreffen die Rechtsmittel, nicht die Voraussetzungen der Wiedereröffnung; ein Rechtsmittelmodul gibt es hier nicht.
* § 195, OGH **RS0037035** (`ECLI:AT:OGH0002:1992:RS0037035`, 5Ob42/92; 1992-03-24): »§ 195 ZPO gilt auch für den Einzelrichter im Gerichtshofverfahren (Neumann, Kommentar 4.Auflage, 817; Fasching II, 949).« Einordnung: Die Befugnisse nach § 195 stehen auch dem Einzelrichter im Gerichtshofverfahren zu (Literaturhinweis im Rechtssatz); `befugnisUebergang` rechnet das für jedes Verfahren vor dem Einzelrichter.
* § 196, OGH **RS0037055** (`ECLI:AT:OGH0002:1974:RS0037055`, 3Ob203/74; 1Ob30/76; 2Ob533/82; 6Ob798/82; 2025-09-18): »Die Rügepflicht des § 196 ZPO bezieht sich nicht auf sogenannte materielle Mängel, die die Sammlung des Prozessstoffes betreffen (hier Unterlassung der Parteienvernehmung durch Berufungsgericht bei Verletzung der Voraussetzungen des § 380 Abs 2 ZPO).« Einordnung: Die Rügepflicht trifft nicht Mängel, die die Sammlung des Prozessstoffes betreffen; modelliert in `ruegeobliegenheit`.
* § 196, OGH **RS0037041** (`ECLI:AT:OGH0002:1979:RS0037041`, 6Ob756/79; 2Ob533/82; 6Ob798/82; 6Ob586/94; 2017-06-20): »Mängel, die die Sammlung des Prozessstoffes betreffen, bedürfen keiner Rüge im Sinne des § 196 Abs 1 ZPO, um mit einem Rechtsmittel geltend gemacht werden zu können. Geht das in einem Beweisbeschluss genannte Beweisthema über den Gegenstand des Verfahrens hinaus, sodass dadurch Beweisaufnahme zu nicht entscheidungswesentlichen Themen erfolgen würde, betrifft auch dies die Sammlung des Prozessstoffes.« Einordnung: Ebenso (Sammlung des Prozessstoffes, Beweisthemen über den Verfahrensgegenstand hinaus); `ruegeobliegenheit`.
* § 196, OGH **RS0037160** (`ECLI:AT:OGH0002:1957:RS0037160`, 1Ob91/57; 1Ob184/64; 1Ob58/65; 1Ob4/73; 2023-09-27): »Eine Partei kann sich auf eine Verletzung der Vorschriften der §§ 321, 323 und 324 ZPO nur berufen, wenn sie den Vorgang im Sinne des § 196 ZPO gerügt hat.« Einordnung: Wer die Verletzung der §§ 321, 323 und 324 geltend machen will, muss den Vorgang gerügt haben; modelliert in `berufungAufVerletzung321bis324`.
* § 196, OGH **RS0037410** (`ECLI:AT:OGH0002:1959:RS0037410`, 5Ob322/59; 5Ob568/59; 5Ob235/60; 6Ob251/61; 2023-09-27): »Der Rechtssatz, dass jeder Verstoß gegen die Unmittelbarkeit von Amts wegen wahrzunehmen sei und daher einer Rüge nicht bedürfe, lässt sich in dieser Allgemeinheit aus dem Gesetz nicht ableiten. Die Verlesung von Aussagen, die nicht vom erkennenden Richter aufgenommen wurden, bildet dann keinen Verfahrensmangel, wenn sie nicht gerügt und auch ein Antrag auf Wiederholung der Beweisaufnahme vor dem erkennenden Richter nicht gestellt wurde. Die Parteien können auf die Befolgung des Grundsatzes, dass die Beweise von dem Richter aufzunehmen sind, der die Entscheidung fällt, wirksam verzichten. (Ausdrückliche Ablehnung von 2 Ob 748/52 und 6 Ob 23/59).« Einordnung: Auf die Unmittelbarkeit kann wirksam verzichtet werden; ohne Rüge ist die Verlesung nicht gerügter Aussagen kein Verfahrensmangel. Das stützt, dass die Rüge dort Abs 1 unterliegt (Eingabe `unverzichtbar` auf `nein`); die Unmittelbarkeit selbst ist nicht modelliert.
* § 196, gelesen, nicht verwertet: RS0036719 (Vorbringen in vorbereitenden Schriftsätzen ist ohne Wiederholung nicht Prozessgegenstand), RS0037228 (Eventualbegehren ohne Widerspruch verhandelt), RW0000755 (Abwesenheit eines Senatsmitglieds, § 11b ASGG), RG0000082 (unterlassener Vortrag einer Urkundenvorlage ist rügepflichtig), RS0037382 (nicht berufener Einzelrichter: keine Nichtigkeit) und RI0000174 (nicht in erster Instanz gerügter Augenschein) betreffen einzelne Verfahrensvorgänge, nicht die Regel des § 196; die Eingabe `unverzichtbar` bleibt dort eine Wertung.

## Spannungen

**Wortlautfragen:**

* **Bezug des Relativsatzes in § 194 Satz 1:** „welche der Senat erst nach Schluss der Verhandlung als beweisbedürftig erkannt hat“ steht hinter „einer Thatsache“; der Satz nennt davor drei Alternativen („Aufklärung“, „Ergänzung des Vorgebrachten“, „Erörterung über den Beweis einer Thatsache“). Das Modell bezieht den Relativsatz nur auf die Erörterung über den Beweis einer Tatsache (`wiedereroeffnung`, Eingabe: erst nach Schluss als beweisbedürftig erkannt); Aufklärung und Ergänzung des Vorgebrachten genügen ohne diese Voraussetzung. Liest man den Relativsatz auf alle drei Alternativen, wäre die Wiedereröffnung enger. Eine Rechtsprechung dazu steht nicht in den gelesenen Rechtssätzen.
* **„kann … wenn“ als notwendige Bedingung (§ 194):** Das Modell liest die Voraussetzungen als notwendig (`befugnis`: fehlen sie feststehend, ist die Wiedereröffnung ausgeschlossen); RS0037031 und RS0036986 sprechen für diese Lesart („nur dazu, etwas nachzuholen“), ein ausdrücklicher Satz „nur wenn“ steht im Gesetz nicht.
* **Der Satz in zwei Teilen (§§ 194, 195):** Der RIS-Text teilt § 194 und § 195 an der Abkürzung „§.“ in je zwei Sätze („im Falle des §.“ und „193 Absatz 3, …“, „Die in den §§.“ und „180 bis 194 …“); das Modell liest jedes Paar als einen Satz.
* **Rügeverlust (§ 196 Abs 1):** „Bekannt war oder bekannt sein musste“ verbindet eine Tatfrage (bekannt war) mit einer Wertung (bekannt sein musste); das Modell führt beides in der Eingabe „Kenntnis“ als Wertung (ein feststehendes „bekannt“ ist `ja`). „zur Beschwerdeführung berechtigten Partei“ ist eine Eingabe „beschwerdeberechtigt“.

## Befunde

* **Wiedereröffnung (`wiedereroeffnung_beispiele`, `wiedereroeffnung_nur_nach_schluss`, `wiedereroeffnung_alle_nein_ausgeschlossen`, `wiedereroeffnung_monoton_aufklaerung`, `wiedereroeffnung_monoton_eroerterung`, `wiedereroeffnung_monoton_weitere`):** Die Befugnis besteht, wenn die Verhandlung geschlossen ist und eine der beiden Gruppen von Voraussetzungen erfüllt ist; fehlen beide feststehend, ist sie ausgeschlossen, bei offener Wertung bleibt sie offen. Vor dem Schluss regelt § 194 nichts.
* **Keine Rechte der Parteien (`parteienAnspruchAufWiedereroeffnung`, `neuerungen_beispiele`):** Die Parteien haben nach der Rechtsprechung keinen Anspruch auf Wiedereröffnung; wer nur Neuerungen vorbringen will, begründet sie nicht (RS0037031, RS0036986).
* **Mangel (`mangel_beispiele`):** Die Ablehnung trotz Voraussetzungen ist ein Mangel (RS0037029), die Wiedereröffnung selbst nie (RS0125622).
* **Einzelrichter (`befugnis_uebergang_grenzen`):** Der Übergang gilt genau für die §§ 180 bis 194 (`befugnis_uebergang_grenzen` prüft 179, 180, 194, 195).
* **Rügeverlust (`ruegeverlust_beispiele`, `ruegeverlust_unverzichtbar_nie`, `ruegeverlust_ohne_einlassung_nie`, `ruegeverlust_monoton_kenntnis`, `ruegeverlust_monoton_verzicht`):** Die Geltendmachung ist verloren, wenn die beschwerdeberechtigte Partei sich eingelassen hat, ohne zu rügen, und die Verletzung kannte oder kennen musste, es sei denn, die Vorschrift ist unverzichtbar (Abs 2: dann nie). Ist die Verzichtbarkeit offen und die Kenntnis `ja`, bleibt das Ergebnis offen; ist die Kenntnis feststehend `nein`, ist es nicht offen.
* **Rüge im Protokoll (`ruege_protokoll_beispiele`):** Die Pflicht entsteht nur bei Rüge während einer mündlichen Verhandlung ohne sofortige Behebung.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; `Wertung.offen` ist eine ungeklärte Wertung, nie Schweigen.
* Die Rechtsfolge ‚kann nicht mehr geltend gemacht werden‘ in § 196 Abs 1 ist als `besteht` (Rechtsfolge tritt ein) kodiert; Abs 2 („findet keine Anwendung“) nimmt dem Abs 1 die Voraussetzungen und liefert deshalb `nichtGeregelt`, nicht `ausgeschlossen`.

## Mutationstest

`tools/mutiere.py`: 41 Mutanten, 40 gültig, 37 getötet, 3 überlebt, 1 ungültig. Sätze ohne brechenden Mutanten (4 von 17): `wiedereroeffnung_monoton_aufklaerung`, `wiedereroeffnung_monoton_eroerterung`, `wiedereroeffnung_monoton_weitere`, `ablehnungVerfahrensmangel_monoton`; es sind allgemeine Monotoniesätze, die kein Mutant des Werkzeugs verletzt. Die drei Überlebenden vertauschen die Argumente von `Wertung.und` (in `wiedereroeffnung` zweimal, in `ruegeverlust` einmal); `und` ist symmetrisch, die Mutanten sind gleichwertig. Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert und von Sätzen des Moduls gebrochen: `parteienAnspruchAufWiedereroeffnung` (bricht `mangel_beispiele`) und `abs1Anwendbar` (bricht `ruegeverlust_beispiele`).

## Nicht modelliert

* Keine; alle Stellen des Moduls sind einer Definition zugeordnet. Die Entscheidung im Einzelfall, ob eine Aufklärung oder Ergänzung nothwendig ist, ist Wertung des Senates und Eingabe, nicht modelliert; ebenso die Rechtsmittel gegen den Beschluss über die Wiedereröffnung (nicht abgesondert anfechtbar, OGH RS0041614, RS0037005).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 194, 195, 196 ZPO, OGH RS0036979, RS0037031, RS0037029 | `wiedereroeffnung_beispiele`, `befugnis_uebergang_grenzen`, `ruegeverlust_beispiele`

namespace AustrianLawLean.ZPO.Wiedereroeffnung194

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)

/-! ## Wiedereröffnung (§ 194) -/

/-- Kann der Senat die Wiedereröffnung einer bereits geschlossenen Verhandlung anordnen? Befugnis (`besteht`), wenn die Verhandlung geschlossen ist und
    * sich zum Zwecke der Entscheidung eine Aufklärung oder Ergänzung des Vorgebrachten als nothwendig zeigt (Wertung), oder
    * die Erörterung über den Beweis einer Tatsache nothwendig ist (Wertung), welche der Senat erst nach Schluss der Verhandlung als beweisbedürftig erkannt hat, oder
    * der Senat nach vorzeitigem Schluss (§ 193 Abs 3) und nach Einlangen der Beweisaufnahmeakten mit Rücksicht auf die Ergebnisse der Beweisaufnahme oder auf die Erklärungen der Parteien eine weitere Verhandlung für nothwendig hält (Wertung).
    Fehlt jede Voraussetzung feststehend, ist die Befugnis ausgeschlossen (`befugnis`); bei offener Wertung bleibt sie offen; vor dem Schluss regelt § 194 nichts. Einen Antrag nennt die Norm nicht (OGH RS0037011: nur von Amts wegen).
    * @key p194/t1/satz1
    * @key p194/t1/satz2 -/
def wiedereroeffnung (geschlossen : Bool) (aufklaerungOderErgaenzungNoetig eroerterungBeweisNoetig : Wertung)
    (erstNachSchlussAlsBeweisbeduerftigErkannt nachAbs3GeschlossenUndAktenEingelangt : Bool) (weitereVerhandlungNoetig : Wertung) : Ausgang :=
  if !geschlossen then .nichtGeregelt
  else
    befugnis (Wertung.oder aufklaerungOderErgaenzungNoetig
      (Wertung.oder (Wertung.und (Wertung.ofBool erstNachSchlussAlsBeweisbeduerftigErkannt) eroerterungBeweisNoetig)
        (Wertung.und (Wertung.ofBool nachAbs3GeschlossenUndAktenEingelangt) weitereVerhandlungNoetig)))

/-- Haben die Parteien einen Anspruch auf Wiedereröffnung? Nein (`ausgeschlossen`), auch nicht bei Schluss nach § 193 Abs 3 (OGH RS0036979).
    * @key p194/t1/satz1 -/
def parteienAnspruchAufWiedereroeffnung : Ausgang := .ausgeschlossen

/-- Kann die Wiedereröffnung darauf gestützt werden, dass die Partei nur neue Tatsachen vorbringen oder neue Beweismittel anbieten will? Nein (`ausgeschlossen`);
    sonst regelt die Rechtsprechung dazu nichts (`nichtGeregelt`; OGH RS0037031, RS0036986).
    * @key p194/t1/satz1 -/
def wiedereroeffnungWegenNeuerungen (parteiWillNurNeuesVorbringen : Bool) : Ausgang :=
  if parteiWillNurNeuesVorbringen then .ausgeschlossen else .nichtGeregelt

/-- Dürfen die Parteien nach der Wiedereröffnung neue Tatsachen und Beweise vorbringen? Ja (`besteht`), denn die Wiedereröffnung setzt die Verhandlung fort (OGH RS0037018);
    ohne Wiedereröffnung regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p194/t1/satz1 -/
def neuesVorbringenNachWiedereroeffnung (wiedereroeffnet : Bool) : Ausgang :=
  if wiedereroeffnet then .besteht else .nichtGeregelt

/-- Ist die Ablehnung der Wiedereröffnung ein Verfahrensmangel? Ja (`besteht`), wenn die Voraussetzungen des § 194 vorlagen (Wertung; OGH RS0037029),
    sonst regelt der Rechtssatz nichts (`nichtGeregelt`); wurde nicht abgelehnt, ist die Frage gegenstandslos (`nichtGeregelt`).
    * @key p194/t1/satz1 -/
def ablehnungVerfahrensmangel (abgelehnt : Bool) (voraussetzungenLagenVor : Wertung) : Ausgang :=
  if abgelehnt then Ausgang.ausWertung voraussetzungenLagenVor else .nichtGeregelt

/-- Ist eine angeordnete Wiedereröffnung ein Verfahrensmangel? Nein (`ausgeschlossen`), denn ein Verfahrensmangel kann nur in einem „zu wenig“ an Beweisverfahrensergebnissen liegen (OGH RS0125622);
    wurde sie nicht angeordnet, regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p194/t1/satz1 -/
def wiedereroeffnungAlsMangel (angeordnet : Bool) : Ausgang :=
  if angeordnet then .ausgeschlossen else .nichtGeregelt

/-! ## Einzelrichter (§ 195) -/

/-- Steht dem Einzelrichter die Befugnis der §§ 180 bis 194 zu, die dem Vorsitzenden oder dem Senat beigelegt ist? Ja (`besteht`) im Verfahren vor dem Einzelrichter für die Vorschriften der §§ 180 bis 194 (beide Grenzen einschließlich);
    für andere Vorschriften regelt § 195 nichts (`nichtGeregelt`); vor Senat und Vorsitzendem (kein Einzelrichterverfahren) ebenso.
    * @key p195/t1/satz1
    * @key p195/t1/satz2 -/
def befugnisUebergang (einzelrichterVerfahren : Bool) (paragraph : Nat) : Ausgang :=
  if einzelrichterVerfahren && 180 ≤ paragraph && paragraph ≤ 194 then .besteht else .nichtGeregelt

/-! ## Rüge von Mängeln (§ 196) -/

/-- Findet § 196 Abs 1 Anwendung? Nein (`ausgeschlossen`), wenn eine Vorschrift verletzt wurde, auf deren Befolgung eine Partei nicht wirksam verzichten kann (Wertung `unverzichtbar`); sonst ja (`besteht`); offen bleibt offen.
    * @key p196/abs2 -/
def abs1Anwendbar (unverzichtbar : Wertung) : Ausgang :=
  match unverzichtbar with
  | .ja => .ausgeschlossen
  | .nein => .besteht
  | .offen => .offen

/-- Ist die Geltendmachung der Verletzung einer Verfahrensvorschrift verloren? Ja (`besteht`), wenn die zur Beschwerdeführung berechtigte Partei sich in die weitere Verhandlung eingelassen hat, ohne die Verletzung zu rügen,
    obwohl sie ihr bekannt war oder bekannt sein musste (Wertung `kenntnis`), und die Vorschrift nicht unverzichtbar ist (Abs 2: Wertung `unverzichtbar`). Sonst regelt Abs 1 den Verlust nicht (`nichtGeregelt`; hinreichende Bedingung);
    feststehend „keine Kenntnis“ schlägt eine offene Verzichtbarkeit (kein offenes Ergebnis).
    * @key p196/abs1
    * @key p196/abs2 -/
def ruegeverlust (beschwerdeberechtigt eingelassenOhneRuege : Bool) (kenntnis unverzichtbar : Wertung) : Ausgang :=
  if beschwerdeberechtigt && eingelassenOhneRuege then
    Ausgang.ausWertung (Wertung.und kenntnis (Wertung.nicht unverzichtbar))
  else .nichtGeregelt

/-- Ist die Rüge im Protokoll zu bemerken? Ja (`besteht`), wenn sie während einer mündlichen Verhandlung erfolgt und der behaupteten Verletzung nicht gleich bei der Verhandlung durch Behebung entsprochen wird; sonst regelt Abs 3 nichts (`nichtGeregelt`).
    * @key p196/abs3 -/
def ruegeImProtokoll (waehrendMuendlicherVerhandlung sofortBehoben : Bool) : Ausgang :=
  if waehrendMuendlicherVerhandlung && !sofortBehoben then .besteht else .nichtGeregelt

/-- Besteht eine Rügeobliegenheit? Nein (`ausgeschlossen`) bei Mängeln, die die Sammlung des Prozessstoffes betreffen (OGH RS0037055, RS0037041); sonst regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p196/abs1 -/
def ruegeobliegenheit (betrifftSammlungDesProzessstoffes : Bool) : Ausgang :=
  if betrifftSammlungDesProzessstoffes then .ausgeschlossen else .nichtGeregelt

/-- Kann sich eine Partei auf die Verletzung der §§ 321, 323 und 324 berufen? Nur wenn sie den Vorgang im Sinne des § 196 gerügt hat (OGH RS0037160): ohne Rüge nein (`ausgeschlossen`); mit Rüge regelt der Rechtssatz nichts weiter (`nichtGeregelt`).
    * @key p196/abs1 -/
def berufungAufVerletzung321bis324 (geruegt : Bool) : Ausgang :=
  if geruegt then .nichtGeregelt else .ausgeschlossen

/-! ## Sätze -/

/-- Beispiele zu § 194: Jede der drei Gruppen genügt allein; der Relativsatz („erst nach Schluss … erkannt“) gilt nur für die Erörterung über den Beweis einer Tatsache;
    fehlt jede feststehend, ist die Befugnis ausgeschlossen; offen bleibt offen; vor dem Schluss regelt § 194 nichts. -/
theorem wiedereroeffnung_beispiele :
    wiedereroeffnung true .ja .nein false false .nein = .besteht ∧
    wiedereroeffnung true .nein .ja true false .nein = .besteht ∧
    wiedereroeffnung true .nein .ja false false .nein = .ausgeschlossen ∧
    wiedereroeffnung true .nein .nein false true .ja = .besteht ∧
    wiedereroeffnung true .nein .nein false true .nein = .ausgeschlossen ∧
    wiedereroeffnung true .nein .nein false false .ja = .ausgeschlossen ∧
    wiedereroeffnung true .offen .nein false false .nein = .offen ∧
    wiedereroeffnung true .nein .offen true false .nein = .offen ∧
    wiedereroeffnung true .nein .offen false false .nein = .ausgeschlossen ∧
    wiedereroeffnung true .nein .nein false true .offen = .offen ∧
    wiedereroeffnung false .ja .ja true true .ja = .nichtGeregelt := by
  decide

/-- Vor dem Schluss der Verhandlung regelt § 194 nichts, was auch die Wertungen ergeben. -/
theorem wiedereroeffnung_nur_nach_schluss (a b c : Wertung) (d e : Bool) :
    wiedereroeffnung false a b d e c = .nichtGeregelt := by
  simp [wiedereroeffnung]

/-- Sind alle Voraussetzungen feststehend nicht gegeben, ist die Wiedereröffnung einer geschlossenen Verhandlung ausgeschlossen, egal wie die Tatsachen liegen. -/
theorem wiedereroeffnung_alle_nein_ausgeschlossen (d e : Bool) :
    wiedereroeffnung true .nein .nein d e .nein = .ausgeschlossen := by
  cases d <;> cases e <;> decide

theorem wiedereroeffnung_monoton_aufklaerung (g d e : Bool) (b c : Wertung) :
    Monoton (fun w => wiedereroeffnung g w b d e c) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases g <;> cases d <;> cases e <;> cases b <;> cases c <;> (try cases y) <;>
    simp [wiedereroeffnung, befugnis, Wertung.oder, Wertung.und, Wertung.ofBool]

theorem wiedereroeffnung_monoton_eroerterung (g d e : Bool) (a c : Wertung) :
    Monoton (fun w => wiedereroeffnung g a w d e c) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases g <;> cases d <;> cases e <;> cases a <;> cases c <;> (try cases y) <;>
    simp [wiedereroeffnung, befugnis, Wertung.oder, Wertung.und, Wertung.ofBool]

theorem wiedereroeffnung_monoton_weitere (g d e : Bool) (a b : Wertung) :
    Monoton (fun w => wiedereroeffnung g a b d e w) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases g <;> cases d <;> cases e <;> cases a <;> cases b <;> (try cases y) <;>
    simp [wiedereroeffnung, befugnis, Wertung.oder, Wertung.und, Wertung.ofBool]

/-- Rechte der Parteien und Mangel (OGH RS0036979, RS0037029, RS0125622). -/
theorem mangel_beispiele :
    parteienAnspruchAufWiedereroeffnung = .ausgeschlossen ∧
    ablehnungVerfahrensmangel true .ja = .besteht ∧ ablehnungVerfahrensmangel true .nein = .nichtGeregelt ∧
    ablehnungVerfahrensmangel true .offen = .offen ∧ ablehnungVerfahrensmangel false .ja = .nichtGeregelt ∧
    wiedereroeffnungAlsMangel true = .ausgeschlossen ∧ wiedereroeffnungAlsMangel false = .nichtGeregelt := by
  decide

theorem ablehnungVerfahrensmangel_monoton (a : Bool) : Monoton (ablehnungVerfahrensmangel a) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases a <;> (try cases y) <;> simp [ablehnungVerfahrensmangel, Ausgang.ausWertung]

/-- Neuerungen und Wirkung der Wiedereröffnung (OGH RS0037031, RS0036986, RS0037018). -/
theorem neuerungen_beispiele :
    wiedereroeffnungWegenNeuerungen true = .ausgeschlossen ∧ wiedereroeffnungWegenNeuerungen false = .nichtGeregelt ∧
    neuesVorbringenNachWiedereroeffnung true = .besteht ∧ neuesVorbringenNachWiedereroeffnung false = .nichtGeregelt := by
  decide

/-- Der Übergang der Befugnisse auf den Einzelrichter gilt genau für die §§ 180 bis 194: 179 und 195 liegen außerhalb, 180 und 194 darin; vor Senat nie. -/
theorem befugnis_uebergang_grenzen :
    befugnisUebergang true 179 = .nichtGeregelt ∧ befugnisUebergang true 180 = .besteht ∧
    befugnisUebergang true 194 = .besteht ∧ befugnisUebergang true 195 = .nichtGeregelt ∧
    befugnisUebergang false 180 = .nichtGeregelt ∧ befugnisUebergang false 194 = .nichtGeregelt := by
  decide

theorem befugnis_uebergang_gdw (e : Bool) (n : Nat) :
    befugnisUebergang e n = .besteht ↔ e = true ∧ 180 ≤ n ∧ n ≤ 194 := by
  unfold befugnisUebergang
  cases e <;> simp <;> omega

/-- Beispiele zu § 196 Abs 1 und 2. -/
theorem ruegeverlust_beispiele :
    ruegeverlust true true .ja .nein = .besteht ∧
    ruegeverlust true true .ja .ja = .nichtGeregelt ∧
    ruegeverlust true true .nein .nein = .nichtGeregelt ∧
    ruegeverlust true true .ja .offen = .offen ∧
    ruegeverlust true true .offen .nein = .offen ∧
    ruegeverlust true true .nein .offen = .nichtGeregelt ∧
    ruegeverlust false true .ja .nein = .nichtGeregelt ∧
    ruegeverlust true false .ja .nein = .nichtGeregelt ∧
    abs1Anwendbar .ja = .ausgeschlossen ∧ abs1Anwendbar .nein = .besteht ∧ abs1Anwendbar .offen = .offen := by
  decide

/-- Ist die Vorschrift unverzichtbar, tritt der Verlust der Rüge nie ein (Abs 2), welche Kenntnis auch vorliegt. -/
theorem ruegeverlust_unverzichtbar_nie (b e : Bool) (k : Wertung) :
    ruegeverlust b e k .ja = .nichtGeregelt := by
  cases b <;> cases e <;> cases k <;> decide

/-- Ohne Einlassung in die weitere Verhandlung (oder ohne Beschwerdeberechtigung) tritt der Verlust nie ein. -/
theorem ruegeverlust_ohne_einlassung_nie (b : Bool) (k u : Wertung) :
    ruegeverlust b false k u = .nichtGeregelt ∧ ruegeverlust false b k u = .nichtGeregelt := by
  cases b <;> simp [ruegeverlust]

theorem ruegeverlust_monoton_kenntnis (b e : Bool) (u : Wertung) : Monoton (fun k => ruegeverlust b e k u) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> cases e <;> cases u <;> (try cases y) <;>
    simp [ruegeverlust, Ausgang.ausWertung, Wertung.und, Wertung.nicht]

theorem ruegeverlust_monoton_verzicht (b e : Bool) (k : Wertung) : Monoton (fun u => ruegeverlust b e k u) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases b <;> cases e <;> cases k <;> (try cases y) <;>
    simp [ruegeverlust, Ausgang.ausWertung, Wertung.und, Wertung.nicht]

/-- Beispiele zu § 196 Abs 3 und zur Rügepflicht in der Rechtsprechung (OGH RS0037055, RS0037160). -/
theorem ruege_protokoll_beispiele :
    ruegeImProtokoll true false = .besteht ∧ ruegeImProtokoll true true = .nichtGeregelt ∧
    ruegeImProtokoll false false = .nichtGeregelt ∧
    ruegeobliegenheit true = .ausgeschlossen ∧ ruegeobliegenheit false = .nichtGeregelt ∧
    berufungAufVerletzung321bis324 false = .ausgeschlossen ∧ berufungAufVerletzung321bis324 true = .nichtGeregelt := by
  decide

end AustrianLawLean.ZPO.Wiedereroeffnung194
