import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBegriffe
import AustrianLawLean.UGB.BilanzAnsatzInhalt
import AustrianLawLean.UGB.AnlagevermoegenWertansaetze
import AustrianLawLean.UGB.RechnungslegungBausteine

/-!
# Konzernabschluss: Konsolidierung, Steuerabgrenzung, nicht beherrschende Anteile, einheitliche Bewertung und Unterschiedsbetrag (§§ 255 bis 261 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 255 (`NOR40167688`), § 256 (`NOR40167689`), § 257 (`NOR40167690`), § 258 (`NOR40167691`), § 259 (`NOR40181528`), § 260 (`NOR40167693`), § 261 (`NOR40167694`).

Dieses Modul gehört zum Dritten Abschnitt („Konzernabschluss“) des Dritten Buchs. Die Voraussetzungen der Konsolidierung und die Entstehung des Unterschiedsbetrags nach § 254 Abs 3 sind Paket 5;
hier steht, was nach dem Konsolidierungskreis geschieht: Weglassen konzerninterner Posten, Zwischenergebnisse, Steuerabgrenzung, Ausgleichsposten, einheitliche Bewertung, Behandlung des Unterschiedsbetrags.
Wiederverwendet sind `RechnungslegungBegriffe.wesentlich` (§ 189a Z 10), `BilanzAnsatzInhalt` (§ 198 Abs 9 und 10: latente Steuern, Ausnahmen, Saldierung) und `AnlagevermoegenWertansaetze.abschreibungsjahre`
(§ 203 Abs 5), dazu der Baustein `RechnungslegungBausteine.befugnis`.

Zitate:
* **§ 255 UGB:**
  * § 255 Abs 1: „Ausleihungen und andere Forderungen, Rückstellungen und Verbindlichkeiten aus Beziehungen zwischen den in den Konzernabschluß einbezogenen Unternehmen sowie entsprechende Rechnungsabgrenzungsposten sind wegzulassen.“
  * § 255 Abs 2: „Abs. 1 braucht nicht angewendet zu werden, soweit die wegzulassenden Beträge nicht wesentlich (§ 189a Z 10) sind.“
* **§ 256 UGB:**
  * § 256 Abs 1: „In den Konzernabschluß zu übernehmende Vermögensgegenstände, die ganz oder teilweise auf Lieferungen oder Leistungen zwischen in den Konzernabschluß einbezogenen Unternehmen beruhen, sind in der Konzernbilanz mit dem Betrag anzusetzen, zu dem sie in der auf den Stichtag des Konzernabschlusses aufgestellten Bilanz dieses Unternehmens anzusetzen wären, wenn die in den Konzernabschluß einbezogenen Unternehmen auch rechtlich ein einziges Unternehmen bildeten.“
  * § 256 Abs 2: „Abs. 1 braucht nicht angewendet zu werden, soweit die Behandlung der Zwischenergebnisse nicht wesentlich (§ 189a Z 10) ist.“
* **§ 257 UGB:**
  * § 257 Abs 1 Satz 1: „In der Konzern-Gewinn- und Verlustrechnung sind“
  * § 257 Abs 1 Z 1: „bei den Umsatzerlösen die Erlöse aus Lieferungen und Leistungen zwischen den in den Konzernabschluß einbezogenen Unternehmen mit den auf sie entfallenden Aufwendungen zu verrechnen, soweit sie nicht als Erhöhung des Bestands an fertigen und unfertigen Erzeugnissen oder als andere aktivierte Eigenleistungen auszuweisen sind,“
  * § 257 Abs 1 Z 2: „andere Erträge aus Lieferungen und Leistungen zwischen den in den Konzernabschluß einbezogenen Unternehmen mit den auf sie entfallenden Aufwendungen zu verrechnen, soweit sie nicht als andere aktivierte Eigenleistungen auszuweisen sind.“
  * § 257 Abs 2: „Aufwendungen und Erträge brauchen nicht gemäß Abs. 1 weggelassen zu werden, soweit die wegzulassenden Beträge nicht wesentlich (§ 189a Z 10) sind.“
* **§ 258 UGB:**
  * § 258 Satz 1: „Führen Maßnahmen, die nach den Vorschriften des dritten Abschnitts durchgeführt worden sind, zu Differenzen zwischen den unternehmensrechtlichen und den steuerrechtlichen Wertansätzen der Vermögensgegenstände, Schulden oder Rechnungsabgrenzungsposten und bauen sich diese Differenzen in späteren Geschäftsjahren voraussichtlich wieder ab, so ist eine sich insgesamt ergebende Steuerbelastung als Rückstellung für passive latente Steuern und eine sich insgesamt ergebende Steuerentlastung als aktive latente Steuern in der Konzernbilanz anzusetzen.“
  * § 258 Satz 2: „Differenzen aus dem erstmaligen Ansatz eines nach § 254 Abs. 3 verbleibenden Unterschiedsbetrages bleiben unberücksichtigt.“
  * § 258 Satz 3: „Unberücksichtigt bleiben auch Differenzen, die sich zwischen dem steuerrechtlichen Wertansatz einer Beteiligung an einem Tochterunternehmen, einem assoziierten Unternehmen oder einem Gemeinschaftsunternehmen im Sinn des § 262 Abs. 1 und dem unternehmensrechtlichen Wertansatz des im Konzernabschluss angesetzten Nettovermögens ergeben, wenn das Mutterunternehmen in der Lage ist, den zeitlichen Verlauf der Auflösung der temporären Differenzen zu steuern, und es wahrscheinlich ist, dass sich die temporäre Differenz in absehbarer Zeit nicht auflösen wird.“
  * § 258 Satz 4: „Eine Saldierung ist nicht vorzunehmen, soweit eine Aufrechnung der tatsächlichen Steuererstattungsansprüche mit den tatsächlichen Steuerschulden rechtlich nicht möglich ist.“
  * § 258 Satz 5: „§ 198 Abs. 10 ist entsprechend anzuwenden.“
  * § 258 Satz 6: „Die Posten dürfen mit den Posten nach § 198 Abs. 9 zusammengefasst werden.“
  * § 258 Satz 7: „Die Steuerabgrenzung braucht nicht vorgenommen zu werden, soweit sie nicht wesentlich ist.“
* **§ 259 UGB:**
  * § 259 Abs 1: „In der Konzernbilanz ist für die nicht dem Mutterunternehmen oder einem einbezogenen Tochterunternehmen gehörenden Anteile an den in den Konzernabschluss einbezogenen Tochterunternehmen ein Ausgleichsposten für die Anteile der anderen Gesellschafter in Höhe ihres Anteils am nach den Vorschriften des § 254 Abs. 1 ermittelten Eigenkapital unter dem Posten … nicht beherrschende Anteile … innerhalb des Eigenkapitals gesondert auszuweisen.“
  * § 259 Abs 2: „In der Konzern-Gewinn- und Verlustrechnung ist der im Jahresergebnis enthaltene, anderen Gesellschaftern zustehende Gewinn und der auf sie entfallende Verlust nach dem Posten … Jahresüberschuß/Jahresfehlbetrag … unter entsprechender Bezeichnung gesondert auszuweisen.“
