import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Akteneinsicht

/-!
# Amtsvermerk, Protokoll sowie Ton- und Bildaufnahme (§§ 95, 96, 97 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 95 (`NOR40050554`), § 96 (`NOR40217879`), § 97 (`NOR40105984`).
Die Veröffentlichungsbeschränkung, auf die § 96 Abs 5 verweist (§ 54), steht in `StPO.Akteneinsicht`.

Das Modul rechnet, **was einem Amtsvermerk fehlt** (§ 95), **was einem Protokoll fehlt und wie es erstellt, durchgesehen, unterschrieben und abgelegt wird** (§ 96: Inhalt, Form, wörtliche oder erzählungsweise Wiedergabe, Nachtrag, Stellungnahme, Abschrift) und **wann eine Ton- oder Bildaufnahme zulässig ist und was an die Stelle des Protokolls tritt** (§ 97: Zeugenwiderspruch, schriftliche Zusammenfassung).

* **§ 95 StPO:**
  * § 95 Satz 1: „Vorbringen von Personen und andere bedeutsame Vorgänge sind derart schriftlich festzuhalten, dass ihr wesentlicher Inhalt nachvollzogen werden kann.“
  * § 95 Satz 2: „Ein solcher Amtsvermerk ist jedenfalls vom aufnehmenden Organ und allenfalls von anderen Personen zu unterfertigen.“
* **§ 96 StPO:**
  * § 96 Abs 1 Satz 1: „Die Aufnahme von Beweisen ist in einem Protokoll zu dokumentieren, welches insbesondere zu enthalten hat:“
  * § 96 Abs 1 Z 1: „die Bezeichnung der Behörde und der an der Amtshandlung beteiligten Personen,“
  * § 96 Abs 1 Z 2: „Ort, Zeit und Gegenstand der Amtshandlung,“
  * § 96 Abs 1 Z 3: „den Inhalt von Aussagen,“
  * § 96 Abs 1 Z 4: „andere wesentliche Vorgänge während der Amtshandlung,“
  * § 96 Abs 1 Z 5: „allenfalls gestellte Anträge,“
  * § 96 Abs 1 Z 6 Satz 1: „die Unterschriften der vernommenen Personen.“
  * § 96 Abs 1 Z 6 Satz 2: „Wird eine Unterschrift verweigert oder unterbleibt sie aus anderen Gründen, so sind die hiefür maßgebenden Umstände im Protokoll zu vermerken.“
  * § 96 Abs 2 Satz 1: „Das Protokoll ist vom Leiter der Amtshandlung oder von einer anderen geeigneten Person als Schriftführer zu erstellen.“
  * § 96 Abs 2 Satz 2: „Es ist in Vollschrift abzufassen.“
  * § 96 Abs 2 Satz 3: „Sofern es diktiert wird, hat dies für die Anwesenden hörbar zu geschehen.“
  * § 96 Abs 2 Satz 4: „Es ist aber zulässig, vorläufig Kurzschrift zu verwenden oder das Diktat mit einem technischen Hilfsmittel aufzunehmen.“
  * § 96 Abs 2 Satz 5: „Eine solche Vorgangsweise und ein allenfalls verkündeter Beschluss sind jedenfalls sogleich in Vollschrift festzuhalten.“
  * § 96 Abs 2 Satz 6: „Kurzschrift und Tonaufnahme sind unverzüglich in Vollschrift zu übertragen, die Tonaufnahme ist überdies zuvor wiederzugeben, sofern dies einer der Beteiligten verlangt.“
  * § 96 Abs 3 Satz 1: „Soweit dies für die Beurteilung der Sache und der Ergebnisse der Amtshandlung erforderlich ist oder eine vernommene Person es verlangt, ist ihre Aussage im Protokoll wörtlich wieder zu geben; im Übrigen sind die Antworten ihrem wesentlichen Inhalt nach erzählungsweise festzuhalten.“
  * § 96 Abs 3 Satz 2: „Die gestellten Fragen sind nur soweit aufzunehmen, als dies für das Verständnis der Antwort erforderlich ist.“
  * § 96 Abs 4 Satz 1: „Das Protokoll ist der vernommenen Person zur Durchsicht mit der Information vorzulegen, dass sie berechtigt ist, Ergänzungen oder Berichtigungen zu verlangen.“
  * § 96 Abs 4 Satz 2: „Erhebliche Zusätze oder Einwendungen sind in einen Nachtrag aufzunehmen und gesondert zu unterfertigen.“
  * § 96 Abs 4 Satz 3: „Sofern dies abgelehnt wird, hat die vernommene Person das Recht, dem Protokoll eine Stellungnahme beizufügen.“
  * § 96 Abs 4 Satz 4: „Im Übrigen darf in dem einmal Niedergeschriebenen nichts Erhebliches ausgelöscht, zugesetzt oder verändert werden.“
  * § 96 Abs 4 Satz 5: „Durchgestrichene Stellen sollen noch lesbar bleiben.“
  * § 96 Abs 4 Satz 6: „Das Protokoll ist von der vernommenen Person auf jeder Seite und am Ende vom Leiter der Amtshandlung, vom Schriftführer und den übrigen Beteiligten zu unterschreiben.“
  * § 96 Abs 5 Satz 1: „Das Protokoll ist zum Akt zu nehmen.“
  * § 96 Abs 5 Satz 2: „Soweit die vernommene Person zur Akteneinsicht berechtigt ist, ist ihr auf Verlangen sogleich gebührenfrei eine Abschrift oder Kopie auszufolgen, sofern dem schutzwürdige Interessen des Verfahrens oder Dritter nicht entgegen stehen; § 54 ist anzuwenden.“
  * § 96 Abs 5 Satz 3: „Auf Kurzschriften und Tonaufnahmen (Abs. 2) ist § 271 Abs. 6 anzuwenden.“
* **§ 97 StPO:**
  * § 97 Abs 1 Satz 1: „Nach ausdrücklicher Information der vernommenen Person ist es zulässig, eine Tonaufnahme oder Ton- und Bildaufnahme einer Vernehmung anzufertigen, sofern diese zur Gänze aufgenommen wird.“
  * § 97 Abs 1 Satz 2: „Im Fall der Vernehmung eines Zeugen hat dies, unbeschadet besonderer gesetzlicher Bestimmungen (§§ 150, 165, 247a, 250 Abs. 3), zu unterbleiben, wenn und sobald der Zeuge der Aufnahme widerspricht.“
  * § 97 Abs 2 Satz 1: „Im Falle einer Aufnahme nach Abs. 1 kann an Stelle eines Protokolls eine schriftliche Zusammenfassung des Inhalts der Vernehmung erstellt werden, welche der Leiter der Amtshandlung unterfertigt und zum Akt nimmt.“
  * § 97 Abs 2 Satz 2: „Auf diese Zusammenfassung sind im Übrigen die Vorschriften der §§ 96 Abs. 1 und 3 und 271 Abs. 6 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 95: 0 Treffer, § 96: 6, § 97: 9; alle gespeichert). Nicht abgefragt: VwGH und VfGH. 0 Treffer zu § 95 heißt nur: Unter „StPO §95“ ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist nicht geprüft.
