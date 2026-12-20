import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Sicherstellung

/-!
# Begriffsbestimmungen zu Sicherstellung, Beschlagnahme, Datenaufbereitung und Bankauskunft (§ 109 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 109 (`NOR40267173`).
Die Zulässigkeit und die Wege der Sicherstellung und der Beschlagnahme von Datenträgern und Daten rechnet `StPO.Sicherstellung` (§§ 110, 115f); die Verantwortung der Stellen im Ermittlungsverfahren steht in `StPO.Verfahrensstellen`.

Das Modul rechnet, **was „Sicherstellung“, „Vermögenswerte“, „Beschlagnahme“, „Beschlagnahme von Datenträgern und Daten“, „Aufbereitung von Daten“, „Originalsicherung“, „Arbeitskopie“, „Ergebnis der Datenaufbereitung“, „Auskunft aus dem Kontenregister“ und „Auskunft über Bankkonten und Bankgeschäfte“ nach § 109 sind**: Die Begriffsbestimmungen sind Definitionen; die Rechnung stellt fest, ob eine Maßnahme in den Begriff fällt (`besteht`) oder die Definition dazu nichts sagt (`nichtGeregelt`).

* **§ 109 StPO:**
  * § 109 Satz 1: „Im Sinne dieses Gesetzes ist“
  * § 109 Z 1 Satz 1: „Sicherstellung“
  * § 109 Z 1 lit a: „die vorläufige Begründung der Verfügungsmacht über Gegenstände, Vermögenswerte und Daten und“
  * § 109 Z 1 lit b: „das vorläufige Verbot der Herausgabe von Gegenständen oder anderen Vermögenswerten an Dritte (Drittverbot) und das vorläufige Verbot der Veräußerung oder Verpfändung solcher Gegenstände und Vermögenswerte,“
  * § 109 Z 1a: „Vermögenswerte … Vermögenswerte jeder Art, ob körperlich oder unkörperlich, beweglich oder unbeweglich, einschließlich Vermögensrechte und Kryptowerte sowie Urkunden in jeder Form, die ein Recht auf solche Vermögenswerte oder Rechte daran belegen,“
  * § 109 Z 2 Satz 1: „Beschlagnahme“
  * § 109 Z 2 lit a: „eine gerichtliche Entscheidung auf Begründung oder Fortsetzung einer Sicherstellung nach Z 1 und“
  * § 109 Z 2 lit b: „das gerichtliche Verbot der Veräußerung, Belastung oder Verpfändung von Liegenschaften oder Rechten, die in einem öffentlichen Buch eingetragen sind,“
  * § 109 Z 2a Satz 1: „Beschlagnahme von Datenträgern und Daten … eine gerichtliche Entscheidung auf Begründung einer Sicherstellung von“
  * § 109 Z 2a lit a: „Datenträgern und darauf gespeicherten Daten,“
  * § 109 Z 2a lit b: „Daten, die an anderen Speicherorten als einem Datenträger gespeichert sind, soweit auf sie von diesem aus zugegriffen werden kann, oder“
  * § 109 Z 2a lit c: „Daten, die auf Datenträgern oder an anderen Speicherorten gespeichert sind (lit. a und b), die zuvor nach Z 1 lit. a sichergestellt wurden,“
  * § 109 Z 2a Schlussteil: „zum Zweck der Auswertung von Daten,“
  * § 109 Z 2b: „Aufbereitung von Daten … eine aus Beweisgründen erfolgende technische Aufbereitung, einschließlich der Wiederherstellung von Daten, und deren Einschränkung auf den der gerichtlichen Entscheidung nach Z 2a in Bezug auf die Datenkategorien und den Zeitraum entsprechenden Umfang,“
  * § 109 Z 2c: „Originalsicherung … eine unter Verwendung forensischer Sicherungsmechanismen gewonnene Kopie des Originaldatenbestandes,“
  * § 109 Z 2d: „Arbeitskopie … eine Kopie der Originalsicherung, anhand derer die Aufbereitung von Daten (Z 2b) erfolgt,“
  * § 109 Z 2e: „Ergebnis der Datenaufbereitung … ein der gerichtlichen Entscheidung (Z 2a) in Bezug auf die Datenkategorien und den Zeitraum entsprechender Datensatz,“
  * § 109 Z 3: „Auskunft aus dem Kontenregister … die Abfrage und Übermittlung von Daten aus dem Kontenregister (§§ 2 und 4 Kontenregister- und Konteneinschaugesetz, BGBl. I Nr. 116/2015),“
  * § 109 Z 4: „Auskunft über Bankkonten und Bankgeschäfte … die Herausgabe aller Unterlagen über die Identität des Inhabers einer Geschäftsverbindung und über seine Verfügungsberechtigung, die Einsicht in Urkunden und andere Unterlagen eines Kredit- oder Finanzinstituts über Art und Umfang einer Geschäftsverbindung und damit im Zusammenhang stehende Geschäftsvorgänge und sonstige Geschäftsvorfälle für einen bestimmten vergangenen oder zukünftigen Zeitraum.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer (22 Treffer, 10 gespeichert). Nicht abgefragt: VwGH und VfGH.
Gelesen und nicht übernommen: RS0119781 (Verfolgungsverzicht nach § 34 Abs 2 Z 1; kein Bezug zu § 109), RW0000753 (OLG Wien, Mitwirkungspflicht eines als Beschuldigte geführten Kredit- oder Finanzinstituts nach § 116 Abs 6; § 116 steht nicht in diesem Paket) sowie RL0000107, RL0000108 und RL0000112 (OLG Linz, Auskunft über äußere Kontodaten und Beschluss nach § 116; sie zitieren § 109 Z 3 lit a zweiter Halbsatz und § 116 in der früheren Gliederung, die geltende Fassung gliedert Z 3 und Z 4 ohne Litera; § 116 steht nicht in diesem Paket).