* **§ 260 UGB:**
  * § 260 Abs 1 Satz 1: „Die in den Konzernabschluß gemäß § 253 Abs. 2 übernommenen Vermögensgegenstände und Schulden der in den Konzernabschluß einbezogenen Unternehmen sind nach den auf den Jahresabschluß des Mutterunternehmens anwendbaren Bewertungsmethoden einheitlich zu bewerten; zulässige Bewertungswahlrechte können im Konzernabschluß unabhängig von ihrer Ausübung in den Jahresabschlüssen der in den Konzernabschluß einbezogenen Unternehmen ausgeübt werden.“
  * § 260 Abs 1 Satz 2: „Abweichungen von den auf den Jahresabschluß des Mutterunternehmens angewandten Bewertungsmethoden sind im Konzernanhang anzugeben und zu begründen.“
  * § 260 Abs 2 Satz 1: „Sind in den Konzernabschluß aufzunehmende Vermögensgegenstände oder Schulden des Mutterunternehmens oder der Tochterunternehmen in den Jahresabschlüssen dieser Unternehmen nach Methoden bewertet worden, die sich von denen unterscheiden, die auf den Konzernabschluß anzuwenden sind oder die von den gesetzlichen Vertretern des Mutterunternehmens in Ausübung von Bewertungswahlrechten auf den Konzernabschluß angewendet werden, so sind die abweichend bewerteten Vermögensgegenstände oder Schulden nach den auf den Konzernabschluß angewandten Bewertungsmethoden neu zu bewerten und mit den neuen Wertansätzen in den Konzernabschluß zu übernehmen.“
  * § 260 Abs 2 Satz 2: „Wertansätze, die auf Sondervorschriften für Kreditinstitute oder Versicherungsunternehmen beruhen, sind beizubehalten; auf die Anwendung dieser Ausnahme ist im Konzernanhang hinzuweisen.“
  * § 260 Abs 2 Satz 3: „Eine einheitliche Bewertung nach dem ersten Satz braucht nicht vorgenommen zu werden, soweit ihre Auswirkungen nicht wesentlich (§ 189a Z 10) sind.“
  * § 260 Abs 2 Satz 4: „Darüber hinaus ist ein Abweichen bei Vorliegen besonderer Umstände und unter Beachtung der in § 250 Abs. 2 dritter Satz umschriebenen Zielsetzung zulässig; im Konzernanhang ist die Abweichung anzugeben, zu begründen und ihr Einfluss auf die Vermögens-, Finanz- und Ertragslage des Konzerns darzulegen.“
* **§ 261 UGB:**
  * § 261 Abs 1: „Die Abschreibung eines nach § 254 Abs. 3 auszuweisenden Geschäfts(Firmen)werts richtet sich nach § 203 Abs. 5.“
  * § 261 Abs 2 Satz 1: „Ein gemäß § 254 Abs. 3 auf der Passivseite auszuweisender Unterschiedsbetrag darf ergebniswirksam aufgelöst werden, soweit“
  * § 261 Abs 2 Z 1: „eine zum Zeitpunkt des Erwerbs der Anteile oder der erstmaligen Zusammenfassung der Jahresabschlüsse verbundener Unternehmen (Konsolidierung) erwartete ungünstige Entwicklung der künftigen Ertragslage des Unternehmens eingetreten ist oder zu diesem Zeitpunkt erwartete Aufwendungen zu berücksichtigen sind oder“
  * § 261 Abs 2 Z 2: „am Abschlußstichtag feststeht, daß er einem verwirklichten Gewinn entspricht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 255 (0 Treffer), § 256 (0 Treffer), § 257 (0 Treffer), § 258 (0 Treffer), § 259 (0 Treffer), § 260 (0 Treffer), § 261 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Keine Rechtssätze: Unter der Norm „UGB §N“ ist im RIS (Justiz) nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts steht, nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt; Rechtsprechung zu diesen Paragraphen ist unter „UGB §N“ nicht verzeichnet):
* § 255 Abs 2, § 256 Abs 2, § 257 Abs 2: „soweit … nicht wesentlich“ lässt zu, Teilbeträge zu trennen. Das Modell entscheidet je Posten (`Wertung`); wer teilen will, teilt vorher und ruft die Funktionen je Teilbetrag auf.
* § 257 Abs 1 Z 1 und 2: „soweit sie nicht … auszuweisen sind“ ist gleichfalls teilbar; Bestandserhöhung und aktivierte Eigenleistung sind als Eingaben des Aufrufers geführt.
* § 258 Satz 1: Der Text sagt „ist … anzusetzen“ für aktive latente Steuern, ohne die Größenunterscheidung des § 198 Abs 9 Satz 2; das Modell nimmt die Pflicht (`aktivPflicht`), ein Wahlrecht für kleine Konzerne gibt es hier nicht. Satz 7 („braucht … nicht vorgenommen zu werden, soweit sie nicht wesentlich ist“) macht den Ansatz entbehrlich.
* § 258 Satz 3: Der Text gleicht § 198 Abs 10 Satz 3 Z 3; Satz 5 erklärt Abs 10 für entsprechend anwendbar. Das Modell führt beide über `BilanzAnsatzInhalt.ausgenommen`; ob Satz 3 neben Z 3 noch eigenen Gehalt hat (etwa „Nettovermögen“ statt „Anteile“), sagt der Text nicht.
* § 260 Abs 2 Satz 3 und 4: „Darüber hinaus“ (Satz 4) heißt, dass besondere Umstände zusätzlich zur Wesentlichkeitsausnahme ein Abweichen erlauben; das Modell lässt die Unwesentlichkeit vorgehen (`entbehrlich`) und gibt bei wesentlichen Auswirkungen die besonderen Umstände den Ausschlag. Sind beide offen, ist es offen.
* § 261 Abs 2: „soweit“ ist teilbar (Teilbetrag des Unterschiedsbetrags); Z 1 und Z 2 stehen mit „oder“ nebeneinander; die Wertung von Z 1 („erwartete ungünstige Entwicklung … eingetreten“) ist als Wertung geführt.

## Befunde