Gelesen und nicht übernommen: § 96 RS0127381 (Absehen von der Beiziehung eines Schriftführers im Schöffenverfahren: Hauptverhandlung, nicht Ermittlungsverfahren), RS0096422 (Grundsatz der materiellen Wahrheit, frühere Gliederung), RS0112416 (Dienstvergehen eines Untersuchungsrichters, frühere Gliederung), RS0072108 (Instruktionsgrundsatz im Verfahren nach dem Pressegesetz);
§ 97 RS0097503 (Beweisantrag in der Voruntersuchung), RS0097496, RS0097486, RS0097480 und RS0097488 (vorläufige Verwahrung und Anträge des Anklägers, Untersuchungsrichter und Ratskammer, frühere Gliederung), RS0097507 (Verteidiger als an der Sache Beteiligter, frühere Gliederung), RS0096139 (Untersuchungsrichter und Ratskammer, frühere Gliederung).

* **OGH RS0130728** (`ECLI:AT:OGH0002:2016:RS0130728`, Norm StPO § 97 Abs 2): »Der Inhalt einer Ton‑ und Bildaufnahme (hier: über die kontradiktorische Vernehmung der Zeugin) ist dem Obersten Gerichtshof nur insoweit zugänglich, als er im Hauptverhandlungsprotokoll, in einer schriftlichen Zusammenfassung nach § 97 Abs 2 StPO oder in einem Protokoll nach § 96 StPO Niederschlag findet. Es ist Sache der Beteiligten, hinsichtlich zuvor nicht protokollierter Details der technischen Aufnahme von ihrem Recht nach § 271 Abs 1 letzter Satz StPO Gebrauch zu machen.« Das Modell rechnet den Zugang als notwendige Bedingung (`oghZugangZumInhalt`).
* **OGH RS0129942** (`ECLI:AT:OGH0002:2015:RS0129942`, Norm StPO § 96 Abs 4 Satz 6): »Eine Protokollergänzung oder -berichtigung hat grundsätzlich durch den Leiter der jeweiligen Amtshandlung zu erfolgen, der mit seiner Unterschrift für die Richtigkeit des Protokolls verantwortlich zeichnet. Dem Schöffengericht kommt daher keine Kompetenz zu, Protokolle des Ermittlungsverfahrens zu berichtigen oder zu ergänzen.« Das Modell führt die Zuständigkeit zur Berichtigung (`berichtigungZustaendig`).

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Allenfalls von anderen Personen‘ (§ 95 Satz 2):** Der Text sagt nicht, wann andere Personen zu unterfertigen haben; das Modell rechnet nur die Unterschrift des aufnehmenden Organs (`vermerkMaengel`).
* **‚Allenfalls gestellte Anträge‘ (§ 96 Abs 1 Z 5):** Anträge sind nur zu protokollieren, wenn welche gestellt wurden (`Ermittlungsprotokollinhalt.antraegeGestellt`).
* **Unterschriften (§ 96 Abs 1 Z 6 und Abs 4 Satz 6):** Z 6 verlangt die Unterschriften der vernommenen Personen und den Vermerk der Umstände, wenn eine fehlt; Abs 4 Satz 6 verlangt zusätzlich die Unterschriften auf jeder Seite und am Ende. Das Modell zählt beide getrennt auf (`protokollMaengel`, `abschlussMaengel`).
* **‚Im Übrigen‘ (§ 96 Abs 3 Satz 1, Abs 4 Satz 4, § 97 Abs 2 Satz 2):** Es rechnet erst nach dem vorangehenden Satz bzw. Halbsatz: wörtlich nach der Erforderlichkeit oder dem Verlangen, erst dann erzählungsweise (`aussageWiedergabe`); die Unveränderlichkeit erst außerhalb des Nachtrags (`veraenderungDesNiedergeschriebenen`).
* **‚Sinngemäße‘ Zusammenfassung (§ 97 Abs 2 Satz 2):** Die Anwendung der §§ 96 Abs 1 und 3 und 271 Abs 6 ist angeordnet; für die übrigen Absätze des § 96 sagt der Text nichts (`aufZusammenfassungAnzuwenden`, `nichtGeregelt`).

## Befunde

