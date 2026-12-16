import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung, Einbehaltung und Fiskalvertreter (§ 27 UStG 1994)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 27 (`NOR40246180`).

Die Bestimmungen über die Haftung stehen neben der Steuerschuld des § 19 (anderes Paket). Der Inhalt der Verordnungen nach § 27 Abs 1 und Abs 7 steht nicht im Gesetz und ist nicht Gegenstand dieses Moduls.

Zitate:
* **§ 27 UStG:**
  * § 27 Abs 1 Satz 1: „Folgende Personen haften für die Steuer, wenn sie nicht mit ausreichender Sorgfalt davon ausgehen können, dass der Steuerpflichtige seinen abgabenrechtlichen Pflichten nachkommt:“
  * § 27 Abs 1 Z 1: „Unternehmer, die eine Aufzeichnungspflicht gemäß § 18 Abs. 11 haben, für die Steuer auf die von dieser Bestimmung erfassten Umsätze;“
  * § 27 Abs 1 Z 2: „Unternehmer, die an einem innergemeinschaftlichen Versandhandel oder einem Einfuhr-Versandhandel beteiligt sind, für die im Rahmen des Versandhandels anfallende Steuer;“
  * § 27 Abs 1 Z 3: „Unternehmer, die an einer sonstigen Leistung an einen Nichtunternehmer, die durch die Nutzung einer elektronischen Schnittstelle, beispielsweise eines Marktplatzes, einer Plattform, eines Portals oder Ähnlichem unterstützt oder angebahnt wird, beteiligt sind, für die im Rahmen dieser sonstigen Leistung anfallende Steuer.“
  * § 27 Abs 1 Schlussteil: „Der Bundesminister für Finanzen legt mit Verordnung fest, wann keine ausreichende Sorgfalt im Sinne dieser Bestimmung vorliegt und welche Unternehmer als an einer Leistung im Sinne der Z 2 und 3 beteiligt gelten.“
  * § 27 Abs 4 Satz 1: „Erbringt ein Unternehmer, der im Inland weder einen Wohnsitz (Sitz) noch seinen gewöhnlichen Aufenthalt oder eine Betriebsstätte hat, im Inland eine steuerpflichtige Leistung (ausgenommen die entgeltliche Duldung der Benützung von Bundesstraßen, die in § 3a Abs. 11a genannten Leistungen, die Vermietung von Grundstücken sowie Versandhandelslieferungen an einen Abnehmer gemäß Art. 3 Abs. 4 und Lieferungen von elektronischen Schnittstellen gemäß § 3 Abs. 3a Z 2, wenn eine Sonderregelung gemäß § 25b oder Art. 25a oder eine Sonderregelung gemäß Art. 369l bis 369x der Richtlinie 2006/112/EG oder gemäß Art. 369a bis 369k der Richtlinie 2006/112/EG in einem anderen Mitgliedstaat in Anspruch genommen wird), hat der Leistungsempfänger, wenn er eine juristische Person des öffentlichen Rechts ist oder ein Unternehmer, für dessen Unternehmen die Leistung ausgeführt wird, die auf diese Leistung entfallende Umsatzsteuer einzubehalten und im Namen und für Rechnung des leistenden Unternehmers an das für diesen zuständige Finanzamt abzuführen.“
  * § 27 Abs 4 Satz 2: „Kommt der Leistungsempfänger dieser Verpflichtung nicht nach, so haftet er für den hiedurch entstehenden Steuerausfall.“
  * § 27 Abs 5 Satz 1: „Auf Verlangen eines Organs des Zollamtes Österreich, soweit es sich um Vorgänge im Zusammenhang mit dem grenzüberschreitenden Warenverkehr handelt, oder des Finanzamtes ist die Besichtigung von in Transportmitteln oder Transportbehältnissen beförderten, abgeholten oder verbrachten Gegenständen sowie die Einsichtnahme in die diese Gegenstände begleitenden Geschäftspapiere wie Frachtbriefe, Lieferscheine, Rechnungen und dergleichen zu gestatten.“
  * § 27 Abs 5 Satz 2: „Die mit der Ausübung der Aufsicht beauftragten Organe haben sich zu Beginn der Amtshandlung unaufgefordert über ihre Person und darüber auszuweisen, dass sie zur Ausübung der Aufsicht berechtigt sind.“
  * § 27 Abs 6 Satz 1: „Unternehmer, die Postdienste im Sinne des Postgesetzes 1997, BGBl. I Nr. 18/1998, oder des Postmarktgesetzes, BGBl. I Nr. 123/2009, erbringen, haben über Verlangen der Abgabenbehörde Auskunft über im grenzüberschreitenden Warenverkehr erfolgte Lieferungen von nicht im Inland ansässigen Unternehmern an Abnehmer im Inland zu erteilen.“
  * § 27 Abs 6 Satz 2: „Die Abgabenbehörde ist berechtigt, Auskunft über alle für die Erhebung von Abgaben erforderlichen Tatsachen zu verlangen, insbesondere die Namen und Adressen der liefernden Unternehmer und der Empfänger der Lieferungen, sowie die Anzahl der Lieferungen.“
  * § 27 Abs 7 Satz 1: „Ein Unternehmer, der im Inland weder Wohnsitz noch Sitz oder Betriebsstätte hat und der steuerpflichtige Umsätze im Inland tätigt, kann einen nach Abs. 8 zugelassenen Bevollmächtigten (Fiskalvertreter), der auch Zustellungsbevollmächtigter sein muss, beauftragen und dem Finanzamt bekannt geben.“
  * § 27 Abs 7 Satz 2: „Ein Unternehmer, der im Gemeinschaftsgebiet weder Wohnsitz noch Sitz oder Betriebsstätte hat und der steuerpflichtige Umsätze im Inland tätigt, ausgenommen solche, für die der Leistungsempfänger gemäß § 27 Abs. 4 haftet, hat einen nach Abs. 8 zugelassenen Bevollmächtigten (Fiskalvertreter), der auch Zustellungsbevollmächtigter sein muss, zu beauftragen und dem Finanzamt bekannt zu geben.“
  * § 27 Abs 7 Satz 3: „Das gilt nicht, wenn mit dem Staat, in dem dieser Unternehmer seinen Wohnsitz oder Sitz hat, eine Rechtsvereinbarung über die gegenseitige Amtshilfe, deren Anwendungsbereich mit dem der Richtlinien 2010/24/EU über die Amtshilfe bei der Beitreibung von Forderungen in Bezug auf bestimmte Steuern, Abgaben und sonstige Maßnahmen, ABl. Nr. L 84 vom 31.03.2010 S. 1 und 2011/16/EU über die Zusammenarbeit der Verwaltungsbehörden im Bereich der Besteuerung und zur Aufhebung der Richtlinie 77/799/EWG, ABl. Nr. L 64 vom 11.03.2011 S. 1 sowie der Verordnung (EU) Nr. 904/2010 über die Zusammenarbeit der Verwaltungsbehörden und die Betrugsbekämpfung auf dem Gebiet der Mehrwertsteuer, ABl. Nr. L 268 vom 12.10.2010 S. 1, vergleichbar ist, besteht.“
  * § 27 Abs 7 Satz 4: „Der Bundesminister für Finanzen stellt mit Verordnung fest, wenn eine solche Rechtsvereinbarung besteht.“
  * § 27 Abs 8 Satz 1: „Zugelassene Fiskalvertreter sind Wirtschaftstreuhänder, Rechtsanwälte und Notare mit Wohnsitz oder Sitz im Inland sowie Spediteure, die Mitglieder des Fachverbandes der Wirtschaftskammer Österreich sind.“
  * § 27 Abs 8 Satz 2: „Weiters ist jeder Unternehmer mit Wohnsitz oder Sitz im Inland über seinen Antrag vom Finanzamt als Fiskalvertreter unter dem Vorbehalt des jederzeitigen Widerrufes zuzulassen, wenn er in der Lage ist, den abgabenrechtlichen Pflichten nachzukommen.“
  * § 27 Abs 9 Satz 1: „Nimmt ein Unternehmer die Sonderregelung gemäß Art. 25a in Anspruch, gelten Abs. 7 und 8 unabhängig vom Lieferort für alle Lieferungen gemäß Art. 25a Abs. 1 Z 2.“
  * § 27 Abs 9 Satz 2: „Für Lieferungen im Sinne des Art. 25a Abs. 1 Z 2, die im Inland ausgeführt werden und für die die Sonderregelung gemäß Art. 369a bis 369k der Richtlinie 2006/112/EG in einem anderen Mitgliedstaat in Anspruch genommen wird, ist es abweichend von Abs. 8 ausreichend, wenn der Steuervertreter im Sinne des Art. 204 der Richtlinie 2006/112/EG die entsprechenden Vorschriften dieses Mitgliedstaates erfüllt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 27 (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 27 Abs 7 Satz 3: „Das gilt nicht, wenn …“ kann die Pflicht des Satzes 2 oder auch die Möglichkeit des Satzes 1 meinen; das Modell nimmt nur die Pflicht aus.
* § 27 Abs 8: Die Aufzählung der Zugelassenen („Zugelassene Fiskalvertreter sind …“) ist dem Wortlaut nach abschließend; das Modell nimmt das an.
* § 27 Abs 1 Schlussteil: Wann „keine ausreichende Sorgfalt“ vorliegt, bestimmt eine Verordnung, deren Inhalt nicht im Gesetz steht; die Sorgfalt ist daher eine Wertung.
* Im Text des Abs 1 steht die Anmerkung zur Aufhebung der Abs 2 und 3 (BGBl. I Nr. 62/2018) unter derselben Stellenbezeichnung wie der Satz über die Verordnung.

## Befunde

* **Ohne eine der drei Beteiligungen keine Haftung (`Haftung.ohne_beteiligung_keine_haftung`),** gleichgültig, wie die Sorgfalt ausfällt; mit Beteiligung entscheidet die Sorgfalt (`Haftung.beteiligung_und_sorgfalt_offen`).
* **Der Empfänger haftet nur, wenn er nicht einbehält (`Haftung.haftung_nur_bei_unterlassung`), und nur bei einer Leistung eines Unternehmers ohne Inlandsbezug (`Haftung.pflicht_beidseitig`);** die Ausnahmen (`Haftung.keine_pflicht_bei_ausnahme`) und Nichtunternehmer (`Haftung.keine_pflicht_gegenueber_nichtunternehmer`) lösen keine Pflicht aus.
* **Fiskalvertreter (`Haftung.drittlandunternehmer_ohne_amtshilfe_pflicht`, `Haftung.pflicht_nur_ohne_gemeinschaftsgebiet`):** Pflicht nur für den Unternehmer ohne Bezug zum Gemeinschaftsgebiet und ohne Amtshilfevereinbarung.
* **Zulassung (`Haftung.rechtsanwalt_im_inland_ohne_antrag`, `Haftung.sonstiger_ohne_antrag_nicht_zugelassen`, `Haftung.sonstiger_mit_antrag_haengt_von_eignung_ab`):** Wer in Satz 1 steht, ist es kraft Gesetzes; der sonstige Unternehmer nur auf Antrag und bei Eignung.

**Annahmen:** Die Sorgfalt (Abs 1) und die Eignung des sonstigen Unternehmers (Abs 8 Satz 2) sind Wertungen und haben keine Voreinstellung. Dass die Aufzählung des Abs 8 abschließend ist und „Das gilt nicht“ nur die Pflicht des Abs 7 Satz 2 betrifft, ist Annahme.

## Mutationstest

Letzter Lauf (`tools/mutiere.py`): 28 Mutanten, 28 gültig, 28 getötet, 0 überlebt. Nicht mutiert (`--ohne`): `Haftung.beispielDrittland` (Beispielwert).

## Nicht modelliert

* @nicht-modelliert p27/abs1/s1: Verordnung des Bundesministers für Finanzen über die ausreichende Sorgfalt und die beteiligten Unternehmer: Verordnungsermächtigung, deren Inhalt in der Verordnung und nicht im Gesetz steht (die Sorgfalt ist daher eine Wertung).
* @nicht-modelliert p27/abs5: Duldung der Besichtigung von Transportmitteln und Einsicht in Geschäftspapiere, Ausweispflicht der Organe: Duldungs- und Verfahrenspflicht ohne Zahl oder Frist.
* @nicht-modelliert p27/abs6: Auskunftspflicht der Postdienste und Auskunftsrecht der Abgabenbehörde: Verfahrenspflicht ohne Zahl oder Frist.
* @nicht-modelliert p27/abs7/satz4: Verordnung des Bundesministers für Finanzen, die Amtshilfevereinbarungen feststellt: Inhalt liegt in der Verordnung und nicht im Gesetz (das Bestehen ist Eingabe `Haftung.Unternehmer.amtshilfevereinbarung`).
* @nicht-modelliert p27/abs9: Sonderregelung Art. 25a des Anhangs (Binnenmarkt) und Steuervertreter nach der Richtlinie 2006/112/EG: Verweisung auf Anhang und Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 UStG 1994 | `ohne_beteiligung_keine_haftung`, `beteiligung_und_sorgfalt_offen`, `drittlandunternehmer_ohne_amtshilfe_pflicht`, `sonstiger_mit_antrag_haengt_von_eignung_ab`

namespace AustrianLawLean.UStG.Haftung

open AustrianLawLean.Grundlagen.Wertung

/-! ## Haftung Beteiligter (Abs 1) -/

/-- Die Tatsachen zu § 27 Abs 1 Z 1 bis 3. -/
structure Beteiligung where
  /-- Z 1: Aufzeichnungspflicht nach § 18 Abs 11 (für die von dieser Bestimmung erfassten Umsätze). -/
  aufzeichnungspflichtNachParagraph18Abs11 : Bool
  /-- Z 2: Beteiligung an einem innergemeinschaftlichen Versandhandel oder Einfuhr-Versandhandel. -/
  versandhandel : Bool
  /-- Z 3: Beteiligung an einer sonstigen Leistung an einen Nichtunternehmer über eine elektronische Schnittstelle. -/
  elektronischeSchnittstelle : Bool
  deriving Repr

/-- § 27 Abs 1: Die genannten Unternehmer haften für die Steuer, wenn sie nicht mit ausreichender Sorgfalt davon ausgehen können, dass der
    Steuerpflichtige seinen abgabenrechtlichen Pflichten nachkommt. Die Sorgfalt ist eine Wertung (`ja`: ausreichende Sorgfalt, daher keine
    Haftung); wer keine der drei Beteiligungen hat, haftet nach dieser Bestimmung feststehend nicht. Wann die Sorgfalt fehlt, bestimmt eine
    Verordnung des Bundesministers für Finanzen (Schlussteil; hier nicht modelliert).
    @key p27/abs1/satz1, p27/abs1/z1, p27/abs1/z2, p27/abs1/z3 -/
def haftet (b : Beteiligung) (ausreichendeSorgfalt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.aufzeichnungspflichtNachParagraph18Abs11 || b.versandhandel || b.elektronischeSchnittstelle))
    (Wertung.nicht ausreichendeSorgfalt)

