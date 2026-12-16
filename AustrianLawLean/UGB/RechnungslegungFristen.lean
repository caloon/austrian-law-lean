import AustrianLawLean.Grundlagen.Fristende

/-!
# Fristrechnung im Dritten Buch: rückwärts und vorwärts (Hilfsmodul zu §§ 192, 193, 202, 209, 211 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ABGB (Gesetzesnummer `10001622`): § 902. Dieses Modul claimt keine Stelle des UGB; es stellt die
Fristrechnung für Module dieses Gesetzes bereit, die „drei Monate vor“, „neun Monate vor der Anmeldung“ und „in den ersten neun Monaten“ rechnen.

Zitate:
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH RS0116194** (`ECLI:AT:OGH0002:2001:RS0116194`, 5 Ob 137/01k, 18. 12. 2001): »Das bedeutet, dass für rückzurechnende materiellrechtliche Fristen des Privatrechts die Zivilkomputationsregeln der §§ 902 bis 904 ABGB gelten.«
  Die Entscheidung rechnet eine Frist von sechs Monaten vom 31. 8. zurück und lässt den 28. 2. als Stichtag genügen; § 902 Abs 2 ABGB gilt also spiegelbildlich
  (fehlt der Tag im Zielmonat, gilt der letzte Tag des Monats). Sie betrifft § 221a AktG, nicht das UGB; für die Fristen dieses Pakets ist das eine
  Übertragung (Lesart, kein Rechtssatz zum UGB).
* **OGH 1 Ob 9/03k** (25. 3. 2003): Der Entscheidungstext nennt die Frage, was bei der Fristrückrechnung gilt, wenn der letzte Tag auf einen Samstag,
  Sonn- oder Feiertag fällt, im bürgerlichen Recht „strittig“ (nur im Entscheidungstext, nicht in einem Rechtssatz). Das Modell hält deshalb beide
  Lesarten offen (siehe `fruehesterTag`).

Nicht abgefragt: VwGH und VfGH; Rechtsprechung zu den Fristen der §§ 192, 202 UGB selbst (nicht gefunden, nicht nach Volltext gesucht).

## Spannungen

* **Rückgerechnete Fristen im Privatrecht (`fruehesterTag`):** § 902 Abs 2 ABGB sagt nichts zur Rückrechnung; RS0116194 wendet ihn spiegelbildlich an,
  und ob ein Fristende auf einem Samstag, Sonntag oder Feiertag nach § 903 Satz 3 ABGB verschoben wird, nennt 1 Ob 9/03k strittig. Das Modell
  rechnet beide Lesarten (`Ende.offen`); dazwischen ist das Ergebnis `offen`.

## Befunde

* **Der Zielmonat kürzer als der Ausgangsmonat (`monateFrueher_klemmt`):** Ereignis 31. 8., sechs Monate zurück: 28. 2. (oder 29. 2. im Schaltjahr),
  wie RS0116194.
* **Rückwärts mit und ohne Verschiebung (`fruehesterTag_samstag`, `nichtFrueherAls_beidseitig`):** Fällt der gerechnete Tag auf einen Samstag, ist die Frist nach
  dem Wortlaut des § 903 Satz 3 ABGB nicht verschoben (Samstag zählt nicht als freier Tag der Regel `abgb903`), bei einem Sonntag ist offen, ob der Sonntag oder der Montag der früheste Tag ist.
* **Vorwärts mit und ohne Verschiebung (`rechtzeitigBis_beispiel`):** Endet eine Frist (Handlung vor Ablauf) auf einem Samstag, sagen der Wortlaut des
  § 903 Satz 3 ABGB (nicht verschoben) und Art 5 EuFrÜb (auf den Montag) verschiedenes; das Modell führt die Voreinstellung des Zivilrechts (Art 5) und lässt
  den rechnerischen Tag als frühere Lesart gelten.

**Annahmen:** Zeiten sind ganze Tage; die Feiertage kommen vom Kalender `Fristende.argKalender` mit offener Notifikation des Karfreitags.
Das Ereignis, von dem zurückgerechnet wird, gilt als Tag der Eintragung, Anmeldung oder des Geschäftsjahresschlusses selbst; ob der Ereignistag bei der
Rückrechnung mitzählt, sagt die Rechtsprechung nicht (`monateFrueher` rechnet den Tag mit dem entsprechenden Monatstag als noch zulässig, wie in RS0116194).

## Nicht modelliert

* Fristen in Wochen und Tagen, rückgerechnet; Fristen nach Stunden; die Frage, ob die Frist verfahrens- oder materiellrechtlich ist
  (hier: materiellrechtliche Fristen des Unternehmensrechts); Feiertage außerhalb Österreichs und regionale Feiertage.

