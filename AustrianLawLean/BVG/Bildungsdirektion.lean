import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Beurteilung
import AustrianLawLean.BVG.Justiz
import AustrianLawLean.BVG.Landesgesetz

/-!
# Vollziehung im Schulwesen und Bildungsdirektionen (Art 113 B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 113 (`NOR40197308`).

Das Modul erfasst, was an Art 113 eine Rechenregel hat: die Zuständigkeit für die Vollziehung im Schulwesen nach Fallgruppen (Abs 1 und 2), die
Übertragung weiterer Angelegenheiten auf die Bildungsdirektion samt den Zustimmungen (Abs 4), die Bestellung des Bildungsdirektors auf fünf Jahre
(Abs 6), die Weisungsquellen (Abs 7 und 8) und das Zustandekommen des Bundesgesetzes über die Bildungsdirektionen (Abs 10). Die Zuständigkeiten für das
Schulwesen von Bund und Ländern nach Art 14 stehen in `BVG.SchulwesenLandForst`. Zu Art 113 war im RIS (Justiz) kein Rechtssatz verzeichnet; VwGH und VfGH
wurden nicht abgefragt.

Zitate:
* **Art. 113 B-VG:**
  * Art 113 Abs 1: „Die Vollziehung auf dem Gebiet des Schulwesens und auf dem Gebiet des Erziehungswesens in Angelegenheiten der Schülerheime gemäß Art. 14, jedoch mit Ausnahme des Kindergartenwesens und Hortwesens gemäß Art. 14 Abs. 4 lit. b, ist vom zuständigen Bundesminister und – soweit es sich nicht um Zentrallehranstalten handelt – von den dem zuständigen Bundesminister unterstellten Bildungsdirektionen zu besorgen.“
  * Art 113 Abs 2: „Abweichend von Abs. 1 tritt in den Angelegenheiten der Vollziehung gemäß Art. 14 Abs. 2, Abs. 3 lit. a und b sowie Abs. 4 lit. a nach den näheren Bestimmungen der Landesverfassung die Landesregierung oder einzelne Mitglieder derselben (Art. 101 Abs. 1) an die Stelle des Bundesministers.“
  * Art 113 Abs 3: „Für jedes Land wird eine als Bildungsdirektion zu bezeichnende gemeinsame Behörde des Bundes und des Landes eingerichtet.“
  * Art 113 Abs 4 Satz 1: „Den Bildungsdirektionen obliegen die Vollziehung des Schulrechtes für öffentliche Schulen gemäß Art. 14, einschließlich der Qualitätssicherung, der Schulaufsicht sowie des Bildungscontrollings, und die Vollziehung des Dienstrechtes und des Personalvertretungsrechtes der Lehrer für öffentliche Schulen und der sonstigen Bundesbediensteten an öffentlichen Schulen.“
  * Art 113 Abs 4 Satz 2: „Durch Bundesgesetz können sonstige Angelegenheiten der Bundesvollziehung, durch Landesgesetz sonstige Angelegenheiten der Landesvollziehung auf die Bildungsdirektion übertragen werden oder kann die Mitwirkung der Bildungsdirektion bei deren Vollziehung vorgesehen werden.“
  * Art 113 Abs 4 Satz 3: „Diese Angelegenheiten müssen in sachlichem Zusammenhang mit den in Abs. 1 und 2 genannten Angelegenheiten stehen.“
  * Art 113 Abs 4 Satz 4: „In den Angelegenheiten der Bundesvollziehung dürfen Bundesgesetze gemäß dem zweiten Satz nur mit Zustimmung der Länder kundgemacht werden.“
  * Art 113 Abs 4 Satz 5: „In diesen Angelegenheiten ist die Bildungsdirektion dem Bundesminister unterstellt.“
  * Art 113 Abs 4 Satz 6: „Für Landesgesetze gemäß dem zweiten Satz gilt Art. 97 Abs. 2 sinngemäß.“
  * Art 113 Abs 4 Satz 7: „In den Angelegenheiten der Landesvollziehung ist die Bildungsdirektion der Landesregierung (oder einem einzelnen Mitglied derselben) unterstellt.“
  * Art 113 Abs 5 Satz 1: „Unbeschadet der Abs. 1 und 2 können Aufgaben auf dem Gebiet der Vollziehung des Dienstrechtes und des Personalvertretungsrechtes der Lehrer, insbesondere Aufgaben auf den Gebieten des Disziplinarrechts, der Leistungsfeststellung, der Gleichbehandlung und des Bedienstetenschutzes durch Gesetz auf andere Organe übertragen werden.“
  * Art 113 Abs 5 Satz 2: „Die Erhaltung öffentlicher Pflichtschulen kann auf Gemeinden oder Gemeindeverbände übertragen werden.“
  * Art 113 Abs 6 Satz 1: „An der Spitze der Bildungsdirektion steht der Bildungsdirektor.“
  * Art 113 Abs 6 Satz 2: „Der zuständige Bundesminister bestellt den Bildungsdirektor im Einvernehmen mit dem Landeshauptmann auf dessen Vorschlag.“
  * Art 113 Abs 6 Satz 3: „Die Bestellung des Bildungsdirektors ist auf fünf Jahre befristet.“
  * Art 113 Abs 6 Satz 4: „Wiederbestellungen sind zulässig.“
  * Art 113 Abs 6 Satz 5: „Kommt kein Einvernehmen zustande, kann der Landeshauptmann vorläufig eine Person mit der Funktion des Bildungsdirektors betrauen.“
  * Art 113 Abs 6 Satz 6: „Nähere Bestimmungen trifft das Bundesgesetz gemäß Abs. 10.“
  * Art 113 Abs 7 Satz 1: „Der Bildungsdirektor ist bei der Erfüllung seiner Aufgaben in den Angelegenheiten der Bundesvollziehung an die Weisungen des zuständigen Bundesministers und in den Angelegenheiten der Landesvollziehung an die Weisungen der Landesregierung (oder eines einzelnen Mitgliedes derselben) gebunden.“
  * Art 113 Abs 7 Satz 2: „In übergreifenden Angelegenheiten ist der Bildungsdirektor an die Weisungen des zuständigen Bundesministers im Einvernehmen mit der Landesregierung (oder einem einzelnen Mitglied derselben) gebunden.“
  * Art 113 Abs 8 Satz 1: „Durch Landesgesetz kann vorgesehen werden, dass der Landeshauptmann der Bildungsdirektion als Präsident vorsteht.“
  * Art 113 Abs 8 Satz 2: „Der Landeshauptmann kann in diesem Fall das in Betracht kommende Mitglied der Landesregierung durch Verordnung mit der Ausübung dieser Funktion betrauen.“
  * Art 113 Abs 8 Satz 3: „Sieht ein Landesgesetz einen Präsidenten vor, gilt Abs. 7 für den Präsidenten.“
  * Art 113 Abs 8 Satz 4: „In einem solchen Fall ist der Bildungsdirektor an die Weisungen des Präsidenten gebunden.“
  * Art 113 Abs 8 Satz 5: „Weisungen des zuständigen Bundesministers bzw. der Landesregierung (oder eines einzelnen Mitgliedes derselben) können auch unmittelbar an den Bildungsdirektor gerichtet werden.“
  * Art 113 Abs 8 Satz 6: „Der Präsident hat Weisungen an den Bildungsdirektor in Angelegenheiten der Bundesvollziehung unverzüglich dem zuständigen Bundesminister zur Kenntnis zu bringen.“
  * Art 113 Abs 9 Satz 1: „Bund und Land haben der Bildungsdirektion die zur Besorgung ihrer Aufgaben erforderliche Zahl an Bediensteten des Bundes bzw. des Landes zuzuweisen.“
  * Art 113 Abs 9 Satz 2: „Der Bildungsdirektor übt die Dienst- und Fachaufsicht über alle Bundes- und Landesbediensteten in der Bildungsdirektion aus.“
  * Art 113 Abs 10 Satz 1: „Die näheren Bestimmungen über die Einrichtung, die Organisation und die Kundmachung von Verordnungen der Bildungsdirektion einschließlich der Anforderungen an die persönliche und fachliche Eignung des Bildungsdirektors sowie dessen Bestellung werden durch Bundesgesetz getroffen.“
  * Art 113 Abs 10 Satz 2: „Dieses Bundesgesetz kann vorsehen, dass der zuständige Bundesminister in einzelnen Angelegenheiten das Einvernehmen mit der Landesregierung (oder einem einzelnen Mitglied derselben) herzustellen hat.“
  * Art 113 Abs 10 Satz 3: „Der Bund hat den Ländern Gelegenheit zu geben, an der Vorbereitung solcher Gesetzesvorhaben mitzuwirken; das Gesetz darf nur mit Zustimmung der Länder kundgemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 113 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:


## Spannungen

**Wortlautfragen:**
* Art 113 Abs 6 Satz 3: „Die Bestellung des Bildungsdirektors ist auf fünf Jahre befristet.“ Der Text nennt den Beginn und das Ende nicht; das Modell lässt die
  Bestellung vom Tag des Beginns an bis zum Tag vor dem fünften Jahrestag laufen (Annahme, Klemmregel von `Datum.plusJahre`).
* Art 113 Abs 4 Satz 6: „Für Landesgesetze gemäß dem zweiten Satz gilt Art. 97 Abs. 2 sinngemäß.“ Ob die Bildungsdirektion als gemeinsame Behörde des Bundes
  und des Landes bei Landesgesetzen stets ein Bundesorgan „mitwirken“ lässt, sagt der Text nicht; das Modell führt die Mitwirkung als Tatsache des Aufrufers.
* Art 113 Abs 7 Satz 2 und Abs 8 Satz 5: Weisungen können „auch unmittelbar“ an den Bildungsdirektor gerichtet werden; das Modell rechnet nur die
  Weisungsquellen, nicht den Weg.

## Befunde

* **Fünf Jahre beidseitig** (`bestellung_grenzfaelle`): Am Tag vor dem fünften Jahrestag läuft die Bestellung noch, am Jahrestag nicht mehr.
* **Zuständigkeit je Fallgruppe** (`vollzieher_beispiele`): Zentrallehranstalten ohne Bildungsdirektion, Kindergarten und Hort ausgenommen, Art 14 Abs 2, 3
  lit a und b sowie Abs 4 lit a mit der Landesregierung anstelle des Bundesministers.