theorem ohne_beteiligung_keine_haftung (w : Wertung) :
    haftet { aufzeichnungspflichtNachParagraph18Abs11 := false, versandhandel := false, elektronischeSchnittstelle := false } w = .nein := by
  cases w <;> decide

theorem beteiligung_und_sorgfalt_offen :
    haftet { aufzeichnungspflichtNachParagraph18Abs11 := true, versandhandel := false, elektronischeSchnittstelle := false } .offen = .offen ∧
      haftet { aufzeichnungspflichtNachParagraph18Abs11 := true, versandhandel := false, elektronischeSchnittstelle := false } .nein = .ja ∧
      haftet { aufzeichnungspflichtNachParagraph18Abs11 := true, versandhandel := false, elektronischeSchnittstelle := false } .ja = .nein := by
  decide

/-! ## Einbehaltung durch den Leistungsempfänger (Abs 4) -/

/-- Die Art der Leistung, soweit Abs 4 Satz 1 Leistungen ausnimmt. -/
inductive Leistungsart where
  /-- Die entgeltliche Duldung der Benützung von Bundesstraßen. -/
  | duldungBundesstrassen
  /-- Die in § 3a Abs 11a genannten Leistungen. -/
  | leistungNachParagraph3aAbs11a
  /-- Die Vermietung von Grundstücken. -/
  | grundstuecksvermietung
  /-- Versandhandelslieferungen nach Art. 3 Abs. 4 und Lieferungen elektronischer Schnittstellen nach § 3 Abs 3a Z 2, wenn eine der genannten
      Sonderregelungen in Anspruch genommen wird. -/
  | versandhandelMitSonderregelung
  /-- Jede andere steuerpflichtige Leistung im Inland. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Leistungsempfänger. -/