* **OGH RS0135322** (`ECLI:AT:OGH0002:2024:RS0135322`, Norm StPO § 109 Z 1 lit b): »Da Bitcoins "andere Vermögenswerte" iSd § 109 Z 1 lit b StPO (idF vor BGBl I 2024/157) darstellen, hat deren Sicherstellung und die Aufrechterhaltung der Sicherstellung durch Beschlagnahme durch Ausspruch eines Drittverbots (§ 115 Abs 4 iVm § 109 Z 1 lit b und Z 2 lit a StPO iVm § 379 Abs 3 Z 3 EO) zu erfolgen.« Das Modell rechnet Kryptowerte als Vermögenswerte (`istVermoegenswert`).
* **OGH RS0133580** (`ECLI:AT:OGH0002:2021:RS0133580`, Norm StPO § 109 Z 1 lit b): »Schutz‑, Prüf‑ und Sorgfaltspflichten der Staatsanwaltschaft für durch Drittverbot beschlagnahmte Forderungen sind aus dem Gesetz nicht abzuleiten. §§ 109 Z 1 und 114 Abs 1 StPO beziehen sich auf die Verwahrung sichergestellter Gegenstände, § 115e StPO regelt die Verwertung (auf die in § 377 StPO beschriebene Weise) rasch verderblicher, mit erheblicher Wertminderung verbundener oder nur mit unverhältnismäßigen Kosten aufzubewahrender Gegenstände und Vermögenswerte (§ 115e StPO). Die Verwahrung und Verwaltung (§ 379 Abs 3 Z 1 EO) von Forderungen des Gegners der gefährdeten Partei ist dagegen unzulässig. Eine ‚Überweisung‘ einer durch Drittverbot beschlagnahmten Forderung auf ein ‚Konto des Oberlandesgerichts‘ durch die Staatsanwaltschaft (oder das Gericht) kommt daher nicht in Frage.« Das Modell schließt die Verwahrung und Verwaltung von durch Drittverbot beschlagnahmten Forderungen aus (`verwahrungUndVerwaltungDurchBehoerde`).
* **OGH RS0126851** (`ECLI:AT:OGH0002:2011:RS0126851`, Norm StPO § 109 Z 1): »Die Staatsanwaltschaft leitet das Ermittlungsverfahren und ist demgemäß ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 StPO in diesem Abschnitt des Strafprozesses ua für die Verwahrung sichergestellter Gegenstände verantwortlich. Durch die Einbringung der Anklage verliert sie diese verfahrensführende Rolle an das Gericht und wird zur bloßen Beteiligten.« Das Modell rechnet die Verantwortung für die Verwahrung nach der Phase (`verantwortlichFuerVerwahrung`).
* **OGH RS0132239** (`ECLI:AT:OGH0002:2018:RS0132239`, Norm StPO § 109 Z 1 lit a): »Bestimmungen des 1. Abschnitts des 8. Hauptstücks der StPO sollen den Strafverfolgungsbehörden (auch) den Zugriff auf (immaterielle elektronische) Daten ermöglichen, wenn es auch für deren Existenz ihrer materiellen Verkörperung bedarf. Objekt der eigentlichen ‚Sicherstellung‘ (als Gegenstand im Sinn des § 109 Z 1 lit a StPO) ist ein – auszufolgender oder herzustellender – ‚Datenträger‘, der die verfahrensrelevanten Informationen enthält.« Das Modell folgt dem Wortlaut der geltenden Fassung; der Rechtssatz erging zu einer früheren Fassung (siehe oben, ‚Rechtssatz zu früherer Fassung‘).
* **OLG Linz RL0000151** (`ECLI:AT:OLG0459:2015:RL0000151`, Norm StPO § 109 Z 2): »Das Gesetz geht zwar davon aus, dass einer Beschlagnahme - ausgenommen bei unbeweglichen Objekten - eine Sicherstellung vorangeht. Dennoch ist aus dem Gesetz nicht ableitbar, dass ein Antrag auf Beschlagnahme durch Drittverbot ohne vorangegangene Sicherstellung ausgeschlossen ist.« Das Modell rechnet den Antrag auf Beschlagnahme durch Drittverbot ohne vorangegangene Sicherstellung als nicht ausgeschlossen (`beschlagnahmeDurchDrittverbotBeantragbar`).

## Spannungen

Keine. Der Rechtssatz RS0132239 steht nicht in Spannung zum geltenden Text, er erging zu einer früheren Fassung (siehe unten).

**Rechtssatz zu früherer Fassung** (kein Rechtssatz zum geltenden Text):

* **RS0132239 (OGH, 2018) und die Fassung von § 109 Z 1 lit a:** Der Rechtssatz (»Objekt der eigentlichen ‚Sicherstellung‘ (als Gegenstand im Sinn des § 109 Z 1 lit a StPO) ist ein – auszufolgender oder herzustellender – ‚Datenträger‘«) erging zu einer Fassung, die nur „Gegenstände“ nannte: Die Fassung vom 1. Dezember 2018 (RIS-Abfrage vom 20. Dezember 2026, § 109 mit Datum 2018-12-01) lautet in lit a „die vorläufige Begründung der Verfügungsmacht über Gegenstände“, ohne Vermögenswerte und Daten. Die geltende Fassung nennt „Gegenstände, Vermögenswerte und Daten“ ausdrücklich. Der Rechtssatz ist deshalb keine Bedingung des geltenden Textes; das Modell folgt dem Wortlaut (die vorläufige Begründung der Verfügungsmacht über Daten ist Sicherstellung: `istSicherstellung .verfuegungsmachtBegruenden .daten true = .besteht`) und rechnet die Lesart des Rechtssatzes nicht mit. Offen bleibt, mit welchem Änderungsgesetz die Fassung geändert wurde und ob der Rechtssatz zu der heutigen Gliederung noch etwas sagt (Änderungsgeschichte nicht abgefragt, Fassung von 2018 gelesen, nicht die der Entscheidung selbst). `sicherstellung_beispiele` zeigt den Fall.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Einschließlich‘ (§ 109 Z 1a):** Vermögensrechte, Kryptowerte und Urkunden, die ein Recht belegen, sind ausdrücklich Vermögenswerte; bei anderen Objekten kommt es darauf an, ob sie einen Vermögenswert darstellen; das Modell nimmt das als Eingabe (`istVermoegenswert`).
* **‚Für einen bestimmten vergangenen oder zukünftigen Zeitraum‘ (§ 109 Z 4):** Der Zeitraum kann sich nur auf die Einsicht in Unterlagen über Art und Umfang der Geschäftsverbindung und die Geschäftsvorgänge oder auch auf die Herausgabe der Unterlagen über Identität und Verfügungsberechtigung beziehen; der Text legt es nicht fest, ein Rechtssatz liegt nicht vor. Das Modell führt den Bezug als Eingabe (`istAuskunftUeberBankkonten`, Parameter zeitraumGiltAuchFuerIdentitaet, Wertung): `nein` bezieht ihn nur auf die Einsicht, `ja` auch auf die Herausgabe, `offen` bleibt `offen`, soweit es verschieden ausgeht. Lesart.
* **‚Soweit‘ (§ 109 Z 2a lit b):** Daten an anderen Speicherorten gehören nur dazu, soweit von dem Datenträger aus auf sie zugegriffen werden kann (notwendige Bedingung, `istBeschlagnahmeVonDatentraegernUndDaten`).
* **‚Und‘ (§ 109 Z 2b, Z 3):** Die Aufbereitung verlangt die technische Aufbereitung und die Einschränkung auf den Umfang der Entscheidung; die Auskunft aus dem Kontenregister die Abfrage und die Übermittlung (beides zugleich).
* **Gesetze, die im Projekt fehlen (§ 109 Z 3):** Das Kontenregister- und Konteneinschaugesetz ist nicht im Projekt; der Verweis ist Eingabe.