* **Weisungsquellen** (`weisungsquellen_beispiele`): Ein vorgesehener Präsident kommt als dritte Quelle hinzu.
* **Nicht-Leerheit:** `vollzieher_beispiele`, `bestellung_beispiele`, `uebertragung_beispiele`, `weisungsgeber_beispiele`, `kundmachung_beispiele` erreichen jeden Ausgang.

**Annahmen:** Die Fallgruppen des Art 113 Abs 1 und 2 sind als Tatsachen des Aufrufers gegeben (der Verweis auf Art 14 wird nicht ausgerechnet); die
Bestellung läuft nach der Klemmregel von `Datum.plusJahre`.

**Mutationstest:** 40 Mutanten, 38 gültig, 38 getötet, 0 überlebt, 2 ungültig; alle Sätze und Definitionen mit Killer. (`tools/mutiere.py`)

## Nicht modelliert

* @nicht-modelliert art113/abs3: Einrichtungsaussage (für jedes Land wird eine gemeinsame Behörde des Bundes und des Landes eingerichtet) ohne Voraussetzung, Zahl außer „je Land“ oder Ausnahme.
* @nicht-modelliert art113/abs4/satz1: Aufgabenzuweisung an die Bildungsdirektion (Schulrecht, Qualitätssicherung, Schulaufsicht, Bildungscontrolling, Dienstrecht) ohne Voraussetzung, Zahl oder Frist.
* @nicht-modelliert art113/abs5/satz1: Ermächtigung („können … durch Gesetz auf andere Organe übertragen werden“) ohne Voraussetzung.
* @nicht-modelliert art113/abs5/satz2: Ermächtigung („kann auf Gemeinden oder Gemeindeverbände übertragen werden“) ohne Voraussetzung.
* @nicht-modelliert art113/abs6/satz1: Organisationsaussage (An der Spitze steht der Bildungsdirektor) ohne Voraussetzung.
* @nicht-modelliert art113/abs6/satz4: Wiederbestellungen sind zulässig, ohne Grenze und ohne Voraussetzung; das Ergebnis hängt von keiner Eingabe ab.
* @nicht-modelliert art113/abs6/satz6: Verweis auf das Bundesgesetz nach Abs 10.
* @nicht-modelliert art113/abs8/satz1: Ermächtigung des Landesgesetzgebers („kann vorgesehen werden“, der Landeshauptmann stehe als Präsident vor) ohne Voraussetzung.
* @nicht-modelliert art113/abs8/satz2: Ermächtigung des Landeshauptmannes, ein Mitglied der Landesregierung durch Verordnung zu betrauen, ohne Voraussetzung.
* @nicht-modelliert art113/abs8/satz5: Weisungen können auch unmittelbar an den Bildungsdirektor gerichtet werden; Weg ohne Zahl oder Frist.
* @nicht-modelliert art113/abs8/satz3: Verweis (Abs 7 gilt für den Präsidenten); die Weisungsbindung des Bildungsdirektors an den Präsidenten steht in Satz 4 und wird in `praesidentAlsQuelle` gerechnet.
* @nicht-modelliert art113/abs9/satz1: Pflicht von Bund und Land, die „erforderliche Zahl“ an Bediensteten zuzuweisen; der Text nennt keine Zahl.
* @nicht-modelliert art113/abs9/satz2: Dienst- und Fachaufsicht des Bildungsdirektors über alle Bediensteten in der Bildungsdirektion ohne Voraussetzung.
* @nicht-modelliert art113/abs10/satz2: Ermächtigung des Bundesgesetzes, ein Einvernehmen mit der Landesregierung vorzusehen, ohne Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 113 B-VG: Vollziehung im Schulwesen nach Fallgruppen (Zentrallehranstalten, Kindergarten und Hort, Landesvollziehung), Übertragung weiterer Angelegenheiten mit den Zustimmungen, Bestellung des Bildungsdirektors auf fünf Jahre, Weisungsquellen mit Präsident, Kundmachung des Bundesgesetzes nur mit Zustimmung der Länder | `vollzieher_beispiele`, `uebertragung_beispiele`, `bestellung_beispiele`, `bestellung_grenzfaelle`, `weisungsquellen_beispiele`, `kundmachung_beispiele`