* **Wesentlichkeitsausnahme als ein Baustein (`wesentlichkeitsausnahme`, `wesent_monoton`, `wesent_zusammen_wesentlich`, `wesent_alle_unwesentlich`, `wesent_einzeln_schlaegt_offen`):** Die Ausnahmen der §§ 255 bis 258 und 260 haben dieselbe Form: wesentlich heißt Vorschrift anwenden, nicht wesentlich heißt entbehrlich (Anwendung bleibt zulässig), offen bleibt offen. Mehrere einzeln unwesentliche Beträge können zusammen wesentlich sein (§ 189a Z 10 Satz 3, über `RechnungslegungBegriffe.wesentlich`); ein einzeln wesentlicher schlägt offene übrige.
* **Schuldenkonsolidierung (`schuldenkonsolidierung`, `schulden_beidseitig`, `schulden_alle_genannten`, `schulden_nicht_erfasst`, `schulden_monoton`):** Die fünf genannten Postenarten werden gleich behandelt; ein Posten, den Abs 1 nicht nennt, oder eine Beziehung zu einem nicht einbezogenen Unternehmen ist `nichtEinschlaegig` (die Vorschrift regelt es nicht, es heißt nicht „nicht wegzulassen“).
* **Zwischenergebnisse und Ertragskonsolidierung (`zwischenergebnis`, `zwischen_beidseitig`, `verrechnung`, `ertrag_bestandserhoehung_nur_umsatz`, `ertrag_aktivierte_eigenleistung`, `ertrag_ohne_ausnahme`, `ertrag_monoton`):** Die Bestandserhöhung nimmt nur Umsatzerlöse (Z 1) aus der Verrechnung, die aktivierte Eigenleistung beide Ziffern.
* **Steuerabgrenzung (`konzernAnsatz`, `latent_belastung_entlastung`, `latent_keine_differenz`, `latent_unberuecksichtigt`, `latent_kein_abbau`, `latent_wesentlichkeit`, `latent_monoton`; `differenzBeruecksichtigt`, `latent_erstansatz_unterschiedsbetrag`, `latent_beteiligung_satz3`; `saldierung`, `latent_saldierung`):** Eine Belastung ergibt die Rückstellung für passive, eine Entlastung aktive latente Steuern. Keine Differenz in der Höhe und unberücksichtigte Differenzen (Satz 2, Satz 3, Satz 5) stehen fest vor den offenen Wertungen. Bauen sich die Differenzen nicht ab, regelt Satz 1 nichts (`nichtGeregelt`). Offen, ob berücksichtigt wird, macht das Ergebnis offen, auch bei unwesentlicher Abgrenzung (`entbehrlich` gegen `keinAnsatz` sind verschiedene Ergebnisse). Satz 4 ist die Regel des § 198 Abs 10 Satz 2: Ist die Aufrechnung möglich, sagt Satz 4 nichts (`nichtGeregelt`).
* **Anteile anderer Gesellschafter (`ausgleichspostenKorrekt`, `ergebnisanteilKorrekt`, `ausgleich_beispiele`, `ausgleich_verlust`, `ausgleich_vollbesitz`):** Der Anteil der anderen ist der Rest zu den dem Konzern gehörenden Anteilen; geprüft wird exakt durch Kreuzmultiplikation, ohne Rundung (der Text nennt keine).
* **Einheitliche Bewertung (`neubewertung`, `bewertung_ausgaenge`, `bewertung_sondervorschrift_schlaegt_offen`, `bewertung_unwesentlich_schlaegt_offen`, `bewertung_monoton`; `anhangangaben`, `bewertung_anhang`):** Die Sondervorschrift für Kreditinstitute und Versicherungsunternehmen schlägt alles Offene (`beibehalten`); unwesentliche Auswirkungen schlagen offene besondere Umstände (`entbehrlich`). Bei wesentlichen Auswirkungen gilt: ohne besondere Umstände neu bewerten, mit ihnen ist das Abweichen zulässig. Die Anhangangaben richten sich nach dem Ausgang.
* **Unterschiedsbetrag (`unterschiedsbetragArt`, `unterschied_art`, `abschreibungsjahreKonzern`, `unterschied_abschreibung`, `aufloesung`, `unterschied_aufloesung_beidseitig`, `unterschied_ein_merkmal_genuegt`, `unterschied_monoton`):** Ein aktivischer Betrag wird nach § 203 Abs 5 abgeschrieben (Nutzungsdauer, sonst zehn Jahre); nur ein passivischer darf unter den Voraussetzungen des Abs 2 aufgelöst werden (Befugnis, die Voraussetzung ist notwendig); für einen aktivischen sagt Abs 2 nichts (`ausgeschlossen`), für einen passivischen sagt Abs 1 nichts (`none`). Ein erfülltes Merkmal genügt, auch wenn das andere offen ist.

**Annahmen:**
* Alle Tatsachen sind Eingaben; Wesentlichkeit und Prognosen sind `Wertung` (kein Wert wird still entschieden). Beträge in Cent, Anteile in Promille.
* Vorzeichen: Steuerbelastung positiv, Entlastung negativ (`steuerlage`); positiver Unterschiedsbetrag: Aktivseite (`unterschiedsbetragArt`). Beides ist Konvention des Modells; die Entstehung des Unterschiedsbetrags regelt § 254 Abs 3 (Paket 5).
* „soweit“ wird nicht in Teilbeträge zerlegt: Der Aufrufer teilt vor dem Aufruf.
* Die Befugnis liest „darf … soweit“ wie der Baustein `befugnis`: Die Voraussetzung ist notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (102 Mutanten, 87 gültig, 15 ungültig; im ersten Lauf überlebten 15, mit `konsolidierung_mutationstest` 3). Gleichwertige Überlebende: In `steuerlage` und `unterschiedsbetragArt` ersetzt `0 ≤` das `0 <`; der Fall null ist vorher schon entschieden. `ergebnisanteilKorrekt` ruft `anteilAndererKorrekt`, der Mutant `ausgleichspostenKorrekt`; beides ist dieselbe Berechnung mit denselben Argumenten (gleichwertig, die beiden Definitionen unterscheiden sich nur durch den Namen und die Stelle, die sie belegen).
Sätze ohne brechenden Mutanten: die Monotonie- und Verfeinerungssätze (`wesent_monoton`, `schulden_monoton`, `zwischen_monoton`, `ertrag_monoton`, `latent_h1` bis `latent_monoton`, `bewertung_h1`, `bewertung_h2`, `bewertung_monoton`, `unterschied_h1`, `unterschied_h2`, `unterschied_monoton`) sowie `schulden_alle_genannten` und `unterschied_abschreibung` (Aussagen über Eigenschaften, die jeder Mutant der Definition als Beispiel verletzt, nicht als Satz). Definitionen ohne gültigen Mutanten (`ausgleichspostenKorrekt`, `abschreibungsjahreKonzern`): Weitergabe an Bausteine. Hand-Mutanten (ausgeführt, je getötet): `abschreibungsjahreKonzern` mit `.passivposten` statt `.geschaeftswert` bricht `unterschied_abschreibung`; `ausgleichspostenKorrekt` mit `konzernPromille + 1` bricht `ausgleich_beispiele`.

## Nicht modelliert

* @nicht-modelliert p258/t1/satz6: Reine Wahl der Darstellung (die Posten dürfen mit den Posten nach § 198 Abs 9 zusammengefasst werden) ohne Voraussetzung, Betrag oder Frist; das Modell hat keine Bilanzgliederung, die der Konzernbilanz folgt (Gliederung nach §§ 224 und 251, andere Pakete).
* @nicht-modelliert p260/abs3: Aufgehoben durch BGBl. I Nr. 161/2004 („(Anm.: aufgehoben …)“); es gibt keinen Regelungsgehalt.
* Der Betrag nach der Fiktion der Einheit (§ 256 Abs 1), die Aufteilung in Teilbeträge („soweit“) und die Ermittlung des Eigenkapitals nach § 254 Abs 1 (Eingaben des Konzernabschlusses; Paket 5).
* Der Ausweis unter „nicht beherrschende Anteile“ innerhalb des Eigenkapitals und der gesonderte Ausweis nach dem Posten „Jahresüberschuß/Jahresfehlbetrag“ (§ 259 Abs 1 und 2): modelliert ist nur der Betrag, nicht die Stelle in der Gliederung.
* Die Summenbildung über mehrere Differenzen (§ 258 Satz 1 „insgesamt“): Der Gesamtbetrag ist Eingabe; berücksichtigt werden nur Differenzen, für die `differenzBeruecksichtigt` nicht `nein` ist.
* Der Konzernanhang zu den Abweichungen ist nur als Liste der Angaben modelliert (`anhangangaben`), nicht als Text.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 255 bis 261 UGB (Konsolidierung, Steuerabgrenzung, nicht beherrschende Anteile, einheitliche Bewertung, Unterschiedsbetrag; keine Rechtsprechung unter „UGB §N“) | `schulden_beidseitig`, `latent_belastung_entlastung`, `latent_monoton`, `bewertung_ausgaenge`, `unterschied_aufloesung_beidseitig`, `ausgleich_beispiele`

namespace AustrianLawLean.UGB.KonsolidierungZusammenfassung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis flach_monoton2 flach_monoton3)

/-! ## Bausteine: Befugnis und Wesentlichkeitsausnahme -/

