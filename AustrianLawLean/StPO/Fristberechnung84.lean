import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.PersFrBVG.Festnahme

/-!
# Berechnung der Fristen und Eingaben (§ 84 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 84 (`NOR40124598`).

Das Modul rechnet **die Fristen der StPO**: ob eine Verlängerung möglich ist (Abs 1 Z 1), welcher Tag für die Rechtzeitigkeit einer Eingabe zählt, wenn sie durch die Post läuft (Z 2),
das Ende einer Tagesfrist ohne den Tag des Ereignisses (Z 3), die Stundenfrist von Moment zu Moment (Z 4), die Verschiebung eines Fristendes auf den nächsten Werktag (Z 5) sowie **in welcher
Form und bei welcher Stelle Eingaben rechtzeitig eingebracht werden** (Abs 2). Das Fristende folgt dem Baustein `ZPO.Bevollmaechtigte34.tagesfristEnde` (Regel `Grundlagen.Fristende.Regel.zpo126`: Samstag,
Sonntag, Feiertag, Karfreitag, **nicht** der 24. Dezember); `ZPO.Fristberechnung125` rechnet dieselbe Struktur (Regel, Ende, Hemmung) für die ZPO.

Zitate:
* **§ 84 StPO:**
  * § 84 Abs 1 Satz 1: „Soweit im Einzelnen nichts anderes bestimmt wird, gilt für die Berechnung der in diesem Gesetz normierten Fristen Folgendes:“
  * § 84 Abs 1 Z 1: „Fristen können nicht verlängert werden,“
  * § 84 Abs 1 Z 2: „Tage des Postlaufs sind in die Frist nicht einzurechnen,“
  * § 84 Abs 1 Z 3: „der Tag, von dem ab die Frist zu laufen hat, zählt nicht,“
  * § 84 Abs 1 Z 4: „nach Stunden bestimmte Fristen sind von Moment zu Moment zu berechnen,“
  * § 84 Abs 1 Z 5: „Samstage, Sonntage, gesetzliche Feiertage und der Karfreitag sind ohne Einfluss auf Beginn und Lauf einer Frist; endet eine Frist an einem solchen Tag, so gilt der nächste Werktag als letzter Tag der Frist.“
  * § 84 Abs 2 Satz 1: „Soweit im Einzelnen nichts anderes bestimmt wird, können Rechtsmittel, Rechtsbehelfe und alle sonstigen Eingaben an die Kriminalpolizei, die Staatsanwaltschaft oder das Gericht schriftlich, per Telefax oder im elektronischen Rechtsverkehr (§ 89a GOG) eingebracht werden.“
  * § 84 Abs 2 Satz 2: „Sofern sie an eine Frist gebunden sind, sind sie auch dann rechtzeitig, wenn sie innerhalb dieser Frist bei der Behörde eingebracht werden, die darüber zu entscheiden hat.“
  * § 84 Abs 2 Satz 3: „Die näheren Vorschriften über die geschäftliche Behandlung solcher Eingaben werden durch Verordnung geregelt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text (§ 84: 35 Treffer, die ersten zehn gelesen). Nicht abgefragt: VwGH und VfGH. Mehr als zehn Treffer: Es fehlen 25 Rechtssätze, die nicht abgefragt sind.
Gelesen und nicht übernommen: RS0054660 und RS0131321 (zur Anzeigepflicht des früheren § 84, der heute § 78 ist), RS0125616 (Protokollierung von Rechtsmittelerklärungen zum Urteil; zitiert Abs 2 Satz 1 in seiner früheren Fassung und sagt nichts zur Rechenregel).

