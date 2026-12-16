import AustrianLawLean.Gruppen.AkademischeGradeDaten

/-!
# Gruppe ‚Akademische Grade von Universitätslehrgängen‘: Sätze über die ganze Liste

Pilot ‚Kleine Vorschriften formal erfassen‘ (16. 12. 2026). Die Instanzen (`AkademischeGrade.daten`, 90 Verordnungen, erzeugt von
`tools/gruppen_formal.py` aus dem RIS, Fassung vom 16. 12. 2026), das Schema, die Belege der Stammgesetze und die Prüffunktionen
stehen in `AustrianLawLean/Gruppen/AkademischeGrade.lean`. Jedes Ergebnis ist dreiwertig: `ja` (erfüllt), `nein` (verletzt), `offen`.

## Befunde

* **Rechtsgrundlagen gibt es (`grundlagen_ergebnis`):** Bei 89 der 90 Verordnungen führt das RIS am Inkrafttreten die zitierte Bestimmung
  (Paragraph und Absatz) des Universitäts-Studiengesetzes oder des DUK-Gesetzes. Bei einer (BGBl. II Nr. 145/2005, Gesetzesnummer
  `20004112`, Inkrafttreten 1. 6. 2005) gibt es § 26 UniStG am Inkrafttreten nicht mehr (die Fassung galt bis 31. 12. 2003).
* **Grad gedeckt, verletzt oder offen (`grad_ergebnis`, `grad_verletzt`):** 34 Verordnungen verleihen ‚Master of Advanced Studies
  (Zusatz)‘, abgekürzt „MAS“, und dieser Grad ist von der zitierten Fassung getragen (`ja`; § 26 Abs 1 UniStG idF bis 31. 8. 2001 oder § 79a
  Abs 1 UniStG). 53 verleihen einen anderen Mastergrad nach § 26 Abs 1 UniStG idF ab 1. 9. 2001, wo es „international gebräuchliche
  Mastergrade“ sind: ein unbestimmter Rechtsbegriff, daher `offen` (nie `ja`). Drei sind `nein`:
  * `20001403` (BGBl. II Nr. 248/2001, in Kraft 1. 9. 2001): ‚Master of Advanced Studies (Medizinische Physik)‘ nach § 26 Abs 1 UniStG,
    der ab 1. 9. 2001 den MAS nicht mehr nennt (der Ingress zitiert noch die Fassung BGBl. I Nr. 142/2000). Möglicherweise trägt das
    Übergangsrecht (§ 79a Abs 2 UniStG), das der Ingress nicht zitiert;
  * `20002551` (BGBl. II Nr. 123/2003) und `20002561` (BGBl. II Nr. 138/2003): „Master of Advanced Studies“ ohne den Klammerzusatz,
    den § 79a Abs 1 UniStG verlangt („mit einem in einen Klammerausdruck aufzunehmenden, den Fachbereich bezeichnenden Zusatz“).
  Das sind Kandidaten für eine Prüfung (Seite „Fehler“), keine Feststellung: Die Verordnungen sind 2003 durch BGBl. II Nr. 539/2003
  geändert worden, das RIS führt den geltenden Text.
* **Gesamtprüfung (`pruefung_ergebnis`):** 34 `ja`, 4 `nein` (die drei oben und `20004112`), 52 `offen`.
* **Mindestumfang bleibt offen (`umfang_ueberall_offen`):** Keine der 90 Verordnungen nennt den Umfang des Lehrgangs; die Prüfung
  des Mindestumfangs (50 Semesterstunden nach § 26 Abs 1 Z 2 UniStG idF bis 31. 8. 2001) ist überall `offen`, also auch die Gesamtprüfung
  mit Umfang für 86 von 90.
* **Das Inkrafttreten im Wortlaut stimmt mit dem RIS (`inkraft_stimmt`):** In allen 90 Fällen.
* **Ersetzte Verordnungen (`ersetzungen_stimmen`):** Vier Verordnungen setzen eine frühere „mit Ablauf des …“ außer Kraft; die frühere
  ist nicht mehr im Bestand, und ihr letzter Geltungstag ist der Vortag des Inkrafttretens der neuen.
* **Fundstellen (`fundstellen_eindeutig`, `nach_fundstelle_geordnet`):** Keine Verordnung kommt doppelt vor.

## Nicht modelliert