/-- Ob eine Vorschrift anzuwenden ist, wenn sie für unwesentliche Beträge ausgenommen ist („braucht nicht angewendet zu werden, soweit … nicht wesentlich (§ 189a Z 10) …“). -/
inductive Anwendung where
  /-- Die Vorschrift ist anzuwenden (Pflicht). -/
  | anzuwenden
  /-- Die Vorschrift braucht nicht angewendet zu werden (die Beträge sind nicht wesentlich); ihre Anwendung bleibt zulässig. -/
  | entbehrlich
  /-- Der Tatbestand der Vorschrift liegt nicht vor; sie regelt den Fall nicht. -/
  | nichtEinschlaegig
  /-- Ob die Beträge wesentlich sind, ist offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Anwendung := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Anwendung.offen

/-- Die Wesentlichkeitsausnahme: Wesentlich (`ja`) heißt, die Ausnahme greift nicht und die Vorschrift gilt; nicht wesentlich (`nein`) macht sie entbehrlich.
    Gilt für § 255 Abs 2, § 256 Abs 2, § 257 Abs 2, § 258 Satz 7, § 260 Abs 2 Satz 3 und § 263 Abs 2.
    @key 10001702/p255/abs2, 10001702/p256/abs2, 10001702/p257/abs2, 10001702/p258/t1/satz7 -/
def wesentlichkeitsausnahme : Wertung → Anwendung
  | .ja => .anzuwenden
  | .nein => .entbehrlich
  | .offen => .offen

/-- Die Wesentlichkeitsausnahme ist monoton in der Wertung. -/
theorem wesent_monoton : Monoton wesentlichkeitsausnahme := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show wesentlichkeitsausnahme a = Anwendung.offen ∨ wesentlichkeitsausnahme a = wesentlichkeitsausnahme a'
  rcases h' with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- Mehrere für sich unwesentliche Beträge können zusammen wesentlich sein (§ 189a Z 10 Satz 3): Dann gilt die Vorschrift. -/
theorem wesent_zusammen_wesentlich :
    wesentlichkeitsausnahme (AustrianLawLean.UGB.RechnungslegungBegriffe.wesentlich [.nein, .nein] .ja) = .anzuwenden := by decide

/-- Sind alle Beträge einzeln und zusammen unwesentlich, ist die Vorschrift entbehrlich. -/
theorem wesent_alle_unwesentlich :
    wesentlichkeitsausnahme (AustrianLawLean.UGB.RechnungslegungBegriffe.wesentlich [.nein, .nein] .nein) = .entbehrlich := by decide

/-- Ist ein einzelner Betrag wesentlich, gilt die Vorschrift auch bei offener Wertung der übrigen: Feststehend schlägt offen. -/
theorem wesent_einzeln_schlaegt_offen :
    wesentlichkeitsausnahme (AustrianLawLean.UGB.RechnungslegungBegriffe.wesentlich [.ja, .offen] .offen) = .anzuwenden := by decide

/-! ## § 255: Zusammenfassung von Forderungen und Schulden -/

/-- Die Art eines Konzernbilanzpostens. `sonstiger` sind Posten, die § 255 Abs 1 nicht nennt (zum Beispiel Eigenkapital, Anlagevermögen, Umsatzerlöse). -/
inductive Postenart where
  | ausleihung
  | forderung
  | rueckstellung
  | verbindlichkeit
  /-- Entsprechende Rechnungsabgrenzungsposten (§ 255 Abs 1). -/
  | rechnungsabgrenzung
  | sonstiger
  deriving DecidableEq, Repr

/-- Nennt § 255 Abs 1 die Postenart? -/
def genanntInAbs1 : Postenart → Bool
  | .sonstiger => false
  | _ => true

/-- § 255 Abs 1 und 2 (Schuldenkonsolidierung): Ausleihungen und andere Forderungen, Rückstellungen und Verbindlichkeiten sowie Rechnungsabgrenzungsposten aus Beziehungen
    zwischen den einbezogenen Unternehmen sind wegzulassen; bei nicht wesentlichen Beträgen braucht das nicht zu geschehen. Postenarten, die Abs 1 nicht nennt, und Beziehungen
    zu nicht einbezogenen Unternehmen regelt die Vorschrift nicht.
    @key 10001702/p255/abs1 -/
def schuldenkonsolidierung (art : Postenart) (zwischenEinbezogenen : Bool) (wesentlich : Wertung) : Anwendung :=
  if genanntInAbs1 art && zwischenEinbezogenen then wesentlichkeitsausnahme wesentlich else .nichtEinschlaegig

theorem schulden_monoton (a : Postenart) (b : Bool) : Monoton (schuldenkonsolidierung a b) := by
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show schuldenkonsolidierung a b w = Anwendung.offen ∨ schuldenkonsolidierung a b w = schuldenkonsolidierung a b w'
  rcases h' with rfl | rfl
  · cases a <;> cases b <;> simp [schuldenkonsolidierung, genanntInAbs1, wesentlichkeitsausnahme]
  · exact Or.inr rfl

/-- Verbindlichkeiten zwischen einbezogenen Unternehmen sind wegzulassen, wenn sie wesentlich sind; nicht wesentliche brauchen es nicht. -/
theorem schulden_beidseitig :
    schuldenkonsolidierung .verbindlichkeit true .ja = .anzuwenden ∧ schuldenkonsolidierung .verbindlichkeit true .nein = .entbehrlich := by decide

/-- Alle fünf in Abs 1 genannten Postenarten werden gleich behandelt. -/
theorem schulden_alle_genannten (w : Wertung) :
    schuldenkonsolidierung .ausleihung true w = schuldenkonsolidierung .forderung true w ∧
    schuldenkonsolidierung .forderung true w = schuldenkonsolidierung .rueckstellung true w ∧
    schuldenkonsolidierung .rueckstellung true w = schuldenkonsolidierung .verbindlichkeit true w ∧
    schuldenkonsolidierung .verbindlichkeit true w = schuldenkonsolidierung .rechnungsabgrenzung true w := by
  simp [schuldenkonsolidierung, genanntInAbs1]

/-- Ein Posten, den Abs 1 nicht nennt, oder eine Beziehung zu einem nicht einbezogenen Unternehmen ist nicht erfasst (nicht „nicht wegzulassen“). -/
theorem schulden_nicht_erfasst (w : Wertung) :
    schuldenkonsolidierung .sonstiger true w = .nichtEinschlaegig ∧ schuldenkonsolidierung .forderung false w = .nichtEinschlaegig := by
  simp [schuldenkonsolidierung, genanntInAbs1]

/-! ## § 256: Zwischenergebnisse -/

/-- § 256 Abs 1 und 2: Vermögensgegenstände, die ganz oder teilweise auf Lieferungen oder Leistungen zwischen einbezogenen Unternehmen beruhen, sind in der Konzernbilanz so anzusetzen,
    als bildeten die einbezogenen Unternehmen auch rechtlich ein einziges Unternehmen; bei nicht wesentlicher Behandlung der Zwischenergebnisse braucht Abs 1 nicht angewendet zu werden.
    Der Betrag nach der Fiktion der Einheit ist eine Eingabe des Konzernabschlusses; der Text nennt keine Rechenregel.
    @key 10001702/p256/abs1 -/
def zwischenergebnis (beruhtAufLieferungZwischenEinbezogenen : Bool) (wesentlich : Wertung) : Anwendung :=
  if beruhtAufLieferungZwischenEinbezogenen then wesentlichkeitsausnahme wesentlich else .nichtEinschlaegig

theorem zwischen_monoton (b : Bool) : Monoton (zwischenergebnis b) := by
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show zwischenergebnis b w = Anwendung.offen ∨ zwischenergebnis b w = zwischenergebnis b w'
  rcases h' with rfl | rfl
  · cases b <;> simp [zwischenergebnis, wesentlichkeitsausnahme]
  · exact Or.inr rfl