inductive Empfaenger where
  /-- Juristische Person des öffentlichen Rechts. -/
  | juristischePersonOeffentlichenRechts
  /-- Unternehmer, für dessen Unternehmen die Leistung ausgeführt wird. -/
  | unternehmerFuerUnternehmen
  /-- Jeder andere Empfänger (etwa ein Nichtunternehmer). -/
  | andere
  deriving DecidableEq, Repr

/-- § 27 Abs 4 Satz 1: Der Leistungsempfänger hat die Steuer einzubehalten und abzuführen, wenn ein Unternehmer ohne Wohnsitz (Sitz),
    gewöhnlichen Aufenthalt und Betriebsstätte im Inland eine steuerpflichtige Leistung im Inland erbringt, die nicht zu den Ausnahmen zählt,
    und der Empfänger eine juristische Person des öffentlichen Rechts oder ein Unternehmer für sein Unternehmen ist.
    @key p27/abs4/satz1 -/
def einbehaltungspflicht (leistenderOhneInlandsbezug steuerpflichtigImInland : Bool) (art : Leistungsart) (e : Empfaenger) : Bool :=
  leistenderOhneInlandsbezug && steuerpflichtigImInland && art == .sonstige && e != .andere

/-- § 27 Abs 4 Satz 2: Kommt der Leistungsempfänger der Verpflichtung nicht nach, haftet er für den Steuerausfall.
    @key p27/abs4/satz2 -/