* **OGH RS0135526** (`ECLI:AT:OGH0002:2025:RS0135526`, Norm StPO § 84 Abs 1 Z 1): »Eine analoge Anwendung des § 285 Abs 2 StPO zur Verlängerung der gegen Beschlüsse vorgesehenen 14-tägigen Rechtsmittelfrist kommt mangels Vorliegens einer Lücke nicht in Betracht.« Die Rechtsmittelfrist von 14 Tagen ist nach Z 1 nicht verlängerbar; eine Verlängerung wie bei der Nichtigkeitsbeschwerde (§ 285 Abs 2) lässt sich nicht aus Analogie gewinnen (`verlaengerbar`).
* **OGH RS0111614** (`ECLI:AT:OGH0002:1999:RS0111614`, Normen StPO § 63 Abs 1, § 84 Abs 1 Z 1): »Die in der Strafprozessordnung bestimmten Fristen können, wenn das Gegenteil nicht ausdrücklich verfügt ist, nicht verlängert werden (§ 6 Abs 1 erster Satz StPO).« Der Rechtssatz zitiert die frühere Gliederung (§ 6 Abs 1, § 43a, § 41 Abs 4 StPO a. F.); er bestätigt, dass nur ausdrückliche Ausnahmen (heute etwa § 63 Abs 1) die Frist verlängern.
* **OGH RS0096205** (`ECLI:AT:OGH0002:1929:RS0096205`, Normen StPO § 6 B, § 84 B): »Voraussetzung für die Einrechnung der Tage des Postenlaufes in die Rechtsmittelfrist ist, dass die Rechtsmittelerklärung an das zuständige Gericht aufgegeben wurde.« Ein Rechtssatz, dessen erste Entscheidung aus dem Jahr 1929 stammt (frühere Gliederung); er steht dem Wortlaut nach nicht in Spannung zu Z 2 und ist als Lesart geführt: Aufgabe bei einer anderen Stelle ist `nichtGeregelt` (`eingabeRechtzeitig`).
* **OGH RS0127859** (`ECLI:AT:OGH0002:2012:RS0127859`, Normen StPO § 84 Abs 2, § 466 Abs 1, § 489 Abs 1): »§ 466 Abs 1 iVm § 489 Abs 1 StPO enthält keine abweichende Regelung für die Berufungsanmeldung im Verfahren vor dem Landesgericht als Einzelrichter; eine Anmeldung per E-Mail ist daher nicht zulässig.« Der Rechtssatz liest die Aufzählung als abschließend („nur“, so der Rechtssatz) und zählt die E-Mail nicht dazu (`formZulaessig`).
* **OGH RS0132571** (`ECLI:AT:OGH0002:2019:RS0132571`, Normen StPO § 84 Abs 2, § 284, § 285a): »Mündliche Rechtsmittelanmeldung zu einem späteren Zeitpunkt innerhalb der dreitägigen Frist außerhalb der zum Urteil führenden Gerichtssitzung entfaltet keine Wirkung.« Die mündliche Anmeldung hat nach dem Rechtssatz nur eine Grundlage in einer Sonderbestimmung (unmittelbar nach der Urteilsverkündung); die generelle Möglichkeit protokollarischen Anbringens ist beseitigt.
* **Gerichtshof (EGMR) RS0129655** (`ECLI:AT:AUSL002:2012:RS0129655`, Normen MRK Art 35, StPO § 84 Abs 1 Z 5, § 363a): »Die Sechs-Monats-Frist bestimmt sich im Einklang mit den Kriterien der Konvention und nicht aufgrund der im nationalen Recht festgesetzten Bedingungen.« Die Verschiebung nach Z 5 gilt für Fristen der StPO, nicht für die Frist der Konvention (Auslegung nach der Konvention; kein Rechensatz dieses Moduls).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Berichtstermin des § 47a Abs 7 (Bis zum 31. März):** § 84 Abs 1 Z 5 spricht von „Frist“; der Rechtsschutzbeauftragte hat ‚Bis zum 31. März eines jeden Jahres‘ zu berichten, einen Kalendertag, nicht eine Frist nach Tagen, Wochen oder Monaten, und die StPO hat kein Gegenstück zu § 125 Abs 3 ZPO (‚Das Ende einer Frist kann auch durch Angabe eines bestimmten Kalendertages bezeichnet werden‘). Ob ein Termin eine Frist im Sinn der Z 5 ist, sagen weder der Text noch ein abgefragter Rechtssatz; die Brücke `Rechtsschutzbeauftragter.berichtFristgerecht` bleibt deshalb bei der offenen Lesart (geprüft, nicht geändert). Dass beide Enden für den 31. März dieselben sind, zeigt `berichtstermin_regeln_stimmen_2026_bis_2035` für die Jahre 2026 bis 2035 (zehn Beispiele, kein Allsatz).
* **Z 5 und Stundenfristen (Z 4):** Z 5 spricht von „einer Frist“, Z 4 von nach Stunden bestimmten Fristen; ob ein Stundenfristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt der Text nicht. Das Modell rechnet beide Lesarten (`stundenfristRechtzeitig`): `ja` bis zum rechnerischen Ende, `nein` nach dem Ende des nächsten Werktags, dazwischen `offen` (Lesart: der nächste Werktag gilt als ganzer Tag).
* **Fristen nach Wochen und Monaten:** § 84 nennt nur den Tag, von dem ab die Frist läuft (Z 3). Eine Wochenfrist rechnet das Modell als Vielfaches von sieben Tagen (`wochenfristEnde`, Folgerung aus Z 3); wie ein Monat zu zählen ist, sagt § 84 nicht (kein Gegenstück zu § 125 Abs 2 ZPO). § 84 selbst rechnet das Modell deshalb nicht; die Monatsfrist des § 72 Abs 3 rechnet `Privatanklaeger.monatsfristEnde` als Lesart (`Datum.plusMonate`, Verschiebung nach Z 5).
* **‚Tage des Postlaufs‘ (Z 2):** Der Text sagt nicht, wessen Postlauf gemeint ist. Das Modell rechnet die Frist für eine Eingabe, die durch die Post läuft (maßgeblich ist die Aufgabe, `massgeblicherTag`); für den Postlauf einer Zustellung an den Empfänger regelt § 83 und der dort genannte Zustellnachweis, nicht Z 2.