theorem zwischen_beidseitig :
    zwischenergebnis true .ja = .anzuwenden ∧ zwischenergebnis true .nein = .entbehrlich ∧ zwischenergebnis false .ja = .nichtEinschlaegig := by decide

/-! ## § 257: Aufwands- und Ertragskonsolidierung -/

/-- Die Art des Ertrags aus Lieferungen und Leistungen zwischen einbezogenen Unternehmen. -/
inductive Ertragsart where
  /-- Z 1: Umsatzerlöse. -/
  | umsatzerloese
  /-- Z 2: andere Erträge aus Lieferungen und Leistungen. -/
  | andereErtraege
  deriving DecidableEq, Repr

/-- § 257 Abs 1 und 2: In der Konzern-Gewinn- und Verlustrechnung sind Erlöse und Erträge aus Lieferungen und Leistungen zwischen einbezogenen Unternehmen mit den auf sie entfallenden
    Aufwendungen zu verrechnen; Umsatzerlöse nur, soweit sie nicht als Erhöhung des Bestands an fertigen und unfertigen Erzeugnissen oder als andere aktivierte Eigenleistungen auszuweisen sind (Z 1),
    andere Erträge nur, soweit sie nicht als andere aktivierte Eigenleistungen auszuweisen sind (Z 2). Bei nicht wesentlichen Beträgen entfällt das Weglassen. „Soweit“ ist als Teilbetrag
    zu verstehen: Der Aufrufer teilt die Beträge vorher auf.
    @key 10001702/p257/abs1/satz1, 10001702/p257/abs1/z1, 10001702/p257/abs1/z2 -/
def verrechnung (art : Ertragsart) (zwischenEinbezogenen alsBestandserhoehung alsAktivierteEigenleistung : Bool) (wesentlich : Wertung) : Anwendung :=
  let ausgewiesenAndersWo :=
    match art with
    | .umsatzerloese => alsBestandserhoehung || alsAktivierteEigenleistung
    | .andereErtraege => alsAktivierteEigenleistung
  if zwischenEinbezogenen && !ausgewiesenAndersWo then wesentlichkeitsausnahme wesentlich else .nichtEinschlaegig

theorem ertrag_monoton (art : Ertragsart) (b1 b2 b3 : Bool) : Monoton (verrechnung art b1 b2 b3) := by
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show verrechnung art b1 b2 b3 w = Anwendung.offen ∨ verrechnung art b1 b2 b3 w = verrechnung art b1 b2 b3 w'
  rcases h' with rfl | rfl
  · cases art <;> cases b1 <;> cases b2 <;> cases b3 <;> simp [verrechnung, wesentlichkeitsausnahme]
  · exact Or.inr rfl

/-- Der Bestandserhöhung nimmt nur Umsatzerlöse aus der Verrechnung (Z 1), nicht andere Erträge (Z 2). -/
theorem ertrag_bestandserhoehung_nur_umsatz :
    verrechnung .umsatzerloese true true false .ja = .nichtEinschlaegig ∧ verrechnung .andereErtraege true true false .ja = .anzuwenden := by decide

/-- Aktivierte Eigenleistungen sind in beiden Ziffern ausgenommen. -/
theorem ertrag_aktivierte_eigenleistung :
    verrechnung .umsatzerloese true false true .ja = .nichtEinschlaegig ∧ verrechnung .andereErtraege true false true .ja = .nichtEinschlaegig := by decide

theorem ertrag_ohne_ausnahme :
    verrechnung .umsatzerloese true false false .ja = .anzuwenden ∧ verrechnung .umsatzerloese true false false .nein = .entbehrlich ∧
    verrechnung .umsatzerloese false false false .ja = .nichtEinschlaegig := by decide

/-! ## § 258: Steuerabgrenzung -/

/-- Die Lage der Steuer aus den berücksichtigten Differenzen insgesamt (§ 258 Satz 1: „insgesamt ergebende Steuerbelastung“ oder „Steuerentlastung“). -/
inductive Steuerlage where
  | belastung
  | entlastung
  | keine
  deriving DecidableEq, Repr

/-- Die Steuerlage aus dem Gesamtbetrag der Steuerbe- (positiv) oder -entlastung (negativ), in Cent. -/
def steuerlage (gesamt : Int) : Steuerlage :=
  if gesamt = 0 then .keine else if 0 < gesamt then .belastung else .entlastung

/-- Der Ansatz in der Konzernbilanz. -/
inductive KonzernAnsatz where
  /-- Rückstellung für passive latente Steuern (Satz 1). -/
  | passivPflicht
  /-- Aktive latente Steuern (Satz 1). -/
  | aktivPflicht
  /-- Nichts anzusetzen: keine Differenz in der Höhe, oder die Differenzen bleiben unberücksichtigt (Satz 2, 3 und 5). -/
  | keinAnsatz
  /-- Die Differenzen bauen sich voraussichtlich nicht ab: Satz 1 greift nicht, der Text regelt es hier nicht. -/
  | nichtGeregelt
  /-- Die Steuerabgrenzung ist nicht wesentlich und braucht nicht vorgenommen zu werden (Satz 7). -/
  | entbehrlich
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar KonzernAnsatz := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach KonzernAnsatz.offen

/-- § 258 Satz 2, 3 und 5: Ob eine Differenz berücksichtigt wird. Differenzen aus dem erstmaligen Ansatz eines nach § 254 Abs 3 verbleibenden Unterschiedsbetrags bleiben unberücksichtigt
    (Satz 2, feststehend); sonst nicht, wenn eine der Ausnahmen des § 198 Abs 10 Satz 3 greift (Satz 3 für Beteiligungen entspricht dort Z 3; Satz 5 erklärt Abs 10 für entsprechend anwendbar).
    `ja` heißt: berücksichtigt.
    @key 10001702/p258/t1/satz2, 10001702/p258/t1/satz3, 10001702/p258/t1/satz5 -/
def differenzBeruecksichtigt (erstansatzUnterschiedsbetrag : Bool) (a : AustrianLawLean.UGB.BilanzAnsatzInhalt.Ausnahme) : Wertung :=
  if erstansatzUnterschiedsbetrag then .nein else Wertung.nicht (AustrianLawLean.UGB.BilanzAnsatzInhalt.ausgenommen a)

/-- § 258 Satz 1 und 7: Der Ansatz aus der Steuerlage der berücksichtigten Differenzen, ob sie sich voraussichtlich abbauen, ob sie berücksichtigt werden und ob die Steuerabgrenzung wesentlich ist.
    Keine Differenz in der Höhe und unberücksichtigte Differenzen stehen fest vor den offenen Wertungen; ist offen, ob die Differenzen berücksichtigt werden, ist auch die Wesentlichkeit nicht entscheidend (`keinAnsatz` gegen `entbehrlich`).
    @key 10001702/p258/t1/satz1 -/
def konzernAnsatz (lage : Steuerlage) (abbau beruecksichtigt wesentlich : Wertung) : KonzernAnsatz :=
  match lage with
  | .keine => .keinAnsatz
  | l =>
    match beruecksichtigt with
    | .nein => .keinAnsatz
    | .offen => .offen
    | .ja =>
      match wesentlichkeitsausnahme wesentlich with
      | .entbehrlich => .entbehrlich
      | .offen => .offen
      | _ =>
        match abbau with
        | .ja => if l = .belastung then .passivPflicht else .aktivPflicht
        | .nein => .nichtGeregelt
        | .offen => .offen

private theorem latent_h1 (lage : Steuerlage) : ∀ a a' b c : Wertung, Wertung.Verfeinert a a' →
    konzernAnsatz lage a b c = KonzernAnsatz.offen ∨ konzernAnsatz lage a b c = konzernAnsatz lage a' b c := by
  intro a a' b c
  cases lage <;> cases a <;> cases a' <;> cases b <;> cases c <;> decide