def haftetEmpfaenger (pflichtig einbehaltenUndAbgefuehrt : Bool) : Bool := pflichtig && !einbehaltenUndAbgefuehrt

theorem haftung_nur_bei_unterlassung :
    haftetEmpfaenger true false = true ∧ haftetEmpfaenger true true = false ∧ haftetEmpfaenger false false = false := by
  decide

theorem keine_pflicht_bei_ausnahme (l s : Bool) (e : Empfaenger) :
    einbehaltungspflicht l s .grundstuecksvermietung e = false ∧ einbehaltungspflicht l s .duldungBundesstrassen e = false := by
  simp [einbehaltungspflicht]

theorem keine_pflicht_gegenueber_nichtunternehmer (l s : Bool) (a : Leistungsart) :
    einbehaltungspflicht l s a .andere = false := by
  simp [einbehaltungspflicht]

theorem pflicht_beidseitig :
    einbehaltungspflicht true true .sonstige .unternehmerFuerUnternehmen = true ∧
      einbehaltungspflicht false true .sonstige .unternehmerFuerUnternehmen = false := by
  decide

/-! ## Fiskalvertreter (Abs 7 bis 9) -/

/-- Ob ein Fiskalvertreter vorgesehen ist. -/
inductive Vertretung where
  /-- Der Unternehmer muss einen Fiskalvertreter beauftragen (Abs 7 Satz 2). -/
  | pflicht
  /-- Der Unternehmer kann einen Fiskalvertreter beauftragen (Abs 7 Satz 1). -/
  | moeglich
  /-- Abs 7 betrifft den Unternehmer nicht. -/
  | nichtVorgesehen
  deriving DecidableEq, Repr