* **Amtsvermerk und Protokoll (`amtsvermerk_beispiele`, `protokoll_abs1_beispiele`, `protokollerstellung_beispiele`, `protokollabschluss_beispiele`):** Jeder fehlende Bestandteil erscheint als eigener Mangel; eine Rechtsfolge nennen die §§ 95 und 96 nicht.
* **Wiedergabe und Abschrift (`aussage_abs3_beispiele`, `protokollabschrift_beispiele`):** Wörtlich nur, soweit erforderlich oder verlangt; Fragen nur soweit für das Verständnis nötig; die Abschrift gebührenfrei auf Verlangen, wenn die Person akteneinsichtsberechtigt ist und nichts entgegensteht.
* **Aufnahmen (`tonbildaufnahme_beispiele`, `vernehmungszusammenfassung_beispiele`):** Die Aufnahme ist nach ausdrücklicher Information zulässig, sofern sie zur Gänze erfolgt (ohne Information nicht geregelt, ohne vollständige Aufnahme ausgeschlossen); der Zeuge kann ihr widersprechen, außer eine Sonderbestimmung gilt; die Zusammenfassung tritt an die Stelle des Protokolls.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Gebührenhöhen werden nicht gerechnet.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-04.md`).

## Nicht modelliert

Der Verweis in § 96 Abs 5 Satz 3 auf § 271 Abs 6 ist gerechnet (für Kurzschriften und Tonaufnahmen gilt er, `paragraph271Abs6AufProtokollAnzuwenden`); den Inhalt des § 271 Abs 6 rechnet das Modul nicht, weil die Bestimmung (Protokoll der Hauptverhandlung) nicht zu diesem Paket gehört.

* @nicht-modelliert p96/abs4/satz5: Durchgestrichene Stellen „sollen“ noch lesbar bleiben: eine Sollvorschrift ohne Voraussetzung, Frist oder Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95, 96, 97 StPO, OGH RS0130728, RS0129942 | `amtsvermerk_beispiele`, `protokoll_abs1_beispiele`, `protokollerstellung_beispiele`, `aussage_abs3_beispiele`, `protokollabschluss_beispiele`, `abschrift_unterliegt_paragraph54`, `protokollabschrift_beispiele`, `tonbildaufnahme_beispiele`, `vernehmungszusammenfassung_beispiele`

namespace AustrianLawLean.StPO.Protokollierung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Akteneinsicht (veroeffentlichungUntersagt)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 95: Amtsvermerk -/

/-- Was einem Amtsvermerk nach § 95 fehlt, obwohl es ihm nicht fehlen dürfte. -/
inductive Vermerkmangel where
  | nichtSchriftlich
  | wesentlicherInhaltNichtNachvollziehbar
  | unterschriftDesAufnehmendenOrgansFehlt
  deriving DecidableEq, Repr

/-- Ein Amtsvermerk, wie er niedergeschrieben wurde (alles Tatsachen). -/
structure Amtsvermerkinhalt where
  schriftlich : Bool
  wesentlicherInhaltNachvollziehbar : Bool
  vomAufnehmendenOrganUnterfertigt : Bool
  deriving DecidableEq, Repr

/-- § 95: Vorbringen von Personen und andere bedeutsame Vorgänge sind „derart schriftlich festzuhalten, dass ihr wesentlicher Inhalt nachvollzogen werden kann“ (Satz 1); ein solcher Amtsvermerk ist „jedenfalls vom aufnehmenden Organ“ und allenfalls von anderen Personen zu unterfertigen (Satz 2).
    Die Funktion zählt auf, was fehlt; eine Rechtsfolge nennt § 95 nicht. Ist der Vermerk nicht schriftlich, steht nur dieser Mangel in der Liste (die Nachvollziehbarkeit ist dann gegenstandslos).
    Die weiteren Unterschriften („allenfalls von anderen Personen“) nennt der Text nicht als Pflicht; das Modell rechnet nur die Unterschrift des aufnehmenden Organs.
    * @key p95/t1/satz1
    * @key p95/t1/satz2 -/
def vermerkMaengel (v : Amtsvermerkinhalt) : List Vermerkmangel :=
  (if v.schriftlich then (if v.wesentlicherInhaltNachvollziehbar then [] else [.wesentlicherInhaltNichtNachvollziehbar]) else [.nichtSchriftlich]) ++
  (if v.vomAufnehmendenOrganUnterfertigt then [] else [.unterschriftDesAufnehmendenOrgansFehlt])

/-- Beispiele zu § 95: Ein vollständiger Vermerk hat keinen Mangel; jeder Mangel erscheint einzeln; ein nicht schriftlicher Vermerk hat nur diesen Mangel. -/
theorem amtsvermerk_beispiele :
    vermerkMaengel ⟨true, true, true⟩ = [] ∧ vermerkMaengel ⟨true, false, true⟩ = [.wesentlicherInhaltNichtNachvollziehbar] ∧
    vermerkMaengel ⟨true, true, false⟩ = [.unterschriftDesAufnehmendenOrgansFehlt] ∧ vermerkMaengel ⟨false, true, true⟩ = [.nichtSchriftlich] ∧
    vermerkMaengel ⟨false, false, false⟩ = [.nichtSchriftlich, .unterschriftDesAufnehmendenOrgansFehlt] := by
  decide

/-! ## § 96: Protokoll -/

/-- Was einem Protokoll nach § 96 Abs 1 fehlt. -/
inductive Protokollmangel where
  | beweisaufnahmeNichtProtokolliert
  | behoerdeOderBeteiligteNichtBezeichnet
  | ortZeitOderGegenstandFehlt
  | inhaltDerAussagenFehlt
  | andereWesentlicheVorgaengeFehlen
  | gestellteAntraegeFehlen
  | unterschriftenDerVernommenenFehlen
  | umstaendeDerFehlendenUnterschriftNichtVermerkt
  deriving DecidableEq, Repr

/-- Ein Protokoll, wie es erstellt wurde (alles Tatsachen). `antraegeGestellt` sagt, ob Anträge gestellt wurden (Z 5 verlangt sie nur „allenfalls“); `unterschriftFehlt` sagt, ob die Unterschrift einer vernommenen Person fehlt. -/
structure Ermittlungsprotokollinhalt where
  beweisaufnahmeProtokolliert : Bool
  bezeichnetBehoerdeUndBeteiligte : Bool
  nenntOrtZeitUndGegenstand : Bool
  enthaeltInhaltDerAussagen : Bool
  enthaeltAndereWesentlicheVorgaenge : Bool
  antraegeGestellt : Bool
  enthaeltGestellteAntraege : Bool
  unterschriftFehlt : Bool
  umstaendeDerFehlendenUnterschriftVermerkt : Bool
  deriving DecidableEq, Repr

/-- Hilfsfunktion: ein Protokollmangel, wenn die Anforderung nicht erfüllt ist. -/
def protokollFehltWenn (erfuellt : Bool) (m : Protokollmangel) : List Protokollmangel := if erfuellt then [] else [m]

/-- § 96 Abs 1: Die Aufnahme von Beweisen ist in einem Protokoll zu dokumentieren (Satz 1), das insbesondere enthalten muss: die Bezeichnung der Behörde und der beteiligten Personen (Z 1), Ort, Zeit und Gegenstand (Z 2), den Inhalt von Aussagen (Z 3),
    andere wesentliche Vorgänge (Z 4), „allenfalls gestellte Anträge“ (Z 5) und die Unterschriften der vernommenen Personen (Z 6 Satz 1); wird eine Unterschrift verweigert oder unterbleibt sie aus anderen Gründen, sind die maßgebenden Umstände zu vermerken (Z 6 Satz 2).
    Die Funktion zählt auf, was fehlt; eine Rechtsfolge nennt § 96 nicht. Die Unterschriften der vernommenen Personen verlangt Z 6 Satz 1 stets; fehlt eine, ist zusätzlich der Umstand zu vermerken (Satz 2). Anträge sind nur zu protokollieren, wenn welche gestellt wurden.
    * @key p96/abs1/satz1
    * @key p96/abs1/z1
    * @key p96/abs1/z2
    * @key p96/abs1/z3
    * @key p96/abs1/z4
    * @key p96/abs1/z5
    * @key p96/abs1/z6/satz1
    * @key p96/abs1/z6/satz2 -/
def protokollMaengel (p : Ermittlungsprotokollinhalt) : List Protokollmangel :=
  protokollFehltWenn p.beweisaufnahmeProtokolliert .beweisaufnahmeNichtProtokolliert ++
  protokollFehltWenn p.bezeichnetBehoerdeUndBeteiligte .behoerdeOderBeteiligteNichtBezeichnet ++
  protokollFehltWenn p.nenntOrtZeitUndGegenstand .ortZeitOderGegenstandFehlt ++
  protokollFehltWenn p.enthaeltInhaltDerAussagen .inhaltDerAussagenFehlt ++
  protokollFehltWenn p.enthaeltAndereWesentlicheVorgaenge .andereWesentlicheVorgaengeFehlen ++
  (if p.antraegeGestellt then protokollFehltWenn p.enthaeltGestellteAntraege .gestellteAntraegeFehlen else []) ++
  (if p.unterschriftFehlt then [.unterschriftenDerVernommenenFehlen] ++ protokollFehltWenn p.umstaendeDerFehlendenUnterschriftVermerkt .umstaendeDerFehlendenUnterschriftNichtVermerkt else [])

/-- Beispiele zu Abs 1: Ein vollständiges Protokoll ohne Anträge und mit allen Unterschriften hat keinen Mangel; Anträge fehlen nur dann als Mangel, wenn welche gestellt wurden; fehlt eine Unterschrift, ist der Mangel gegeben und der Vermerk der Umstände Pflicht. -/
theorem protokoll_abs1_beispiele :
    protokollMaengel ⟨true, true, true, true, true, false, false, false, false⟩ = [] ∧
    protokollMaengel ⟨true, true, true, true, true, true, false, false, false⟩ = [.gestellteAntraegeFehlen] ∧
    protokollMaengel ⟨true, true, true, true, true, true, true, false, false⟩ = [] ∧
    protokollMaengel ⟨true, true, true, true, true, false, false, true, true⟩ = [.unterschriftenDerVernommenenFehlen] ∧
    protokollMaengel ⟨true, true, true, true, true, false, false, true, false⟩ = [.unterschriftenDerVernommenenFehlen, .umstaendeDerFehlendenUnterschriftNichtVermerkt] ∧
    protokollMaengel ⟨false, false, false, false, false, false, false, false, false⟩ =
      [.beweisaufnahmeNichtProtokolliert, .behoerdeOderBeteiligteNichtBezeichnet, .ortZeitOderGegenstandFehlt, .inhaltDerAussagenFehlt, .andereWesentlicheVorgaengeFehlen] := by
  decide

/-- Wer das Protokoll erstellt (Abs 2 Satz 1): der Leiter der Amtshandlung oder eine andere Person als Schriftführer. -/
inductive Protokollersteller where
  | leiterDerAmtshandlung
  | andereAlsSchriftfuehrer
  deriving DecidableEq, Repr

/-- § 96 Abs 2 Satz 1: Das Protokoll ist vom Leiter der Amtshandlung oder von einer anderen geeigneten Person als Schriftführer zu erstellen. Der Leiter ist stets Ersteller (`besteht`); eine andere Person nur, wenn sie geeignet ist (`ja`: `besteht`);
    ist sie es nicht, sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p96/abs2/satz1 -/
def erstellerZulaessig (e : Protokollersteller) (geeignet : Wertung) : Ausgang :=
  match e with
  | .leiterDerAmtshandlung => .besteht
  | .andereAlsSchriftfuehrer => vonWertungHinreichend geeignet

/-- Die Form der Aufzeichnung des Protokolls (Abs 2): in Vollschrift, in Kurzschrift oder als Tonaufnahme (Diktat mit einem technischen Hilfsmittel). -/
inductive Aufzeichnungsform where
  | vollschrift
  | kurzschrift
  | tonaufnahme
  deriving DecidableEq, Repr

/-- § 96 Abs 2 Satz 2 und 4: Das Protokoll ist in Vollschrift abzufassen (Satz 2); es ist aber zulässig, „vorläufig“ Kurzschrift zu verwenden oder das Diktat mit einem technischen Hilfsmittel aufzunehmen (Satz 4).
    Die Vollschrift ist stets zulässig (`besteht`); Kurzschrift und Tonaufnahme sind vorläufig ausdrücklich zulässig (`besteht`). Als endgültige Form nennt der Text keine Rechtsfolge: Satz 2 ist eine Ordnungsvorschrift („ist … abzufassen“), kein Ausschlussgrund; das Ergebnis ist `nichtGeregelt`, nicht `ausgeschlossen`.
    * @key p96/abs2/satz2
    * @key p96/abs2/satz4 -/
def aufzeichnungZulaessig (f : Aufzeichnungsform) (vorlaeufig : Bool) : Ausgang :=
  match f, vorlaeufig with
  | .vollschrift, _ => .besteht
  | _, true => .besteht
  | _, false => .nichtGeregelt

/-- Was bei der Erstellung des Protokolls nach Abs 2 Satz 3, 5 und 6 fehlt. -/
inductive Erstellungsmangel where
  | diktatNichtHoerbar
  | vorgangsweiseNichtSogleichInVollschrift
  | verkuendeterBeschlussNichtSogleichInVollschrift
  | nichtUnverzueglichInVollschriftUebertragen
  | tonaufnahmeNichtWiedergegeben
  deriving DecidableEq, Repr

/-- Die Erstellung des Protokolls, wie sie ablief (alles Tatsachen). `kurzschrift` sagt, ob Kurzschrift verwendet wurde, `tonaufnahme`, ob das Diktat aufgenommen wurde; beides sind vorläufige Formen (Satz 4), beide können zugleich vorliegen. -/
structure Protokollerstellung where
  diktiert : Bool
  diktatHoerbarFuerAnwesende : Bool
  kurzschrift : Bool
  vorgangsweiseSogleichInVollschrift : Bool
  beschlussVerkuendet : Bool
  beschlussSogleichInVollschrift : Bool
  unverzueglichInVollschriftUebertragen : Bool
  tonaufnahme : Bool
  wiedergabeVerlangt : Bool
  tonaufnahmeWiedergegeben : Bool
  deriving DecidableEq, Repr

/-- § 96 Abs 2 Satz 3, 5 und 6: Ein Diktat hat für die Anwesenden hörbar zu geschehen (Satz 3). Eine vorläufige Vorgangsweise (Kurzschrift, Tonaufnahme) und ein allenfalls verkündeter Beschluss sind „jedenfalls sogleich in Vollschrift festzuhalten“ (Satz 5).
    Kurzschrift und Tonaufnahme sind „unverzüglich in Vollschrift zu übertragen“, die Tonaufnahme ist überdies zuvor wiederzugeben, sofern dies einer der Beteiligten verlangt (Satz 6). Die Funktion zählt auf, was fehlt.
    * @key p96/abs2/satz3
    * @key p96/abs2/satz5
    * @key p96/abs2/satz6 -/
def erstellungsMaengel (e : Protokollerstellung) : List Erstellungsmangel :=
  (if e.diktiert && !e.diktatHoerbarFuerAnwesende then [.diktatNichtHoerbar] else []) ++
  (if (e.kurzschrift || e.tonaufnahme) && !e.vorgangsweiseSogleichInVollschrift then [.vorgangsweiseNichtSogleichInVollschrift] else []) ++
  (if e.beschlussVerkuendet && !e.beschlussSogleichInVollschrift then [.verkuendeterBeschlussNichtSogleichInVollschrift] else []) ++
  (if (e.kurzschrift || e.tonaufnahme) && !e.unverzueglichInVollschriftUebertragen then [.nichtUnverzueglichInVollschriftUebertragen] else []) ++
  (if e.tonaufnahme && e.wiedergabeVerlangt && !e.tonaufnahmeWiedergegeben then [.tonaufnahmeNichtWiedergegeben] else [])

/-- § 96 Abs 5 Satz 3: Auf Kurzschriften und Tonaufnahmen (Abs 2) ist „§ 271 Abs. 6 anzuwenden“: Für beide besteht die Anwendung (`besteht`); für die Vollschrift sagt der Satz nichts (`nichtGeregelt`).
    Den Inhalt des § 271 Abs 6 rechnet das Modul nicht (Protokoll der Hauptverhandlung, nicht in diesem Paket); gerechnet wird, für welche Aufzeichnungen der Verweis gilt, wie bei § 97 Abs 2 Satz 2 (`aufZusammenfassungAnzuwenden`, Vorschrift `paragraph271Abs6`).
    * @key p96/abs5/satz3 -/
def paragraph271Abs6AufProtokollAnzuwenden (f : Aufzeichnungsform) : Ausgang :=
  match f with
  | .kurzschrift | .tonaufnahme => .besteht
  | .vollschrift => .nichtGeregelt

/-- Beispiele zu Abs 2: Zulässige Ersteller und Formen (Kurzschrift und Tonaufnahme als endgültige Form: keine Rechtsfolge im Text, `nichtGeregelt`); Vollschrift ohne Besonderheiten hat keinen Mangel; ein nicht hörbares Diktat, eine nicht sogleich festgehaltene Vorgangsweise oder ein nicht festgehaltener Beschluss, die nicht unverzügliche Übertragung (bei Kurzschrift oder bei Tonaufnahme, auch wenn nur die Tonaufnahme verwendet wurde) und die nicht wiedergegebene Tonaufnahme
    sind je ein Mangel (die Wiedergabe nur auf Verlangen). -/
theorem protokollerstellung_beispiele :
    erstellerZulaessig .leiterDerAmtshandlung .nein = .besteht ∧ erstellerZulaessig .andereAlsSchriftfuehrer .ja = .besteht ∧
    erstellerZulaessig .andereAlsSchriftfuehrer .nein = .nichtGeregelt ∧ erstellerZulaessig .andereAlsSchriftfuehrer .offen = .offen ∧
    aufzeichnungZulaessig .vollschrift false = .besteht ∧ aufzeichnungZulaessig .kurzschrift true = .besteht ∧ aufzeichnungZulaessig .tonaufnahme true = .besteht ∧
    aufzeichnungZulaessig .kurzschrift false = .nichtGeregelt ∧ aufzeichnungZulaessig .tonaufnahme false = .nichtGeregelt ∧
    paragraph271Abs6AufProtokollAnzuwenden .kurzschrift = .besteht ∧ paragraph271Abs6AufProtokollAnzuwenden .tonaufnahme = .besteht ∧ paragraph271Abs6AufProtokollAnzuwenden .vollschrift = .nichtGeregelt ∧
    erstellungsMaengel ⟨false, false, false, false, false, false, false, false, false, false⟩ = [] ∧
    erstellungsMaengel ⟨true, false, false, false, false, false, false, false, false, false⟩ = [.diktatNichtHoerbar] ∧
    erstellungsMaengel ⟨true, true, true, true, true, true, true, true, true, true⟩ = [] ∧
    erstellungsMaengel ⟨false, false, true, false, false, false, false, false, false, false⟩ = [.vorgangsweiseNichtSogleichInVollschrift, .nichtUnverzueglichInVollschriftUebertragen] ∧
    erstellungsMaengel ⟨false, false, false, false, true, false, false, false, false, false⟩ = [.verkuendeterBeschlussNichtSogleichInVollschrift] ∧
    erstellungsMaengel ⟨false, false, true, true, false, false, true, true, true, false⟩ = [.tonaufnahmeNichtWiedergegeben] ∧
    erstellungsMaengel ⟨false, false, true, true, false, false, true, true, false, false⟩ = [] ∧
    erstellungsMaengel ⟨false, false, false, false, false, false, false, true, false, false⟩ = [.vorgangsweiseNichtSogleichInVollschrift, .nichtUnverzueglichInVollschriftUebertragen] ∧
    erstellungsMaengel ⟨false, false, false, true, false, false, true, true, false, false⟩ = [] ∧
    erstellungsMaengel ⟨false, false, false, true, false, false, false, true, false, false⟩ = [.nichtUnverzueglichInVollschriftUebertragen] ∧
    erstellungsMaengel ⟨false, false, true, true, false, false, false, false, false, false⟩ = [.nichtUnverzueglichInVollschriftUebertragen] := by
  decide

/-- Die Wiedergabe einer Aussage im Protokoll (Abs 3): wörtlich, erzählungsweise oder noch offen. -/
inductive Aussagewiedergabe where
  | woertlich
  | erzaehlungsweise
  | offen
  deriving DecidableEq, Repr

/-- § 96 Abs 3 Satz 1: Soweit dies für die Beurteilung der Sache und der Ergebnisse der Amtshandlung erforderlich ist oder eine vernommene Person es verlangt, ist ihre Aussage im Protokoll wörtlich wiederzugeben; „im Übrigen“ sind die Antworten ihrem wesentlichen Inhalt nach erzählungsweise festzuhalten.
    Verlangt die Person es, ist wörtlich wiederzugeben, gleichgültig, ob es erforderlich ist; sonst entscheidet die Erforderlichkeit (Wertung): `ja` wörtlich, `nein` erzählungsweise, `offen` offen.
    * @key p96/abs3/satz1 -/
def aussageWiedergabe (erforderlichFuerBeurteilung : Wertung) (personVerlangtWoertlich : Bool) : Aussagewiedergabe :=
  if personVerlangtWoertlich then .woertlich
  else match erforderlichFuerBeurteilung with
    | .ja => .woertlich
    | .nein => .erzaehlungsweise
    | .offen => .offen

/-- § 96 Abs 3 Satz 2: Die gestellten Fragen sind „nur soweit“ aufzunehmen, als dies für das Verständnis der Antwort erforderlich ist: Ist es nicht erforderlich, ist die Aufnahme `ausgeschlossen`; ist es erforderlich, entscheidet der Satz allein nichts (`nichtGeregelt`).
    * @key p96/abs3/satz2 -/
def frageAufzunehmen (fuerVerstaendnisDerAntwortErforderlich : Wertung) : Ausgang :=
  vonWertungNotwendig fuerVerstaendnisDerAntwortErforderlich

/-- Beispiele zu Abs 3: Erforderlich oder verlangt: wörtlich; sonst erzählungsweise; Fragen nur soweit erforderlich. -/
theorem aussage_abs3_beispiele :
    aussageWiedergabe .ja false = .woertlich ∧ aussageWiedergabe .nein true = .woertlich ∧ aussageWiedergabe .nein false = .erzaehlungsweise ∧
    aussageWiedergabe .offen false = .offen ∧ aussageWiedergabe .offen true = .woertlich ∧
    frageAufzunehmen .nein = .ausgeschlossen ∧ frageAufzunehmen .ja = .nichtGeregelt ∧ frageAufzunehmen .offen = .offen := by
  decide

/-- Was bei der Durchsicht, Unterfertigung und Ablage des Protokolls nach Abs 4 und 5 fehlt. -/
inductive Abschlussmangel where
  | nichtZurDurchsichtMitInformationVorgelegt
  | erheblicheEinwendungNichtInNachtragAufgenommen
  | nachtragNichtGesondertUnterfertigt
  | vernommeneNichtAufJederSeiteUnterschrieben
  | leiterAmEndeNichtUnterschrieben
  | schriftfuehrerAmEndeNichtUnterschrieben
  | uebrigeBeteiligteAmEndeNichtUnterschrieben
  | nichtZumAktGenommen
  deriving DecidableEq, Repr

/-- Der Abschluss des Protokolls, wie er ablief (alles Tatsachen). -/
structure Protokollabschluss where
  vorgelegtMitInformationUeberBerichtigungsrecht : Bool
  erheblicheZusaetzeOderEinwendungen : Bool
  inNachtragAufgenommen : Bool
  nachtragGesondertUnterfertigt : Bool
  vernommeneAufJederSeiteUnterschrieben : Bool
  leiterAmEndeUnterschrieben : Bool
  schriftfuehrerAmEndeUnterschrieben : Bool
  uebrigeBeteiligteAmEndeUnterschrieben : Bool
  zumAktGenommen : Bool
  deriving DecidableEq, Repr

/-- § 96 Abs 4 Satz 1, 2 und 6 und Abs 5 Satz 1: Das Protokoll ist der vernommenen Person „zur Durchsicht mit der Information“ vorzulegen, dass sie Ergänzungen oder Berichtigungen verlangen kann (Abs 4 Satz 1). Erhebliche Zusätze oder Einwendungen sind in einen Nachtrag aufzunehmen
    und gesondert zu unterfertigen (Satz 2). Das Protokoll ist von der vernommenen Person auf jeder Seite und am Ende vom Leiter, vom Schriftführer und den übrigen Beteiligten zu unterschreiben (Satz 6) und zum Akt zu nehmen (Abs 5 Satz 1).
    Die Funktion zählt auf, was fehlt. Ein Nachtrag ist nur nötig, wenn erhebliche Zusätze oder Einwendungen vorliegen.
    * @key p96/abs4/satz1
    * @key p96/abs4/satz2
    * @key p96/abs4/satz6
    * @key p96/abs5/satz1 -/
def abschlussMaengel (a : Protokollabschluss) : List Abschlussmangel :=
  (if a.vorgelegtMitInformationUeberBerichtigungsrecht then [] else [.nichtZurDurchsichtMitInformationVorgelegt]) ++
  (if a.erheblicheZusaetzeOderEinwendungen then
    (if a.inNachtragAufgenommen then (if a.nachtragGesondertUnterfertigt then [] else [.nachtragNichtGesondertUnterfertigt])
     else [.erheblicheEinwendungNichtInNachtragAufgenommen])
   else []) ++
  (if a.vernommeneAufJederSeiteUnterschrieben then [] else [.vernommeneNichtAufJederSeiteUnterschrieben]) ++
  (if a.leiterAmEndeUnterschrieben then [] else [.leiterAmEndeNichtUnterschrieben]) ++
  (if a.schriftfuehrerAmEndeUnterschrieben then [] else [.schriftfuehrerAmEndeNichtUnterschrieben]) ++
  (if a.uebrigeBeteiligteAmEndeUnterschrieben then [] else [.uebrigeBeteiligteAmEndeNichtUnterschrieben]) ++
  (if a.zumAktGenommen then [] else [.nichtZumAktGenommen])

/-- § 96 Abs 4 Satz 3: Wird die Aufnahme der Zusätze oder Einwendungen in den Nachtrag abgelehnt, hat die vernommene Person das Recht, dem Protokoll eine Stellungnahme beizufügen (`besteht`); ohne Ablehnung sagt der Satz nichts (`nichtGeregelt`).
    * @key p96/abs4/satz3 -/
def stellungnahmeRecht (aufnahmeInNachtragAbgelehnt : Bool) : Ausgang :=
  if aufnahmeInNachtragAbgelehnt then .besteht else .nichtGeregelt

/-- § 96 Abs 4 Satz 4: „Im Übrigen“ (soweit nicht ein Nachtrag nach Satz 2 aufgenommen wird) darf in dem einmal Niedergeschriebenen nichts Erhebliches ausgelöscht, zugesetzt oder verändert werden: Die erhebliche Veränderung ist `ausgeschlossen`;
    eine unerhebliche oder ein Nachtrag nach Satz 2 regelt der Satz nicht (`nichtGeregelt`, kein Umkehrschluss).
    * @key p96/abs4/satz4 -/
def veraenderungDesNiedergeschriebenen (alsNachtragNachSatz2Aufgenommen : Bool) (erheblich : Wertung) : Ausgang :=
  if alsNachtragNachSatz2Aufgenommen then .nichtGeregelt
  else match erheblich with
    | .ja => .ausgeschlossen
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Wer ein Protokoll ergänzt oder berichtigt: der Leiter der Amtshandlung, das erkennende Gericht (Schöffengericht) oder jemand anderer. -/
inductive Berichtigende where
  | leiterDerAmtshandlung
  | erkennendesGericht
  | andere
  deriving DecidableEq, Repr

/-- Die Zuständigkeit zur Ergänzung oder Berichtigung eines Protokolls des Ermittlungsverfahrens (RS0129942, zu § 96 Abs 4 Satz 6): Sie hat „grundsätzlich durch den Leiter der jeweiligen Amtshandlung zu erfolgen“, der mit seiner Unterschrift für die Richtigkeit verantwortlich zeichnet (`besteht`);
    dem Schöffengericht (dem erkennenden Gericht) kommt keine Kompetenz zu, Protokolle des Ermittlungsverfahrens zu berichtigen oder zu ergänzen (`ausgeschlossen`); für andere Personen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 96 Abs 4 Satz 6. -/
def berichtigungZustaendig (b : Berichtigende) : Ausgang :=
  match b with
  | .leiterDerAmtshandlung => .besteht
  | .erkennendesGericht => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Beispiele zu Abs 4: Ein vollständiger Abschluss hat keinen Mangel; ein Nachtrag ist nur bei erheblichen Einwendungen nötig und gesondert zu unterfertigen; jede fehlende Unterschrift ist ein eigener Mangel; die Stellungnahme steht nur bei abgelehnter Aufnahme zu; das einmal Niedergeschriebene ist nur im Erheblichen
    geschützt; die Berichtigung obliegt dem Leiter, nicht dem erkennenden Gericht (RS0129942). -/
theorem protokollabschluss_beispiele :
    abschlussMaengel ⟨true, false, false, false, true, true, true, true, true⟩ = [] ∧
    abschlussMaengel ⟨true, true, true, true, true, true, true, true, true⟩ = [] ∧
    abschlussMaengel ⟨true, true, false, false, true, true, true, true, true⟩ = [.erheblicheEinwendungNichtInNachtragAufgenommen] ∧
    abschlussMaengel ⟨true, true, true, false, true, true, true, true, true⟩ = [.nachtragNichtGesondertUnterfertigt] ∧
    abschlussMaengel ⟨true, false, true, false, true, true, true, true, true⟩ = [] ∧
    abschlussMaengel ⟨false, false, false, false, false, false, false, false, false⟩ =
      [.nichtZurDurchsichtMitInformationVorgelegt, .vernommeneNichtAufJederSeiteUnterschrieben, .leiterAmEndeNichtUnterschrieben, .schriftfuehrerAmEndeNichtUnterschrieben,
       .uebrigeBeteiligteAmEndeNichtUnterschrieben, .nichtZumAktGenommen] ∧
    stellungnahmeRecht true = .besteht ∧ stellungnahmeRecht false = .nichtGeregelt ∧
    veraenderungDesNiedergeschriebenen false .ja = .ausgeschlossen ∧ veraenderungDesNiedergeschriebenen false .nein = .nichtGeregelt ∧
    veraenderungDesNiedergeschriebenen true .ja = .nichtGeregelt ∧ veraenderungDesNiedergeschriebenen false .offen = .offen ∧
    berichtigungZustaendig .leiterDerAmtshandlung = .besteht ∧ berichtigungZustaendig .erkennendesGericht = .ausgeschlossen ∧ berichtigungZustaendig .andere = .nichtGeregelt := by
  decide

/-- § 96 Abs 5 Satz 2: Soweit die vernommene Person zur Akteneinsicht berechtigt ist, ist ihr auf Verlangen sogleich gebührenfrei eine Abschrift oder Kopie auszufolgen, „sofern dem schutzwürdige Interessen des Verfahrens oder Dritter nicht entgegen stehen“; § 54 ist anzuwenden.
    Ohne Verlangen entsteht die Pflicht nicht (`nichtGeregelt`). Mit Verlangen besteht sie, wenn die Person akteneinsichtsberechtigt ist und keine schutzwürdigen Interessen entgegenstehen (`besteht`); ist sie nicht berechtigt („soweit“) oder stehen solche Interessen entgegen,
    ist die Pflicht `ausgeschlossen`. Der Verweis auf § 54 ist die Brücke `abschrift_unterliegt_paragraph54`.
    * @key p96/abs5/satz2 -/
def abschriftAuszufolgen (verlangt : Bool) (zurAkteneinsichtBerechtigt schutzwuerdigeInteressenStehenEntgegen : Wertung) : Ausgang :=
  if verlangt then vonWertungAusloesend (Wertung.und zurAkteneinsichtBerechtigt (Wertung.nicht schutzwuerdigeInteressenStehenEntgegen)) else .nichtGeregelt

/-- Brücke zu § 54 (Verweis in Abs 5 Satz 2): Wer eine Abschrift erhalten hat, unterliegt dem Verbot des § 54 Satz 2: Die Veröffentlichung personenbezogener Daten anderer Beteiligter in einem Medienwerk, die nicht schon öffentlich bekannt sind,
    ist untersagt, wenn die Geheimhaltungsinteressen überwiegen (`Akteneinsicht.veroeffentlichungUntersagt`). -/
theorem abschrift_unterliegt_paragraph54 :
    veroeffentlichungUntersagt true false true .ja = .ausgeschlossen ∧ veroeffentlichungUntersagt true false true .nein = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 5 Satz 2: Die Abschrift ist auf Verlangen auszufolgen, wenn die Person zur Akteneinsicht berechtigt ist und keine schutzwürdigen Interessen entgegenstehen; sonst nicht; ohne Verlangen ist nichts geregelt; offene Wertungen bleiben offen,
    außer ein feststehendes `nein` schlägt sie. -/
theorem protokollabschrift_beispiele :
    abschriftAuszufolgen true .ja .nein = .besteht ∧ abschriftAuszufolgen true .nein .nein = .ausgeschlossen ∧ abschriftAuszufolgen true .ja .ja = .ausgeschlossen ∧
    abschriftAuszufolgen true .offen .nein = .offen ∧ abschriftAuszufolgen true .nein .offen = .ausgeschlossen ∧ abschriftAuszufolgen false .ja .nein = .nichtGeregelt := by
  decide

/-! ## § 97: Ton- und Bildaufnahme -/

/-- Die besonderen gesetzlichen Bestimmungen, die Abs 1 Satz 2 unberührt lässt: §§ 150, 165, 247a, 250 Abs 3. -/
inductive Sonderbestimmung where
  | paragraph150
  | paragraph165
  | paragraph247a
  | paragraph250Abs3
  | keine
  deriving DecidableEq, Repr

/-- § 97 Abs 1 Satz 1: Nach ausdrücklicher Information der vernommenen Person ist es zulässig, eine Tonaufnahme oder Ton- und Bildaufnahme einer Vernehmung anzufertigen, „sofern diese zur Gänze aufgenommen wird“. Nur „zur Gänze“ ist durch „sofern“ eine Bedingung der Zulässigkeit: Wird nicht zur Gänze aufgenommen, ist die Aufnahme nach diesem Satz `ausgeschlossen`. Die Information steht ohne „nur“: Sie ist hinreichend, nicht notwendig. Sind die Person ausdrücklich informiert und die Vernehmung zur Gänze aufgenommen,
    ist die Aufnahme zulässig (`besteht`); fehlt die Information bei vollständiger Aufnahme, sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss); ein feststehendes `nein` bei „zur Gänze“ schlägt `offen`, ist es offen, bleibt das Ergebnis offen (die Fälle unterscheiden sich).
    * @key p97/abs1/satz1 -/
def aufnahmeZulaessig (ausdruecklichInformiert zurGaenzeAufgenommen : Wertung) : Ausgang :=
  match zurGaenzeAufgenommen with
  | .nein => .ausgeschlossen
  | .ja => vonWertungHinreichend ausdruecklichInformiert
  | .offen => .offen

/-- § 97 Abs 1 Satz 2: Bei der Vernehmung eines Zeugen hat die Aufnahme, „unbeschadet besonderer gesetzlicher Bestimmungen“ (§§ 150, 165, 247a, 250 Abs 3), zu unterbleiben, „wenn und sobald der Zeuge der Aufnahme widerspricht“: Die Aufnahme ist dann `ausgeschlossen`.
    Widerspricht der Zeuge nicht oder wird eine andere Person vernommen, sagt der Satz nichts (`nichtGeregelt`); gilt eine Sonderbestimmung, wird der Satz nicht angewendet (`nichtGeregelt`).
    * @key p97/abs1/satz2 -/
def aufnahmeUnterbleibt (istZeuge zeugeWiderspricht : Bool) (s : Sonderbestimmung) : Ausgang :=
  if istZeuge && zeugeWiderspricht && s = .keine then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu Abs 1: Die Aufnahme ist bei ausdrücklicher Information und vollständiger Aufnahme zulässig, ohne Information sagt der Satz nichts, ohne vollständige Aufnahme ist sie ausgeschlossen; der widersprechende Zeuge schließt sie aus, außer eine Sonderbestimmung gilt. -/
theorem tonbildaufnahme_beispiele :
    aufnahmeZulaessig .ja .ja = .besteht ∧ aufnahmeZulaessig .nein .ja = .nichtGeregelt ∧ aufnahmeZulaessig .ja .nein = .ausgeschlossen ∧
    aufnahmeZulaessig .offen .ja = .offen ∧ aufnahmeZulaessig .offen .nein = .ausgeschlossen ∧ aufnahmeZulaessig .nein .nein = .ausgeschlossen ∧
    aufnahmeZulaessig .ja .offen = .offen ∧ aufnahmeZulaessig .nein .offen = .offen ∧
    aufnahmeUnterbleibt true true .keine = .ausgeschlossen ∧ aufnahmeUnterbleibt true true .paragraph165 = .nichtGeregelt ∧
    aufnahmeUnterbleibt true false .keine = .nichtGeregelt ∧ aufnahmeUnterbleibt false true .keine = .nichtGeregelt := by
  decide

/-- Was einer schriftlichen Zusammenfassung nach § 97 Abs 2 Satz 1 fehlt. -/
inductive Zusammenfassungsmangel where
  | keineAufnahmeNachAbs1
  | nichtVomLeiterUnterfertigt
  | nichtZumAktGenommen
  deriving DecidableEq, Repr

/-- § 97 Abs 2 Satz 1: Im Fall einer Aufnahme nach Abs 1 kann an Stelle eines Protokolls eine schriftliche Zusammenfassung des Inhalts der Vernehmung erstellt werden, die der Leiter der Amtshandlung unterfertigt und zum Akt nimmt.
    Die Zusammenfassung ersetzt das Protokoll nur im Fall einer Aufnahme; die Funktion zählt auf, was fehlt (ohne Aufnahme nur dieser Mangel).
    * @key p97/abs2/satz1 -/
def zusammenfassungMaengel (aufnahmeNachAbs1 vomLeiterUnterfertigt zumAktGenommen : Bool) : List Zusammenfassungsmangel :=
  if aufnahmeNachAbs1 then
    (if vomLeiterUnterfertigt then [] else [.nichtVomLeiterUnterfertigt]) ++ (if zumAktGenommen then [] else [.nichtZumAktGenommen])
  else [.keineAufnahmeNachAbs1]

/-- Die Vorschriften, deren Anwendung auf die Zusammenfassung in § 97 Abs 2 Satz 2 geregelt ist, und die übrigen Absätze des § 96. -/
inductive Protokollvorschrift where
  | paragraph96Abs1
  | paragraph96Abs2
  | paragraph96Abs3
  | paragraph96Abs4
  | paragraph96Abs5
  | paragraph271Abs6
  deriving DecidableEq, Repr

/-- § 97 Abs 2 Satz 2: Auf die Zusammenfassung sind „im Übrigen“ die §§ 96 Abs 1 und 3 und 271 Abs 6 anzuwenden: Für diese besteht die Anwendung (`besteht`); für die übrigen Absätze des § 96 sagt der Satz nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p97/abs2/satz2 -/
def aufZusammenfassungAnzuwenden (v : Protokollvorschrift) : Ausgang :=
  match v with
  | .paragraph96Abs1 | .paragraph96Abs3 | .paragraph271Abs6 => .besteht
  | .paragraph96Abs2 | .paragraph96Abs4 | .paragraph96Abs5 => .nichtGeregelt

/-- Der Zugang des Obersten Gerichtshofs zum Inhalt einer Ton- und Bildaufnahme (RS0130728, zu § 97 Abs 2): Er ist ihm „nur insoweit zugänglich, als er im Hauptverhandlungsprotokoll, in einer schriftlichen Zusammenfassung nach § 97 Abs 2 StPO oder in einem Protokoll nach § 96 StPO Niederschlag findet“.
    Findet er sonst keinen Niederschlag, ist der Zugang `ausgeschlossen`; sonst sagt der Rechtssatz nichts weiter (`nichtGeregelt`: ‚nur insoweit‘ ist eine notwendige Bedingung).
    * Rechtsprechung zu § 97 Abs 2. -/
def oghZugangZumInhalt (imHauptverhandlungsprotokoll inZusammenfassungNachParagraph97Abs2 inProtokollNachParagraph96 : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (imHauptverhandlungsprotokoll || inZusammenfassungNachParagraph97Abs2 || inProtokollNachParagraph96))

/-- Beispiele zu § 97 Abs 2: Die Zusammenfassung braucht eine Aufnahme, die Unterschrift des Leiters und die Ablage im Akt; auf sie sind § 96 Abs 1 und 3 und § 271 Abs 6 anzuwenden, die anderen Absätze nicht ausdrücklich; der Oberste Gerichtshof
    sieht den Inhalt nur, soweit er Niederschlag fand (RS0130728). -/
theorem vernehmungszusammenfassung_beispiele :
    zusammenfassungMaengel true true true = [] ∧ zusammenfassungMaengel true false true = [.nichtVomLeiterUnterfertigt] ∧
    zusammenfassungMaengel true false false = [.nichtVomLeiterUnterfertigt, .nichtZumAktGenommen] ∧ zusammenfassungMaengel false true true = [.keineAufnahmeNachAbs1] ∧
    aufZusammenfassungAnzuwenden .paragraph96Abs1 = .besteht ∧ aufZusammenfassungAnzuwenden .paragraph96Abs3 = .besteht ∧ aufZusammenfassungAnzuwenden .paragraph271Abs6 = .besteht ∧
    aufZusammenfassungAnzuwenden .paragraph96Abs4 = .nichtGeregelt ∧ aufZusammenfassungAnzuwenden .paragraph96Abs2 = .nichtGeregelt ∧
    oghZugangZumInhalt false false false = .ausgeschlossen ∧ oghZugangZumInhalt false true false = .nichtGeregelt ∧ oghZugangZumInhalt true false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.Protokollierung