private theorem latent_h2 (lage : Steuerlage) : ∀ a b b' c : Wertung, Wertung.Verfeinert b b' →
    konzernAnsatz lage a b c = KonzernAnsatz.offen ∨ konzernAnsatz lage a b c = konzernAnsatz lage a b' c := by
  intro a b b' c
  cases lage <;> cases a <;> cases b <;> cases b' <;> cases c <;> decide

private theorem latent_h3 (lage : Steuerlage) : ∀ a b c c' : Wertung, Wertung.Verfeinert c c' →
    konzernAnsatz lage a b c = KonzernAnsatz.offen ∨ konzernAnsatz lage a b c = konzernAnsatz lage a b c' := by
  intro a b c c'
  cases lage <;> cases a <;> cases b <;> cases c <;> cases c' <;> decide

/-- **Satz (Monotonie):** Die Ansatzentscheidung ist monoton in den drei Wertungen. -/
theorem latent_monoton (lage : Steuerlage) :
    Monoton (fun t : Wertung × Wertung × Wertung => konzernAnsatz lage t.1 t.2.1 t.2.2) := by
  intro ⟨a, b, c⟩ ⟨a', b', c'⟩ ⟨ha, hb, hc⟩
  exact flach_monoton3 KonzernAnsatz.offen (konzernAnsatz lage) (latent_h1 lage) (latent_h2 lage) (latent_h3 lage) a a' b b' c c' ha hb hc

/-- Eine Steuerbelastung aus berücksichtigten, sich abbauenden und wesentlichen Differenzen ist als Rückstellung für passive latente Steuern, eine Entlastung als aktive latente Steuern anzusetzen. -/
theorem latent_belastung_entlastung :
    konzernAnsatz .belastung .ja .ja .ja = .passivPflicht ∧ konzernAnsatz .entlastung .ja .ja .ja = .aktivPflicht := by decide

/-- Keine Differenz in der Höhe: nichts anzusetzen, auch bei offenen Wertungen. -/
theorem latent_keine_differenz (a b c : Wertung) : konzernAnsatz .keine a b c = .keinAnsatz := by
  simp [konzernAnsatz]

/-- Unberücksichtigte Differenzen (Satz 2, 3, 5): nichts anzusetzen, auch wenn die übrigen Wertungen offen sind. -/
theorem latent_unberuecksichtigt (l : Steuerlage) (h : l ≠ .keine) (a c : Wertung) : konzernAnsatz l a .nein c = .keinAnsatz := by
  cases l <;> simp_all [konzernAnsatz]

/-- Bauen sich die Differenzen nicht ab, regelt Satz 1 nichts: nicht „kein Ansatz“, sondern `nichtGeregelt`. -/
theorem latent_kein_abbau :
    konzernAnsatz .belastung .nein .ja .ja = .nichtGeregelt := by decide

/-- Unwesentlich: entbehrlich (Satz 7). Wesentlichkeit offen: offen. Ist zugleich offen, ob die Differenz berücksichtigt wird, ist auch das nicht entscheidend. -/
theorem latent_wesentlichkeit :
    konzernAnsatz .belastung .ja .ja .nein = .entbehrlich ∧ konzernAnsatz .belastung .ja .ja .offen = .offen ∧
    konzernAnsatz .belastung .ja .offen .nein = .offen := by decide

/-- Der Erstansatz eines verbleibenden Unterschiedsbetrags bleibt unberücksichtigt, auch bei sonst offener Lage (Satz 2). -/
theorem latent_erstansatz_unterschiedsbetrag (a : AustrianLawLean.UGB.BilanzAnsatzInhalt.Ausnahme) :
    differenzBeruecksichtigt true a = .nein := by
  simp [differenzBeruecksichtigt]

/-- Die Tatsachen der Ausnahme für Beteiligungen (Satz 3, entspricht § 198 Abs 10 Satz 3 Z 3): ohne die anderen Ausnahmen. -/
def ausnahmeBeteiligung (mutterKannSteuern : Bool) (loestSichNichtAuf : Wertung) : AustrianLawLean.UGB.BilanzAnsatzInhalt.Ausnahme :=
  { erstansatzGeschaeftswert := false, keineUmgruendungOderUebernahme := false, beeinflusstErgebnis := false,
    erstansatzVermoegenswertOderSchuld := false, anteileVerbundene := true, mutterKannSteuern := mutterKannSteuern,
    loestSichNichtAuf := loestSichNichtAuf, mindestbesteuerungsgesetz := false, auslaendischesMindestbesteuerungsgesetz := false }

/-- Die Ausnahme für Beteiligungen (Satz 3): Kann das Mutterunternehmen den Verlauf steuern und löst sich die Differenz wahrscheinlich nicht auf, bleibt sie unberücksichtigt;
    ist die Wahrscheinlichkeit offen, ist es die Berücksichtigung auch; kann es nicht steuern, bleibt die Differenz berücksichtigt. -/
theorem latent_beteiligung_satz3 :
    differenzBeruecksichtigt false (ausnahmeBeteiligung true .ja) = .nein ∧
    differenzBeruecksichtigt false (ausnahmeBeteiligung true .offen) = .offen ∧
    differenzBeruecksichtigt false (ausnahmeBeteiligung true .nein) = .ja ∧
    differenzBeruecksichtigt false (ausnahmeBeteiligung false .ja) = .ja := by decide

/-- § 258 Satz 4: Eine Saldierung ist nicht vorzunehmen, soweit die Aufrechnung der tatsächlichen Steuererstattungsansprüche mit den tatsächlichen Steuerschulden rechtlich nicht möglich ist.
    Ist sie möglich, sagt Satz 4 nichts (die Saldierung folgt dann aus „insgesamt“ in Satz 1); der Ausgang ist deshalb `nichtGeregelt`, nicht „saldieren“.
    Es ist dieselbe Regel wie § 198 Abs 10 Satz 2.
    @key 10001702/p258/t1/satz4 -/
inductive Saldierung where
  | nichtVorzunehmen
  | nichtGeregelt
  deriving DecidableEq, Repr

def saldierung (aufrechnungRechtlichMoeglich : Bool) : Saldierung :=
  if AustrianLawLean.UGB.BilanzAnsatzInhalt.saldierungVerboten aufrechnungRechtlichMoeglich then .nichtVorzunehmen else .nichtGeregelt

theorem latent_saldierung :
    saldierung false = .nichtVorzunehmen ∧ saldierung true = .nichtGeregelt := by decide

/-! ## § 259: Anteile anderer Gesellschafter -/

/-- Ob der Betrag `anteil` dem Anteil der anderen Gesellschafter am Gesamtbetrag entspricht: Ihr Anteil ist der Rest zu den dem Mutterunternehmen oder einem einbezogenen Tochterunternehmen
    gehörenden `konzernPromille` (höchstens 1000), der Betrag in Cent. Exakte Kreuzmultiplikation, ohne Rundung (der Text nennt keine). -/
def anteilAndererKorrekt (anteil gesamt : Int) (konzernPromille : Nat) : Bool :=
  decide (anteil * 1000 = gesamt * ((1000 - konzernPromille : Nat) : Int))

/-- § 259 Abs 1: Der Ausgleichsposten für die Anteile der anderen Gesellschafter in Höhe ihres Anteils am nach § 254 Abs 1 ermittelten Eigenkapital (Ausweis unter „nicht beherrschende Anteile“
    innerhalb des Eigenkapitals). Das Eigenkapital ist eine Eingabe aus Paket 5.
    @key 10001702/p259/abs1 -/
