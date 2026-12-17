import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Mindestsicherung: Wohnung, Zuweisung und Zusatzleistungen (§§ 6, 14 MSG Tir)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 6 `LTI40054545` (Fassung ab 1. Juli 2026), § 14 `LTI40054548` (ab 1. Juli 2026).

Zitate (wörtlich, Auszüge):
* **§ 6 Abs 1 Satz 1:** „Die Befriedigung des Wohnbedarfes kann durch Zuweisung einer Wohnung oder sonstigen Unterkunft an
  den Hilfesuchenden gewährt werden, sofern sich dieser im Zeitpunkt des Antrages nicht bereits drei Monate hindurch
  ununterbrochen in einem aufrechten Mietverhältnis befindet.“
* **§ 6 Abs 1 Satz 2:** „Hat in diesem Zeitpunkt ein aufrechtes Mietverhältnis nur einen kürzeren Zeitraum hindurch
  bestanden, so darf eine Wohnung oder sonstige Unterkunft dennoch nicht zugewiesen werden, wenn besonders
  berücksichtigungswürdige Gründe für die Beibehaltung der bestehenden Wohnsituation sprechen.“
* **§ 6 Abs 1 Satz 5 (Nutzfläche):** „Die Zuweisung darf nur erfolgen, wenn das Ausmaß der zur Verfügung stehenden
  Wohnnutzfläche ausreicht, um den Wohnbedarf des Hilfesuchenden […] angemessen abdecken zu können.“
* **§ 6 Abs 1 Satz 6 (Zustimmung):** „Eine Zuweisung ist jedenfalls zulässig, wenn der Hilfesuchende dieser ausdrücklich
  zustimmt.“
* **§ 6 Abs 3:** „Nimmt ein Hilfesuchender, dem eine Wohnung oder sonstige Unterkunft zugewiesen wurde, diese binnen vier
  Wochen ab der Zuweisung nicht an, so erlischt die Zuweisung. Ein weiterer Beitrag zur Befriedigung des Wohnbedarfes darf
  in diesem Fall für die Dauer von sechs Monaten nicht mehr gewährt werden.“
* **§ 14 Abs 1 lit a Z 1 und Z 2:** „Zur Vermeidung besonderer Härtefälle können zusätzlich zu Grundleistungen gewährt
  werden: a) Sachleistungen oder Geldleistungen, letztere entweder 1. im Ausmaß von monatlich höchstens 15 v. H. des
  Ausgangsbetrages nach der Ausgangsbetragsverordnung (§ 5a Abs. 2) oder 2. bei einmaliger Unterstützung im Ausmaß von
  höchstens 180 v. H. des Ausgangsbetrages nach der Ausgangsbetragsverordnung (§ 5a Abs. 2) pro Jahr“
* **§ 14 Abs 3 lit d und Satz 3, 4:** „Zur Vermeidung besonderer Härtefälle sind unabhängig von der Gewährung von
  Grundleistungen Geld- und Sachleistungen zur Befriedigung des Wohnbedarfes zum Zweck der Deckung folgender Kosten zu
  gewähren: […] d) der Kosten einer Kaution; […] Die Kosten einer Kaution sind höchstens im Ausmaß des dreifachen des nach
  § 5c Abs. 2 oder 3 zu gewährenden Betrages zu übernehmen. Übersteigt der Wohnaufwand den maßgebenden in der Verordnung
  nach § 5c Abs. 4 festgelegten Höchstbetrag um mehr als 15 v. H. so dürfen die Kosten einer Kaution nicht übernommen
  werden.“

Die Beträge (Ausgangsbetrag nach § 5a Abs 2, Höchstbeträge nach § 5c) stehen in Verordnungen und sind im Modell
Parameter. Der Modell-Betrag ist stets in Cent. Die Monatsgrenze „15 v. H.“ und die Jahresgrenze „180 v. H.“ werden
ohne Rundung verglichen (Vielfache von 100 mal Cent).

## Rechtsprechung

Abgefragt (17. 12. 2026, RIS): `judikatur "MSG Tir §6"` beim `Vwgh` (7 Rechtssätze, alle gelesen) und beim `Lvwg` (201 Treffer,
die ersten zehn nur nach den Normen gesichtet). Die Rechtssätze des VwGH betreffen § 6 in einer früheren Fassung (Abgeltung der
Wohnkosten, etwa VwGH Ro 2014/10/0103, ECLI:AT:VWGH:2015:RO2014100103.J04: Kreditrückzahlungen) oder andere Bestimmungen; zur
Zuweisung einer Wohnung nach § 6 Abs 1 und 3 der geltenden Fassung (ab 1. Juli 2026) und zu § 14 ist kein Rechtssatz zitiert.