## Befunde

* **Sicherstellung und Beschlagnahme (`sicherstellung_beispiele`, `beschlagnahme_und_daten_beispiele`, `bruecke_sicherstellung`, `datenkette_nur_aus_dem_richtigen_ursprung`, `aufbereitung_liefert_ergebnis`):** Die Sicherstellung ist vorläufig; Beschlagnahme ist stets eine gerichtliche Entscheidung; Daten werden nur zur Auswertung beschlagnahmt; die Aufbereitung beschränkt sich auf Kategorien und Zeitraum der Entscheidung.
* **Auskunft (`kontenauskunft_beispiele`):** Die Auskunft aus dem Kontenregister ist Abfrage und Übermittlung; die Bankauskunft umfasst Identität, Art und Umfang der Geschäftsverbindung und Geschäftsvorgänge für einen bestimmten Zeitraum.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

* @nicht-modelliert p109/t1/satz1: Einleitungssatz der Begriffsbestimmungen („Im Sinne dieses Gesetzes ist“); er hat keine eigene Rechtsfolge, die Begriffe stehen in den Ziffern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 109 StPO, OGH RS0135322, RS0133580, RS0126851, RS0132239, OLG RL0000151 | `sicherstellung_beispiele`, `beschlagnahme_und_daten_beispiele`, `kontenauskunft_beispiele`, `bruecke_sicherstellung`, `datenkette_nur_aus_dem_richtigen_ursprung`, `aufbereitung_liefert_ergebnis`
namespace AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Sicherstellung (Gegenstand Kontrolle Rechtslage kontrolle)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Wählt je nach Lesart (`ja`: erste, `nein`: zweite Sicht) das Ergebnis; ist die Lesart offen, bleibt es offen, soweit die beiden Sichten verschieden ausgehen. -/
def nachLesart (a b : Ausgang) : Wertung → Ausgang
  | .ja => a
  | .nein => b
  | .offen => if a = b then a else .offen

/-! ## Z 1 und Z 1a: Sicherstellung und Vermögenswerte -/

/-- Das Objekt einer Maßnahme nach § 109 Z 1: ein Gegenstand, ein (anderer) Vermögenswert oder Daten. Der Typ ist feiner als `Sicherstellung.Gegenstand` (Sache oder Datenträger samt Daten), weil lit a Gegenstände, Vermögenswerte und Daten einzeln nennt und lit b Daten ausnimmt; `Sicherstellungsobjekt.alsGegenstand` ordnet beide zu. -/
inductive Sicherstellungsobjekt where
  | gegenstand
  | vermoegenswert
  | daten
  deriving DecidableEq, Repr

/-- Zuordnung zum Typ der Vorabkontrolle (`Sicherstellung.Gegenstand`): Gegenstände und Vermögenswerte sind die ‚Sache‘ (§ 109 Z 1 lit a), Daten der ‚Datenträger‘ samt Daten (Z 2a). -/
def Sicherstellungsobjekt.alsGegenstand : Sicherstellungsobjekt → Gegenstand
  | .gegenstand | .vermoegenswert => .sache
  | .daten => .datentraeger

/-- Was die Behörde mit dem Objekt tut (§ 109 Z 1): die Verfügungsmacht begründen (lit a), die Herausgabe an Dritte verbieten (Drittverbot, lit b), die Veräußerung oder Verpfändung verbieten (lit b) oder etwas anderes. -/
inductive Sicherstellungsmassnahme where
  | verfuegungsmachtBegruenden
  | drittverbotDerHerausgabe
  | verbotDerVeraeusserungOderVerpfaendung
  | andere
  deriving DecidableEq, Repr

/-- § 109 Z 1 Satz 1 mit lit a und b: „Sicherstellung“ ist die vorläufige Begründung der Verfügungsmacht über Gegenstände, Vermögenswerte und Daten (lit a) und das vorläufige Verbot der Herausgabe von Gegenständen oder anderen Vermögenswerten an Dritte (Drittverbot) und das vorläufige Verbot der Veräußerung oder Verpfändung solcher Gegenstände und Vermögenswerte (lit b).
    Die Verfügungsmacht über jedes der drei Objekte, vorläufig begründet, ist Sicherstellung (`besteht`); das Drittverbot und das Veräußerungs- oder Verpfändungsverbot sind es nur für Gegenstände und Vermögenswerte, nicht für Daten (lit b nennt Daten nicht).
    Alles andere regelt die Definition nicht (`nichtGeregelt`; die Aufzählung ist ohne „nur“ kein Umkehrschluss). Die Vorläufigkeit ist Tatsache; ohne sie sagt die Definition nichts.
    * @key p109/z1/satz1
    * @key p109/z1/lita
    * @key p109/z1/litb -/
