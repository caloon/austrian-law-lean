import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KSchG.Ruecktrittsfolgen

/-!
# Zahlungsverzug zwischen Unternehmern: Anwendungsbereich, Verzugszinsen, Abnahmeverfahren (§§ 455 bis 457 UGB)

Fassung: RIS, geltende Fassung vom 17. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 455 (`NOR40148643`), § 456 (`NOR40148644`), § 457 (`NOR40148645`).

Viertes Buch, Achter Abschnitt „Zahlungsverzug“ (§ 5 Satz 2 knüpft seinen Anwendungsbereich an § 455, siehe `AnwendungsbereichBuecher`). Modelliert ist, für welche Rechtsgeschäfte der Abschnitt gilt (§ 455), der gesetzliche Verzugszinssatz von 9,2 Prozentpunkten über dem Basiszinssatz mit dem halbjährlichen Stichtag des Basiszinssatzes und dem Ersatz durch den Zinssatz des § 1000 Abs 1 ABGB für den Teil der Verzögerung, für den der Schuldner nicht verantwortlich ist (§ 456), und ob § 457 die Dauer eines Abnahme- oder Überprüfungsverfahrens verbietet: Obergrenze von 30 Tagen, darüber nur bei ausdrücklicher und nicht grob nachteiliger Vereinbarung nicht verboten (§ 457; die Zulässigkeit nach anderen Vorschriften sagt § 457 nicht). Der Basiszinssatz selbst steht nicht im Text und ist eine Eingabe; die vier vom Hundert des § 1000 Abs 1 ABGB kommen aus `KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent`, dem Baustein, den auch `ABGB.Verzugszinsen` verwendet. Die Entschädigung für Betreibungskosten und die grob nachteiligen Bestimmungen stehen im Modul `EntschaedigungBetreibungskosten`. Wo der Text zu einem Fall schweigt, ist das Ergebnis `offen`, nie `nein`, es sei denn, eine notwendige Bedingung fehlt feststehend.

**Zählweise (Annahme):** Zinsen auf ein Jahr zu 365 Tagen, abgerundet auf ganze Cent (wie `KSchG.Ruecktrittsfolgen.gesetzlicheZinsenCent`); Zinssätze in Basispunkten (ein Basispunkt ist ein Hundertstel eines Prozentpunkts, 9,2 Prozentpunkte sind 920 Basispunkte). Ein Halbjahr ist das Kalenderhalbjahr (Beginn 1. 1. und 1. 7.; Lesart, siehe „Wortlautfragen“).

Zitate:
* **§ 455 UGB:**
  * § 455: „Dieser Abschnitt gilt für Rechtsgeschäfte zwischen Unternehmern sowie für Rechtsgeschäfte zwischen einem Unternehmer und einer juristischen Person des öffentlichen Rechts.“
* **§ 456 UGB:**
  * § 456 Satz 1: „Bei der Verzögerung der Zahlung von Geldforderungen beträgt der gesetzliche Zinssatz 9,2 Prozentpunkte über dem Basiszinssatz.“
  * § 456 Satz 2: „Dabei ist der Basiszinssatz, der am ersten Kalendertag eines Halbjahres gilt, für das jeweilige Halbjahr maßgebend.“
  * § 456 Satz 3: „Soweit der Schuldner für die Verzögerung aber nicht verantwortlich ist, hat er nur die in § 1000 Abs. 1 ABGB bestimmten Zinsen zu entrichten.“
* **§ 457 UGB:**
  * § 457 Satz 1: „Die Dauer eines gesetzlich oder vertraglich vorgesehenen Abnahme- oder Überprüfungsverfahrens zur Feststellung der vertragsgemäßen Leistungserbringung darf höchstens 30 Tage ab dem Empfang der Ware oder der Erbringung der Dienstleistung betragen.“
  * § 457 Satz 2: „Die Vereinbarung einer längeren Frist kann nur ausdrücklich getroffen werden und ist nur zulässig, soweit dies für den Gläubiger nicht grob nachteilig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 17. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 455 (0 Treffer), § 456 (3 Treffer, alle gelesen), § 457 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu §§ 455 und 457 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §455“ und „UGB §457“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft).
* OGH **RS0120608** (`ECLI:AT:OGH0002:2006:RS0120608`, 6Ob15/06h; 7Ob49/06s; 7Ob152/06p; 4Ob28/09k; 3Ob183/10y; 1Ob37/12s; 7Ob202/12z; 6Ob74/15y; 1Ob17/16f; 6Ob185/17z; 6Ob126/18z; 6Ob233/24v; 2026-01-28), zu § 456: »Die Bestimmung gilt generell für jede verspätete Zahlung von Geldforderungen zwischen Unternehmern aus einem unternehmerischen Geschäft und zwar auch für Schadenersatzforderungen und unabhängig davon, um welchen Vertragstyp es sich handelt. Nicht entscheidend ist, ob die Geldforderung aus der Verletzung einer vertragstypischen Hauptleistung oder einer vertraglichen Nebenpflicht resultiert.« Im Modell ist die Art der Forderung unerheblich (`forderungsart_unerheblich`); der Rechtssatz nennt »zwischen Unternehmern aus einem unternehmerischen Geschäft«, § 455 zusätzlich Rechtsgeschäfte mit einer juristischen Person des öffentlichen Rechts: Das Modell folgt für den Anwendungsbereich dem Wortlaut des § 455 (der Rechtssatz schließt die Erweiterung nicht aus, er nennt sie nur nicht).
* OGH **RS0132432** (`ECLI:AT:OGH0002:2018:RS0132432`, 6Ob126/18z; 2018-12-20), zu § 456: »Für den von einem GmbH-Gesellschafter an den Mitgesellschafter zu leistenden Kaufpreis für die Abtretung seiner Geschäftsanteile sind grundsätzlich keine unternehmerischen Verzugszinsen zu leisten. Abweichendes gilt dann, wenn beide Gesellschafter ein Unternehmen betreiben, zu dessen Betrieb der Erwerb und die Veräußerung von Geschäftsanteilen gehört.« Siehe Spannungen.
* OGH RS0116030 (zu Zinsen nach § 49a ASGG, Entscheidungen des Arbeits- und Sozialgerichts) wird vom RIS unter der Norm geführt, betrifft aber einen anderen Zinsanspruch und nichts in § 456: gelesen und nicht aufgenommen.