def ausgleichspostenKorrekt (posten eigenkapital : Int) (konzernPromille : Nat) : Bool :=
  anteilAndererKorrekt posten eigenkapital konzernPromille

/-- § 259 Abs 2: Der im Jahresergebnis enthaltene, anderen Gesellschaftern zustehende Gewinn und der auf sie entfallende Verlust, gesondert nach dem Posten „Jahresüberschuß/Jahresfehlbetrag“
    auszuweisen. Der Anteil folgt denselben Anteilen am Kapital (Verlust als negativer Betrag).
    @key 10001702/p259/abs2 -/
def ergebnisanteilKorrekt (anteil jahresergebnis : Int) (konzernPromille : Nat) : Bool :=
  anteilAndererKorrekt anteil jahresergebnis konzernPromille

theorem ausgleich_beispiele :
    ausgleichspostenKorrekt 20 100 800 = true ∧ ausgleichspostenKorrekt 21 100 800 = false ∧ ausgleichspostenKorrekt 0 100 1000 = true := by decide

/-- Ein Verlust trifft die anderen Gesellschafter mit ihrem Anteil. -/
theorem ausgleich_verlust : ergebnisanteilKorrekt (-20) (-100) 800 = true := by decide

/-- Ein Tochterunternehmen im vollen Besitz des Konzerns hat keinen Ausgleichsposten für andere Gesellschafter. -/
theorem ausgleich_vollbesitz (eigenkapital : Int) : ausgleichspostenKorrekt 0 eigenkapital 1000 = true := by
  simp [ausgleichspostenKorrekt, anteilAndererKorrekt]

/-! ## § 260: Einheitliche Bewertung -/

/-- Die Behandlung eines Vermögensgegenstands oder einer Schuld, die in den Jahresabschlüssen nach anderen Methoden bewertet wurde als im Konzern. -/
inductive Neubewertung where
  /-- Die Bewertung entspricht den im Konzernabschluss angewandten Methoden: nichts zu tun. -/
  | keineAbweichung
  /-- Neu bewerten und mit den neuen Wertansätzen übernehmen (Abs 2 Satz 1). -/
  | neuBewerten
  /-- Wertansätze aufgrund von Sondervorschriften für Kreditinstitute oder Versicherungsunternehmen sind beizubehalten (Abs 2 Satz 2). -/
  | beibehalten
  /-- Die Auswirkungen sind nicht wesentlich: Die einheitliche Bewertung braucht nicht vorgenommen zu werden (Abs 2 Satz 3). -/
  | entbehrlich
  /-- Besondere Umstände: Ein Abweichen ist zulässig (Abs 2 Satz 4). -/
  | abweichungZulaessig
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Neubewertung := Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Neubewertung.offen

/-- § 260 Abs 1 Satz 1 und Abs 2 Satz 1 bis 4: Ob die abweichend bewerteten Vermögensgegenstände und Schulden neu zu bewerten sind. Maßstab sind die auf den Konzernabschluss angewandten
    Methoden, das sind die des Jahresabschlusses des Mutterunternehmens und die dort im Konzernabschluss ausgeübten Wahlrechte, unabhängig von der Ausübung in den Jahresabschlüssen der
    Tochterunternehmen (`abweichend` ist die Abweichung von diesem Maßstab). Sondervorschriften für Kreditinstitute oder Versicherungsunternehmen schlagen alles andere
    (feststehend). Sind die Auswirkungen nicht wesentlich, ist die Neubewertung entbehrlich; sonst ist neu zu bewerten, außer besondere Umstände erlauben das Abweichen.
    @key 10001702/p260/abs1/satz1, 10001702/p260/abs2/satz1, 10001702/p260/abs2/satz2, 10001702/p260/abs2/satz3, 10001702/p260/abs2/satz4 -/
def neubewertung (abweichend sondervorschrift : Bool) (wesentlich besondereUmstaende : Wertung) : Neubewertung :=
  if !abweichend then .keineAbweichung
  else if sondervorschrift then .beibehalten
  else
    match wesentlich, besondereUmstaende with
    | .nein, _ => .entbehrlich
    | .ja, .ja => .abweichungZulaessig
    | .ja, .nein => .neuBewerten
    | _, _ => .offen

private theorem bewertung_h1 (b1 b2 : Bool) : ∀ a a' b : Wertung, Wertung.Verfeinert a a' →
    neubewertung b1 b2 a b = Neubewertung.offen ∨ neubewertung b1 b2 a b = neubewertung b1 b2 a' b := by
  intro a a' b
  cases b1 <;> cases b2 <;> cases a <;> cases a' <;> cases b <;> decide

private theorem bewertung_h2 (b1 b2 : Bool) : ∀ a b b' : Wertung, Wertung.Verfeinert b b' →
    neubewertung b1 b2 a b = Neubewertung.offen ∨ neubewertung b1 b2 a b = neubewertung b1 b2 a b' := by
  intro a b b'
  cases b1 <;> cases b2 <;> cases a <;> cases b <;> cases b' <;> decide