/-- Die Tatsachen zu Abs 7. -/
structure Unternehmer where
  /-- Wohnsitz, Sitz oder Betriebsstätte im Inland. -/
  inlandsbezug : Bool
  /-- Wohnsitz, Sitz oder Betriebsstätte im Gemeinschaftsgebiet. -/
  gemeinschaftsgebietsbezug : Bool
  /-- Steuerpflichtige Umsätze im Inland. -/
  steuerpflichtigeUmsaetzeImInland : Bool
  /-- Die Umsätze sind solche, für die der Leistungsempfänger nach Abs 4 haftet. -/
  nurLeistungenMitHaftungDesEmpfaengers : Bool
  /-- Mit dem Staat des Wohnsitzes oder Sitzes besteht eine Rechtsvereinbarung über gegenseitige Amtshilfe im Sinn des Satzes 3. -/
  amtshilfevereinbarung : Bool
  deriving Repr

/-- § 27 Abs 7: Wer im Inland weder Wohnsitz noch Sitz noch Betriebsstätte hat und steuerpflichtige Umsätze im Inland tätigt, kann einen
    Fiskalvertreter beauftragen (Satz 1); wer auch im Gemeinschaftsgebiet nichts davon hat, muss es, ausgenommen Umsätze, für die der
    Leistungsempfänger nach Abs 4 haftet (Satz 2). Das gilt nicht, wenn mit dem Staat eine Amtshilfevereinbarung besteht (Satz 3; Annahme:
    „Das gilt nicht“ nimmt die Pflicht des Satzes 2 aus, nicht die Möglichkeit des Satzes 1).
    @key p27/abs7/satz1, p27/abs7/satz2, p27/abs7/satz3 -/