## Spannungen

### Der Kaufpreis für Geschäftsanteile unter GmbH-Gesellschaftern: § 455 und § 456 nach dem Wortlaut gegen RS0132432
**Art:** Einschränkung

**Wortlaut:** § 455: „Dieser Abschnitt gilt für Rechtsgeschäfte zwischen Unternehmern sowie für Rechtsgeschäfte zwischen einem Unternehmer und einer juristischen Person des öffentlichen Rechts.“ (`NOR40148643`). § 456 Satz 1: „Bei der Verzögerung der Zahlung von Geldforderungen beträgt der gesetzliche Zinssatz 9,2 Prozentpunkte über dem Basiszinssatz.“ (`NOR40148644`) Der Wortlaut nennt keine Ausnahme für den Kaufpreis von Geschäftsanteilen.

**Rechtsprechung:** OGH RS0132432 (`ECLI:AT:OGH0002:2018:RS0132432`, 6Ob126/18z): »Für den von einem GmbH-Gesellschafter an den Mitgesellschafter zu leistenden Kaufpreis für die Abtretung seiner Geschäftsanteile sind grundsätzlich keine unternehmerischen Verzugszinsen zu leisten. Abweichendes gilt dann, wenn beide Gesellschafter ein Unternehmen betreiben, zu dessen Betrieb der Erwerb und die Veräußerung von Geschäftsanteilen gehört.« Der Rechtssatz sagt nicht, auf welchem Weg er zu diesem Ergebnis kommt (Unternehmerbegriff oder Unternehmensbezogenheit des Geschäfts); die Entscheidung selbst wurde nicht gelesen. ‚Unternehmerische Verzugszinsen‘ nennt der Rechtssatz nicht ausdrücklich den Zinssatz des § 456; das Modell liest das so (Annahme).

**Modell:** Beide Lesarten werden gerechnet (`verzugszinsenGeltenWortlaut`, `verzugszinsenGeltenRechtssatz`); gehen sie auseinander, ist das Ergebnis `offen` (`verzugszinsenGelten`, `kaufpreis_geschaeftsanteile_spannung`). Sie gehen nur bei einem solchen Kaufpreis auseinander, bei dem nicht feststeht oder feststeht, dass beide Gesellschafter ein Unternehmen mit Anteilshandel betreiben (`lesarten_gleich_ausser_geschaeftsanteile`). Offen bleibt, ob „grundsätzlich“ weitere Ausnahmen zulässt: Das Modell kennt nur die im Rechtssatz genannte.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 455 sagt „gilt für Rechtsgeschäfte zwischen Unternehmern sowie … zwischen einem Unternehmer und einer juristischen Person des öffentlichen Rechts“, nicht „nur“. Für andere Paarungen (etwa Verbraucher) sagt § 455 nichts: Das Ergebnis ist `offen`, nicht `nein` (sie können aus anderen Vorschriften erfasst sein). Eine juristische Person des öffentlichen Rechts, die selbst Unternehmer ist, zählt im Modell als Unternehmer (Einordnung durch den Aufrufer).
* § 456 Satz 1 sagt „bei der Verzögerung der Zahlung“; was eine Verzögerung ist (ob sie Verschulden voraussetzt, ab wann sie vorliegt), sagt § 456 nicht (Satz 3 spricht von der Verantwortung für die Verzögerung): Die Verzögerung ist eine Wertung als Eingabe. Wo sie nach § 1334 ABGB beginnt, steht in `ABGB.Verzugszinsen`.
* § 456 Satz 2 sagt „Halbjahr“, ohne es zu bestimmen. Das Modell nimmt das Kalenderhalbjahr (1. 1. und 1. 7.) als Lesart; ein Beispiel zeigt den Unterschied (30. 6. und 1. 7.: Zinssatz des alten bzw. neuen Halbjahrs, `halbjahr_beispiele`). Ein anderes Halbjahr (etwa ab dem Verzugsbeginn) wird nicht gerechnet.
* § 456 Satz 3 sagt „Soweit der Schuldner für die Verzögerung aber nicht verantwortlich ist, hat er nur die in § 1000 Abs. 1 ABGB bestimmten Zinsen zu entrichten“. „Soweit“ lässt offen, ob die Verantwortung zeitlich, betragsmäßig oder nur im Ganzen geteilt werden kann; das Modell rechnet je Zeitabschnitt mit einer eigenen Wertung (der Aufrufer teilt den Verzug in Abschnitte) und entscheidet die Teilbarkeit nicht. Wann der Schuldner „verantwortlich“ ist, sagt der Text nicht (Wertung als Eingabe).
* § 456 Satz 1 nennt „9,2 Prozentpunkte über dem Basiszinssatz“ ohne den Basiszinssatz zu bestimmen und ohne Aussage für einen negativen Basiszinssatz: Das Modell rechnet den Satz als Summe; ergibt er eine negative Zahl, sagt der Text nichts (`none`).
* § 457 Satz 1 sagt „höchstens 30 Tage ab dem Empfang der Ware oder der Erbringung der Dienstleistung“. Wie der Tag des Empfangs mitzählt, sagt der Text nicht; das Modell nimmt die Zahl der Tage als Eingabe. Satz 2 verlangt für eine längere Frist die ausdrückliche Vereinbarung und lässt sie nur zu, „soweit dies für den Gläubiger nicht grob nachteilig ist“: eine notwendige, keine hinreichende Bedingung; die Rechtsfolge einer unzulässigen längeren Frist (Nichtigkeit, Kürzung auf 30 Tage) sagt § 457 nicht (anders § 459 Abs 1: „nichtig“).