def istSicherstellung (m : Sicherstellungsmassnahme) (o : Sicherstellungsobjekt) (vorlaeufig : Bool) : Ausgang :=
  if !vorlaeufig then .nichtGeregelt
  else match m, o with
    | .verfuegungsmachtBegruenden, _ => .besteht
    | .drittverbotDerHerausgabe, .gegenstand | .drittverbotDerHerausgabe, .vermoegenswert => .besteht
    | .verbotDerVeraeusserungOderVerpfaendung, .gegenstand | .verbotDerVeraeusserungOderVerpfaendung, .vermoegenswert => .besteht
    | _, _ => .nichtGeregelt

/-- Die Art eines möglichen Vermögenswerts nach § 109 Z 1a. -/
inductive Wertart where
  | koerperlicheSache
  | unkoerperlicherWert
  | vermoegensrecht
  | kryptowert
  /-- Eine Urkunde in jeder Form, die ein Recht auf Vermögenswerte oder Rechte daran belegt. -/
  | urkundeDieRechtBelegt
  /-- Eine Urkunde, die kein solches Recht belegt. -/
  | urkundeOhneRecht
  deriving DecidableEq, Repr

/-- § 109 Z 1a: „Vermögenswerte“ sind Vermögenswerte jeder Art, ob körperlich oder unkörperlich, beweglich oder unbeweglich, „einschließlich“ Vermögensrechte und Kryptowerte sowie Urkunden in jeder Form, die ein Recht auf solche Vermögenswerte oder Rechte daran belegen.
    Vermögensrechte, Kryptowerte und Urkunden, die ein solches Recht belegen, sind es ausdrücklich (`besteht`); bei körperlichen Sachen und unkörperlichen Werten kommt es darauf an, ob sie ein Vermögenswert sind (Eingabe, `Wertung`: `ja` ergibt `besteht`, `nein` `nichtGeregelt`, `offen` `offen`);
    eine Urkunde ohne Recht auf Vermögenswerte nennt die Definition nicht (`nichtGeregelt`). Kryptowerte (Bitcoins) waren bereits vor der ausdrücklichen Nennung „andere Vermögenswerte“ (RS0135322).
    * @key p109/z1a -/
def istVermoegenswert (a : Wertart) (hatVermoegenswertCharakter : Wertung) : Ausgang :=
  match a with
  | .vermoegensrecht | .kryptowert | .urkundeDieRechtBelegt => .besteht
  | .koerperlicheSache | .unkoerperlicherWert => vonWertungHinreichend hatVermoegenswertCharakter
  | .urkundeOhneRecht => .nichtGeregelt

/-- Rechtsprechung zu Z 1 lit b (RS0133580): Aus dem Gesetz sind keine Schutz-, Prüf- und Sorgfaltspflichten der Staatsanwaltschaft für durch Drittverbot beschlagnahmte Forderungen abzuleiten; die Verwahrung und Verwaltung von Forderungen des Gegners der gefährdeten Partei ist unzulässig (`ausgeschlossen`),
    ebenso die „Überweisung“ der Forderung auf ein Konto des Oberlandesgerichts. Für andere sichergestellte Objekte (Gegenstände) sagt der Rechtssatz nichts (`nichtGeregelt`; §§ 109 Z 1 und 114 Abs 1 beziehen sich auf deren Verwahrung). Rechtsprechung ohne eigene Gesetzesstelle. -/
def verwahrungUndVerwaltungDurchBehoerde (durchDrittverbotBeschlagnahmteForderung : Bool) : Ausgang :=
  if durchDrittverbotBeschlagnahmteForderung then .ausgeschlossen else .nichtGeregelt

/-- Die Phase des Ermittlungsverfahrens für die Verantwortung für die Verwahrung (RS0126851): vor der Berichterstattung der Kriminalpolizei nach § 113 Abs 2, ab ihr bis zur Anklage, nach der Einbringung der Anklage. -/
inductive Verwahrungsphase where
  | vorBerichterstattungDerKriminalpolizei
  | nachBerichterstattungVorAnklage
  | nachAnklage
  deriving DecidableEq, Repr

/-- Rechtsprechung zu Z 1 (RS0126851): Ab der Berichterstattung der Kriminalpolizei nach § 113 Abs 2 ist die Staatsanwaltschaft für die Verwahrung sichergestellter Gegenstände verantwortlich (`besteht`); durch die Einbringung der Anklage verliert sie diese Rolle an das Gericht: Sie ist dann „bloße Beteiligte“ (`ausgeschlossen`),
    das Gericht ist verantwortlich (`besteht`); für die Zeit davor und für andere Stellen sagt der Rechtssatz nichts (`nichtGeregelt`). Rechtsprechung ohne eigene Gesetzesstelle. -/
def verantwortlichFuerVerwahrung (s : Stelle) (p : Verwahrungsphase) : Ausgang :=
  match s, p with
  | .staatsanwaltschaft, .nachBerichterstattungVorAnklage => .besteht
  | .staatsanwaltschaft, .nachAnklage => .ausgeschlossen
  | .gericht, .nachAnklage => .besteht
  | _, _ => .nichtGeregelt

/-! ## Z 2: Beschlagnahme -/

/-- Der Inhalt einer gerichtlichen Entscheidung nach § 109 Z 2: die Begründung oder Fortsetzung einer Sicherstellung nach Z 1, das Verbot der Veräußerung, Belastung oder Verpfändung oder etwas anderes. -/
inductive Beschlagnahmeinhalt where
  | sicherstellungBegruendenOderFortsetzen
  | verbotDerVeraeusserungBelastungOderVerpfaendung
  | andere
  deriving DecidableEq, Repr

/-- § 109 Z 2 Satz 1 mit lit a und b: „Beschlagnahme“ ist eine gerichtliche Entscheidung auf Begründung oder Fortsetzung einer Sicherstellung nach Z 1 (lit a) und das gerichtliche Verbot der Veräußerung, Belastung oder Verpfändung von Liegenschaften oder Rechten, die in einem öffentlichen Buch eingetragen sind (lit b).
    Beides setzt eine gerichtliche Entscheidung voraus; das Verbot nach lit b nur für in einem öffentlichen Buch eingetragene Liegenschaften oder Rechte. Dann ist es Beschlagnahme (`besteht`), sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p109/z2/satz1
    * @key p109/z2/lita
    * @key p109/z2/litb -/