* Ob die Fassung, die der Ingress zitiert („zuletzt geändert durch …“), die zuletzt vor der Verordnung kundgemachte war.
* Studienpläne, Zulassungsvoraussetzungen und Verleihungsurkunden der Lehrgänge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 90 Verordnungen über akademische Grade (BGBl. II 2000–2005), dreiwertige Prüfung gegen die Fassung des Stammgesetzes | `grad_ergebnis`, `pruefung_verletzt`, `umfang_ueberall_offen`, `ersetzungen_stimmen`

namespace AustrianLawLean.Gruppen.AkademischeGrade

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Satz (Rechtsgrundlagen):** 89 Verordnungen zitieren Bestimmungen, die das RIS am Inkrafttreten führt; eine nicht. -/
theorem grundlagen_ergebnis :
    zaehle daten grundlagenGelten ja = 89 ∧ zaehle daten grundlagenGelten nein = 1 ∧ zaehle daten grundlagenGelten offen = 0 := by
  decide

/-- Die Verordnung, deren Grundlage am Inkrafttreten nicht mehr besteht, ist genau diese eine. -/
theorem grundlage_fehlt : nummern daten grundlagenGelten nein = ["20004112"] := by decide

/-- **Satz (Grad gegen die Fassung des Stammgesetzes):** 34 Verordnungen sind gedeckt, 3 nicht, 53 bleiben offen. -/
theorem grad_ergebnis :
    zaehle daten gradGedeckt ja = 34 ∧ zaehle daten gradGedeckt nein = 3 ∧ zaehle daten gradGedeckt offen = 53 := by decide

/-- Die drei Verordnungen, deren Grad die zitierte Fassung nicht deckt (Kandidaten für eine Prüfung, siehe Kopf). -/
theorem grad_verletzt : nummern daten gradGedeckt nein = ["20001403", "20002551", "20002561"] := by decide

/-- **Satz (Gesamtprüfung ohne Umfang):** 34 erfüllt, 4 verletzt, 52 offen. -/
theorem pruefung_ergebnis :
    zaehle daten pruefung ja = 34 ∧ zaehle daten pruefung nein = 4 ∧ zaehle daten pruefung offen = 52 := by decide

/-- Die vier Verordnungen mit verletzter Prüfung: Kandidaten für `site/fehler/`, nicht gesichert (siehe Kopf). -/
theorem pruefung_verletzt : nummern daten pruefung nein = ["20001403", "20002551", "20002561", "20004112"] := by decide

/-- **Satz (Mindestumfang offen):** Keine Verordnung nennt den Umfang, die Prüfung ist überall `offen`; ebenso die Gesamtprüfung mit
Umfang, wo die Gesamtprüfung nicht schon `nein` ist (kein `ja` bleibt übrig). -/
theorem umfang_ueberall_offen :
    daten.all (fun v => v.umfang.isNone) = true ∧ zaehle daten umfangPruefung offen = 90 ∧
    zaehle daten pruefungMitUmfang ja = 0 ∧ zaehle daten pruefungMitUmfang nein = 4 ∧ zaehle daten pruefungMitUmfang offen = 86 := by
  decide

/-- **Satz (Inkrafttreten im Wortlaut):** Das Datum aus „tritt mit … in Kraft“ stimmt in allen 90 Fällen mit dem RIS überein. -/
theorem inkraft_stimmt :
    zaehle daten inkraftStimmt ja = 90 ∧ zaehle daten inkraftStimmt nein = 0 ∧ zaehle daten inkraftStimmt offen = 0 := by decide

/-- **Satz (ersetzte Verordnungen):** Vier Verordnungen setzen eine frühere außer Kraft; jede stimmt (ersetzte nicht mehr im Bestand,
letzter Tag gleich Vortag des Inkrafttretens). -/
theorem ersetzungen_stimmen :
    (daten.filter (fun v => v.ersetzt != [])).length = 4 ∧ daten.all (ersetzungenStimmen daten) = true := by decide

/-- **Satz (keine Doppelten):** Die Fundstellen sind paarweise verschieden und nach Jahr und Nummer geordnet. -/
theorem fundstellen_eindeutig : fundstellenEindeutig daten = true := by decide

theorem nach_fundstelle_geordnet : nachFundstelleGeordnet daten = true := by decide

/-- Alle Verordnungen sind am Stichtag in Kraft (das RIS führt bei keiner ein Außerkrafttreten): Die Gruppe enthält nur geltende Fassungen. -/
theorem alle_in_kraft : daten.all (fun v => v.ausser.isNone) = true := by decide