## Befunde

* **Anwendungsbereich (`abschnitt_gilt_symmetrisch`, `abschnitt_beispiele`):** Der Abschnitt gilt für Rechtsgeschäfte zwischen Unternehmern und zwischen einem Unternehmer und einer juristischen Person des öffentlichen Rechts, unabhängig von der Reihenfolge der Parteien; für andere Paarungen sagt § 455 nichts.
* **Verzugszinssatz (`zinssatz_beispiele`, `zinssatz_monoton`):** Der Satz ist der Basiszinssatz plus 920 Basispunkte; für den nicht verantwortlichen Teil gilt der Satz des § 1000 Abs 1 ABGB (vier vom Hundert), bei offener Verantwortung steht der Satz nicht fest (`none`).
* **Halbjahr (`halbjahr_gleich`, `halbjahr_beispiele`):** Innerhalb eines Kalenderhalbjahrs gilt der Basiszinssatz seines ersten Kalendertags; am 30. 6. der des 1. 1., am 1. 7. der des 1. 7.
* **Zinsen (`zinsen_beispiele`, `zinsen_monoton_in_tagen`, `zinsen_bei_400bp_wie_abgb`, `zinsen_ein_abschnitt`, `zinsen_zwei_halbjahre`):** Bei verantwortlicher Verzögerung gebühren Zinsen zum Satz des § 456, bei nicht verantwortlicher zum gesetzlichen Satz; sie wachsen mit den Tagen, und bei einem Satz von 400 Basispunkten stimmen beide Rechnungen überein. Reicht die Verzögerung über eine Halbjahresgrenze, sind die Zinsen die Summe der Abschnitte, jeder mit dem Basiszinssatz seines Halbjahres (zum Beispiel 67 Cent statt 66 oder 69 bei einem einzigen Satz).
* **Forderungsart (`forderungsart_unerheblich`):** Dass die Geldforderung eine Hauptleistung, eine Nebenpflicht oder Schadenersatz betrifft, ändert nichts (RS0120608).
* **Geschäftsanteile (`kaufpreis_geschaeftsanteile_spannung`, `lesarten_gleich_ausser_geschaeftsanteile`):** Beim Kaufpreis für Geschäftsanteile unter GmbH-Gesellschaftern gehen Wortlaut und Rechtssatz auseinander (Ergebnis `offen`), es sei denn, beide betreiben ein Unternehmen mit Anteilshandel (beide Lesarten `ja`).
* **Abnahmeverfahren (`abnahme_grenzfaelle`, `abnahme_bis_grenze`, `abnahme_ueber_grenze`, `abnahme_beispiele`):** Bis zu 30 Tagen verbietet § 457 die Dauer nicht (die Obergrenze verbietet nur das Darüber; ob sie sonst zulässig ist, sagt § 457 nicht); darüber steht § 457 nur bei ausdrücklicher Vereinbarung und nicht grob nachteiligem Ergebnis nicht entgegen; ohne ausdrückliche Vereinbarung oder bei feststehender grober Nachteiligkeit ist die längere Dauer nach § 457 verboten.

**Annahmen:**
* Beträge in ganzen Cent, Zinssätze in Basispunkten, 365 Tage je Jahr (siehe Kopf). Der Basiszinssatz ist eine Eingabe (zum Beispiel aus einer Tabelle je Halbjahr); die Zahlen der Beispiele sind keine amtlichen Werte.
* Wer Unternehmer ist und was eine Verzögerung ist, entscheidet der Aufrufer; § 455 bis § 457 definieren es nicht.
* Die Dauer des Abnahmeverfahrens (§ 457) ist eine Höchstdauer in Tagen ab Empfang oder Erbringung und Eingabe: Ob der Empfangstag mitzählt, sagt der Text nicht, und die Höchstdauer wird nicht auf einen Werktag verschoben (keine Frist für eine Handlung, daher kein Fristende mit Kalender). Das Modell fragt, ob § 457 die Dauer verbietet; „zulässig“ sagt es nicht.

## Nicht modelliert