## Befunde

* **Eine Zuweisung braucht die Wohnfläche, auch mit Zustimmung (`zustimmung_hilft_nicht_bei_flaeche`):** Die Nutzfläche ist
  Voraussetzung der Zuweisung; die Zustimmung nach Satz 6 ersetzt sie nicht (Wortlaut: „darf nur erfolgen, wenn“).
* **Vier Wochen (`erlischt_nach_vier_wochen`, `erloschen_feiertag`):** Die Zuweisung erlischt nicht bis zum 28. Tag nach der
  Zuweisung; ab dem 29. Tag erlischt sie, wenn sie nicht angenommen ist. Fällt der 28. Tag auf einen Samstag, Sonntag oder Feiertag,
  ist offen, ob die Frist auf den nächsten Werktag rückt (der Text sagt es nicht); das Modell gibt an diesen Tagen `offen`. Die Sechsmonatssperre steht nur als Zahl im Modell
  (`sperreMonate`); eine Rechnung über die Zeit gibt es nicht.
* **Kaution nach der Wohnkosten-Grenze (`kaution_grenze_115`):** Bei 115 v. H. des Höchstbetrages ist die Übernahme noch
  möglich, bei einem Cent mehr nicht (Lesart: „um mehr als 15 v. H.“). Zwischen 100 und 115 v. H. gilt nach Satz 1 nur eine
  anteilige Übernahme; das Modell sagt dort nur, dass die Übernahme nicht ausgeschlossen ist.
* **Zwölf Monatsleistungen zu je höchstens 15 v. H. bleiben unter 180 v. H. (`zwoelf_monate_einmal_zulaessig`):** Rechnung über beide
  Funktionen. Ob beide
  Grenzen im selben Jahr nebeneinander gelten, sagt der Wortlaut nicht; das Modell nimmt es nicht an.

## Nicht modelliert

* Ob eine Wohnung „angemessen“ und die Nutzfläche „einfacher Wohnverhältnisse“ ausreichend ist (Wertung ohne Modell; Parameter).
* Die besonders berücksichtigungswürdigen Gründe (§ 6 Abs 1 Satz 2) sind eine Wertung, die der Aufrufer ausdrücklich setzt.
* Mietverhältnis kürzer als ein Monat: im Modell nicht von ‚kein Mietverhältnis‘ (`mietMonate = 0`) unterscheidbar; das Ergebnis `ja`
  dort ist eine Lesart (Satz 2 spricht von einem ‚kürzeren Zeitraum‘). Die Monate sind die kleinste Einheit des Modells.
* Ob ein Fristende des § 6 Abs 3 an einem freien Tag verschoben wird (offen gelassen, siehe `annahmeRechtzeitig`) und die Wirkung der Sechsmonatssperre (`sperreMonate`
  ist nur eine Konstante, keine Aussage).
* § 14 Abs 2: Leistungen zur Befriedigung des Wohnbedarfes können in besonderen Härtefällen auch über die Höchstbeträge hinaus gewährt
  werden; `kautionNichtAusgeschlossen` ist nur die Regel des Abs 3 lit d.