namespace AustrianLawLean.BVG.Bildungsdirektion

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Beurteilung (Beurteilung)
open AustrianLawLean.BVG.Justiz (Gesetzgeber)
open AustrianLawLean.BVG.Landesgesetz (zustimmungBeiMitwirkung)

/-! ### Abs 1 und 2: Zuständigkeit für die Vollziehung -/

/-- Die Fallgruppen der Vollziehung im Schulwesen. -/
inductive Fallgruppe where
  /-- Schulwesen und Schülerheime nach Art 14 (Abs 1), soweit nicht Abs 2. -/
  | schulwesen
  /-- Kindergarten- und Hortwesen nach Art 14 Abs 4 lit b (Abs 1 nimmt es aus). -/
  | kindergartenHort
  /-- Vollziehung nach Art 14 Abs 2, Abs 3 lit a und b sowie Abs 4 lit a (Abs 2). -/
  | landesvollziehung
  deriving DecidableEq, Repr

/-- Das oberste Organ. -/
inductive ObersteStelle where
  /-- Der zuständige Bundesminister. -/
  | bundesminister
  /-- Die Landesregierung oder einzelne ihrer Mitglieder (Art 101 Abs 1). -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Die Vollziehung. -/
structure Vollzieher where
  /-- Das oberste Organ. -/
  oberste : ObersteStelle
  /-- Die Bildungsdirektion handelt als unterstellte Behörde. -/
  mitBildungsdirektion : Bool
  deriving DecidableEq, Repr

/-- Art 113 Abs 1 und 2: Die Vollziehung im Schulwesen und Erziehungswesen der Schülerheime besorgt der zuständige Bundesminister und, soweit es sich nicht um
    Zentrallehranstalten handelt, die ihm unterstellten Bildungsdirektionen; das Kindergarten- und Hortwesen ist ausgenommen (`none`). In den Angelegenheiten des
    Art 14 Abs 2, Abs 3 lit a und b sowie Abs 4 lit a tritt die Landesregierung an die Stelle des Bundesministers; die Bildungsdirektion bleibt (Abs 4 Satz 7: ihr
    unterstellt).
    @key art113/abs1, art113/abs2 -/