* Die Bestimmung des Basiszinssatzes (Verordnung, Veröffentlichung), der Beginn der Verzögerung (siehe `ABGB.Verzugszinsen`), Zinseszinsen, Währung und Rundung über Jahresgrenzen, die Teilbarkeit der Verantwortung („soweit“), die Rechtsfolge einer unzulässig langen Abnahmefrist und die Frage, ob die Erweiterung des § 455 auf juristische Personen des öffentlichen Rechts auch für die Rechtssätze zu § 456 gilt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 455 bis 457 UGB, OGH RS0120608, RS0132432 (Anwendungsbereich, Verzugszinssatz mit Halbjahres-Basiszinssatz, nicht verantwortliche Verzögerung, Abnahmeverfahren) | `abschnitt_gilt_symmetrisch`, `zinssatz_beispiele`, `halbjahr_beispiele`, `zinsen_beispiele`, `zinsen_zwei_halbjahre`, `forderungsart_unerheblich`, `kaufpreis_geschaeftsanteile_spannung`, `abnahme_grenzfaelle`

namespace AustrianLawLean.UGB.Zahlungsverzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KSchG.Ruecktrittsfolgen (gesetzlicheZinsenCent)

/-! ## § 455: Anwendungsbereich -/

/-- Die Partei eines Rechtsgeschäfts für § 455: ein Unternehmer (auch eine juristische Person des öffentlichen Rechts, die selbst Unternehmer ist), eine juristische Person des öffentlichen Rechts, die kein Unternehmer ist, oder eine andere Person (etwa ein Verbraucher). -/
inductive Partei where
  | unternehmer
  | juristischePersonOeffentlichenRechts
  | andere
  deriving DecidableEq, Repr

/-- § 455: Dieser Abschnitt gilt für Rechtsgeschäfte zwischen Unternehmern sowie für Rechtsgeschäfte zwischen einem Unternehmer und einer juristischen Person des öffentlichen Rechts (`ja`, gleichgültig, welche Partei die eine und welche die andere ist); für andere Paarungen sagt § 455 nichts (`offen`, nicht `nein`).
    @key p455/t1 -/
def abschnittGilt : Partei → Partei → Wertung
  | .unternehmer, .unternehmer => .ja
  | .unternehmer, .juristischePersonOeffentlichenRechts => .ja
  | .juristischePersonOeffentlichenRechts, .unternehmer => .ja
  | _, _ => .offen

/-- **Befund (§ 455):** Die Geltung hängt nicht von der Reihenfolge der Parteien ab. -/
theorem abschnitt_gilt_symmetrisch (a b : Partei) : abschnittGilt a b = abschnittGilt b a := by
  cases a <;> cases b <;> rfl

/-- Beispiele: Unternehmer unter sich und mit einer juristischen Person des öffentlichen Rechts `ja` (beide Richtungen); zwei solche Personen oder ein Verbraucher: nichts gesagt (`offen`). -/
theorem abschnitt_beispiele :
    abschnittGilt .unternehmer .unternehmer = .ja ∧ abschnittGilt .unternehmer .juristischePersonOeffentlichenRechts = .ja ∧
    abschnittGilt .juristischePersonOeffentlichenRechts .unternehmer = .ja ∧
    abschnittGilt .juristischePersonOeffentlichenRechts .juristischePersonOeffentlichenRechts = .offen ∧
    abschnittGilt .unternehmer .andere = .offen ∧ abschnittGilt .andere .unternehmer = .offen := by decide

/-! ## § 456 Satz 1 und 2: Verzugszinssatz -/

/-- Der Zuschlag auf den Basiszinssatz in Basispunkten: 9,2 Prozentpunkte (§ 456 Satz 1). -/
def zuschlagBp : Int := 920

/-- § 456 Satz 1: Der gesetzliche Zinssatz bei Verzögerung der Zahlung von Geldforderungen: 9,2 Prozentpunkte über dem Basiszinssatz (beide in Basispunkten; ein negativer Basiszinssatz ist möglich).
    @key p456/t1/satz1 -/
def verzugszinssatzBp (basiszinssatzBp : Int) : Int := basiszinssatzBp + zuschlagBp

/-- Der Beginn des Kalenderhalbjahrs, in dem `tag` liegt (1. 1. oder 1. 7.): Lesart von „Halbjahr“ (siehe Spannungen, Wortlautfragen). -/
def halbjahresbeginn (tag : Datum) : Datum := if tag.monat ≤ 6 then ⟨tag.jahr, 1, 1⟩ else ⟨tag.jahr, 7, 1⟩

/-- § 456 Satz 2: Der Basiszinssatz, der am ersten Kalendertag eines Halbjahres gilt, ist für das jeweilige Halbjahr maßgebend: `basiszinssatzAm` liefert den Basiszinssatz in Basispunkten, der an einem Tag gilt (Eingabe); maßgebend für `tag` ist der des Halbjahrsbeginns.
    @key p456/t1/satz2 -/
def massgeblicherBasiszinssatzBp (basiszinssatzAm : Datum → Int) (tag : Datum) : Int := basiszinssatzAm (halbjahresbeginn tag)