def fiskalvertretung (u : Unternehmer) : Vertretung :=
  if u.inlandsbezug || !u.steuerpflichtigeUmsaetzeImInland then .nichtVorgesehen
  else if u.gemeinschaftsgebietsbezug || u.nurLeistungenMitHaftungDesEmpfaengers || u.amtshilfevereinbarung then .moeglich
  else .pflicht

theorem pflicht_nur_ohne_gemeinschaftsgebiet (u : Unternehmer) (h : fiskalvertretung u = .pflicht) :
    u.inlandsbezug = false ∧ u.gemeinschaftsgebietsbezug = false ∧ u.amtshilfevereinbarung = false := by
  unfold fiskalvertretung at h
  cases hi : u.inlandsbezug <;> cases hg : u.gemeinschaftsgebietsbezug <;> cases ha : u.amtshilfevereinbarung <;>
    cases hs : u.steuerpflichtigeUmsaetzeImInland <;> cases hn : u.nurLeistungenMitHaftungDesEmpfaengers <;> simp_all

/-- Beispiel: Drittlandunternehmer mit steuerpflichtigen Umsätzen im Inland, ohne Amtshilfevereinbarung. -/
def beispielDrittland : Unternehmer :=
  { inlandsbezug := false, gemeinschaftsgebietsbezug := false, steuerpflichtigeUmsaetzeImInland := true,
    nurLeistungenMitHaftungDesEmpfaengers := false, amtshilfevereinbarung := false }

