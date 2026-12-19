import AustrianLawLean.Grundlagen.Wertung

/-!
# Sachenrecht: verbrauchbare Sachen, Gesamtsache, Schätzbarkeit, gemeiner Preis und Richtschnur der Schätzung (§§ 301–306 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 301 (`NOR12018027`), § 302 (`NOR12018028`), § 303 (`NOR12018029`), § 304 (`NOR12018030`), § 305 (`NOR12018031`), § 306 (`NOR12018032`). Die Einteilung in körperliche und unkörperliche, bewegliche und unbewegliche Sachen steht in `SachenBeweglichkeit`, der Sachbegriff in `SachenBegriff`. Zum Unternehmenserwerb nach § 1409 siehe `Unternehmenserwerb`, zur Verkürzung über die Hälfte (§ 934) `VerkuerzungUeberHaelfte`, zum gemeinen Wert im Schadenersatz (§ 1332) `ErsatzUmfang`.

Zitate:
* **§ 301 ABGB:** „Sachen, welche ohne ihre Zerstörung oder Verzehrung den gewöhnlichen Nutzen nicht gewähren, heißen verbrauchbare; die von entgegengesetzter Beschaffenheit aber, unverbrauchbare Sachen.“
* **§ 302 ABGB:** „Ein Inbegriff von mehreren besondern Sachen, die als Eine Sache angesehen, und mit einem gemeinschaftlichen Nahmen bezeichnet zu werden pflegen, macht eine Gesammtsache aus, und wird als ein Ganzes betrachtet.“
* **§ 303 ABGB:** „Schätzbare Sachen sind diejenigen, deren Werth durch Vergleichung mit andern zum Verkehre bestimmt werden kann; darunter gehören auch Dienstleistungen, Hand- und Kopfarbeiten. Sachen hingegen, deren Werth durch keine Vergleichung mit andern im Verkehre befindlichen Sachen bestimmt werden kann, heißen unschätzbare.“
* **§ 304 ABGB:** „Der bestimmte Werth einer Sache heißt ihr Preis. Wenn eine Sache vom Gerichte zu schätzen ist, so muß die Schätzung nach einer bestimmten Summe Geldes geschehen.“
* **§ 305 ABGB:** „Wird eine Sache nach dem Nutzen geschätzt, den sie mit Rücksicht auf Zeit und Ort gewöhnlich und allgemein leistet, so fällt der ordentliche und gemeine Preis aus; nimmt man aber auf die besondern Verhältnisse und auf die in zufälligen Eigenschaften der Sache gegründete besondere Vorliebe desjenigen, dem der Werth ersetzt werden muß, Rücksicht, so entsteht ein außerordentlicher Preis.“
* **§ 306 ABGB:** „In allen Fällen, wo nichts Anderes entweder bedungen, oder von dem Gesetze verordnet wird, muß bey der Schätzung einer Sache der gemeine Preis zur Richtschnur genommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 302 (76 Treffer) und § 305 (38): je die ersten zehn gelesen; § 301 (3 Treffer), § 303 (5), § 304 (2), § 306 (10): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 301, OGH RS0009991** (`ECLI:AT:OGH0002:1982:RS0009991`): »Kraftfahrzeuge sind zwar abnützbar, rechtlich aber unverbrauchbare Sachen.« (`verbrauchbar301`). **RS0009992**: »Grund und Boden ist keine vertretbare Sache.« **RS0009989**: »Naturalersatz ist bei unvertretbaren Sachen nicht möglich.« (beide nicht modelliert).
* **§ 302, OGH RS0010033** (`ECLI:AT:OGH0002:1976:RS0010033`): »Das Unternehmen ist eine selbständige, ständig organisierte Erwerbsgelegenheit, zusammengefaßt sind alle körperlichen und unkörperlichen Sachen zu jener Gesamtsache ( § 302 ABGB ), die die Erwerbsgelegenheit ausmacht«. **RS0009999** (`ECLI:AT:OGH0002:1979:RS0009999`): »Die Eigentumsübertragung an einem Unternehmen ist nicht einheitlich, sondern nur nach den für seine Bestandteile angeordneten Übergangsformen vollziehbar.« **RS0010021**: Zur Übertragung des Eigentums an den zum Unternehmen gehörenden Einzelsachen bedürfe es der für bewegliche oder unbewegliche Sachen vorgesehenen Rechtsakte. **RS0004228**, **RS0010032**: Bestandteile und Wert des Unternehmens. **RS0010009**, **RS0010004** (Vermögen im Sinne des § 1409: Aktiven, Pfandbelastungen nicht abzuziehen), **RS0010048**, **RS0010051**, **RS0010052**: gelesen, zu § 1409 und zum Unternehmenswert; nicht modelliert.
* **§ 303, OGH RS0010060** (`ECLI:AT:OGH0002:1983:RS0010060`): Die Vergleichung bedeute nicht, »daß die zu bewertende Sache nur zu solchen Stücken in Beziehung gesetzt werden dürfe, bei denen alle oder doch die wesentlichen preisbestimmenden Faktoren […] gleich wären«. **RS0010059** (`ECLI:AT:OGH0002:1983:RS0010059`): Ist durch Preisvergleichung nur ein Rahmen zwischen Preisober- und Preisuntergrenze zu gewinnen, müsse innerhalb des Rahmens »nach freier richterlicher Überzeugung in der Art des § 273 Abs 1 ZPO ein Wert festgesetzt werden«. **RS0010061**: Kunstwerke besitzen einen Marktwert. **RS0010062**: »Auch eine Haushälfte besitzt einen gemeinen Wert.«
* **§ 305, OGH RS0113651** (`ECLI:AT:OGH0002:2000:RS0113651`): »Der gemeine Wert im Sinn des § 934 ABGB lässt sich gemäß § 305 ABGB mit dem ordentlichen Preis gleichsetzen, also jenem Nutzen, den die Sache mit Rücksicht auf Zeit und Ort gewöhnlich und allgemein leistet. Dies ist in erster Linie der Marktpreis, also Austauschwert einer Sache. Wenn sich kein wahrer Markt gebildet hat oder dieser im Verdacht ungerechter Preisbildung steht, ist auf den Ertrags- oder Gestehungskostenwert abzustellen.« (`massstab305`). **RS0010074** (`ECLI:AT:OGH0002:1983:RS0010074`): Der „gemeine Wert“ sei der „gemeine Preis“ des § 305; »Darunter ist der Austauschwert (Ankaufswert oder Verkaufswert), der Ertragswert oder der Kostenwert zu verstehen.« **RS0010075** (`ECLI:AT:OGH0002:1962:RS0010075`): Muss der Schätzungswert vergütet werden, sei »nicht der Verkaufswert, sondern der Ankaufswert maßgebend«, mit angemessenem Abschlag für die Abnützung bei einer alten Sache. **RS0010080**: Liegt der Wert vor allem im Ertrag oder sonstigen Nutzen, werde vom Ertragswert ausgegangen, sonst vom Verkehrswert (landwirtschaftlicher Betrieb). **RS0010069**: Die Gebrauchsmöglichkeit sei neben dem Substanzwert kein selbständiger Vermögenswert. Weitere zu Pflichtteil, Leibrente, Geschäftsanteil (RS0099283, RS0010076, RS0010077, RS0010087): nicht modelliert.
* **§ 306, OGH RS0007799** (`ECLI:AT:OGH0002:1976:RS0007799`): »In Ermangelung einer ausdrücklichen Bestimmung über die Schätzung zum Zweck der Pflichtteilsberechnung gemäß § 306 ABGB muß der gemeine Preis zur Richtschnur dienen«. **RS0118023** (`ECLI:AT:OGH0002:2003:RS0118023`): Enthält der Gesellschaftsvertrag einer GmbH keine Regelung über die Ermittlung der Abfindung, sei gemäß § 306 der objektive Verkehrswert (Ertragswert) heranzuziehen. **RS0111291** (`ECLI:AT:OGH0002:1998:RS0111291`): Verkehrswerte »von Privat zu Privat« könnten nur dann dem gemeinen Wert entsprechen, wenn sich dafür ein privater Markt gebildet hätte. **RS0010091**, **RS0045829**: Schätzung von Ablösen im Mietrecht (Neuwert abzüglich Abwertung, Wiederbeschaffungswert), **RS0010092**: Wert des Vermögens für das Entmündigungsverfahren; nicht modelliert (`richtschnur306`).

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 301 nennt „den gewöhnlichen Nutzen“ ohne Zerstörung oder Verzehrung; RS0009991 behandelt Kraftfahrzeuge als unverbrauchbar, obwohl sie abnützbar sind. Was „gewöhnlich“ ist, sagt der Wortlaut nicht; das Modell nimmt die Tatsache als Eingabe (`verbrauchbar301`).
* § 302 sagt „als Eine Sache angesehen, und mit einem gemeinschaftlichen Nahmen bezeichnet zu werden pflegen“; ob die Gesamtsache eine eigene Sache im Sinn des Sachenrechts ist, sagt der Wortlaut nicht; nach RS0009999 und RS0010021 richtet sich die Übertragung nach den Einzelsachen. Das Modell enthält nichts dazu (nur zitiert).
* § 304 Satz 2 spricht von der Schätzung „vom Gerichte“; ob sich die Regeln der §§ 305 und 306 auf die außergerichtliche Schätzung erstrecken, sagt der Wortlaut nicht (RS0010074 und RS0113651 wenden § 305 auf den „gemeinen Wert“ des § 934 an).
* § 306 sagt „In allen Fällen, wo nichts Anderes entweder bedungen, oder von dem Gesetze verordnet wird“. Was gilt, wenn beides vorliegt und die Anordnungen verschieden sind, sagt der Wortlaut nicht; das Modell lässt es offen (`richtschnur306`).