## Befunde

* **Verlängerung (`verlaengerbar`, `verlaengerung_nur_mit_sonderbestimmung`):** Eine Frist ist nur verlängerbar, wenn im Einzelnen anderes bestimmt ist (Notwendige Bedingung); sonst ausgeschlossen, auch nicht durch Analogie (RS0135526).
* **Fristende (`fristende_beispiele`, `heiligabend_kein_freier_tag`):** Der Tag des Ereignisses zählt nicht (14 Tage ab dem 10. Dezember 2026: Ende am 24. Dezember 2026, einem Werktag, anders als nach § 33 Abs 2 AVG). Fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste Werktag der letzte Tag.
* **Post (`eingabe_beispiele`):** Bei der Post zählt der Tag der Aufgabe; ein Eingang nach dem Fristende schadet nicht. Per Telefax oder im elektronischen Rechtsverkehr zählt der Eingang. Wer die Eingabe bei der Stelle aufgibt, die darüber zu entscheiden hat, ist rechtzeitig (Abs 2 Satz 2).
* **Stunden (`stundenfrist_beispiele`):** Von Moment zu Moment: 24 Stunden ab 10:00 Uhr enden am nächsten Tag um 10:00 Uhr, eine Minute später ist zu spät, außer ein freier Tag verschiebt das Ende (offen).
* **Form (`eingabeform_beispiele`):** Schriftlich, Telefax und elektronischer Rechtsverkehr sind zulässig; E-Mail und mündliche Eingaben nur, wenn eine Sonderbestimmung es vorsieht (RS0127859, RS0132571).
* **Brücke zur ZPO (`fristende_ist_tagesfristEnde`):** Die Tagesfrist rechnet wie der Baustein der ZPO; die StPO nennt den Karfreitag ausdrücklich, daher steht das Ende ohne Wertung zur Notifikation fest.