theorem drittlandunternehmer_ohne_amtshilfe_pflicht :
    fiskalvertretung beispielDrittland = .pflicht ∧
      fiskalvertretung { beispielDrittland with amtshilfevereinbarung := true } = .moeglich := by
  decide

/-- Die Berufe, die Abs 8 Satz 1 nennt, und der sonstige Unternehmer des Satzes 2. -/
inductive Beruf where
  /-- Wirtschaftstreuhänder mit Wohnsitz oder Sitz im Inland. -/
  | wirtschaftstreuhaender
  /-- Rechtsanwalt mit Wohnsitz oder Sitz im Inland. -/
  | rechtsanwalt
  /-- Notar mit Wohnsitz oder Sitz im Inland. -/
  | notar
  /-- Spediteur, der Mitglied des Fachverbandes der Wirtschaftskammer Österreich ist. -/
  | spediteurMitglied
  /-- Jeder andere Unternehmer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 27 Abs 8: Zugelassen sind die Berufe des Satzes 1 (die ersten drei mit Wohnsitz oder Sitz im Inland) kraft Gesetzes; jeder
    andere Unternehmer mit Wohnsitz oder Sitz im Inland über seinen Antrag, wenn er in der Lage ist, den abgabenrechtlichen Pflichten
    nachzukommen (Wertung inDerLage; unter Vorbehalt des jederzeitigen Widerrufs). Annahme: Die Aufzählung ist abschließend; wer unter
    keinen Weg fällt, ist nicht zugelassen.
    @key p27/abs8/satz1, p27/abs8/satz2 -/
def zugelassen (b : Beruf) (inlandsbezug antrag : Bool) (inDerLage : Wertung) : Wertung :=
  match b with
  | .spediteurMitglied => .ja
  | .sonstiger => Wertung.und (Wertung.ofBool (inlandsbezug && antrag)) inDerLage
  | _ => Wertung.ofBool inlandsbezug

theorem sonstiger_ohne_antrag_nicht_zugelassen (w : Wertung) : zugelassen .sonstiger true false w = .nein := by
  cases w <;> decide

theorem sonstiger_mit_antrag_haengt_von_eignung_ab :
    zugelassen .sonstiger true true .ja = .ja ∧ zugelassen .sonstiger true true .offen = .offen ∧
      zugelassen .sonstiger true true .nein = .nein := by
  decide

theorem rechtsanwalt_im_inland_ohne_antrag (w : Wertung) : zugelassen .rechtsanwalt true false w = .ja := by
  cases w <;> decide

theorem jede_beteiligung_genuegt :
    haftet { aufzeichnungspflichtNachParagraph18Abs11 := false, versandhandel := true, elektronischeSchnittstelle := false } .nein = .ja ∧
    haftet { aufzeichnungspflichtNachParagraph18Abs11 := false, versandhandel := false, elektronischeSchnittstelle := true } .nein = .ja ∧
    haftet { aufzeichnungspflichtNachParagraph18Abs11 := true, versandhandel := false, elektronischeSchnittstelle := false } .nein = .ja := by
  decide

theorem spediteur_kraft_gesetzes (i a : Bool) (w : Wertung) : zugelassen .spediteurMitglied i a w = .ja := rfl

theorem berufe_nach_inlandsbezug (a : Bool) (w : Wertung) :
    zugelassen .rechtsanwalt false a w = .nein ∧ zugelassen .notar false a w = .nein ∧ zugelassen .wirtschaftstreuhaender false a w = .nein ∧
      zugelassen .notar true a w = .ja ∧ zugelassen .wirtschaftstreuhaender true a w = .ja := by
  simp [zugelassen, Wertung.ofBool]

end AustrianLawLean.UStG.Haftung