### Der „ordentliche und gemeine Preis“ des § 305 meint nach der Rechtsprechung in erster Linie den Marktpreis
**Art:** Ergänzung

**Wortlaut:** § 305 „Wird eine Sache nach dem Nutzen geschätzt, den sie mit Rücksicht auf Zeit und Ort gewöhnlich und allgemein leistet, so fällt der ordentliche und gemeine Preis aus; nimmt man aber auf die besondern Verhältnisse und auf die in zufälligen Eigenschaften der Sache gegründete besondere Vorliebe desjenigen, dem der Werth ersetzt werden muß, Rücksicht, so entsteht ein außerordentlicher Preis.“ (`NOR12018031`)

**Rechtsprechung:** OGH RS0113651 (`ECLI:AT:OGH0002:2000:RS0113651`): »Dies ist in erster Linie der Marktpreis, also Austauschwert einer Sache. Wenn sich kein wahrer Markt gebildet hat oder dieser im Verdacht ungerechter Preisbildung steht, ist auf den Ertrags- oder Gestehungskostenwert abzustellen.« OGH RS0010074 (`ECLI:AT:OGH0002:1983:RS0010074`): »Darunter ist der Austauschwert (Ankaufswert oder Verkaufswert), der Ertragswert oder der Kostenwert zu verstehen.«