def istBeschlagnahme (gerichtlicheEntscheidung : Bool) (i : Beschlagnahmeinhalt) (inOeffentlichemBuchEingetragen : Bool) : Ausgang :=
  if !gerichtlicheEntscheidung then .nichtGeregelt
  else match i with
    | .sicherstellungBegruendenOderFortsetzen => .besteht
    | .verbotDerVeraeusserungBelastungOderVerpfaendung => if inOeffentlichemBuchEingetragen then .besteht else .nichtGeregelt
    | .andere => .nichtGeregelt

/-- Rechtsprechung zu Z 2 (RL0000151, OLG Linz): Das Gesetz geht davon aus, dass einer Beschlagnahme, ausgenommen bei unbeweglichen Objekten, eine Sicherstellung vorangeht; es ist aber nicht ableitbar, dass ein Antrag auf Beschlagnahme durch Drittverbot ohne vorangegangene Sicherstellung ausgeschlossen ist:
    Mit vorangegangener Sicherstellung ist der Antrag zulässig (`besteht`), ohne sie sagt der Rechtssatz nichts (`nichtGeregelt`, nicht `ausgeschlossen`). Rechtsprechung ohne eigene Gesetzesstelle. -/
def beschlagnahmeDurchDrittverbotBeantragbar (sicherstellungVorangegangen : Bool) : Ausgang :=
  if sicherstellungVorangegangen then .besteht else .nichtGeregelt

/-! ## Z 2a bis 2e: Datenträger und Daten -/

/-- Das Ziel einer Beschlagnahme nach § 109 Z 2a: Datenträger samt darauf gespeicherten Daten (lit a), Daten an anderen Speicherorten (lit b), bereits nach Z 1 lit a sichergestellte Daten (lit c) oder etwas anderes. -/
inductive Datenziel where
  | datentraegerMitDaten
  | datenAnAnderemSpeicherort
  | bereitsSichergestellteDaten
  | anderes
  deriving DecidableEq, Repr

/-- § 109 Z 2a Satz 1 mit lit a bis c und Schlussteil: „Beschlagnahme von Datenträgern und Daten“ ist eine gerichtliche Entscheidung auf Begründung einer Sicherstellung von Datenträgern und darauf gespeicherten Daten (lit a), von Daten an anderen Speicherorten, „soweit“ von diesem aus auf sie zugegriffen werden kann (lit b),
    oder von Daten, die zuvor nach Z 1 lit a sichergestellt wurden (lit c), „zum Zweck der Auswertung von Daten“ (Schlussteil). Alles zusammen ergibt die Beschlagnahme (`besteht`); bei Daten an anderen Speicherorten nur, soweit auf sie zugegriffen werden kann (notwendige Bedingung).
    Fehlt eine Voraussetzung, sagt die Definition nichts (`nichtGeregelt`).
    * @key p109/z2a/satz1
    * @key p109/z2a/lita
    * @key p109/z2a/litb
    * @key p109/z2a/litc
    * @key p109/z2a/s1 -/
def istBeschlagnahmeVonDatentraegernUndDaten (gerichtlicheEntscheidungAufBegruendungEinerSicherstellung : Bool) (z : Datenziel) (vomDatentraegerAusZugreifbar zweckDerAuswertung : Bool) : Ausgang :=
  if !(gerichtlicheEntscheidungAufBegruendungEinerSicherstellung && zweckDerAuswertung) then .nichtGeregelt
  else match z with
    | .datentraegerMitDaten | .bereitsSichergestellteDaten => .besteht
    | .datenAnAnderemSpeicherort => if vomDatentraegerAusZugreifbar then .besteht else .nichtGeregelt
    | .anderes => .nichtGeregelt

/-- Der Umfang einer gerichtlichen Entscheidung nach Z 2a oder eines Datensatzes: die Datenkategorien (Kennungen) und der Zeitraum (erster und letzter Tag, Tage als Tagesnummern wie `AVG.Fristen.Tag`). Ein Zeitraum mit `vonTag` nach `bisTag` ist kein gültiger Zeitraum. -/
structure Datenumfang where
  kategorien : List Nat
  vonTag : Nat
  bisTag : Nat
  deriving DecidableEq, Repr

/-- Hält sich der Datensatz im Umfang der Entscheidung (Datenkategorien und Zeitraum)? Lesart zu „entsprechend“ (Z 2b, Z 2e): Jede Kategorie des Datensatzes steht in der Entscheidung und sein Zeitraum liegt in dem der Entscheidung; dass er alles enthält, was die Entscheidung erlaubt, verlangt der Text nicht („Einschränkung auf“).
    Ein ungültiger Zeitraum (`vonTag` nach `bisTag`) bei Entscheidung oder Datensatz ergibt `false`. -/
def imUmfangDerEntscheidung (entscheidung datensatz : Datenumfang) : Bool :=
  decide (entscheidung.vonTag ≤ entscheidung.bisTag) && decide (datensatz.vonTag ≤ datensatz.bisTag) &&
  datensatz.kategorien.all (fun k => entscheidung.kategorien.contains k) &&
  decide (entscheidung.vonTag ≤ datensatz.vonTag) && decide (datensatz.bisTag ≤ entscheidung.bisTag)

/-- § 109 Z 2b: „Aufbereitung von Daten“ ist eine aus Beweisgründen erfolgende technische Aufbereitung, einschließlich der Wiederherstellung von Daten, „und“ deren Einschränkung auf den der gerichtlichen Entscheidung nach Z 2a in Bezug auf die Datenkategorien und den Zeitraum entsprechenden Umfang:
    Die Aufbereitung ist technisch und aus Beweisgründen erfolgt und das Aufbereitete hält sich im Umfang der Entscheidung (`imUmfangDerEntscheidung`): `besteht`, sonst nichts (`nichtGeregelt`).
    * @key p109/z2b -/
def istAufbereitungVonDaten (ausBeweisgruendenTechnischAufbereitet : Bool) (entscheidung aufbereitet : Datenumfang) : Ausgang :=
  if ausBeweisgruendenTechnischAufbereitet && imUmfangDerEntscheidung entscheidung aufbereitet then .besteht else .nichtGeregelt