/-- **Befund (§ 456 Satz 2):** Zwei Tage im selben Kalenderhalbjahr haben denselben maßgeblichen Basiszinssatz. -/
theorem halbjahr_gleich (f : Datum → Int) (a b : Datum) (hj : a.jahr = b.jahr) (hh : a.monat ≤ 6 ↔ b.monat ≤ 6) :
    massgeblicherBasiszinssatzBp f a = massgeblicherBasiszinssatzBp f b := by
  unfold massgeblicherBasiszinssatzBp halbjahresbeginn
  by_cases h : a.monat ≤ 6
  · have h' : b.monat ≤ 6 := hh.mp h
    simp [h, h', hj]
  · have h' : ¬ b.monat ≤ 6 := fun x => h (hh.mpr x)
    simp [h, h', hj]

/-- Beispiele (Zahlen erfunden, keine amtlichen Werte): Der Basiszinssatz des 1. 1. 2026 (3,00 Prozent) gilt bis einschließlich 30. 6., der des 1. 7. 2026 (3,50 Prozent) ab 1. 7.; der Zuschlag macht 12,20 und 12,70 Prozent. -/
theorem halbjahr_beispiele :
    let f : Datum → Int := fun d => if d = ⟨2026, 1, 1⟩ then 300 else if d = ⟨2026, 7, 1⟩ then 350 else 0
    massgeblicherBasiszinssatzBp f ⟨2026, 1, 1⟩ = 300 ∧ massgeblicherBasiszinssatzBp f ⟨2026, 6, 30⟩ = 300 ∧
    massgeblicherBasiszinssatzBp f ⟨2026, 7, 1⟩ = 350 ∧ massgeblicherBasiszinssatzBp f ⟨2026, 12, 31⟩ = 350 ∧
    verzugszinssatzBp (massgeblicherBasiszinssatzBp f ⟨2026, 6, 30⟩) = 1220 ∧ verzugszinssatzBp (massgeblicherBasiszinssatzBp f ⟨2026, 7, 1⟩) = 1270 := by
  decide

/-! ## § 456 Satz 3: Verantwortung für die Verzögerung -/

/-- Der Zinssatz des § 1000 Abs 1 ABGB in Basispunkten: vier vom Hundert (wie in `gesetzlicheZinsenCent`). -/
def gesetzlicherZinssatzBp : Int := 400

/-- § 456 Satz 1 und 3: Der Zinssatz für einen Zeitabschnitt der Verzögerung: bei Verantwortung des Schuldners der Satz des Satzes 1, soweit er nicht verantwortlich ist, der Satz des § 1000 Abs 1 ABGB; ist die Verantwortung offen, steht der Satz nicht fest (`none`); ein negativer Satz des Satzes 1 ist im Text nicht geregelt (`none`).
    @key p456/t1/satz1, p456/t1/satz3 -/
def zinssatzBp (verantwortlich : Wertung) (basiszinssatzBp : Int) : Option Int :=
  match verantwortlich with
  | .ja => if 0 ≤ verzugszinssatzBp basiszinssatzBp then some (verzugszinssatzBp basiszinssatzBp) else none
  | .nein => some gesetzlicherZinssatzBp
  | .offen => none

/-- **Befund (§ 456):** Der Satz ist bei Verantwortung des Schuldners nie niedriger als der Basiszinssatz plus 920 und wächst mit dem Basiszinssatz. -/
theorem zinssatz_monoton (b b' s s' : Int) (hb : b ≤ b') (h : zinssatzBp .ja b = some s) (h' : zinssatzBp .ja b' = some s') : s ≤ s' := by
  simp only [zinssatzBp, verzugszinssatzBp, zuschlagBp] at h h'
  by_cases h1 : 0 ≤ b + 920 <;> by_cases h2 : 0 ≤ b' + 920 <;> simp [h1, h2] at h h' <;> omega

/-- Beispiele (beidseitig an den Grenzen): Basiszinssatz 3,00 Prozent: 12,20 Prozent bei Verantwortung, vier Prozent ohne; offene Verantwortung: kein Satz; ein Basiszinssatz von minus 9,20 Prozent ergibt null (zulässig), minus 9,21 Prozent einen negativen Satz: nicht geregelt. -/
theorem zinssatz_beispiele :
    zinssatzBp .ja 300 = some 1220 ∧ zinssatzBp .nein 300 = some 400 ∧ zinssatzBp .offen 300 = none ∧
    zinssatzBp .ja (-920) = some 0 ∧ zinssatzBp .ja (-921) = none ∧ zinssatzBp .nein (-921) = some 400 := by decide

/-- Die Zinsen für einen Zeitabschnitt in Cent: Kapital mal Satz mal Tage, ein Jahr zu 365 Tagen, abgerundet (Annahme); bei nicht verantwortlicher Verzögerung nach `gesetzlicheZinsenCent`; `none`, wenn der Satz nicht feststeht.
    @key p456/t1/satz1, p456/t1/satz3 -/
def zinsenCent (verantwortlich : Wertung) (basiszinssatzBp : Int) (kapitalCent tage : Nat) : Option Nat :=
  match verantwortlich with
  | .ja => (zinssatzBp .ja basiszinssatzBp).map fun s => kapitalCent * s.toNat * tage / (10000 * 365)
  | .nein => some (gesetzlicheZinsenCent kapitalCent tage)
  | .offen => none

/-- Ein Zeitabschnitt der Verzögerung für die Zinsrechnung: ein Tag des Abschnitts (er bestimmt das Halbjahr und damit den maßgeblichen Basiszinssatz), die Zahl der Tage und die Verantwortung des Schuldners in diesem Abschnitt. Ein Abschnitt darf die Grenze eines Halbjahres nicht überschreiten (der Aufrufer teilt dort). -/
structure Abschnitt where
  tag : Datum
  tage : Nat
  verantwortlich : Wertung

/-- § 456 Satz 1 bis 3 über mehrere Abschnitte: Die Zinsen sind die Summe der Zinsen der Abschnitte, jeder mit dem Basiszinssatz seines Halbjahres (`massgeblicherBasiszinssatzBp`, Satz 2) und seiner Verantwortung (Satz 3); `none`, wenn ein Abschnitt keinen feststehenden Satz hat. `zinsenCent` rechnet dagegen mit einem einzigen Basiszinssatz für die ganze Dauer und ist nur innerhalb eines Halbjahres der Maßstab.
    @key p456/t1/satz1, p456/t1/satz2, p456/t1/satz3 -/
def zinsenCentAbschnitte (basiszinssatzAm : Datum → Int) (kapitalCent : Nat) : List Abschnitt → Option Nat
  | [] => some 0
  | a :: rest =>
    match zinsenCent a.verantwortlich (massgeblicherBasiszinssatzBp basiszinssatzAm a.tag) kapitalCent a.tage, zinsenCentAbschnitte basiszinssatzAm kapitalCent rest with
    | some x, some y => some (x + y)
    | _, _ => none

/-- **Befund (§ 456 Satz 2):** Ein einziger Abschnitt rechnet wie `zinsenCent` mit dem Basiszinssatz seines Halbjahres. -/
theorem zinsen_ein_abschnitt (f : Datum → Int) (k : Nat) (a : Abschnitt) :
    zinsenCentAbschnitte f k [a] = zinsenCent a.verantwortlich (massgeblicherBasiszinssatzBp f a.tag) k a.tage := by
  simp only [zinsenCentAbschnitte]
  cases h : zinsenCent a.verantwortlich (massgeblicherBasiszinssatzBp f a.tag) k a.tage <;> simp

/-- Beispiel über die Halbjahresgrenze (Zahlen erfunden, Kapital 100 000 Cent, Verantwortung `ja`): Der 30. 6. 2026 (maßgeblich 3,00 Prozent, 12,20 Prozent) bringt einen Tag Zinsen von 33 Cent, der 1. 7. 2026 (3,50 Prozent, 12,70 Prozent) einen von 34 Cent, zusammen 67 Cent; ein einziger Satz für beide Tage ergäbe 66 (3,00 Prozent) oder 69 Cent (3,50 Prozent). Mit offener Verantwortung im zweiten Abschnitt gibt es keine Zahl; ohne Verantwortung dort gilt für ihn der Satz des § 1000 Abs 1 ABGB (33 plus 10 Cent). -/
theorem zinsen_zwei_halbjahre :
    let f : Datum → Int := fun d => if d = ⟨2026, 1, 1⟩ then 300 else if d = ⟨2026, 7, 1⟩ then 350 else 0
    zinsenCentAbschnitte f 100000 [⟨⟨2026, 6, 30⟩, 1, .ja⟩, ⟨⟨2026, 7, 1⟩, 1, .ja⟩] = some 67 ∧
    zinsenCent .ja 300 100000 2 = some 66 ∧ zinsenCent .ja 350 100000 2 = some 69 ∧
    zinsenCentAbschnitte f 100000 [⟨⟨2026, 6, 30⟩, 1, .ja⟩, ⟨⟨2026, 7, 1⟩, 1, .offen⟩] = none ∧
    zinsenCentAbschnitte f 100000 [⟨⟨2026, 6, 30⟩, 1, .ja⟩, ⟨⟨2026, 7, 1⟩, 1, .nein⟩] = some 43 := by decide

/-- **Befund (§ 456):** Mit mehr Tagen gebühren nie weniger Zinsen. -/
theorem zinsen_monoton_in_tagen (v : Wertung) (b : Int) (k t t' : Nat) (h : t ≤ t') (z z' : Nat)
    (hz : zinsenCent v b k t = some z) (hz' : zinsenCent v b k t' = some z') : z ≤ z' := by
  cases v
  · simp [zinsenCent, zinssatzBp] at hz hz'
    obtain ⟨_, rfl⟩ := hz
    obtain ⟨_, rfl⟩ := hz'
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  · simp [zinsenCent] at hz hz'
    subst hz hz'
    unfold gesetzlicheZinsenCent
    exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
  · simp [zinsenCent] at hz

/-- **Befund (§ 456):** Bei einem Satz von 400 Basispunkten (Basiszinssatz minus 5,20 Prozent) rechnet § 456 wie der Zinssatz des § 1000 Abs 1 ABGB: dieselben Zinsen. -/
theorem zinsen_bei_400bp_wie_abgb (k t : Nat) : zinsenCent .ja (-520) k t = zinsenCent .nein 0 k t := by
  have h1 : k * 400 * t = 100 * (k * 4 * t) := by
    show k * (100 * 4) * t = 100 * (k * 4 * t)
    ac_rfl
  simp only [zinsenCent, zinssatzBp, verzugszinssatzBp, zuschlagBp, gesetzlicheZinsenCent]
  simp
  rw [h1]
  show 100 * (k * 4 * t) / (10000 * 365) = k * 4 * t / (100 * 365)
  rw [show 10000 * 365 = 100 * (100 * 365) from rfl, Nat.mul_div_mul_left _ _ (by decide)]

/-- Beispiele: 1000,00 EUR (100 000 Cent) ein Jahr bei Basiszinssatz 3,00 Prozent und Verantwortung: 12,20 Prozent, 12 200 Cent; nicht verantwortlich: vier Prozent, 4 000 Cent; 365 Tage minus einer: abgerundet; offene Verantwortung: keine Zahl. -/
theorem zinsen_beispiele :
    zinsenCent .ja 300 100000 365 = some 12200 ∧ zinsenCent .nein 300 100000 365 = some 4000 ∧
    zinsenCent .ja 300 100000 364 = some 12166 ∧ zinsenCent .ja 300 100000 0 = some 0 ∧
    zinsenCent .offen 300 100000 365 = none ∧ zinsenCent .ja (-921) 100000 365 = none := by decide

/-! ## RS0120608: Art der Forderung ist unerheblich -/

/-- Die Art der Geldforderung, die verspätet bezahlt wird. -/
inductive Forderungsart where
  | hauptleistung
  | nebenpflicht
  | schadenersatz
  deriving DecidableEq, Repr

/-- § 456 Satz 1 nach dem Wortlaut: Die Verzugszinsen des § 456 gelten bei einer Verzögerung der Zahlung einer Geldforderung (`ja`), wenn der Abschnitt nach § 455 gilt; ist die Forderung keine Geldforderung, sagt Satz 1 nichts (`offen`, wie bei `abschnittGilt` für andere Paarungen; nicht `nein`); sonst folgt das Ergebnis den Wertungen. Die Art der Forderung ist unerheblich (RS0120608: auch Schadenersatz, jeder Vertragstyp, Hauptleistung oder Nebenpflicht).
    @key p456/t1/satz1 -/
def verzugszinsenGeltenWortlaut (a b : Partei) (geldforderung : Bool) (verzoegerung : Wertung) (_art : Forderungsart) : Wertung :=
  Wertung.und (abschnittGilt a b) (Wertung.und (if geldforderung then .ja else .offen) verzoegerung)

/-- **Befund (RS0120608):** Die Art der Forderung ändert das Ergebnis nicht (ausgewiesen: der Parameter wird nicht gelesen, weil der Rechtssatz sie ausdrücklich für unerheblich erklärt). -/
theorem forderungsart_unerheblich (a b : Partei) (g : Bool) (v : Wertung) (x y : Forderungsart) :
    verzugszinsenGeltenWortlaut a b g v x = verzugszinsenGeltenWortlaut a b g v y := rfl

/-- Die Lesart nach RS0132432: Beim Kaufpreis für Geschäftsanteile unter GmbH-Gesellschaftern gelten grundsätzlich keine unternehmerischen Verzugszinsen (`nein`), es sei denn, beide Gesellschafter betreiben ein Unternehmen, zu dessen Betrieb Erwerb und Veräußerung von Geschäftsanteilen gehört (dann das Ergebnis des Wortlauts); steht Letzteres nicht fest, ist es offen.
    @key p456/t1/satz1 -/
def verzugszinsenGeltenRechtssatz (kaufpreisGeschaeftsanteileUnterGesellschaftern : Bool) (beideBetreibenAnteilshandel : Wertung)
    (wortlaut : Wertung) : Wertung :=
  if kaufpreisGeschaeftsanteileUnterGesellschaftern then
    match beideBetreibenAnteilshandel with
    | .ja => wortlaut
    | .nein => .nein
    | .offen => .offen
  else wortlaut

/-- Zwei Lesarten: Stimmen sie überein, steht das Ergebnis fest, sonst ist es `offen`. -/
def lesartenGleich (a b : Wertung) : Wertung := if a = b then a else .offen

/-- Die Verzugszinsen des § 456 gelten, wenn Wortlaut und Rechtssatz übereinstimmen; gehen sie auseinander (Kaufpreis für Geschäftsanteile unter Gesellschaftern), ist es `offen`. -/
def verzugszinsenGelten (a b : Partei) (geldforderung : Bool) (verzoegerung : Wertung) (art : Forderungsart)
    (kaufpreisGeschaeftsanteile : Bool) (beideBetreibenAnteilshandel : Wertung) : Wertung :=
  let w := verzugszinsenGeltenWortlaut a b geldforderung verzoegerung art
  lesartenGleich w (verzugszinsenGeltenRechtssatz kaufpreisGeschaeftsanteile beideBetreibenAnteilshandel w)

/-- **Befund (Spannung RS0132432):** Beim Kaufpreis für Geschäftsanteile gehen die Lesarten auseinander: Zwei Unternehmer, Geldforderung, Verzögerung (`ja`), beide Gesellschafter ohne Anteilshandel (`nein`): Wortlaut `ja`, Rechtssatz `nein`, Ergebnis `offen`; mit Anteilshandel beider `ja`; ohne Kaufpreis für Geschäftsanteile `ja`; steht der Anteilshandel nicht fest, `offen`. -/
theorem kaufpreis_geschaeftsanteile_spannung :
    verzugszinsenGelten .unternehmer .unternehmer true .ja .hauptleistung true .nein = .offen ∧
    verzugszinsenGelten .unternehmer .unternehmer true .ja .hauptleistung true .ja = .ja ∧
    verzugszinsenGelten .unternehmer .unternehmer true .ja .hauptleistung false .nein = .ja ∧
    verzugszinsenGelten .unternehmer .unternehmer true .ja .hauptleistung true .offen = .offen ∧
    verzugszinsenGeltenRechtssatz true .nein .ja = .nein ∧ verzugszinsenGeltenWortlaut .unternehmer .unternehmer true .ja .hauptleistung = .ja := by decide

/-- **Befund (Spannung RS0132432):** Wortlaut und Rechtssatz gehen nur auseinander, wenn es der Kaufpreis für Geschäftsanteile ist und nicht feststeht, dass beide Gesellschafter Anteilshandel betreiben; in jedem anderen Fall gilt, was der Wortlaut sagt. -/
theorem lesarten_gleich_ausser_geschaeftsanteile (a b : Partei) (g : Bool) (v : Wertung) (art : Forderungsart) (k : Bool) (h : Wertung)
    (hk : k = false ∨ h = .ja) : verzugszinsenGelten a b g v art k h = verzugszinsenGeltenWortlaut a b g v art := by
  unfold verzugszinsenGelten verzugszinsenGeltenRechtssatz lesartenGleich
  rcases hk with hk | hk <;> subst hk <;> simp

/-- Beispiele: Geldforderung und Verzögerung zwischen Unternehmern `ja`; keine Geldforderung `offen`; Verbraucher auf einer Seite: offen; offene Verzögerung: offen; die Art der Forderung ändert nichts. -/
theorem verzugszinsen_beispiele :
    verzugszinsenGelten .unternehmer .unternehmer true .ja .schadenersatz false .nein = .ja ∧
    verzugszinsenGelten .unternehmer .unternehmer false .ja .hauptleistung false .nein = .offen ∧
    verzugszinsenGelten .unternehmer .andere true .ja .hauptleistung false .nein = .offen ∧
    verzugszinsenGelten .unternehmer .unternehmer true .offen .nebenpflicht false .nein = .offen ∧
    verzugszinsenGelten .unternehmer .juristischePersonOeffentlichenRechts true .nein .hauptleistung false .nein = .nein ∧
    verzugszinsenGelten .unternehmer .unternehmer false .nein .hauptleistung false .nein = .nein := by decide

/-! ## § 457: Abnahme- oder Überprüfungsverfahren -/

/-- Die Obergrenze für die Dauer eines Abnahme- oder Überprüfungsverfahrens ab Empfang der Ware oder Erbringung der Dienstleistung in Tagen (§ 457 Satz 1). -/
def hoechstdauerTage : Nat := 30

/-- § 457: Verbietet § 457 die Dauer des Abnahme- oder Überprüfungsverfahrens (in Tagen ab Empfang oder Erbringung)? Eine Dauer über 30 Tage ohne ausdrückliche Vereinbarung ist verboten (`ja`), ebenso eine ausdrücklich vereinbarte längere Dauer, die für den Gläubiger grob nachteilig ist (`ja`); bis 30 Tage oder bei ausdrücklicher Vereinbarung ohne grobe Nachteiligkeit steht § 457 nicht entgegen (`nein`: § 457 verbietet es nicht; ob die Dauer nach anderen Vorschriften zulässig ist, sagt § 457 nicht, und „zulässig“ wird nicht behauptet); ist die grobe Nachteiligkeit offen, ist es `offen`. Satz 1 setzt nur die Obergrenze („höchstens 30 Tage“), Satz 2 nennt notwendige Bedingungen („nur ausdrücklich“, „nur zulässig, soweit … nicht grob nachteilig“).
    @key p457/t1/satz1, p457/t1/satz2 -/
def dauerVerboten (dauerTage : Nat) (ausdruecklichVereinbart : Bool) (grobNachteiligFuerGlaeubiger : Wertung) : Wertung :=
  if dauerTage ≤ hoechstdauerTage then .nein
  else if ausdruecklichVereinbart then (match grobNachteiligFuerGlaeubiger with | .ja => .ja | .nein => .nein | .offen => .offen)
  else .ja

/-- Grenzfälle (beidseitig): 30 Tage steht § 457 nicht entgegen (`nein`, auch ohne ausdrückliche Vereinbarung), 31 Tage ohne ausdrückliche Vereinbarung ist verboten (`ja`), mit ausdrücklicher Vereinbarung nicht grob nachteilig `nein`, grob nachteilig `ja`, offen `offen`; 0 Tage `nein`. -/
theorem abnahme_grenzfaelle :
    dauerVerboten 30 false .ja = .nein ∧ dauerVerboten 30 false .nein = .nein ∧ dauerVerboten 31 false .nein = .ja ∧
    dauerVerboten 31 true .nein = .nein ∧ dauerVerboten 31 true .ja = .ja ∧ dauerVerboten 31 true .offen = .offen ∧
    dauerVerboten 0 false .nein = .nein := by decide

/-- **Befund (§ 457):** Über 30 Tagen ist die Dauer feststehend verboten genau dann, wenn sie nicht ausdrücklich vereinbart oder grob nachteilig ist; § 457 steht ihr feststehend nicht entgegen genau dann, wenn sie ausdrücklich vereinbart und nicht grob nachteilig ist; sonst bleibt es `offen`. -/
theorem abnahme_ueber_grenze (d : Nat) (e : Bool) (g : Wertung) (h : hoechstdauerTage < d) :
    (dauerVerboten d e g = .ja ↔ e = false ∨ g = .ja) ∧ (dauerVerboten d e g = .nein ↔ e = true ∧ g = .nein) ∧
    (dauerVerboten d e g = .offen ↔ e = true ∧ g = .offen) := by
  have h' : ¬ d ≤ hoechstdauerTage := by omega
  cases e <;> cases g <;> simp [dauerVerboten, h']

/-- **Befund (§ 457 Satz 1):** Bis zu 30 Tagen verbietet § 457 die Dauer nicht, gleichgültig, was sonst eingegeben ist (die Obergrenze verbietet nur das Darüber). -/
theorem abnahme_bis_grenze (d : Nat) (e : Bool) (g : Wertung) (h : d ≤ hoechstdauerTage) : dauerVerboten d e g = .nein := by
  simp [dauerVerboten, h]

theorem abnahme_beispiele :
    dauerVerboten 29 true .ja = .nein ∧ dauerVerboten 60 true .nein = .nein ∧ dauerVerboten 60 false .nein = .ja ∧
    dauerVerboten 60 true .ja = .ja ∧ dauerVerboten 60 true .offen = .offen := by decide

end AustrianLawLean.UGB.Zahlungsverzug