**Modell:** Der Wortlaut spricht vom „Nutzen“, nicht vom Marktpreis; die Rechtsprechung setzt den ordentlichen Preis mit dem Marktpreis gleich und weicht bei fehlendem Markt auf Ertrags- oder Kostenwert aus. `massstab305` führt die Rechtsprechung, `preisart305` den Wortlaut; welcher der beiden Ersatzwerte (Ertrag oder Kosten) maßgebend ist, sagt RS0113651 nicht, das Modell lässt es offen (`ertragsOderKostenwert`, `massstab305_ohne_markt_offen`).

## Befunde

* **§ 301: Eine Sache ist verbrauchbar, wenn sie ohne Zerstörung oder Verzehrung den gewöhnlichen Nutzen nicht gewährt; bloße Abnützung ändert daran nichts (`verbrauchbar301_gdw`, `abnuetzung_unerheblich301`).**
* **§ 305: Berücksichtigt die Schätzung die besonderen Verhältnisse oder eine besondere Vorliebe, entsteht der außerordentliche Preis, sonst der ordentliche (`preisart305_gdw`). Nach der Rechtsprechung ist der ordentliche Preis der Marktpreis, bei fehlendem oder verdächtigem Markt der Ertrags- oder Kostenwert (`massstab305_markt`, `massstab305_ohne_markt_offen`, `massstab305_gdw`).**
* **§ 306: Ist nichts bedungen und nichts vom Gesetz verordnet, gilt der gemeine Preis als Richtschnur; ist eines von beiden da, geht es vor; ist beides da, weiß das Modell es nicht (`richtschnur306_gemein`, `richtschnur306_vereinbart`, `richtschnur306_gesetz`, `richtschnur306_beides_offen`, `richtschnur306_gdw`).**