/-- Woraus ein Datenbestand als Kopie entstanden ist (Z 2c, Z 2d): aus dem Originaldatenbestand, aus der Originalsicherung, aus einer Arbeitskopie oder aus etwas anderem. -/
inductive Datenursprung where
  | originaldatenbestand
  | originalsicherung
  | arbeitskopie
  | andere
  deriving DecidableEq, Repr

/-- § 109 Z 2c: „Originalsicherung“ ist eine unter Verwendung forensischer Sicherungsmechanismen gewonnene Kopie des „Originaldatenbestandes“: Kopie des Originaldatenbestands (nicht einer Sicherung oder Arbeitskopie) und forensisch gewonnen (`besteht`), sonst nichts (`nichtGeregelt`).
    * @key p109/z2c -/
def istOriginalsicherung (kopieVon : Datenursprung) (forensischGewonnen : Bool) : Ausgang :=
  if kopieVon = .originaldatenbestand && forensischGewonnen then .besteht else .nichtGeregelt

/-- § 109 Z 2d: „Arbeitskopie“ ist eine Kopie der Originalsicherung, anhand derer die Aufbereitung von Daten (Z 2b) erfolgt: Kopie der Originalsicherung (nicht des Originaldatenbestands) und Aufbereitung anhand der Kopie (`besteht`), sonst nichts (`nichtGeregelt`).
    * @key p109/z2d -/
def istArbeitskopie (kopieVon : Datenursprung) (aufbereitungErfolgtAnhandDerKopie : Bool) : Ausgang :=
  if kopieVon = .originalsicherung && aufbereitungErfolgtAnhandDerKopie then .besteht else .nichtGeregelt

/-- § 109 Z 2e: „Ergebnis der Datenaufbereitung“ ist ein der gerichtlichen Entscheidung (Z 2a) in Bezug auf die Datenkategorien und den Zeitraum entsprechender Datensatz: Der Datensatz hält sich im Umfang der Entscheidung (`imUmfangDerEntscheidung`): `besteht`, sonst sagt die Definition nichts (`nichtGeregelt`).
    * @key p109/z2e -/
def istErgebnisDerDatenaufbereitung (entscheidung datensatz : Datenumfang) : Ausgang :=
  if imUmfangDerEntscheidung entscheidung datensatz then .besteht else .nichtGeregelt