* Die Kostenanteile bei Überschreitung zwischen 100 und 115 v. H. („nur anteilsmäßig“, Rundung): nicht modelliert.
* Erstausstattung, Haushaltsgeräte, Hausrat (§ 14 Abs 3 lit a bis c) und die Pauschalen der Verordnung nach § 14 Abs 4.
* Sachleistungen und die Hilfe zur Arbeit (§ 11), Selbstbehalt bei Zuweisung (§ 6 Abs 5) und Widerruf (§ 6 Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 14 MSG Tir (Zuweisung, Kaution, Zusatzleistungen) | `drei_monate_grenze`, `erloschen_feiertag`, `kaution_grenze_115`

namespace AustrianLawLean.TMSG.Leistungen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Lage bei der Zuweisung einer Wohnung nach § 6 Abs 1 und 3 (Tatsachen, keine Voreinstellung). -/
structure Zuweisungslage where
  /-- Dauer des aufrechten Mietverhältnisses im Zeitpunkt des Antrages in Monaten; 0 heißt: kein Mietverhältnis (Lesart). -/
  mietMonate : Nat
  /-- Die Wohnnutzfläche reicht aus (§ 6 Abs 1 Satz 5; der Text sagt ‚angemessen abdecken zu können‘, ein unbestimmter Rechtsbegriff, hier
      als entschieden eingegeben, `false` heißt ‚reicht nicht‘). -/
  flaecheAusreichend : Bool
  /-- Der Hilfesuchende stimmt ausdrücklich zu (§ 6 Abs 1 Satz 6, Tatsache). -/
  zustimmung : Bool
  /-- Besonders berücksichtigungswürdige Gründe für die Beibehaltung der Wohnsituation (§ 6 Abs 1 Satz 2). Wertung. -/
  beruecksichtigungswuerdig : Wertung

/-- § 6 Abs 1: Ist eine Zuweisung zulässig? Feststehend nein ohne ausreichende Fläche; Zustimmung macht zulässig; ab drei Monaten
    aufrechtem Mietverhältnis nein; bei kürzerem Mietverhältnis entscheidet die Wertung über die Beibehaltung. -/
def zuweisung (z : Zuweisungslage) : Wertung :=
  if !z.flaecheAusreichend then nein
  else if z.zustimmung then ja
  else if 3 ≤ z.mietMonate then nein
  else if z.mietMonate = 0 then ja
  else nicht z.beruecksichtigungswuerdig

/-- § 6 Abs 3 Satz 1: Ist die Annahme am Tag `annahme` noch „binnen vier Wochen ab der Zuweisung“? Die vier Wochen enden rechnerisch
    am Tag mit derselben Benennung vier Wochen nach dem Tag der Zuweisung (der Tag der Zuweisung zählt nicht mit; Art 3 und 4 EuFrÜb),
    also am 28. Tag danach. Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (Art 5 EuFrÜb, § 33
    Abs 2 AVG) oder nicht, sagt § 6 Abs 3 nicht, und Rechtsprechung dazu ist nicht abgefragt: offene Lesart. Deshalb rechnet das Modell
    mit `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`: bis zum rechnerischen Ende `ja`, nach dem verschobenen Ende `nein`,
    dazwischen `offen`. -/
def annahmeRechtzeitig (zuweisung annahme : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage zuweisung 28) annahme

/-- § 6 Abs 3 Satz 1: Die Zuweisung erlischt, wenn sie nicht binnen vier Wochen angenommen wird. `tag` ist der Tag der Annahme oder,
    solange sie nicht angenommen ist, der Tag, für den gefragt wird: `ja` heißt erloschen, `nein` nicht (oder noch nicht) erloschen,
    `offen` an den Tagen, an denen es von der Verschiebung des Fristendes abhängt (`annahmeRechtzeitig`). -/
def erloschen (zuweisung tag : Datum) : Wertung :=
  nicht (annahmeRechtzeitig zuweisung tag)

/-- § 6 Abs 3 Satz 2: Sechs Monate kein weiterer Beitrag zum Wohnbedarf nach dem Erlöschen. -/
def sperreMonate : Nat := 6

/-- § 14 Abs 1 lit a Z 1: Monatliche Geldleistung höchstens 15 v. H. des Ausgangsbetrages (beide in Cent), ohne Rundung. -/
def monatlichZulaessig (ausgangsbetrag betrag : Nat) : Bool :=
  betrag * 100 ≤ ausgangsbetrag * 15

/-- § 14 Abs 1 lit a Z 2: Einmalige Unterstützung höchstens 180 v. H. des Ausgangsbetrages pro Jahr. -/
def einmalZulaessig (ausgangsbetrag betrag : Nat) : Bool :=
  betrag * 100 ≤ ausgangsbetrag * 180

/-- § 14 Abs 3 lit d Satz 2: Die Kaution ist höchstens das Dreifache des Betrages nach § 5c Abs 2 oder 3. -/
def kautionObergrenze (betrag : Nat) : Nat := 3 * betrag

/-- § 14 Abs 3 lit d Satz 3: Übersteigt der Wohnaufwand den Höchstbetrag um mehr als 15 v. H., darf die Kaution nicht übernommen
    werden. `true` heißt nur: nicht nach Satz 3 ausgeschlossen (Wohnaufwand höchstens 115 v. H. des Höchstbetrages, beide in Cent). Zwischen
    100 und 115 v. H. sind die Kosten nach Satz 1 nur anteilsmäßig zu übernehmen (nicht modelliert); `true` heißt also nicht ‚voll übernehmbar‘. -/
def kautionNichtAusgeschlossen (aufwand hoechstbetrag : Nat) : Bool :=
  aufwand * 100 ≤ hoechstbetrag * 115

/-- Muster: Zuweisung mit `m` Monaten aufrechtem Mietverhältnis, Fläche ausreichend, keine Zustimmung, Gründe offen. -/
def musterZuweisung (m : Nat) : Zuweisungslage :=
  { mietMonate := m, flaecheAusreichend := true, zustimmung := false, beruecksichtigungswuerdig := offen }

/-- Die Fläche ist Voraussetzung, auch mit ausdrücklicher Zustimmung. -/
theorem zustimmung_hilft_nicht_bei_flaeche :
    zuweisung { musterZuweisung 0 with flaecheAusreichend := false, zustimmung := true } = nein := by
  decide

/-- Grenze der Dreimonatsregel: zwei Monate Mietverhältnis entscheidet die Wertung, drei Monate verbieten die Zuweisung. -/
theorem drei_monate_grenze :
    zuweisung { musterZuweisung 2 with beruecksichtigungswuerdig := nein } = ja ∧
    zuweisung { musterZuweisung 2 with beruecksichtigungswuerdig := ja } = nein ∧
    zuweisung { musterZuweisung 3 with beruecksichtigungswuerdig := nein } = nein := by
  decide

/-- Ohne Mietverhältnis (Lesart: 0 Monate) ist die Zuweisung zulässig, solange die Fläche reicht. -/
theorem ohne_mietverhaeltnis_zulaessig :
    zuweisung (musterZuweisung 0) = ja := by
  decide

/-- Die Frist von vier Wochen an einem Werktag: Zuweisung am Montag, 2. 3. 2026; am Montag, 30. 3. 2026 (28. Tag) ist die Zuweisung noch
    nicht erloschen, am 31. 3. 2026 ist sie erloschen. -/
theorem erlischt_nach_vier_wochen :
    erloschen ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = nein ∧ erloschen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = ja := by
  decide +kernel

/-- Fristende auf einem Feiertag: Zuweisung am 10. 11. 2026, das rechnerische Ende ist Dienstag, 8. 12. 2026 (Mariä Empfängnis). Am 8. 12.
    ist die Annahme rechtzeitig, am 9. 12. hängt es an der Verschiebung (`offen`), am 10. 12. ist die Zuweisung erloschen. -/
theorem erloschen_feiertag :
    erloschen ⟨2026, 11, 10⟩ ⟨2026, 12, 8⟩ = nein ∧ erloschen ⟨2026, 11, 10⟩ ⟨2026, 12, 9⟩ = offen ∧
      erloschen ⟨2026, 11, 10⟩ ⟨2026, 12, 10⟩ = ja := by
  decide +kernel

/-- Grenze der Kaution: genau 115 v. H. des Höchstbetrages noch übernehmbar, ein Cent mehr nicht. -/
theorem kaution_grenze_115 :
    kautionNichtAusgeschlossen 115000 100000 = true ∧ kautionNichtAusgeschlossen 115001 100000 = false := by
  decide

/-- Grenze der Monatsleistung: bei einem angenommenen Ausgangsbetrag von 1 229,89 Euro (Beispiel, kein Verordnungsbetrag) sind
    184,48 Euro (18 448 Cent) zulässig, 184,49 Euro nicht. -/
theorem monatlich_grenze :
    monatlichZulaessig 122989 18448 = true ∧ monatlichZulaessig 122989 18449 = false := by
  decide

/-- Zwölf Monatsleistungen, die je an der Monatsgrenze zulässig sind, sind zusammen auch als Einmalleistung zulässig (Rechnung über
    `monatlichZulaessig` und `einmalZulaessig`, keine Aussage darüber, ob beide Grenzen nebeneinander gelten). -/
theorem zwoelf_monate_einmal_zulaessig (a b : Nat) (h : monatlichZulaessig a b = true) :
    einmalZulaessig a (12 * b) = true := by
  unfold monatlichZulaessig einmalZulaessig at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Die Kaution ist höchstens das Dreifache des Betrages. -/
example : kautionObergrenze 50000 = 150000 := by decide

end AustrianLawLean.TMSG.Leistungen