/-- **Satz (Monotonie):** Die Neubewertung ist monoton in Wesentlichkeit und besonderen Umständen. -/
theorem bewertung_monoton (b1 b2 : Bool) :
    Monoton (fun t : Wertung × Wertung => neubewertung b1 b2 t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  exact flach_monoton2 Neubewertung.offen (neubewertung b1 b2) (bewertung_h1 b1 b2) (bewertung_h2 b1 b2) a a' b b' ha hb

theorem bewertung_ausgaenge :
    neubewertung false false .ja .nein = .keineAbweichung ∧ neubewertung true false .ja .nein = .neuBewerten ∧
    neubewertung true true .ja .nein = .beibehalten ∧ neubewertung true false .nein .nein = .entbehrlich ∧
    neubewertung true false .ja .ja = .abweichungZulaessig ∧ neubewertung true false .ja .offen = .offen := by decide

/-- Die Sondervorschrift schlägt die offenen Wertungen: Beibehalten, auch wenn Wesentlichkeit und besondere Umstände offen sind. -/
theorem bewertung_sondervorschrift_schlaegt_offen :
    neubewertung true true .offen .offen = .beibehalten := by decide

/-- Unwesentliche Auswirkungen: entbehrlich, auch bei offenen besonderen Umständen. -/
theorem bewertung_unwesentlich_schlaegt_offen :
    neubewertung true false .nein .offen = .entbehrlich := by decide

/-- Eine Angabe im Konzernanhang zu § 260. -/
inductive Anhangangabe where
  /-- Die Abweichung angeben. -/
  | abweichungAngeben
  /-- Die Abweichung begründen. -/
  | abweichungBegruenden
  /-- Auf die Anwendung der Ausnahme für Kreditinstitute oder Versicherungsunternehmen hinweisen. -/
  | hinweisAufAusnahme
  /-- Den Einfluss auf die Vermögens-, Finanz- und Ertragslage des Konzerns darlegen. -/
  | einflussDarlegen
  deriving DecidableEq, Repr

/-- § 260 Abs 1 Satz 2, Abs 2 Satz 2 und 4: Die Angaben im Konzernanhang. Abweichungen von den im Jahresabschluss des Mutterunternehmens angewandten Methoden sind anzugeben und zu begründen
    (Abs 1 Satz 2); auf die Ausnahme für Kreditinstitute und Versicherungsunternehmen ist hinzuweisen (Abs 2 Satz 2); beim Abweichen wegen besonderer Umstände sind Abweichung, Begründung und Einfluss anzugeben
    (Abs 2 Satz 4).
    @key 10001702/p260/abs1/satz2 -/
def anhangangaben (abweichungVonMutterMethoden : Bool) : Neubewertung → List Anhangangabe
  | .beibehalten => [.hinweisAufAusnahme] ++ (if abweichungVonMutterMethoden then [.abweichungAngeben, .abweichungBegruenden] else [])
  | .abweichungZulaessig => [.abweichungAngeben, .abweichungBegruenden, .einflussDarlegen]
  | _ => if abweichungVonMutterMethoden then [.abweichungAngeben, .abweichungBegruenden] else []

theorem bewertung_anhang :
    anhangangaben true .abweichungZulaessig = [.abweichungAngeben, .abweichungBegruenden, .einflussDarlegen] ∧
    anhangangaben false .beibehalten = [.hinweisAufAusnahme] ∧ anhangangaben false .neuBewerten = [] ∧
    anhangangaben true .neuBewerten = [.abweichungAngeben, .abweichungBegruenden] := by decide

/-! ## § 261: Behandlung des Unterschiedsbetrags -/

/-- Die Art des Unterschiedsbetrags nach § 254 Abs 3 in der Konzernbilanz: Auf der Aktivseite (Geschäfts(Firmen)wert, positiver Betrag), auf der Passivseite (negativer Betrag)
    oder keiner. Die Entstehung des Betrags ist Gegenstand von § 254 Abs 3 (Paket 5). -/
inductive UnterschiedsbetragArt where
  | geschaeftswert
  | passivposten
  | keiner
  deriving DecidableEq, Repr

/-- Die Art aus dem Vorzeichen des Betrags (positiv: Aktivseite). -/
def unterschiedsbetragArt (betrag : Int) : UnterschiedsbetragArt :=
  if betrag = 0 then .keiner else if 0 < betrag then .geschaeftswert else .passivposten

/-- § 261 Abs 1: Die Abschreibung eines nach § 254 Abs 3 auszuweisenden Geschäfts(Firmen)werts richtet sich nach § 203 Abs 5: Die Jahre sind die voraussichtliche Nutzungsdauer, bei nicht
    verlässlich schätzbarer Nutzungsdauer zehn (`none`, wenn die Schätzbarkeit offen ist). Für andere Arten sagt Abs 1 nichts (`none`).
    @key 10001702/p261/abs1 -/
def abschreibungsjahreKonzern (art : UnterschiedsbetragArt) (nutzungsdauerVerlaesslichSchaetzbar : Wertung) (geschaetzteJahre : Nat) : Option Nat :=
  match art with
  | .geschaeftswert => AustrianLawLean.UGB.AnlagevermoegenWertansaetze.abschreibungsjahre nutzungsdauerVerlaesslichSchaetzbar geschaetzteJahre
  | _ => none

/-- § 261 Abs 2: Ein auf der Passivseite auszuweisender Unterschiedsbetrag darf ergebniswirksam aufgelöst werden, soweit eine zum Zeitpunkt des Erwerbs erwartete ungünstige Entwicklung der Ertragslage
    eingetreten ist oder erwartete Aufwendungen zu berücksichtigen sind (Z 1, Wertung) oder am Abschlussstichtag feststeht, dass er einem verwirklichten Gewinn entspricht (Z 2, Wertung).
    Die Voraussetzung ist notwendig (Befugnis); ein aktivischer Unterschiedsbetrag fällt nicht darunter.
    @key 10001702/p261/abs2/satz1, 10001702/p261/abs2/z1, 10001702/p261/abs2/z2 -/
def aufloesung (art : UnterschiedsbetragArt) (z1 z2 : Wertung) : Befugnis :=
  if art = .passivposten then befugnis (Wertung.oder z1 z2) else .ausgeschlossen

private theorem unterschied_h1 (art : UnterschiedsbetragArt) : ∀ a a' b : Wertung, Wertung.Verfeinert a a' →
    aufloesung art a b = Befugnis.offen ∨ aufloesung art a b = aufloesung art a' b := by
  intro a a' b
  cases art <;> cases a <;> cases a' <;> cases b <;> decide

private theorem unterschied_h2 (art : UnterschiedsbetragArt) : ∀ a b b' : Wertung, Wertung.Verfeinert b b' →
    aufloesung art a b = Befugnis.offen ∨ aufloesung art a b = aufloesung art a b' := by
  intro a b b'
  cases art <;> cases a <;> cases b <;> cases b' <;> decide

/-- **Satz (Monotonie):** Die Befugnis zur Auflösung ist monoton in den beiden Wertungen. -/
theorem unterschied_monoton (art : UnterschiedsbetragArt) :
    Monoton (fun t : Wertung × Wertung => aufloesung art t.1 t.2) := by
  intro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  exact flach_monoton2 Befugnis.offen (aufloesung art) (unterschied_h1 art) (unterschied_h2 art) a a' b b' ha hb

theorem unterschied_art :
    unterschiedsbetragArt 100 = .geschaeftswert ∧ unterschiedsbetragArt (-100) = .passivposten ∧ unterschiedsbetragArt 0 = .keiner ∧
    unterschiedsbetragArt 1 = .geschaeftswert ∧ unterschiedsbetragArt (-1) = .passivposten := by decide

theorem unterschied_aufloesung_beidseitig :
    aufloesung .passivposten .ja .nein = .besteht ∧ aufloesung .passivposten .nein .ja = .besteht ∧
    aufloesung .passivposten .nein .nein = .ausgeschlossen ∧ aufloesung .passivposten .nein .offen = .offen ∧
    aufloesung .geschaeftswert .ja .ja = .ausgeschlossen := by decide

/-- Ein bejahtes Merkmal schlägt das offene andere: Z 1 erfüllt, Z 2 offen: die Befugnis besteht. -/
theorem unterschied_ein_merkmal_genuegt : aufloesung .passivposten .ja .offen = .besteht := by decide

theorem unterschied_abschreibung :
    abschreibungsjahreKonzern .geschaeftswert .ja 7 = some 7 ∧ abschreibungsjahreKonzern .geschaeftswert .nein 7 = some 10 ∧
    abschreibungsjahreKonzern .geschaeftswert .offen 7 = none ∧ abschreibungsjahreKonzern .passivposten .ja 7 = none := by decide


/-- Ergänzende Beispiele aus dem Mutationstest: Steuerlage und Unterschiedsbetrag bei Beträgen nahe null, die Anhangangaben beim Beibehalten mit Abweichung und die Tatsachen der Ausnahme für Beteiligungen. -/
theorem konsolidierung_mutationstest :
    steuerlage 0 = .keine ∧ steuerlage 1 = .belastung ∧ steuerlage 2 = .belastung ∧ steuerlage (-1) = .entlastung ∧
    unterschiedsbetragArt 1 = .geschaeftswert ∧ unterschiedsbetragArt (-1) = .passivposten ∧
    anhangangaben true .beibehalten = [.hinweisAufAusnahme, .abweichungAngeben, .abweichungBegruenden] ∧
    (ausnahmeBeteiligung true .ja).erstansatzGeschaeftswert = false ∧ (ausnahmeBeteiligung true .ja).keineUmgruendungOderUebernahme = false ∧
    (ausnahmeBeteiligung true .ja).beeinflusstErgebnis = false ∧ (ausnahmeBeteiligung true .ja).erstansatzVermoegenswertOderSchuld = false ∧
    (ausnahmeBeteiligung true .ja).anteileVerbundene = true ∧ (ausnahmeBeteiligung true .ja).mindestbesteuerungsgesetz = false ∧
    (ausnahmeBeteiligung true .ja).auslaendischesMindestbesteuerungsgesetz = false := by decide

end AustrianLawLean.UGB.KonsolidierungZusammenfassung