/-- Die Kette der Begriffe (Z 2c, 2d): Eine Originalsicherung entsteht nur aus dem Originaldatenbestand, eine Arbeitskopie nur aus der Originalsicherung; keine Kopie ist beides. Allsatz über Ursprung und Tatsachen. -/
theorem datenkette_nur_aus_dem_richtigen_ursprung :
    (∀ (u : Datenursprung) (b : Bool), istOriginalsicherung u b = .besteht → u = .originaldatenbestand) ∧
    (∀ (u : Datenursprung) (b : Bool), istArbeitskopie u b = .besteht → u = .originalsicherung) ∧
    (∀ (u : Datenursprung) (b c : Bool), ¬ (istOriginalsicherung u b = .besteht ∧ istArbeitskopie u c = .besteht)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro u b h
    cases u <;> cases b <;> simp_all [istOriginalsicherung]
  · intro u b h
    cases u <;> cases b <;> simp_all [istArbeitskopie]
  · intro u b c ⟨h1, h2⟩
    cases u <;> cases b <;> cases c <;> simp_all [istOriginalsicherung, istArbeitskopie]

/-- Z 2b und Z 2e hängen zusammen: Was nach Z 2b aufbereitet wurde (technisch, im Umfang der Entscheidung), ist ein Ergebnis der Datenaufbereitung im Sinn von Z 2e; dasselbe Maß (`imUmfangDerEntscheidung`). Allsatz über Entscheidung und Datensatz. -/
theorem aufbereitung_liefert_ergebnis (entscheidung aufbereitet : Datenumfang) (technisch : Bool)
    (h : istAufbereitungVonDaten technisch entscheidung aufbereitet = .besteht) :
    istErgebnisDerDatenaufbereitung entscheidung aufbereitet = .besteht := by
  unfold istAufbereitungVonDaten at h
  unfold istErgebnisDerDatenaufbereitung
  cases hu : imUmfangDerEntscheidung entscheidung aufbereitet <;> simp_all

/-! ## Z 3 und Z 4: Auskunft aus dem Kontenregister und über Bankkonten -/

/-- § 109 Z 3: „Auskunft aus dem Kontenregister“ ist die Abfrage „und“ Übermittlung von Daten aus dem Kontenregister (§§ 2 und 4 Kontenregister- und Konteneinschaugesetz): beides, und zwar aus dem Kontenregister (`besteht`), sonst nichts (`nichtGeregelt`; das Gesetz steht im Projekt nicht, die Verweise sind Eingabe).
    * @key p109/z3 -/
def istAuskunftAusDemKontenregister (abfrage uebermittlung ausDemKontenregister : Bool) : Ausgang :=
  if abfrage && uebermittlung && ausDemKontenregister then .besteht else .nichtGeregelt

/-- Der Gegenstand einer Auskunft nach § 109 Z 4: die Unterlagen über Identität und Verfügungsberechtigung, die Einsicht in Unterlagen über Art und Umfang der Geschäftsverbindung, die Einsicht in Unterlagen über Geschäftsvorgänge oder etwas anderes. -/
inductive Bankauskunftsgegenstand where
  | unterlagenUeberIdentitaetUndVerfuegungsberechtigung
  | einsichtInUnterlagenUeberArtUndUmfangDerGeschaeftsverbindung
  | einsichtInUnterlagenUeberGeschaeftsvorgaenge
  | anderes
  deriving DecidableEq, Repr

/-- § 109 Z 4: „Auskunft über Bankkonten und Bankgeschäfte“ ist die Herausgabe aller Unterlagen über die Identität des Inhabers einer Geschäftsverbindung und über seine Verfügungsberechtigung, die Einsicht in Urkunden und andere Unterlagen eines Kredit- oder Finanzinstituts über Art und Umfang einer Geschäftsverbindung
    und damit im Zusammenhang stehende Geschäftsvorgänge und sonstige Geschäftsvorfälle „für einen bestimmten vergangenen oder zukünftigen Zeitraum“. Die Unterlagen über Identität und Verfügungsberechtigung gehören dazu (`besteht`); die Einsicht in Unterlagen über Art und Umfang der Geschäftsverbindung und über Geschäftsvorgänge gehört dazu,
    wenn sie für einen bestimmten Zeitraum erfolgt (`besteht`), sonst sagt die Definition nichts (`nichtGeregelt`); anderes ebenso. Ob der Zeitraum auch die Herausgabe der Unterlagen über Identität und Verfügungsberechtigung betrifft, ist eine Eingabe (Lesart, siehe Wortlautfragen: `zeitraumGiltAuchFuerIdentitaet`).
    * @key p109/z4 -/
def istAuskunftUeberBankkonten (g : Bankauskunftsgegenstand) (fuerBestimmtenZeitraum : Bool) (zeitraumGiltAuchFuerIdentitaet : Wertung) : Ausgang :=
  match g with
  | .unterlagenUeberIdentitaetUndVerfuegungsberechtigung => nachLesart (if fuerBestimmtenZeitraum then .besteht else .nichtGeregelt) .besteht zeitraumGiltAuchFuerIdentitaet
  | .einsichtInUnterlagenUeberArtUndUmfangDerGeschaeftsverbindung | .einsichtInUnterlagenUeberGeschaeftsvorgaenge => if fuerBestimmtenZeitraum then .besteht else .nichtGeregelt
  | .anderes => .nichtGeregelt

/-- Beispiele zu Z 1 und Z 1a: Die Verfügungsmacht über Gegenstände, Vermögenswerte und Daten ist Sicherstellung, das Drittverbot und das Veräußerungsverbot nur für Gegenstände und Vermögenswerte, nicht für Daten; ohne Vorläufigkeit nichts geregelt;
    Kryptowerte und Vermögensrechte sind Vermögenswerte, eine Urkunde nur mit Recht; die Verwahrung von Forderungen ist unzulässig; die Verantwortung für die Verwahrung wechselt mit der Anklage von der Staatsanwaltschaft zum Gericht. -/
theorem sicherstellung_beispiele :
    istSicherstellung .verfuegungsmachtBegruenden .gegenstand true = .besteht ∧ istSicherstellung .verfuegungsmachtBegruenden .vermoegenswert true = .besteht ∧
    istSicherstellung .verfuegungsmachtBegruenden .daten true = .besteht ∧
    istSicherstellung .drittverbotDerHerausgabe .gegenstand true = .besteht ∧ istSicherstellung .drittverbotDerHerausgabe .vermoegenswert true = .besteht ∧
    istSicherstellung .drittverbotDerHerausgabe .daten true = .nichtGeregelt ∧
    istSicherstellung .verbotDerVeraeusserungOderVerpfaendung .vermoegenswert true = .besteht ∧ istSicherstellung .verbotDerVeraeusserungOderVerpfaendung .daten true = .nichtGeregelt ∧
    istSicherstellung .verfuegungsmachtBegruenden .gegenstand false = .nichtGeregelt ∧ istSicherstellung .andere .gegenstand true = .nichtGeregelt ∧
    istVermoegenswert .kryptowert .nein = .besteht ∧ istVermoegenswert .vermoegensrecht .nein = .besteht ∧ istVermoegenswert .urkundeDieRechtBelegt .nein = .besteht ∧
    istVermoegenswert .urkundeOhneRecht .ja = .nichtGeregelt ∧
    istVermoegenswert .koerperlicheSache .ja = .besteht ∧ istVermoegenswert .unkoerperlicherWert .nein = .nichtGeregelt ∧ istVermoegenswert .koerperlicheSache .offen = .offen ∧
    verwahrungUndVerwaltungDurchBehoerde true = .ausgeschlossen ∧ verwahrungUndVerwaltungDurchBehoerde false = .nichtGeregelt ∧
    verantwortlichFuerVerwahrung .staatsanwaltschaft .nachBerichterstattungVorAnklage = .besteht ∧
    verantwortlichFuerVerwahrung .staatsanwaltschaft .nachAnklage = .ausgeschlossen ∧ verantwortlichFuerVerwahrung .gericht .nachAnklage = .besteht ∧
    verantwortlichFuerVerwahrung .staatsanwaltschaft .vorBerichterstattungDerKriminalpolizei = .nichtGeregelt ∧
    verantwortlichFuerVerwahrung .kriminalpolizei .nachBerichterstattungVorAnklage = .nichtGeregelt := by
  decide

/-- Beispiele zu Z 2 bis 2e: Eine gerichtliche Entscheidung auf Sicherstellung ist Beschlagnahme, das Verbot nur bei Eintragung im öffentlichen Buch, ohne Gericht nichts; die Beschlagnahme von Datenträgern und Daten nur zur Auswertung, bei anderen Speicherorten nur mit Zugriff;
    die Aufbereitung nur technisch und im Umfang der Entscheidung (Kategorien und Zeitraum), die Originalsicherung nur als forensische Kopie des Originaldatenbestands, die Arbeitskopie nur als Kopie der Originalsicherung, anhand derer aufbereitet wird, das Ergebnis nur im Umfang der Entscheidung (ein leerer Datensatz hält sich darin; ein ungültiger Zeitraum nicht). -/
theorem beschlagnahme_und_daten_beispiele :
    istBeschlagnahme true .sicherstellungBegruendenOderFortsetzen false = .besteht ∧ istBeschlagnahme true .verbotDerVeraeusserungBelastungOderVerpfaendung true = .besteht ∧
    istBeschlagnahme true .verbotDerVeraeusserungBelastungOderVerpfaendung false = .nichtGeregelt ∧ istBeschlagnahme false .sicherstellungBegruendenOderFortsetzen false = .nichtGeregelt ∧
    istBeschlagnahme true .andere true = .nichtGeregelt ∧
    beschlagnahmeDurchDrittverbotBeantragbar true = .besteht ∧ beschlagnahmeDurchDrittverbotBeantragbar false = .nichtGeregelt ∧
    istBeschlagnahmeVonDatentraegernUndDaten true .datentraegerMitDaten false true = .besteht ∧ istBeschlagnahmeVonDatentraegernUndDaten true .bereitsSichergestellteDaten false true = .besteht ∧
    istBeschlagnahmeVonDatentraegernUndDaten true .datenAnAnderemSpeicherort true true = .besteht ∧ istBeschlagnahmeVonDatentraegernUndDaten true .datenAnAnderemSpeicherort false true = .nichtGeregelt ∧
    istBeschlagnahmeVonDatentraegernUndDaten true .datentraegerMitDaten false false = .nichtGeregelt ∧ istBeschlagnahmeVonDatentraegernUndDaten false .datentraegerMitDaten false true = .nichtGeregelt ∧
    istBeschlagnahmeVonDatentraegernUndDaten true .anderes true true = .nichtGeregelt ∧
    istAufbereitungVonDaten true ⟨[1, 2], 10, 20⟩ ⟨[1], 12, 20⟩ = .besteht ∧ istAufbereitungVonDaten false ⟨[1, 2], 10, 20⟩ ⟨[1], 12, 20⟩ = .nichtGeregelt ∧
    istAufbereitungVonDaten true ⟨[1, 2], 10, 20⟩ ⟨[1, 3], 12, 20⟩ = .nichtGeregelt ∧ istAufbereitungVonDaten true ⟨[1, 2], 10, 20⟩ ⟨[1], 9, 20⟩ = .nichtGeregelt ∧
    istAufbereitungVonDaten true ⟨[1, 2], 10, 20⟩ ⟨[1], 12, 21⟩ = .nichtGeregelt ∧
    istOriginalsicherung .originaldatenbestand true = .besteht ∧ istOriginalsicherung .originaldatenbestand false = .nichtGeregelt ∧ istOriginalsicherung .originalsicherung true = .nichtGeregelt ∧
    istArbeitskopie .originalsicherung true = .besteht ∧ istArbeitskopie .originalsicherung false = .nichtGeregelt ∧ istArbeitskopie .originaldatenbestand true = .nichtGeregelt ∧
    istErgebnisDerDatenaufbereitung ⟨[1], 10, 10⟩ ⟨[1], 10, 10⟩ = .besteht ∧ istErgebnisDerDatenaufbereitung ⟨[1], 20, 10⟩ ⟨[1], 15, 15⟩ = .nichtGeregelt ∧
    istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[1, 2], 10, 20⟩ = .besteht ∧ istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[], 15, 15⟩ = .besteht ∧
    istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[3], 12, 15⟩ = .nichtGeregelt ∧ istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[1], 8, 15⟩ = .nichtGeregelt ∧
    istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[1], 12, 25⟩ = .nichtGeregelt ∧
    istErgebnisDerDatenaufbereitung ⟨[1, 2], 20, 10⟩ ⟨[1], 15, 15⟩ = .nichtGeregelt ∧ istErgebnisDerDatenaufbereitung ⟨[1, 2], 10, 20⟩ ⟨[1], 16, 15⟩ = .nichtGeregelt := by
  decide

/-- Beispiele zu Z 3 und Z 4: Die Abfrage und Übermittlung aus dem Kontenregister nur zusammen; die Unterlagen über Identität je nach Lesart zum Zeitraum (nur Einsicht: stets; auch Herausgabe: nur für einen bestimmten Zeitraum; offen: offen), die Einsicht in Unterlagen über Geschäftsvorgänge nur für einen bestimmten Zeitraum. -/
theorem kontenauskunft_beispiele :
    istAuskunftAusDemKontenregister true true true = .besteht ∧ istAuskunftAusDemKontenregister true false true = .nichtGeregelt ∧
    istAuskunftAusDemKontenregister false true true = .nichtGeregelt ∧ istAuskunftAusDemKontenregister true true false = .nichtGeregelt ∧
    istAuskunftUeberBankkonten .unterlagenUeberIdentitaetUndVerfuegungsberechtigung false .nein = .besteht ∧
    istAuskunftUeberBankkonten .unterlagenUeberIdentitaetUndVerfuegungsberechtigung false .ja = .nichtGeregelt ∧
    istAuskunftUeberBankkonten .unterlagenUeberIdentitaetUndVerfuegungsberechtigung false .offen = .offen ∧
    istAuskunftUeberBankkonten .unterlagenUeberIdentitaetUndVerfuegungsberechtigung true .ja = .besteht ∧
    istAuskunftUeberBankkonten .unterlagenUeberIdentitaetUndVerfuegungsberechtigung true .offen = .besteht ∧
    istAuskunftUeberBankkonten .einsichtInUnterlagenUeberGeschaeftsvorgaenge true .nein = .besteht ∧
    istAuskunftUeberBankkonten .einsichtInUnterlagenUeberGeschaeftsvorgaenge false .nein = .nichtGeregelt ∧
    istAuskunftUeberBankkonten .einsichtInUnterlagenUeberArtUndUmfangDerGeschaeftsverbindung true .nein = .besteht ∧
    istAuskunftUeberBankkonten .einsichtInUnterlagenUeberArtUndUmfangDerGeschaeftsverbindung false .ja = .nichtGeregelt ∧
    istAuskunftUeberBankkonten .anderes true .nein = .nichtGeregelt := by
  decide

/-- Brücke zu `StPO.Sicherstellung`: Die Beschlagnahme von Datenträgern und Daten (Z 2a) ist eine gerichtliche Entscheidung; ohne sie liegt sie nicht vor (`nichtGeregelt`). Dazu passt, dass `Sicherstellung.kontrolle` für Datenträger und Daten nach der neuen Rechtslage die gerichtliche Bewilligung verlangt,
    für Gegenstände und Vermögenswerte (Z 1 lit a) nur die Anordnung der Staatsanwaltschaft. -/
theorem bruecke_sicherstellung :
    istBeschlagnahmeVonDatentraegernUndDaten true .datentraegerMitDaten false true = .besteht ∧ istBeschlagnahmeVonDatentraegernUndDaten false .datentraegerMitDaten false true = .nichtGeregelt ∧
    kontrolle .neu .datentraeger = .gerichtlicheBewilligung ∧ kontrolle .neu .sache = .nurStaatsanwaltschaft ∧
    kontrolle .neu Sicherstellungsobjekt.daten.alsGegenstand = .gerichtlicheBewilligung ∧ kontrolle .neu Sicherstellungsobjekt.vermoegenswert.alsGegenstand = .nurStaatsanwaltschaft := by
  decide

end AustrianLawLean.StPO.ErmittlungsmassnahmenDefinitionen