/-! ## Nicht-Leerheit: Die Prüfungen erreichen jeden Ausgang -/

/-- Eine erfundene Verordnung nach § 26 Abs 1 UniStG idF bis 31. 8. 2001 (`NOR12128762`) mit dem Grad „Master of Advanced Studies“
mit Zusatz. -/
def musterMas : Verordnung :=
  { bgbl := ⟨BglTeil.ii, 1, 2000⟩, inkraft := ⟨2000, 3, 1⟩, inkraftText := some ⟨2000, 3, 1⟩, ausser := none,
    einrichtung := some "X", lehrgang := some "Y", grad := some "Master of Advanced Studies (Y)", abkuerzung := some "MAS",
    gradArt := .masMitZusatz, umfang := none,
    grundlagen := some [⟨"UniStG", "26", some 1, none, .fassung "NOR12128762" (some true)⟩],
    ersetzt := [], gesetzesnummer := "0", nor := "0", norGrad := none }

/-- Jeder Ausgang jeder Prüfung wird erreicht, und eine Verfälschung der Daten kippt das Ergebnis. -/
theorem pruefungen_erreichen_jeden_ausgang :
    gradGedeckt musterMas = ja ∧
    gradGedeckt { musterMas with gradArt := .masOhneZusatz } = nein ∧
    gradGedeckt { musterMas with gradArt := .mastergrad } = nein ∧   -- nach alter Fassung: nur MAS
    gradGedeckt { musterMas with gradArt := .unbekannt } = offen ∧
    gradGedeckt { musterMas with grundlagen := some [⟨"UniStG", "26", some 1, none, .fassung "NOR40022708" (some true)⟩],
                                 gradArt := .mastergrad } = offen ∧   -- „international gebräuchlich“: unbestimmt, nie ja
    gradGedeckt { musterMas with grundlagen := some [⟨"UniStG", "26", some 1, none, .fassung "NOR40022708" (some true)⟩] } = nein ∧
    gradGedeckt { musterMas with grundlagen := some [⟨"UniStG", "79a", some 1, none, .fassung "NOR40022743" (some true)⟩],
                                 inkraft := ⟨2003, 8, 31⟩ } = ja ∧
    gradGedeckt { musterMas with grundlagen := some [⟨"UniStG", "79a", some 1, none, .fassung "NOR40022743" (some true)⟩],
                                 inkraft := ⟨2003, 9, 1⟩ } = nein ∧   -- ab 1. 9. 2003 nicht mehr
    gradGedeckt { musterMas with grundlagen := none } = offen ∧
    grundlagenGelten musterMas = ja ∧
    grundlagenGelten { musterMas with grundlagen := some [⟨"UniStG", "26", some 1, none, .keine⟩] } = nein ∧
    grundlagenGelten { musterMas with grundlagen := some [⟨"UniStG", "26", some 9, none, .fassung "NOR12128762" (some false)⟩] } = nein ∧
    grundlagenGelten { musterMas with grundlagen := some [⟨"FHStG", "1", none, none, .offen⟩] } = offen ∧
    umfangPruefung { musterMas with umfang := some ⟨50, .semesterstunden⟩ } = ja ∧
    umfangPruefung { musterMas with umfang := some ⟨49, .semesterstunden⟩ } = offen ∧   -- Z 3: 35 mit Master-Thesis, nicht erfasst
    umfangPruefung musterMas = offen ∧
    inkraftStimmt musterMas = ja ∧ inkraftStimmt { musterMas with inkraftText := some ⟨2000, 3, 2⟩ } = nein ∧
    inkraftStimmt { musterMas with inkraftText := none } = offen := by decide

/-- Der Satz über die Ersetzung schlägt an: Eine Verordnung, die eine noch gültige ersetzen soll, oder mit falschem letzten Tag. -/
theorem ersetzung_schlaegt_an :
    ersetzungStimmt [musterMas] musterMas ⟨musterMas.bgbl, ⟨2000, 2, 29⟩⟩ = false ∧   -- ersetzte noch im Bestand
    ersetzungStimmt [] musterMas ⟨⟨BglTeil.ii, 9, 1999⟩, ⟨2000, 2, 29⟩⟩ = true ∧
    ersetzungStimmt [] musterMas ⟨⟨BglTeil.ii, 9, 1999⟩, ⟨2000, 3, 1⟩⟩ = false := by decide

end AustrianLawLean.Gruppen.AkademischeGrade