def vollzieher (g : Fallgruppe) (zentrallehranstalt : Bool) : Option Vollzieher :=
  match g with
  | .kindergartenHort => none
  | .schulwesen => some ⟨.bundesminister, !zentrallehranstalt⟩
  | .landesvollziehung => some ⟨.landesregierung, !zentrallehranstalt⟩

/-- Alle Fallgruppen beidseitig: Zentrallehranstalten ohne Bildungsdirektion; Kindergarten und Hort ausgenommen; Landesvollziehung mit der Landesregierung. -/
theorem vollzieher_beispiele :
    vollzieher .schulwesen false = some ⟨.bundesminister, true⟩ ∧ vollzieher .schulwesen true = some ⟨.bundesminister, false⟩ ∧
    vollzieher .kindergartenHort false = none ∧ vollzieher .landesvollziehung false = some ⟨.landesregierung, true⟩ ∧
    vollzieher .landesvollziehung true = some ⟨.landesregierung, false⟩ := by decide

/-! ### Abs 4: Übertragung weiterer Angelegenheiten -/

/-- Art 113 Abs 4 Satz 2 bis 4 und 6: Durch Bundesgesetz können sonstige Angelegenheiten der Bundesvollziehung, durch Landesgesetz sonstige Angelegenheiten der
    Landesvollziehung auf die Bildungsdirektion übertragen werden, wenn sie in sachlichem Zusammenhang mit den in Abs 1 und 2 genannten Angelegenheiten stehen
    (Wertung). Bundesgesetze dürfen nur mit Zustimmung der Länder kundgemacht werden; für Landesgesetze gilt Art 97 Abs 2 sinngemäß (Zustimmung der
    Bundesregierung bei Mitwirkung von Bundesorganen). Fehlt die Zustimmung, ist es `nein`, auch bei offenem Zusammenhang.
    @key art113/abs4/satz2, art113/abs4/satz3, art113/abs4/satz4, art113/abs4/satz6 -/
def uebertragungZulaessig (g : Gesetzgeber) (sachlicherZusammenhang : Wertung)
    (zustimmungDerLaender mitwirkungBundesorgane zustimmungBundesregierung : Bool) : Wertung :=
  und sachlicherZusammenhang
    (ofBool (match g with
      | .bund => zustimmungDerLaender
      | .land => zustimmungBeiMitwirkung mitwirkungBundesorgane zustimmungBundesregierung != Beurteilung.verletzt))

/-- Alle Ausgänge: Bund braucht die Zustimmung der Länder; Land nur bei Mitwirkung von Bundesorganen die der Bundesregierung; der Zusammenhang ist die Wertung. -/
theorem uebertragung_beispiele :
    uebertragungZulaessig .bund ja true false false = ja ∧ uebertragungZulaessig .bund ja false false false = nein ∧
    uebertragungZulaessig .bund offen true false false = offen ∧ uebertragungZulaessig .bund offen false false false = nein ∧
    uebertragungZulaessig .land ja false false false = ja ∧ uebertragungZulaessig .land ja false true false = nein ∧
    uebertragungZulaessig .land ja false true true = ja ∧ uebertragungZulaessig .land nein false false false = nein := by decide

/-- Der unterstellte Rechtsträger. -/
inductive Unterstellung where
  /-- Dem Bundesminister unterstellt. -/
  | bundesminister
  /-- Der Landesregierung (oder einem einzelnen Mitglied) unterstellt. -/
  | landesregierung
  deriving DecidableEq, Repr

/-- Art 113 Abs 4 Satz 5 und 7: In den Angelegenheiten der Bundesvollziehung ist die Bildungsdirektion dem Bundesminister unterstellt, in den Angelegenheiten der
    Landesvollziehung der Landesregierung (oder einem einzelnen Mitglied).
    @key art113/abs4/satz5, art113/abs4/satz7 -/
def unterstelltDem : Gesetzgeber → Unterstellung
  | .bund => .bundesminister
  | .land => .landesregierung

/-- Beide Seiten. -/
theorem unterstellung_beispiele :
    unterstelltDem .bund = .bundesminister ∧ unterstelltDem .land = .landesregierung := ⟨rfl, rfl⟩

/-! ### Abs 6: Bildungsdirektor -/