## Mutationstest

`monateAbBeginn` hat keinen gültigen automatischen Mutanten; Handmutanten (`vortag` weggelassen, Monate um 1 verschoben) brechen `monateAbBeginn_beispiel` und `monateAbBeginn_schaltjahr`. Die Mutanten, die die Notifikation des Karfreitags (`argKalender .offen`) auf `.ja` setzen, überleben und sind gleichwertig: beide Lesarten benutzen nur das späte Ende (`spaet`), und das ist mit offener und mit bejahter Notifikation gleich (Karfreitag 3. 4. 2026: beide 7. 4. 2026); `rechtzeitigBis_karfreitag` hält den Fall fest. Bei `fruehesterTag` gilt dasselbe, zudem kennt die Regel `abgb903` den Karfreitag nicht (Wortlaut: Sonntag und anerkannter Feiertag).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.RechnungslegungFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender)

/-! ## Rückwärts gerechnete Fristen -/

/-- Das Datum `n` Monate vor `d`: der Tag mit derselben Zahl; fehlt er im Zielmonat, der letzte Tag dieses Monats. Das ist § 902 Abs 2 ABGB
    spiegelbildlich, wie es RS0116194 anwendet (31. 8. minus sechs Monate ist der 28. 2.). -/
def monateFrueher (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  let j := gm / 12
  let m := gm % 12 + 1
  ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩

/-- Der früheste Tag, der bei einer um `monate` zurückgerechneten Frist noch zählt, mit den zwei Lesarten: der gerechnete Tag selbst (`frueh`, keine
    Verschiebung) und der nach § 903 Satz 3 ABGB verschobene Tag (`spaet`; Wortlaut: Sonntag und anerkannter Feiertag, nicht Samstag). Fällt der gerechnete
    Tag auf einen Werktag, stimmen sie überein (`Ende.am`). -/
def fruehesterTag (ereignis : Datum) (monate : Nat) : Ende :=
  let a := monateFrueher ereignis monate
  Ende.aus a.toTag ((Regel.abgb903.ende (argKalender .offen) a.toTag).spaet)

/-- Ob `tag` nicht früher liegt als das Ende der Rückrechnung `e`: `ja` ab dem späteren, `nein` vor dem früheren möglichen Tag, dazwischen `offen`. -/
def nichtFrueherAls (e : Ende) (tag : Datum) : Wertung :=
  if e.spaet ≤ tag.toTag then .ja
  else if tag.toTag < e.frueh then .nein
  else .offen

/-! ## Vorwärts gerechnete Fristen -/

/-- Das rechnerische Ende einer Frist von `n` Monaten ab dem Beginn des Geschäftsjahrs (der Beginntag zählt mit): der Tag vor dem Tag, der dem Beginn im
    `n`-ten Monat danach entspricht (Beispiele in `monateAbBeginn_beispiel`). -/
def monateAbBeginn (beginn : Datum) (n : Nat) : Datum := (beginn.plusMonate n).vortag

/-- Ob eine Handlung am Tag `tag` vor Ablauf einer Frist mit rechnerischem Ende `rechnerisch` rechtzeitig ist, wenn offen ist, ob ein Ende auf einem freien Tag
    verschoben wird: `ja` bis zum rechnerischen Ende, `nein` nach dem nach Art 5 EuFrÜb verschobenen Ende (Voreinstellung des Zivilrechts), dazwischen `offen`. -/
def rechtzeitigBis (rechnerisch tag : Datum) : Wertung :=
  let e := Regel.zivilrecht.ende (argKalender .offen) rechnerisch.toTag
  (Ende.aus rechnerisch.toTag e.spaet).rechtzeitig tag.toTag

/-! ## Sätze und Beispiele -/

/-- 31. 8. 2026 minus sechs Monate ist der 28. 2. 2026 (RS0116194), im Schaltjahr 2028 der 29. 2.; 15. 1. minus zwei Monate der 15. 11. des Vorjahres. -/
theorem monateFrueher_klemmt :
    monateFrueher ⟨2026, 8, 31⟩ 6 = ⟨2026, 2, 28⟩ ∧ monateFrueher ⟨2028, 8, 31⟩ 6 = ⟨2028, 2, 29⟩ ∧
    monateFrueher ⟨2027, 1, 15⟩ 2 = ⟨2026, 11, 15⟩ ∧ monateFrueher ⟨2026, 12, 31⟩ 3 = ⟨2026, 9, 30⟩ := by decide

/-- Der gerechnete Tag 30. 9. 2026 (Mittwoch) ist ein Werktag, die Lesarten stimmen überein. Der 27. 9. 2026 (Sonntag, aus 27. 12. 2026) ist offen zwischen
    dem Sonntag selbst und dem Montag, 28. 9. 2026 (§ 903 Satz 3 ABGB); der 26. 9. 2026 (Samstag, aus 26. 12. 2026) bleibt nach dem Wortlaut stehen (Samstag kein
    freier Tag der Regel `abgb903`). -/
theorem fruehesterTag_samstag :
    (fruehesterTag ⟨2026, 12, 31⟩ 3 = .am (Datum.toTag ⟨2026, 9, 30⟩)) ∧
    (fruehesterTag ⟨2026, 12, 27⟩ 3 = .offen (Datum.toTag ⟨2026, 9, 27⟩) (Datum.toTag ⟨2026, 9, 28⟩)) ∧
    (fruehesterTag ⟨2026, 12, 26⟩ 3 = .am (Datum.toTag ⟨2026, 9, 26⟩)) := by decide +kernel

/-- Beidseitig an der Grenze: Vor dem gerechneten Tag `nein`, am Tag selbst bei Verschiebung `offen`, am verschobenen Tag `ja`. -/
theorem nichtFrueherAls_beidseitig :
    let e := fruehesterTag ⟨2026, 12, 27⟩ 3
    nichtFrueherAls e ⟨2026, 9, 26⟩ = .nein ∧ nichtFrueherAls e ⟨2026, 9, 27⟩ = .offen ∧ nichtFrueherAls e ⟨2026, 9, 28⟩ = .ja := by
  decide +kernel

/-- Am 31. 12. 2027 (Freitag, ein Werktag) minus drei Monate: Beginn am Donnerstag 30. 9. 2027; davor `nein`, am Tag selbst `ja`. -/
theorem nichtFrueherAls_werktag :
    let e := fruehesterTag ⟨2027, 12, 31⟩ 3
    nichtFrueherAls e ⟨2027, 9, 29⟩ = .nein ∧ nichtFrueherAls e ⟨2027, 9, 30⟩ = .ja := by
  decide +kernel

/-- Beispiel für das Fristende nach Monaten ab Beginn des Geschäftsjahrs: Beginn 1. 1. 2027, neun Monate: bis 30. 9. 2027; Beginn 1. 7., neun Monate: bis 31. 3. des Folgejahres. -/
theorem monateAbBeginn_beispiel :
    monateAbBeginn ⟨2027, 1, 1⟩ 9 = ⟨2027, 9, 30⟩ ∧ monateAbBeginn ⟨2026, 7, 1⟩ 9 = ⟨2027, 3, 31⟩ := by decide

/-- Rechtzeitigkeit vor Ablauf: Das rechnerische Ende 30. 9. 2028 ist ein Samstag. Am 30. 9. noch `ja`, am Montag 2. 10. nach Art 5 noch rechtzeitig (daher `offen`),
    am Dienstag 3. 10. `nein`. -/
theorem rechtzeitigBis_beispiel :
    rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 9, 30⟩ = .ja ∧ rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 10, 2⟩ = .offen ∧
    rechtzeitigBis ⟨2028, 9, 30⟩ ⟨2028, 10, 3⟩ = .nein ∧ rechtzeitigBis ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ = .nein := by
  decide +kernel

/-- Jahresfristen ab Beginn mit Schaltjahr: 1. 3. 2027 plus zwölf Monate endet am 29. 2. 2028; 1. 3. 2028 am 28. 2. 2029; der 31. 1. plus ein Monat endet am 28. 2. (klemmt). -/
theorem monateAbBeginn_schaltjahr :
    monateAbBeginn ⟨2027, 3, 1⟩ 12 = ⟨2028, 2, 29⟩ ∧ monateAbBeginn ⟨2028, 3, 1⟩ 12 = ⟨2029, 2, 28⟩ ∧ monateAbBeginn ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 27⟩ := by decide

/-- Karfreitag 3. 4. 2026 als rechnerisches Ende (Art 5 EuFrÜb): ob er ein freier Tag ist, ist offen; daher am Karfreitag `ja`, am Dienstag 7. 4. (Ostermontag dazwischen) `offen`, am Mittwoch 8. 4. `nein`. -/
theorem rechtzeitigBis_karfreitag :
    rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 3⟩ = .ja ∧ rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧ rechtzeitigBis ⟨2026, 4, 3⟩ ⟨2026, 4, 8⟩ = .nein := by decide +kernel

end AustrianLawLean.UGB.RechnungslegungFristen