**Annahmen:** (1) Ob ein Markt besteht, ob er im Verdacht ungerechter Preisbildung steht, ob besondere Verhältnisse oder eine Vorliebe berücksichtigt werden und ob etwas bedungen oder verordnet ist, sind Tatsachen und kommen als Eingabe. (2) Der Maßstab des § 305 gilt nur für die Aussage der Rechtsprechung RS0113651 (im Zusammenhang des § 934); die Übertragung auf andere Fälle ist nicht geprüft. (3) `none` und `offen` heißen: Das Modell weiß es nicht.

## Nicht modelliert

* § 302 (Gesamtsache, Inbegriff mehrerer Sachen): nur zitiert; Definitionsvorschrift. Die Rechtsprechung zum Unternehmen (RS0010033, RS0009999, RS0010021, RS0004228) betrifft die Übertragung im Einzelnen und gehört zum Unternehmenserwerb (siehe `Unternehmenserwerb`).
* § 303 (Schätzbarkeit, einschließlich Dienstleistungen, Hand- und Kopfarbeiten) und § 304 (Preis, Schätzung vom Gericht „nach einer bestimmten Summe Geldes“): nur zitiert; Definitions- und Verfahrensvorschriften. Die Rechtsprechung zur Vergleichung und zur freien richterlichen Überzeugung (RS0010059, RS0010060) betrifft die Bewertung im Einzelfall.
* § 305 und § 306: die Wahl zwischen Ertrags- und Kostenwert, Ankaufs- und Verkaufswert (RS0010074, RS0010075), landwirtschaftliche Güter (RS0010080), Pflichtteil, Geschäftsanteile, Mietrechtliche Ablösen (RS0010091, RS0045829).
* § 301: unvertretbare Sachen (RS0009992, RS0009989).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 301–306 ABGB, OGH RS0007799, RS0009991, RS0009999, RS0010033, RS0010059, RS0010060, RS0010074, RS0010075, RS0111291, RS0113651, RS0118023 | `verbrauchbar301_gdw`, `preisart305_gdw`, `massstab305_gdw`, `richtschnur306_gdw`

namespace AustrianLawLean.ABGB.SachenSchaetzung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verbrauchbare Sachen (§ 301 ABGB) -/

/-- § 301: Eine Sache ist verbrauchbar, wenn sie „ohne ihre Zerstörung oder Verzehrung den gewöhnlichen Nutzen nicht gewähren“;
    sonst ist sie unverbrauchbar. Bloße Abnützbarkeit macht sie nicht verbrauchbar (RS0009991: Kraftfahrzeuge). -/
def verbrauchbar301 (gewaehrtGewoehnlichenNutzenOhneZerstoerung _abnuetzbar : Bool) : Bool :=
  !gewaehrtGewoehnlichenNutzenOhneZerstoerung

theorem verbrauchbar301_gdw (n a : Bool) : verbrauchbar301 n a = true ↔ n = false := by
  cases n <;> simp [verbrauchbar301]