/-- Art 113 Abs 6 Satz 2 und 3: Der zuständige Bundesminister bestellt den Bildungsdirektor im Einvernehmen mit dem Landeshauptmann auf dessen Vorschlag; die
    Bestellung ist auf fünf Jahre befristet. Wiederbestellungen sind zulässig (Satz 4, ohne Grenze).
    @key art113/abs6/satz2 -/
structure Bestellung where
  /-- Der zuständige Bundesminister bestellt. -/
  durchBundesminister : Bool
  /-- Im Einvernehmen mit dem Landeshauptmann. -/
  einvernehmenMitLandeshauptmann : Bool
  /-- Auf Vorschlag des Landeshauptmannes. -/
  aufVorschlagDesLandeshauptmannes : Bool
  deriving DecidableEq, Repr

/-- Art 113 Abs 6 Satz 2: Alle drei Voraussetzungen müssen vorliegen; sonst ist es verletzt. Kommt kein Einvernehmen zustande, sagt Satz 5, dass der
    Landeshauptmann vorläufig eine Person mit der Funktion betrauen kann (siehe `vorlaeufigeBetrauung`).
    @key art113/abs6/satz2 -/
def Bestellung.beurteilung (b : Bestellung) : Beurteilung :=
  if b.durchBundesminister && b.einvernehmenMitLandeshauptmann && b.aufVorschlagDesLandeshauptmannes then .nichtAusgeschlossen else .verletzt

/-- Art 113 Abs 6 Satz 5: Kommt kein Einvernehmen zustande, kann der Landeshauptmann vorläufig eine Person mit der Funktion des Bildungsdirektors betrauen.
    Bei Einvernehmen sagt der Satz nichts (`none`).
    @key art113/abs6/satz5 -/
def vorlaeufigeBetrauung (einvernehmen : Bool) : Option Bool := if einvernehmen then none else some true

/-- Jede Voraussetzung wirkt einzeln; die Betrauung nur ohne Einvernehmen. -/
theorem bestellung_beispiele :
    Bestellung.beurteilung ⟨true, true, true⟩ = .nichtAusgeschlossen ∧ Bestellung.beurteilung ⟨false, true, true⟩ = .verletzt ∧
    Bestellung.beurteilung ⟨true, false, true⟩ = .verletzt ∧ Bestellung.beurteilung ⟨true, true, false⟩ = .verletzt ∧
    vorlaeufigeBetrauung false = some true ∧ vorlaeufigeBetrauung true = none := by decide

/-- Art 113 Abs 6 Satz 3: Die Bestellung ist auf fünf Jahre befristet: Sie läuft vom Tag des Beginns bis zum Tag vor dem fünften Jahrestag (Annahme).
    @key art113/abs6/satz3 -/
def bestellungLaeuft (beginn tag : Datum) : Bool := beginn.le tag && tag.lt (beginn.plusJahre 5)

/-- Grenzfälle beidseitig: Beginn am 1. 9. 2025 – am Beginn läuft sie, am 31. 8. 2030 noch, am 1. 9. 2030 nicht mehr; vor dem Beginn nicht. -/
theorem bestellung_grenzfaelle :
    bestellungLaeuft ⟨2025, 9, 1⟩ ⟨2025, 9, 1⟩ = true ∧ bestellungLaeuft ⟨2025, 9, 1⟩ ⟨2030, 8, 31⟩ = true ∧
    bestellungLaeuft ⟨2025, 9, 1⟩ ⟨2030, 9, 1⟩ = false ∧ bestellungLaeuft ⟨2025, 9, 1⟩ ⟨2025, 8, 31⟩ = false := by decide +kernel

/-! ### Abs 7 und 8: Weisungen -/

/-- Die Art der Angelegenheit für die Weisungsbindung des Bildungsdirektors. -/
inductive Angelegenheit where
  /-- Angelegenheit der Bundesvollziehung. -/
  | bundesvollziehung
  /-- Angelegenheit der Landesvollziehung. -/
  | landesvollziehung
  /-- Übergreifende Angelegenheit. -/
  | uebergreifend
  deriving DecidableEq, Repr