**Annahmen:** Der Kalender ist `Grundlagen.Fristende.argKalender` (Feiertage des § 7 Abs 2 ARG); die Feiertage nach § 84 sind „gesetzliche Feiertage“ ohne weitere Angabe im Text. Ob eine Sonderbestimmung vorliegt (‚im Einzelnen anderes bestimmt‘), ist eine Eingabe (`Wertung`).

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-03.md`).

## Nicht modelliert

* @nicht-modelliert p84/abs2/satz3: Verweis auf eine Verordnung über die geschäftliche Behandlung der Eingaben (Geschäftsordnung); der Text nennt weder Zahl noch Frist noch Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 84 StPO, OGH RS0135526, RS0111614, RS0127859, RS0132571 | `verlaengerung_nur_mit_sonderbestimmung`, `fristende_beispiele`, `heiligabend_kein_freier_tag`, `fristende_ist_tagesfristEnde`, `eingabe_beispiele`, `stundenfrist_beispiele`, `berichtstermin_regeln_stimmen_2026_bis_2035`

namespace AustrianLawLean.StPO.Fristberechnung84

open AustrianLawLean.AVG.Fristen (Tag tagNr wtNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender istHeiligerAbend)
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1 Z 1: Fristen können nicht verlängert werden -/

/-- § 84 Abs 1 Satz 1, Z 1: „Soweit im Einzelnen nichts anderes bestimmt wird“ können Fristen nicht verlängert werden. Eine Verlängerung kommt nur in Betracht, wenn eine Sonderbestimmung sie vorsieht
    (notwendige Bedingung, `anderesBestimmt`); fehlt sie, ist die Verlängerung ausgeschlossen (RS0135526: keine Analogie). Liegt sie vor, sagt § 84 selbst nichts über die Verlängerung (`nichtGeregelt`).
    * @key p84/abs1/satz1
    * @key p84/abs1/z1 -/
def verlaengerbar (anderesBestimmt : Wertung) : Ausgang := vonWertungNotwendig anderesBestimmt

/-- Befund (Z 1, RS0135526): Ohne Sonderbestimmung ist keine Verlängerung möglich; die Verlängerung hängt an der Sonderbestimmung (ja: Sache dieser Bestimmung; offen: offen). -/
theorem verlaengerung_nur_mit_sonderbestimmung :
    verlaengerbar .nein = .ausgeschlossen ∧ verlaengerbar .ja = .nichtGeregelt ∧ verlaengerbar .offen = .offen := by
  decide

/-! ## Abs 1 Z 3 und Z 5: Das Ende einer Frist nach Tagen -/

/-- Die Regel der Verschiebung nach Z 5: Samstag, Sonntag, gesetzlicher Feiertag und Karfreitag sind freie Tage, der 24. Dezember nicht (`Regel.zpo126`). Der Karfreitag steht im Text, deshalb gibt es hier
    keine Wertung zu seiner Notifikation (anders als bei Art 5 EuFrÜb). -/
def regel : Regel := Regel.zpo126

/-- Ist `t` ein Tag, an dem eine Frist nicht enden kann (Z 5)? -/
def freierTag (k : Fristkalender) (t : Tag) : Bool := regel.frei k false t

/-- § 84 Abs 1 Z 3: Der Tag, von dem ab die Frist zu laufen hat (`ereignis`), zählt nicht; der letzte Tag einer Frist von `tage` Tagen ist das rechnerische Ende `ereignis + tage`. Samstage, Sonntage, Feiertage und
    der Karfreitag zählen mit (Z 5 erster Teil: ohne Einfluss auf Beginn und Lauf).
    * @key p84/abs1/z3 -/
def rechnerischesEnde (ereignis : Tag) (tage : Nat) : Tag := ereignis + tage

/-- § 84 Abs 1 Z 5 zweiter Teil: Endet die Frist an einem Samstag, Sonntag, gesetzlichen Feiertag oder Karfreitag, gilt der nächste Werktag als letzter Tag. Das Fristende ist das nach Z 3 gerechnete Ende, verschoben.
    * @key p84/abs1/z5 -/
def fristende (k : Fristkalender) (ereignis : Tag) (tage : Nat) : Tag :=
  regel.verschiebe k false (rechnerischesEnde ereignis tage)

/-- Das Ende einer Wochenfrist: sieben Tage je Woche ab dem Tag nach dem Ereignis (Folgerung aus Z 3; Lesart, siehe Spannungen), verschoben nach Z 5.
    * @key p84/abs1/z3 -/
def wochenfristEnde (k : Fristkalender) (ereignis : Tag) (wochen : Nat) : Tag := fristende k ereignis (7 * wochen)

/-- Ist eine Handlung am Tag `tag` noch rechtzeitig, wenn die Frist von `tage` Tagen am Tag `ereignis` zu laufen beginnt? Das Fristende selbst ist noch rechtzeitig (Z 3, Z 5).
    * @key p84/abs1/z5 -/
def tagesfristRechtzeitig (k : Fristkalender) (ereignis : Tag) (tage : Nat) (tag : Tag) : Bool :=
  decide (tag ≤ fristende k ereignis tage)

/-- Brücke zur ZPO (`ZPO.Bevollmaechtigte34.tagesfristEnde`, §§ 125 und 126 ZPO): Die Tagesfrist der StPO rechnet wie der Baustein der ZPO; der Satz entfaltet die Definition und hält die Brücke fest. -/
theorem fristende_ist_tagesfristEnde (k : Fristkalender) (e n : Tag) :
    fristende k e n = AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde k e n := rfl

/-- Das Fristende der StPO steht ohne Wertung fest: Der Karfreitag ist freier Tag, ob er notifiziert ist oder nicht (Z 5 nennt ihn). -/
theorem fristende_steht_fest (k : Fristkalender) (e n : Tag) :
    Regel.zpo126.ende k (e + n) = .am (fristende k e n) :=
  AustrianLawLean.ZPO.Bevollmaechtigte34.tagesfristEnde_ist_zpo126_ende k e n

/-- Die Verschiebung macht eine Frist nie kürzer (Z 5: der nächste Werktag, nie ein früherer Tag). -/
theorem fristende_nie_frueher (k : Fristkalender) (e n : Tag) : e + n ≤ fristende k e n :=
  AustrianLawLean.Grundlagen.Fristende.verschiebe_nie_frueher Regel.zpo126 k false (e + n)

/-- Beispiele zu Z 3 und Z 5 (Kalender `argKalender`): 14 Tage ab Donnerstag, dem 10. Dezember 2026, enden Donnerstag, den 24. Dezember 2026 (Werktag: Heiligabend zählt in der StPO nicht als freier Tag);
    ab Samstag, dem 12. Dezember 2026, enden sie am Samstag, dem 26. Dezember (Stephanstag), und rücken auf Montag, den 28. Dezember (27. Dezember ist ein Sonntag); 14 Tage ab dem 12. März 2027 enden am
    Karfreitag, dem 26. März 2027, und rücken über Samstag, Ostersonntag und Ostermontag auf Dienstag, den 30. März 2027; sechs Wochen ab dem Donnerstag, dem 4. Februar 2027, enden am Donnerstag, dem 18. März 2027.
    Das Fristende selbst ist noch rechtzeitig, der Tag danach nicht. -/
theorem fristende_beispiele :
    fristende (argKalender .offen) (tagNr 2026 12 10) 14 = tagNr 2026 12 24 ∧
    fristende (argKalender .offen) (tagNr 2026 12 12) 14 = tagNr 2026 12 28 ∧
    fristende (argKalender .offen) (tagNr 2027 3 12) 14 = tagNr 2027 3 30 ∧
    wochenfristEnde (argKalender .offen) (tagNr 2027 2 4) 6 = tagNr 2027 3 18 ∧
    tagesfristRechtzeitig (argKalender .offen) (tagNr 2026 12 10) 14 (tagNr 2026 12 24) = true ∧
    tagesfristRechtzeitig (argKalender .offen) (tagNr 2026 12 10) 14 (tagNr 2026 12 25) = false ∧
    tagesfristRechtzeitig (argKalender .offen) (tagNr 2026 12 12) 14 (tagNr 2026 12 28) = true ∧
    tagesfristRechtzeitig (argKalender .offen) (tagNr 2026 12 12) 14 (tagNr 2026 12 29) = false ∧
    rechnerischesEnde (tagNr 2026 12 10) 14 = tagNr 2026 12 24 := by
  decide +kernel

/-- Der 24. Dezember ist in der StPO ein Werktag (Z 5 nennt ihn nicht), der Karfreitag und der 26. Dezember sind freie Tage; ein Samstag auch. -/
theorem heiligabend_kein_freier_tag :
    freierTag (argKalender .offen) (tagNr 2026 12 24) = false ∧ freierTag (argKalender .offen) (tagNr 2027 3 26) = true ∧
    freierTag (argKalender .offen) (tagNr 2026 12 26) = true ∧ freierTag (argKalender .offen) (tagNr 2026 12 12) = true ∧
    freierTag (argKalender .offen) (tagNr 2026 12 23) = false := by
  decide +kernel

/-! ## Abs 1 Z 4: Stundenfristen von Moment zu Moment -/

/-- § 84 Abs 1 Z 4: Eine nach Stunden bestimmte Frist läuft von dem Moment, in dem sie zu laufen beginnt (`beginn`), `stunden` Stunden (je 60 Minuten) bis zum Ende; Tage und Wochenenden zählen mit
    (Zeitpunkte in Minuten seit dem 1. Jänner 2000, ohne Zeitumstellung).
    * @key p84/abs1/z4 -/
def stundenfristEndeMinuten (beginn : Zeitpunkt) (stunden : Nat) : Nat := beginn.minuten + 60 * stunden

/-- Der Tag, an dem eine Stundenfrist rechnerisch endet. -/
def stundenfristEndeTag (beginn : Zeitpunkt) (stunden : Nat) : Tag := stundenfristEndeMinuten beginn stunden / 1440

/-- § 84 Abs 1 Z 4, Z 5: Ist der Eingang einer Handlung bei einer Stundenfrist rechtzeitig? `ja` bis zum rechnerischen Ende (Moment zu Moment, das Ende selbst eingeschlossen). Fällt das Ende auf einen
    freien Tag, ist offen (Lesart), ob Z 5 auch Stundenfristen verschiebt: Dann ist der Eingang bis zum Ende des nächsten Werktags `offen`, danach `nein`. Sonst `nein`.
    * @key p84/abs1/z4 -/
def stundenfristRechtzeitig (k : Fristkalender) (beginn : Zeitpunkt) (stunden : Nat) (eingang : Zeitpunkt) : Wertung :=
  if eingang.minuten ≤ stundenfristEndeMinuten beginn stunden then .ja
  else if freierTag k (stundenfristEndeTag beginn stunden) &&
      decide (eingang.datum.toTag ≤ regel.verschiebe k false (stundenfristEndeTag beginn stunden)) then .offen
  else .nein

/-- Beispiele zur Stundenfrist: 24 Stunden ab Montag, dem 14. Dezember 2026, 10:00 Uhr (Werktag) enden am Dienstag, dem 15. Dezember 2026, 10:00 Uhr; eine Minute später ist zu spät. Ab Freitag, dem 11. Dezember 2026,
    10:00 Uhr enden 24 Stunden am Samstag, dem 12. Dezember, 10:00 Uhr: bis dahin `ja`, am Samstag nach 10:00 Uhr, am Sonntag, dem 13. Dezember, und noch am Montag, dem 14. Dezember (nächster Werktag), `offen` (Lesart der Verschiebung), ab Dienstag, dem 15. Dezember, `nein`. -/
theorem stundenfrist_beispiele :
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 0) = .ja ∧
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 14⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 15⟩ 10 1) = .nein ∧
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 0) = .ja ∧
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 12⟩ 10 1) = .offen ∧
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 14⟩ 23 59) = .offen ∧
    stundenfristRechtzeitig (argKalender .offen) (Zeitpunkt.um ⟨2026, 12, 11⟩ 10 0) 24 (Zeitpunkt.um ⟨2026, 12, 15⟩ 0 0) = .nein := by
  decide +kernel

/-! ## Abs 1 Z 2 und Abs 2: Eingaben -/

/-- Wie eine Eingabe übermittelt wird (Abs 2 Satz 1: Telefax und elektronischer Rechtsverkehr sind eigene Wege; Post ist der Weg, bei dem Z 2 den Postlauf ausnimmt). -/
inductive Uebermittlung where
  | post
  | telefax
  | elektronischerRechtsverkehr
  deriving DecidableEq, Repr

/-- Bei welcher Stelle die Eingabe eingebracht wird: bei der Stelle, an die sie gerichtet ist, bei der Behörde, die darüber zu entscheiden hat (Abs 2 Satz 2), oder bei einer anderen Stelle. -/
inductive Einbringung where
  | beiAdressat
  | beiEntscheidenderBehoerde
  | beiAndererStelle
  deriving DecidableEq, Repr

/-- § 84 Abs 1 Z 2: Die Tage des Postlaufs sind in die Frist nicht einzurechnen: Bei der Post zählt der Tag der Aufgabe, nicht der des Eingangs; bei Telefax und im elektronischen Rechtsverkehr gibt es keinen
    Postlauf, es zählt der Eingang.
    * @key p84/abs1/z2 -/
def massgeblicherTag (u : Uebermittlung) (aufgabe eingang : Tag) : Tag :=
  match u with
  | .post => aufgabe
  | .telefax | .elektronischerRechtsverkehr => eingang

/-- § 84 Abs 1 Z 2, Abs 2 Satz 2: Ist die Eingabe rechtzeitig, wenn das Fristende `ende` ist? Der maßgebliche Tag (Post: Aufgabe) liegt spätestens am Fristende: bei der Stelle, an die sie gerichtet ist, oder bei der
    Behörde, die darüber zu entscheiden hat, `besteht` die Rechtzeitigkeit (Abs 2 Satz 2: „auch dann rechtzeitig“); bei einer anderen Stelle sagt der Text nichts (`nichtGeregelt`; Lesart nach RS0096205, die die Aufgabe
    beim zuständigen Gericht verlangt). Liegt der maßgebliche Tag nach dem Fristende, ist die Rechtzeitigkeit `ausgeschlossen`.
    * @key p84/abs2/satz2 -/
def eingabeRechtzeitig (u : Uebermittlung) (stelle : Einbringung) (aufgabe eingang ende : Tag) : Ausgang :=
  if massgeblicherTag u aufgabe eingang ≤ ende then
    match stelle with
    | .beiAdressat | .beiEntscheidenderBehoerde => .besteht
    | .beiAndererStelle => .nichtGeregelt
  else .ausgeschlossen

/-- Beispiele (Fristende 24. Dezember 2026): Aufgabe zur Post am 24. Dezember bei dem Gericht, Eingang erst am 28. Dezember: rechtzeitig (Z 2); per Telefax mit Eingang am 28. Dezember: ausgeschlossen; bei der
    Behörde, die entscheidet, innerhalb der Frist: rechtzeitig; bei einer anderen Stelle: nicht geregelt; Aufgabe am 25. Dezember: ausgeschlossen. -/
theorem eingabe_beispiele :
    eingabeRechtzeitig .post .beiAdressat (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .besteht ∧
    eingabeRechtzeitig .telefax .beiAdressat (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .ausgeschlossen ∧
    eingabeRechtzeitig .elektronischerRechtsverkehr .beiAdressat (tagNr 2026 12 23) (tagNr 2026 12 24) (tagNr 2026 12 24) = .besteht ∧
    eingabeRechtzeitig .post .beiEntscheidenderBehoerde (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .besteht ∧
    eingabeRechtzeitig .post .beiAndererStelle (tagNr 2026 12 24) (tagNr 2026 12 28) (tagNr 2026 12 24) = .nichtGeregelt ∧
    eingabeRechtzeitig .post .beiAdressat (tagNr 2026 12 25) (tagNr 2026 12 28) (tagNr 2026 12 24) = .ausgeschlossen := by
  decide +kernel

/-- Die Form einer Eingabe (§ 84 Abs 2 Satz 1): die drei genannten Wege und zwei andere. -/
inductive Form where
  | schriftlich
  | telefax
  | elektronischerRechtsverkehr
  | email
  | muendlich
  deriving DecidableEq, Repr

/-- Ist die Form im Text genannt (schriftlich, Telefax, elektronischer Rechtsverkehr)? -/
def Form.istGenannt : Form → Bool
  | .schriftlich | .telefax | .elektronischerRechtsverkehr => true
  | .email | .muendlich => false

/-- § 84 Abs 2 Satz 1: „Soweit im Einzelnen nichts anderes bestimmt wird“ können Eingaben schriftlich, per Telefax oder im elektronischen Rechtsverkehr eingebracht werden. Eine genannte Form ist zulässig (`besteht`),
    wenn nichts anderes bestimmt ist; ist anderes bestimmt, entscheidet diese Bestimmung (`nichtGeregelt`). Eine andere Form (E-Mail, mündlich) ist nur zulässig, wenn eine Sonderbestimmung sie vorsieht
    (OGH RS0127859: E-Mail nicht; RS0132571: mündlich nur nach der Sonderbestimmung); ohne sie `ausgeschlossen`.
    * @key p84/abs2/satz1 -/
def formZulaessig (f : Form) (anderesBestimmt : Wertung) : Ausgang :=
  if f.istGenannt then vonWertungHinreichend (Wertung.nicht anderesBestimmt) else vonWertungNotwendig anderesBestimmt

/-- Beispiele zur Form. -/
theorem eingabeform_beispiele :
    formZulaessig .schriftlich .nein = .besteht ∧ formZulaessig .telefax .nein = .besteht ∧ formZulaessig .elektronischerRechtsverkehr .nein = .besteht ∧
    formZulaessig .schriftlich .ja = .nichtGeregelt ∧ formZulaessig .schriftlich .offen = .offen ∧
    formZulaessig .email .nein = .ausgeschlossen ∧ formZulaessig .muendlich .nein = .ausgeschlossen ∧
    formZulaessig .email .ja = .nichtGeregelt ∧ formZulaessig .muendlich .offen = .offen := by
  decide

/-! ## Brücke zu § 47a Abs 7 -/

/-- Für den Berichtstermin des § 47a Abs 7 (31. März) rechnet die Brücke `Rechtsschutzbeauftragter.berichtFristgerecht` mit der Verschiebung nach § 33 Abs 2 AVG; für den 31. März stimmt sie mit der Regel der StPO überein
    (die Regeln gehen nur am 24. Dezember auseinander). Das ist ein Beispielsatz für die zehn Jahre 2026 bis 2035, kein Satz für alle Jahre; dass die Regeln nur am 24. Dezember auseinandergehen, ist eine Begründung, hier nicht bewiesen. -/
theorem berichtstermin_regeln_stimmen_2026_bis_2035 :
    ∀ j ∈ [2026, 2027, 2028, 2029, 2030, 2031, 2032, 2033, 2034, 2035],
      Regel.avg33.verschiebe (argKalender .offen) true (tagNr j 3 31) = regel.verschiebe (argKalender .offen) false (tagNr j 3 31) := by
  decide +kernel

end AustrianLawLean.StPO.Fristberechnung84