/-- RS0009991: Abnützung macht eine Sache nicht verbrauchbar. -/
theorem abnuetzung_unerheblich301 (n a a' : Bool) : verbrauchbar301 n a = verbrauchbar301 n a' := rfl

/-- Ein Kraftfahrzeug gewährt seinen Nutzen ohne Zerstörung, ist abnützbar und doch unverbrauchbar. -/
theorem kraftfahrzeug_unverbrauchbar301 : verbrauchbar301 true true = false := rfl

/-- Brennholz gewährt seinen Nutzen (Wärme) nur durch Verzehrung: verbrauchbar. -/
theorem brennholz_verbrauchbar301 : verbrauchbar301 false true = true := rfl

/-! ## Gemeiner Preis und Richtschnur (§§ 305, 306 ABGB) -/

/-- Die zwei Preise des § 305. -/
inductive Preisart where
  /-- „der ordentliche und gemeine Preis“ nach dem gewöhnlichen und allgemeinen Nutzen. -/
  | ordentlich
  /-- „ein außerordentlicher Preis“ mit Rücksicht auf besondere Verhältnisse oder besondere Vorliebe. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- § 305: Welcher Preis fällt aus? Der außerordentliche, wenn auf die besonderen Verhältnisse oder die in zufälligen Eigenschaften der
    Sache gegründete besondere Vorliebe dessen Rücksicht genommen wird, dem der Wert ersetzt werden muss; sonst der ordentliche. -/
def preisart305 (nimmtRuecksichtAufBesondereVerhaeltnisseOderVorliebe : Bool) : Preisart :=
  if nimmtRuecksichtAufBesondereVerhaeltnisseOderVorliebe then .ausserordentlich else .ordentlich

theorem preisart305_gdw (b : Bool) : preisart305 b = .ausserordentlich ↔ b = true := by
  cases b <;> simp [preisart305]

/-- Der Maßstab für den ordentlichen Preis nach der Rechtsprechung (RS0113651). -/
inductive Massstab where
  /-- Der Marktpreis, der Austauschwert. -/
  | marktpreis
  /-- Der Ertrags- oder der Gestehungskostenwert; welcher, sagt der Rechtssatz nicht. -/
  | ertragsOderKostenwert
  deriving DecidableEq, Repr

/-- RS0113651 zu § 305: Der ordentliche Preis ist in erster Linie der Marktpreis; hat sich kein wahrer Markt gebildet oder steht er im
    Verdacht ungerechter Preisbildung, ist auf den Ertrags- oder Gestehungskostenwert abzustellen. -/
def massstab305 (wahrerMarkt verdachtUngerechtePreisbildung : Bool) : Massstab :=
  if wahrerMarkt && !verdachtUngerechtePreisbildung then .marktpreis else .ertragsOderKostenwert

theorem massstab305_markt : massstab305 true false = .marktpreis := rfl

theorem massstab305_ohne_markt_offen (v : Bool) : massstab305 false v = .ertragsOderKostenwert := by
  simp [massstab305]

theorem massstab305_verdacht (m : Bool) : massstab305 m true = .ertragsOderKostenwert := by
  simp [massstab305]

theorem massstab305_gdw (m v : Bool) : massstab305 m v = .marktpreis ↔ (m = true ∧ v = false) := by
  cases m <;> cases v <;> simp [massstab305]

/-- Woran sich die Schätzung nach § 306 richtet. -/
inductive Richtschnur where
  /-- Der gemeine Preis. -/
  | gemeinerPreis
  /-- Das, was bedungen ist. -/
  | vereinbart
  /-- Das, was das Gesetz verordnet. -/
  | gesetzlich
  deriving DecidableEq, Repr

/-- § 306: „In allen Fällen, wo nichts Anderes entweder bedungen, oder von dem Gesetze verordnet wird, muß bey der Schätzung einer Sache
    der gemeine Preis zur Richtschnur genommen werden.“ Ist nichts bedungen und nichts verordnet, gilt der gemeine Preis; ist eines von
    beiden vorhanden, gilt dieses. Sind beide vorhanden, sagt der Wortlaut nichts über das Verhältnis (`none`). -/
def richtschnur306 (bedungen gesetzlichVerordnet : Bool) : Option Richtschnur :=
  match bedungen, gesetzlichVerordnet with
  | false, false => some .gemeinerPreis
  | true, false => some .vereinbart
  | false, true => some .gesetzlich
  | true, true => none

theorem richtschnur306_gemein : richtschnur306 false false = some .gemeinerPreis := rfl

theorem richtschnur306_vereinbart : richtschnur306 true false = some .vereinbart := rfl

theorem richtschnur306_gesetz : richtschnur306 false true = some .gesetzlich := rfl

theorem richtschnur306_beides_offen : richtschnur306 true true = none := rfl

theorem richtschnur306_gdw (b g : Bool) : richtschnur306 b g = some .gemeinerPreis ↔ (b = false ∧ g = false) := by
  cases b <;> cases g <;> simp [richtschnur306]

end AustrianLawLean.ABGB.SachenSchaetzung