/-- Wer weist. -/
inductive Weisungsquelle where
  /-- Der zuständige Bundesminister. -/
  | bundesminister
  /-- Die Landesregierung (oder ein einzelnes Mitglied). -/
  | landesregierung
  /-- Der zuständige Bundesminister im Einvernehmen mit der Landesregierung. -/
  | bundesministerImEinvernehmenMitLandesregierung
  /-- Der Präsident der Bildungsdirektion (Landesgesetz). -/
  | praesident
  deriving DecidableEq, Repr

/-- Art 113 Abs 7: Der Bildungsdirektor ist in Angelegenheiten der Bundesvollziehung an die Weisungen des zuständigen Bundesministers, in Angelegenheiten der
    Landesvollziehung an die der Landesregierung, in übergreifenden Angelegenheiten an die des Bundesministers im Einvernehmen mit der Landesregierung gebunden.
    @key art113/abs7/satz1, art113/abs7/satz2 -/
def weisungsgeber : Angelegenheit → Weisungsquelle
  | .bundesvollziehung => .bundesminister
  | .landesvollziehung => .landesregierung
  | .uebergreifend => .bundesministerImEinvernehmenMitLandesregierung

/-- Alle drei Fälle. -/
theorem weisungsgeber_beispiele :
    weisungsgeber .bundesvollziehung = .bundesminister ∧ weisungsgeber .landesvollziehung = .landesregierung ∧
    weisungsgeber .uebergreifend = .bundesministerImEinvernehmenMitLandesregierung := ⟨rfl, rfl, rfl⟩

/-- Art 113 Abs 8 Satz 4: Sieht ein Landesgesetz einen Präsidenten vor, ist der Bildungsdirektor an dessen Weisungen gebunden: Bei einem Präsidenten kommt er
    als Quelle hinzu.
    @key art113/abs8/satz4 -/
def praesidentAlsQuelle (praesidentVorgesehen : Bool) (a : Angelegenheit) : List Weisungsquelle :=
  if praesidentVorgesehen then [weisungsgeber a, .praesident] else [weisungsgeber a]

/-- Ohne Präsident eine Quelle, mit Präsident zwei. -/
theorem weisungsquellen_beispiele :
    praesidentAlsQuelle false .bundesvollziehung = [.bundesminister] ∧
    praesidentAlsQuelle true .bundesvollziehung = [.bundesminister, .praesident] ∧
    praesidentAlsQuelle true .uebergreifend = [.bundesministerImEinvernehmenMitLandesregierung, .praesident] := by decide

/-- Art 113 Abs 8 Satz 6: Der Präsident hat Weisungen an den Bildungsdirektor in Angelegenheiten der Bundesvollziehung unverzüglich dem zuständigen
    Bundesminister zur Kenntnis zu bringen. „Unverzüglich“ ist eine Wertung (ohne Zahl im Text); ohne Kenntnisgabe ist die Pflicht verletzt (`nein`).
    @key art113/abs8/satz6 -/
def kenntnisgabeEntspricht (mitgeteilt : Bool) (unverzueglich : Wertung) : Wertung :=
  und (ofBool mitgeteilt) unverzueglich

/-- Alle Ausgänge. -/
theorem kenntnisgabe_faelle :
    kenntnisgabeEntspricht true ja = ja ∧ kenntnisgabeEntspricht true offen = offen ∧ kenntnisgabeEntspricht true nein = nein ∧
    kenntnisgabeEntspricht false ja = nein := by decide

/-! ### Abs 10: Bundesgesetz -/

/-- Art 113 Abs 10 Satz 3: Der Bund hat den Ländern Gelegenheit zu geben, an der Vorbereitung solcher Gesetzesvorhaben mitzuwirken; das Gesetz darf nur mit
    Zustimmung der Länder kundgemacht werden.
    @key art113/abs10/satz1, art113/abs10/satz3 -/
def bundesgesetzKundmachung (gelegenheitZurMitwirkung zustimmungDerLaender : Bool) : Beurteilung :=
  if gelegenheitZurMitwirkung && zustimmungDerLaender then .nichtAusgeschlossen else .verletzt

/-- Beide Voraussetzungen sind nötig. -/
theorem kundmachung_beispiele :
    bundesgesetzKundmachung true true = .nichtAusgeschlossen ∧ bundesgesetzKundmachung false true = .verletzt ∧
    bundesgesetzKundmachung true false = .verletzt := by decide

end AustrianLawLean.BVG.Bildungsdirektion
