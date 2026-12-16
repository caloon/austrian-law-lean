import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-!
# Vermächtnis einer fremden Sache, einer Forderung und einer Schuld (§§ 662 bis 666 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 662 (`NOR40172897`, „Vermächtnis einer fremden Sache“), § 663 (`NOR40172898`, „Vermächtnis einer Forderung“), § 664 (`NOR40172899`), § 665 (`NOR40172900`), § 666 (`NOR40172901`). Die Wahl beim Gattungsvermächtnis, die bestimmte Sache und der Erwerb durch den Vermächtnisnehmer (§§ 652 bis 661) stehen in `ABGB.VermaechtnisGattungWahl`; Voraus- und Hineinvermächtnis, Untervermächtnis und Verteilung (§§ 647 bis 651, 653) in `ABGB.TestamentVermaechtnis`; die Zweifelsregel in `ABGB.ErsatzerbschaftRegeln`.

Zitate:
* **§ 662 ABGB:** „(1) Das Vermächtnis einer fremden Sache, die weder dem Vermächtnisgeber noch dem Erben noch dem Vermächtnisnehmer, der sie einem Dritten leisten soll, gehört, ist unwirksam. Gebührt diesen Personen ein Anteil oder Recht an der Sache, so umfasst das Vermächtnis nur diesen Anteil oder dieses Recht. (2) Wenn der Verstorbene ausdrücklich angeordnet hat, dass eine bestimmte fremde Sache gekauft und dem Vermächtnisnehmer geleistet werden soll (Verschaffungsvermächtnis) und der Eigentümer diese Sache nicht um den Verkehrswert veräußern will, ist dem Vermächtnisnehmer dieser Wert zu leisten.“
* **§ 663 ABGB:** „Das Vermächtnis einer Forderung, die der Verstorbene gegen den Vermächtnisnehmer hatte (Befreiungsvermächtnis), verpflichtet den Erben, die Forderung samt den rückständigen Zinsen zu erlassen.“
* **§ 664 ABGB:** „Hat der Verstorbene dem Vermächtnisnehmer eine Forderung vermacht, die ihm gegen einen Dritten zustand (Forderungsvermächtnis), so muss der Erbe die Forderung samt den rückständigen und weiter laufenden Zinsen dem Vermächtnisnehmer abtreten.“
* **§ 665 ABGB:** „Das Vermächtnis der Schuld, die der Verstorbene dem Vermächtnisnehmer gegenüber zu erfüllen hatte (Schuldvermächtnis), bewirkt, dass der Erbe die vom Verstorbenen bestimmte oder vom Vermächtnisnehmer ausgewiesene Schuld anerkennen und sie, ohne Rücksicht auf die mit der Schuld verbundenen Bedingungen oder Fristen, längstens binnen der zur Leistung der übrigen Vermächtnisse bestimmten Frist erfüllen muss.“
* **§ 666 ABGB:** „Das Befreiungsvermächtnis umfasst im Zweifel nicht die erst nach Errichtung des Vermächtnisses entstandenen Schulden. Hat der Verstorbene durch ein Vermächtnis ein Pfandrecht oder eine Bürgschaft erlassen, so folgt daraus nicht, dass er auch die Schuld erlassen hat. Hat er die Zahlungsfristen verlängert, so müssen die Zinsen weiter bezahlt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 662 (15 Treffer): die ersten zehn gelesen; § 664 (8 Treffer), § 665 (4 Treffer) und § 666 (1 Treffer): alle gelesen; § 663: 0 Treffer. Nicht abgefragt: die übrigen fünf Treffer zu § 662, VwGH und VfGH.
* **§ 662, OGH RS0107756** (`ECLI:AT:OGH0002:1997:RS0107756`, zuletzt 19. 11. 2024): § 662 ABGB bezeichne das Vermächtnis einer fremden Sache als wirkungslos; Legate und Sublegate seien wirksam, sofern die Sache im Eigentum des Beschwerten stehe. Auf den Zeitpunkt der Erbserklärung komme es nicht an; ob auf den Zeitpunkt des Erbanfalls oder der Errichtung abzustellen sei, »kann hier dahingestellt bleiben«. Siehe Wortlautfragen.
* **§ 662, OGH RS0108932** (`ECLI:AT:OGH0002:1997:RS0108932`, zuletzt 14. 12. 2023): Bedarf die Schaffung von Wohnungseigentum der Mitwirkung eines Dritten, sei das Vermächtnis nach § 662 Satz 1 ABGB wirkungslos, »und zwar idR in jenem Umfang, in dem die Zuwendung von der Mitwirkung des Dritten abhängt«. Aufrecht bleibe nur der Auftrag an den Erben, sich die erforderliche Mitwirkung zu verschaffen, wenn der Erblasser es ausdrücklich angeordnet hat (Verschaffungsvermächtnis).
* **§ 662, OGH RS0108326** (`ECLI:AT:OGH0002:1998:RS0108326`, zuletzt 23. 4. 2024): Eine legatarische Verfügung über eine Liegenschaft, die unter eine fideikommissarische Substitution auf den Überrest fällt, sei als Vermächtnis einer fremden Sache wirkungslos. **RS0109929** (`ECLI:AT:OGH0002:1998:RS0109929`): Ein solches Vermächtnis sei dennoch gültig im Sinn des § 647, wenn es weder an der Testierfähigkeit, der Erbfähigkeit noch der Form mangle. Nicht modelliert (siehe Nicht modelliert).
* **§ 662 (Norm: § 662 Satz 3), OGH RS0012611** (`ECLI:AT:OGH0002:1966:RS0012611`, zuletzt 8. 12. 2009), **RS0116775** (`ECLI:AT:OGH0002:2002:RS0116775`, 21. 7. 2004) und **RS0012613** (`ECLI:AT:OGH0002:1952:RS0012613`, 13. 8. 2002), am 15. 12. 2026 am RIS gelesen: Zu den vom Legatar zu übernehmenden Lasten. RS0012611 und RS0012613 sind mit „ABGB §662 Satz3“ verknüpft, ihr Text nennt die Norm nicht. Nur RS0116775 nennt sie ausdrücklich (Normangabe »ABGB §662; ABGB §686«): »Der Legatar übernimmt gemäß § 662 dritter Satz und § 686 ABGB alle auf dem Legat haftenden Lasten.« Der heutige § 662 hat zwei Absätze und keinen dritten Satz über Lasten; die Lasten regelt heute § 686 Satz 2 (‚Er trägt hingegen alle auf dem Vermächtnis haftenden Lasten und selbst den Verlust, wenn es ohne Verschulden eines Dritten gemindert oder die Leistung gänzlich unmöglich wird.‘, am 15. 12. 2026 am RIS gelesen). Dass die Rechtssätze eine frühere Fassung des § 662 meinen, ist eine Vermutung (nicht geprüft). § 686 gehört nicht zu diesem Paket. Siehe Wortlautfragen. Nicht modelliert.
* **§ 662, OGH RS0012236** (`ECLI:AT:OGH0002:1975:RS0012236`, zuletzt 3. 6. 2025), **RS0107757** (`ECLI:AT:OGH0002:1997:RS0107757`, zuletzt 25. 2. 2021) und **RS0110490** (`ECLI:AT:OGH0002:1998:RS0110490`): Abgrenzung Erbeinsetzung und Vermächtnis, Nachvermächtnis und Untervermächtnis, Nichtigkeit wegen Verstoßes gegen die Testierfreiheit. Nicht modelliert.
* **§ 664, OGH RS0109863** (`ECLI:AT:OGH0002:1998:RS0109863`, zuletzt 11. 10. 2010): Das Forderungsvermächtnis verpflichte den Beschwerten zur Abtretung; der Legatar habe einen schuldrechtlichen Anspruch auf Übertragung, »vor der Zession aber kein Recht gegen den debitor cessus«. **RS0012615** (`ECLI:AT:OGH0002:1970:RS0012615`, zuletzt 29. 10. 2014) und **RS0012599** (`ECLI:AT:OGH0002:1976:RS0012599`, zuletzt 1. 7. 1982): Die Forderung gehe erst mit der Abtretung über; der Beschwerte müsse analog § 1358 ABGB die Rechtsbehelfe und Sicherungsmittel ausfolgen.
* **§ 664, OGH RS0012617** (`ECLI:AT:OGH0002:1980:RS0012617`, zuletzt 22. 10. 2014): Beim Vermächtnis eines bestimmten Geldbetrages aus einem bestimmten Guthaben stehe dem Nehmer nur der Betrag samt gesetzlichen Verzugszinsen zu, nicht die höhere Verzinsung des Guthabens, »da kein Förderungsvermächtnis im engeren Sinn des § 664 ABGB« vorliege. **RS0012618**, **RS0015288**, **RS0015290**, **RS0015291**: Beteiligung an einer KG ist keine Forderung; der Erbe kann die Abtretung nicht verweigern, weil die Forderung nicht oder nicht mehr besteht; nach einem Jahr darf der Erbe die Forderung nicht mehr gegen den Willen des Legatars selbst eintreiben (nur Leitsatz gelesen). Nicht modelliert.
* **§ 665, OGH RS0012619** (`ECLI:AT:OGH0002:1972:RS0012619`, zuletzt 25. 6. 2024): »Ein Schuldvermächtnis iS des § 665 ABGB darf sich nicht darauf beschränken, eine bestehende Verpflichtung anzuführen. Es muß vielmehr eine Begünstigung des Bedachten enthalten.« Siehe Spannungen. **RS0015296**, **RS0015294**: Anerkennung der Schuld im Schuldvermächtnis; Anfechtung nach §§ 870 ff möglich (nur Leitsatz gelesen). **RS0015293**: Zuweisung einer Wohnung als Entlohnung begründet einen Mietvertrag (nur Leitsatz gelesen).
* **§ 666, OGH RS0012596** (`ECLI:AT:OGH0002:1970:RS0012596`, zuletzt 28. 2. 1984): ist mit „ABGB §666“ verknüpft, betrifft aber den Gegenstand des Legats (nur Sachen oder Rechte aus dem Nachlass oder von Erben oder Vermächtnisnehmern, außer beim Verschaffungsvermächtnis nach § 662). Für den Inhalt des § 666 (Befreiungsvermächtnis) ist sie kein Beleg.

## Spannungen

### § 665: Der Wortlaut verlangt nichts weiter als die Schuld, die Rechtsprechung verlangt eine Begünstigung
**Art:** Ergänzung

**Wortlaut:** § 665 „Das Vermächtnis der Schuld, die der Verstorbene dem Vermächtnisnehmer gegenüber zu erfüllen hatte (Schuldvermächtnis), bewirkt, dass der Erbe die vom Verstorbenen bestimmte oder vom Vermächtnisnehmer ausgewiesene Schuld anerkennen […] muss.“ (`NOR40172900`)

**Rechtsprechung:** OGH RS0012619 (5Ob304/71, zuletzt 2Ob54/24s, 25. 6. 2024): »Ein Schuldvermächtnis iS des § 665 ABGB darf sich nicht darauf beschränken, eine bestehende Verpflichtung anzuführen. Es muß vielmehr eine Begünstigung des Bedachten enthalten.«

**Modell:** `schuldvermaechtnisWirkt` mit der Lesart Wortlaut verlangt nur, dass die Schuld bestimmt oder ausgewiesen ist; mit der Lesart Rechtsprechung außerdem, dass das Vermächtnis eine Begünstigung enthält (`lesarten_665_weichen_nur_ab`, `ohne_beguenstigung_nur_wortlaut`).

**Wortlautfragen, die das Modell offenlässt:**
* § 662 Abs 1 „gehört“: Ob auf den Zeitpunkt der Errichtung oder des Erbanfalls abzustellen ist, sagt der Wortlaut nicht; RS0107756 lässt es offen. Das Modell führt beide Lesarten (`lesarten_662_weichen_nur_ab`).
* § 662 Abs 1 Satz 2 „Anteil oder Recht“: Das Modell zählt Anteile als natürliche Zahlen eines Gesamtanteils; Rechte (etwa Wohnungseigentum, RS0108932) sind nicht abgebildet.
* § 662 Abs 2 „nicht um den Verkehrswert veräußern will“: Der Wortlaut sagt nicht, was gilt, wenn der Eigentümer nur zu einem höheren Preis veräußern will; das Modell nimmt als Eingabe, ob er bereit ist, zum Verkehrswert zu veräußern.
* § 662 Abs 2 gegen Abs 1: Abs 2 setzt eine ausdrückliche Anordnung voraus; ohne sie trifft das Modell keine Aussage über die Verschaffung (Ausgang „keine Aussage“), Abs 1 bleibt anwendbar.
* § 662, Lasten: Die Rechtssätze RS0012611, RS0012613 und RS0116775 betreffen die Übernahme von Lasten durch den Legatar; RS0012611 und RS0012613 sind mit »§ 662 Satz 3« verknüpft, RS0116775 nennt »§ 662 dritter Satz und § 686«. Die geltende Fassung des § 662 enthält keine Aussage über Lasten (die Lasten stehen heute in § 686 Satz 2, nicht in diesem Paket). Ob die Rechtssätze eine frühere Fassung des § 662 meinen, ist nicht geprüft.
* § 663 „samt den rückständigen Zinsen“: Der Wortlaut nennt nicht die weiter laufenden Zinsen (anders § 664); das Modell führt sie als offen (`zinsen663_beispiele`).
* § 664 „weiter laufenden Zinsen“: Zinsen aus einem Guthaben, die über die gesetzlichen Verzugszinsen hinausgehen, behandelt RS0012617 beim Geldbetrag aus einem Guthaben anders; das Modell bildet nur den Wortlaut ab.
* § 665 „längstens binnen der […] Frist“: Der Wortlaut sagt nicht, ob eine früher ablaufende Frist der Schuld bleibt (Erfüllung zum früheren Zeitpunkt) oder entfällt; das Modell führt beide Lesarten (`lesarten_665_frist_weichen_nur_ab`).
* § 665, bestimmte oder ausgewiesene Schuld: Ob eine Schuld, die weder bestimmt noch ausgewiesen ist, anerkannt werden muss, sagt der Wortlaut nicht; das Modell gibt dafür keine Aussage (`none`), nicht „nein“.
* § 666 Satz 1 „im Zweifel“: Das Modell folgt der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (Wille, dass auch die nach Errichtung entstandenen Schulden umfasst sind; Vermutung: nicht umfasst); ob eine Schuld nach Errichtung entstanden ist (auch eine, die erst vor dem Tod entstand), ist eine Eingabe.
* § 666 Satz 2 „folgt nicht“: Die Vorschrift sagt nicht, ob der Erlass einer Sicherheit ein Indiz für den Erlass der Schuld sein kann; sie sagt auch nicht, dass die Schuld nicht erlassen ist (sie kann anders erlassen sein). Das Modell leitet den Erlass der Schuld nur aus dem Erlass der Schuld selbst ab und gibt sonst keine Aussage (`none`; `sicherheit_aendert_nichts`).
* § 666 Satz 3 „die Zinsen weiter bezahlt werden“: Der Wortlaut sagt nicht, wer sie zu zahlen hat und bis wann; das Modell sagt nur, dass die Zinsen nicht entfallen.

## Befunde

* **§ 662 Abs 1: Das Vermächtnis einer fremden Sache ist unwirksam; gebührt dem Beschwerten ein Anteil, umfasst es nur diesen (`fremde_sache_unwirksam`, `nur_der_anteil`, `anteil_hoechstens_gesamt`).**
* **§ 662 Abs 2: Nur bei ausdrücklicher Anordnung muss die Sache beschafft werden; will der Eigentümer nicht zum Verkehrswert veräußern, gebührt der Wert (`verschaffung_beispiele`, `ohne_anordnung_keine_aussage`, `weigerung_wert`).**
* **§§ 663, 664: Das Befreiungsvermächtnis erlässt die Forderung samt rückständigen Zinsen, das Forderungsvermächtnis verpflichtet zur Abtretung samt rückständigen und weiter laufenden Zinsen (`erlass663_umfasst_rueckstand`, `abtretung664_umfasst_laufende_zinsen`, `zinsen663_beispiele`); vor der Abtretung hat der Vermächtnisnehmer nur einen Anspruch gegen den Erben und kein Recht gegen den Schuldner, nach ihr ist er Gläubiger (`vor_zession_kein_recht`, `nach_zession_glaeubiger`).**
* **§ 665: Der Erbe muss die bestimmte oder ausgewiesene Schuld anerkennen und spätestens binnen der Vermächtnisfrist erfüllen (`schuldvermaechtnis_wirkt_gdw`, `lesarten_665_frist_weichen_nur_ab`, `spaetestens_nie_nach_vermaechtnisfrist`); Bedingungen und Fristen der Schuld sind keine Eingabe der Verpflichtung; ist die Schuld weder bestimmt noch ausgewiesen, trifft § 665 keine Aussage (`ohne_bestimmung_keine_aussage`).**
* **§ 666: Das Befreiungsvermächtnis umfasst im Zweifel nicht nach Errichtung entstandene Schulden (`spaetere_schuld_im_zweifel_nicht`); der Erlass einer Sicherheit erlässt die Schuld nicht (`sicherheit_aendert_nichts`, `sicherheit_allein_erlaesst_schuld_nicht`); bei Fristverlängerung laufen die Zinsen weiter (`fristverlaengerung_zinsen_weiter`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung: die Anteile an der Sache, ob die Anordnung ausdrücklich ist, ob der Eigentümer zum Verkehrswert veräußern will, ob die Forderung abgetreten ist, ob die Schuld bestimmt oder ausgewiesen ist, Fristen in Tagen, ob eine Schuld nach Errichtung entstanden ist und der Verkehrswert in Cent. (2) Was der Verstorbene durch das Befreiungsvermächtnis erlassen hat (Pfandrecht, Bürgschaft, Schuld), ist eine Eingabe als Liste. (3) „Im Zweifel“ folgt der Zweifelsregel aus `ABGB.ErsatzerbschaftRegeln` (ein feststehender Wille geht vor; der Wille wird auf die Rechtsfolge bezogen, die die Funktion mit `true` ausweist: hier: umfasst auch spätere Schulden). (4) Ausgang `none` oder „keine Aussage“: Die Vorschrift trifft die Aussage nicht.

## Nicht modelliert

* § 662: Wem der Anteil gehört (dem Vermächtnisgeber, dem Erben oder dem Vermächtnisnehmer, der die Sache einem Dritten leisten soll, Untervermächtnis): Das Modell nimmt nur die Höhe des Anteils des Beschwerten als Eingabe. Das Vermächtnis einer Sache, die einem Dritten gehört, im Einzelnen (Wohnungseigentum, RS0108932; fideikommissarische Substitution auf den Überrest, RS0108326, RS0109929; Nachvermächtnis, RS0107757), die Lasten (RS0012611, RS0012613, RS0116775), Abgrenzung zur Erbeinsetzung (RS0012236).
* § 663: Verfahren des Erlasses; Verjährung der Forderung.
* § 664: Rechtsbehelfe und Sicherungsmittel (RS0012599), Verweigerung der Abtretung (RS0015288), Eintreibung durch den Erben (RS0015291), Abgrenzung zu Geldbetrag aus Guthaben (RS0012617), Beteiligung an einer Gesellschaft (RS0012618).
* § 665: Anerkenntnis, Anfechtung (RS0015296, RS0015294), Mietvertrag durch Wohnungszuweisung (RS0015293); die Frist der übrigen Vermächtnisse selbst (§ 685 ist nicht in diesem Modul).
* § 666: Pfandrecht und Bürgschaft im Einzelnen; Höhe der Zinsen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 662 bis 666 ABGB, OGH RS0107756, RS0012619 | `lesarten_662_weichen_nur_ab`, `lesarten_665_weichen_nur_ab`, `lesarten_665_frist_weichen_nur_ab`, `sicherheit_aendert_nichts`

namespace AustrianLawLean.ABGB.VermaechtnisFremdeSacheSchuld

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.ErsatzerbschaftRegeln

/-! ## Vermächtnis einer fremden Sache (§ 662 ABGB) -/

/-- Auf welchen Zeitpunkt für das Eigentum des Beschwerten abgestellt wird (RS0107756 lässt es offen). -/
inductive Lesart662 where
  /-- Zeitpunkt der Errichtung der letztwilligen Anordnung. -/
  | errichtung
  /-- Zeitpunkt des Erbanfalls. -/
  | erbanfall
  deriving DecidableEq, Repr

/-- Wirkung des Vermächtnisses nach § 662 Abs 1. -/
inductive Wirkung662 where
  /-- Das Vermächtnis ist unwirksam. -/
  | unwirksam
  /-- Das Vermächtnis umfasst nur den Anteil, der dem Beschwerten gebührt (in Anteilen des Gesamtanteils). -/
  | anteil (n : Nat)
  deriving DecidableEq, Repr

/-- § 662 Abs 1: Der Anteil, der dem Vermächtnisgeber, dem Erben oder dem Vermächtnisnehmer, der sie einem Dritten leisten soll, gehört, zum jeweils
    maßgeblichen Zeitpunkt. Gehört nichts, ist das Vermächtnis unwirksam. -/
def umfang662 (les : Lesart662) (beiErrichtung beiErbanfall : Nat) : Wirkung662 :=
  let n := match les with
    | .errichtung => beiErrichtung
    | .erbanfall => beiErbanfall
  if n == 0 then .unwirksam else .anteil n

/-- **Befund (§ 662 Abs 1 Satz 1):** Gehört dem Beschwerten zum maßgeblichen Zeitpunkt nichts, ist das Vermächtnis unwirksam. -/
theorem fremde_sache_unwirksam (e : Nat) : umfang662 .errichtung 0 e = .unwirksam ∧ umfang662 .erbanfall e 0 = .unwirksam := by
  simp [umfang662]

/-- **Befund (§ 662 Abs 1 Satz 2):** Gehört dem Beschwerten ein Anteil, umfasst das Vermächtnis nur diesen Anteil. -/
theorem nur_der_anteil (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    umfang662 .errichtung a b = .anteil a ∧ umfang662 .erbanfall a b = .anteil b := by
  have ha' : (a == 0) = false := by simpa using Nat.pos_iff_ne_zero.1 ha
  have hb' : (b == 0) = false := by simpa using Nat.pos_iff_ne_zero.1 hb
  simp [umfang662, ha', hb']

/-- **Befund (§ 662 Abs 1 Satz 2):** Der Anteil übersteigt nie den Gesamtanteil, wenn der Eingabeanteil es nicht tut. -/
theorem anteil_hoechstens_gesamt (les : Lesart662) (gesamt a b n : Nat) (ha : a ≤ gesamt) (hb : b ≤ gesamt)
    (h : umfang662 les a b = .anteil n) : n ≤ gesamt := by
  cases les <;> simp only [umfang662] at h <;> split at h <;> simp_all <;> omega

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn sich der Anteil zwischen Errichtung und Erbanfall ändert. -/
theorem lesarten_662_weichen_nur_ab (a b : Nat) :
    umfang662 .errichtung a b ≠ umfang662 .erbanfall a b ↔ a ≠ b := by
  by_cases ha : a = 0 <;> by_cases hb : b = 0
  · subst ha; subst hb; simp [umfang662]
  · subst ha; simp [umfang662, hb, Ne.symm hb]
  · subst hb; simp [umfang662, ha]
  · simp [umfang662, ha, hb]

/-- Nicht-Leerheit. -/
theorem umfang662_beispiele :
    umfang662 .errichtung 0 3 = .unwirksam ∧ umfang662 .erbanfall 0 3 = .anteil 3 ∧
    umfang662 .errichtung 2 3 = .anteil 2 ∧ umfang662 .erbanfall 2 0 = .unwirksam := by
  decide

/-- Was der Erbe aus dem Verschaffungsvermächtnis leistet (§ 662 Abs 2). -/
inductive Leistung662 where
  /-- Die Sache ist zu kaufen und dem Vermächtnisnehmer zu leisten. -/
  | sacheVerschaffen
  /-- Dem Vermächtnisnehmer ist der Verkehrswert zu leisten (in Cent). -/
  | wert (cent : Nat)
  deriving DecidableEq, Repr

/-- § 662 Abs 2: Verschaffungsvermächtnis. `ausdruecklich`: Der Verstorbene hat ausdrücklich angeordnet, dass die fremde Sache gekauft und geleistet werden
    soll. `eigentuemerVeraeussert`: Der Eigentümer veräußert um den Verkehrswert. Ohne ausdrückliche Anordnung ist keine Aussage getroffen (`none`). -/
def verschaffung662 (ausdruecklich eigentuemerVeraeussert : Bool) (verkehrswertCent : Nat) : Option Leistung662 :=
  if ausdruecklich then
    if eigentuemerVeraeussert then some .sacheVerschaffen else some (.wert verkehrswertCent)
  else none

/-- **Befund (§ 662 Abs 2):** Ohne ausdrückliche Anordnung trifft Abs 2 keine Aussage. -/
theorem ohne_anordnung_keine_aussage (e : Bool) (w : Nat) : verschaffung662 false e w = none := by
  simp [verschaffung662]

/-- **Befund (§ 662 Abs 2):** Will der Eigentümer nicht zum Verkehrswert veräußern, ist dem Nehmer der Wert zu leisten. -/
theorem weigerung_wert (w : Nat) : verschaffung662 true false w = some (.wert w) := by
  simp [verschaffung662]

/-- Nicht-Leerheit: beide Ausgänge. -/
theorem verschaffung_beispiele :
    verschaffung662 true true 500 = some .sacheVerschaffen ∧ verschaffung662 true false 500 = some (.wert 500) ∧
    verschaffung662 false true 500 = none ∧ verschaffung662 false false 500 = none := by
  decide

/-! ## Befreiungs- und Forderungsvermächtnis (§§ 663, 664 ABGB) -/

/-- Art der Zinsen. -/
inductive Zinsart where
  | rueckstaendig
  | weiterLaufend
  deriving DecidableEq, Repr

/-- § 663: Umfasst das Befreiungsvermächtnis diese Zinsen? Der Wortlaut nennt nur die rückständigen Zinsen; über die weiter laufenden sagt er nichts (offen). -/
def zinsen663 : Zinsart → Wertung
  | .rueckstaendig => ja
  | .weiterLaufend => offen

/-- § 664: Umfasst das Forderungsvermächtnis diese Zinsen? Rückständige und weiter laufende. Reine Tabelle des Wortlauts („samt“ den Zinsen), kein eigener Gehalt; die Rechnung steht in `abtretung664`. -/
def zinsen664 : Zinsart → Wertung
  | .rueckstaendig => ja
  | .weiterLaufend => ja

/-- § 663: Betrag, den der Erbe mindestens erlassen muss: die Forderung samt den rückständigen Zinsen (ob auch weiter laufende Zinsen, sagt § 663 nicht). -/
def erlass663 (forderung rueckstand : Nat) : Nat := forderung + rueckstand

/-- § 664: Gesamtbetrag der abzutretenden Forderung samt den rückständigen und weiter laufenden Zinsen. -/
def abtretung664 (forderung rueckstand weiterLaufend : Nat) : Nat := forderung + rueckstand + weiterLaufend

/-- **Befund (§ 663):** Der Erlass umfasst die Forderung und die rückständigen Zinsen. -/
theorem erlass663_umfasst_rueckstand (f z : Nat) : erlass663 f z = f + z ∧ erlass663 f 0 = f := by
  simp [erlass663]

/-- **Befund (§ 664):** Die Abtretung umfasst rückständige und weiter laufende Zinsen. -/
theorem abtretung664_umfasst_laufende_zinsen (f r l : Nat) :
    zinsen664 .rueckstaendig = ja ∧ zinsen664 .weiterLaufend = ja ∧ abtretung664 f r l = erlass663 f r + l ∧ abtretung664 f r 0 = erlass663 f r := by
  exact ⟨rfl, rfl, by simp [abtretung664, erlass663, Nat.add_assoc], by simp [abtretung664, erlass663]⟩

/-- Nicht-Leerheit: Im Unterschied zu § 664 nennt § 663 die weiter laufenden Zinsen nicht. -/
theorem zinsen663_beispiele : zinsen663 .rueckstaendig = ja ∧ zinsen663 .weiterLaufend = offen ∧ zinsen664 .weiterLaufend ≠ zinsen663 .weiterLaufend := by
  decide

/-- Wie der Vermächtnisnehmer zur vermachten Forderung steht (RS0109863, RS0012599). -/
inductive Rechtslage664 where
  /-- Er hat einen schuldrechtlichen Anspruch gegen den Erben auf Abtretung, aber kein Recht gegen den Schuldner (debitor cessus). -/
  | anspruchGegenErben
  /-- Die Forderung ist abgetreten: Er ist Gläubiger gegenüber dem Schuldner. -/
  | glaeubigerGegenSchuldner
  deriving DecidableEq, Repr

/-- RS0109863, RS0012599: Erst mit der Abtretung geht die vermachte Forderung über. `abgetreten`: Der Erbe hat sie abgetreten. Die Rechtslage folgt dem Wortlaut des Rechtssatzes; der Gehalt liegt in der Benennung beider Zustände, nicht in einer Rechnung. -/
def rechtslage664 (abgetreten : Bool) : Rechtslage664 :=
  if abgetreten then .glaeubigerGegenSchuldner else .anspruchGegenErben

/-- **Befund (§ 664 mit RS0109863):** Vor der Abtretung hat der Vermächtnisnehmer nur einen Anspruch gegen den Erben, kein Recht gegen den Schuldner. -/
theorem vor_zession_kein_recht : rechtslage664 false = .anspruchGegenErben ∧ rechtslage664 false ≠ .glaeubigerGegenSchuldner := by
  decide

/-- **Befund (§ 664 mit RS0012599):** Nach der Abtretung ist der Vermächtnisnehmer Gläubiger gegenüber dem Schuldner. -/
theorem nach_zession_glaeubiger : rechtslage664 true = .glaeubigerGegenSchuldner := rfl

/-! ## Schuldvermächtnis (§ 665 ABGB, siehe Spannungen) -/

/-- Wie § 665 gelesen wird. -/
inductive Lesart665 where
  /-- Wortlaut: Die Schuld ist bestimmt oder ausgewiesen. -/
  | wortlaut
  /-- Rechtsprechung (RS0012619): Das Vermächtnis enthält außerdem eine Begünstigung. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 665: Wirkt das Schuldvermächtnis, verpflichtet es den Erben also zur Anerkennung? `bestimmt`: vom Verstorbenen bestimmte, `ausgewiesen`: vom Vermächtnisnehmer
    ausgewiesene Schuld; `beguenstigung`: Das Vermächtnis enthält eine Begünstigung. Ist die Schuld weder bestimmt noch ausgewiesen, trifft § 665 keine Aussage (`none`).
    Bedingungen und Fristen der Schuld sind keine Eingabe: Der Wortlaut verpflichtet „ohne Rücksicht“ darauf. -/
def schuldvermaechtnisWirkt (les : Lesart665) (bestimmt ausgewiesen beguenstigung : Bool) : Option Bool :=
  if bestimmt || ausgewiesen then
    match les with
    | .wortlaut => some true
    | .mitRechtsprechung => some beguenstigung
  else none

/-- **Befund (§ 665):** Das Schuldvermächtnis wirkt (in der Lesart Rechtsprechung außerdem bei einer Begünstigung), wenn die Schuld bestimmt oder ausgewiesen ist. -/
theorem schuldvermaechtnis_wirkt_gdw (les : Lesart665) (b a g : Bool) :
    schuldvermaechtnisWirkt les b a g = some true ↔ (b = true ∨ a = true) ∧ (les = .mitRechtsprechung → g = true) := by
  cases les <;> cases b <;> cases a <;> cases g <;> simp [schuldvermaechtnisWirkt]

/-- **Befund (§ 665):** Ist die Schuld weder bestimmt noch ausgewiesen, trifft § 665 keine Aussage, in beiden Lesarten. -/
theorem ohne_bestimmung_keine_aussage (les : Lesart665) (g : Bool) : schuldvermaechtnisWirkt les false false g = none := by
  cases les <;> rfl

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn die Schuld bestimmt oder ausgewiesen ist und keine Begünstigung enthalten ist. -/
theorem lesarten_665_weichen_nur_ab (b a g : Bool) :
    schuldvermaechtnisWirkt .wortlaut b a g ≠ schuldvermaechtnisWirkt .mitRechtsprechung b a g ↔ (b = true ∨ a = true) ∧ g = false := by
  cases b <;> cases a <;> cases g <;> simp [schuldvermaechtnisWirkt]

/-- **Befund (RS0012619):** Ohne Begünstigung wirkt das Schuldvermächtnis nur nach dem Wortlaut. -/
theorem ohne_beguenstigung_nur_wortlaut :
    schuldvermaechtnisWirkt .wortlaut true false false = some true ∧ schuldvermaechtnisWirkt .mitRechtsprechung true false false = some false := by
  decide

/-- Wie § 665 „längstens binnen der […] Frist“ gelesen wird. -/
inductive LesartFrist665 where
  /-- Die Fristen der Schuld bleiben unbeachtet: Spätestens ist zur Frist der übrigen Vermächtnisse zu erfüllen. -/
  | fristenEntfallen
  /-- Eine früher ablaufende Frist der Schuld bleibt: Spätestens ist zum früheren Zeitpunkt zu erfüllen. -/
  | fruehereFristBleibt
  deriving DecidableEq, Repr

/-- § 665: Spätester Erfüllungszeitpunkt (in Tagen nach dem Tod). `schuldfrist`: Frist der Schuld, falls vorhanden; `vermaechtnisfrist`: Frist der übrigen Vermächtnisse. -/
def spaetestens665 (les : LesartFrist665) (schuldfrist : Option Nat) (vermaechtnisfrist : Nat) : Nat :=
  match les, schuldfrist with
  | .fruehereFristBleibt, some s => min s vermaechtnisfrist
  | _, _ => vermaechtnisfrist

/-- **Befund (§ 665):** In keiner Lesart wird später als zur Frist der übrigen Vermächtnisse erfüllt. -/
theorem spaetestens_nie_nach_vermaechtnisfrist (les : LesartFrist665) (s : Option Nat) (v : Nat) : spaetestens665 les s v ≤ v := by
  cases les <;> cases s <;> simp [spaetestens665, Nat.min_le_right]

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn die Schuld eine Frist hat, die vor der Vermächtnisfrist abläuft. -/
theorem lesarten_665_frist_weichen_nur_ab (s : Option Nat) (v : Nat) :
    spaetestens665 .fristenEntfallen s v ≠ spaetestens665 .fruehereFristBleibt s v ↔ ∃ n, s = some n ∧ n < v := by
  cases s with
  | none => simp [spaetestens665]
  | some n =>
    simp only [spaetestens665, Option.some.injEq, exists_eq_left']
    by_cases h : n < v
    · simp [h, Nat.le_of_lt h, Nat.ne_of_gt h]
    · simp [h, Nat.not_lt.1 h]

/-- Nicht-Leerheit: Vermächtnisfrist 365 Tage; Schuldfrist 30, 365 und 400 Tage, und keine. -/
theorem spaetestens665_beispiele :
    spaetestens665 .fristenEntfallen (some 30) 365 = 365 ∧ spaetestens665 .fruehereFristBleibt (some 30) 365 = 30 ∧
    spaetestens665 .fruehereFristBleibt (some 365) 365 = 365 ∧ spaetestens665 .fruehereFristBleibt (some 400) 365 = 365 ∧
    spaetestens665 .fruehereFristBleibt none 365 = 365 := by
  decide

/-! ## Besonderheiten des Befreiungsvermächtnisses (§ 666 ABGB) -/

/-- § 666 Satz 1: Umfasst das Befreiungsvermächtnis die Schuld (`true`)? Nur für nach Errichtung entstandene Schulden trifft § 666 eine Aussage: im Zweifel nein.
    `w` ist der Wille des Verstorbenen, dass auch diese Schulden umfasst sind (`fuerFolge`) oder nicht (`gegenFolge`). Für frühere Schulden trifft § 666 keine
    Aussage (`none`, § 663). -/
def umfasstSchuld666 (entstandenNachErrichtung : Bool) (w : WilleZweifel) : Option Bool :=
  if entstandenNachErrichtung then some (folgeImZweifel false w) else none

/-- **Befund (§ 666 Satz 1):** Im Zweifel umfasst das Befreiungsvermächtnis nach Errichtung entstandene Schulden nicht. -/
theorem spaetere_schuld_im_zweifel_nicht : umfasstSchuld666 true .unklar = some false := by
  decide

/-- **Befund (§ 666 Satz 1):** Ein erkennbarer Wille, auch spätere Schulden zu erfassen, geht vor; für frühere Schulden gilt § 666 nicht. -/
theorem spaetere_schuld_wille_geht_vor :
    umfasstSchuld666 true .fuerFolge = some true ∧ umfasstSchuld666 true .gegenFolge = some false ∧ umfasstSchuld666 false .unklar = none := by
  decide

/-- Was der Verstorbene durch das Befreiungsvermächtnis erlassen hat (§ 666 Satz 2). -/
inductive Erlassgegenstand where
  | pfandrecht
  | buergschaft
  | schuld
  deriving DecidableEq, Repr

/-- § 666 Satz 2: Ist die Schuld durch das Vermächtnis erlassen? Der Erlass einer Sicherheit (Pfandrecht, Bürgschaft) allein erlässt die Schuld nicht (`none`: keine
    Aussage, die Schuld kann anders erlassen sein); ist die Schuld selbst unter den erlassenen Gegenständen, ist sie erlassen. -/
def schuldErlassen666 (erlassen : List Erlassgegenstand) : Option Bool :=
  if erlassen.contains .schuld then some true else none

/-- **Befund (§ 666 Satz 2):** Der Erlass einer Sicherheit allein ändert nichts: Ob die Schuld erlassen ist, hängt nur davon ab, ob sie selbst erlassen wurde. -/
theorem sicherheit_aendert_nichts (l : List Erlassgegenstand) :
    schuldErlassen666 (.pfandrecht :: l) = schuldErlassen666 l ∧ schuldErlassen666 (.buergschaft :: l) = schuldErlassen666 l := by
  simp [schuldErlassen666]

/-- **Befund (§ 666 Satz 2):** Wurden nur Sicherheiten erlassen, folgt daraus nicht, dass die Schuld erlassen ist (keine Aussage, nicht „nicht erlassen“). -/
theorem sicherheit_allein_erlaesst_schuld_nicht (l : List Erlassgegenstand) (h : ∀ x, x ∈ l → x ≠ .schuld) : schuldErlassen666 l = none := by
  have hn : Erlassgegenstand.schuld ∉ l := fun hm => h _ hm rfl
  simp [schuldErlassen666, hn]

/-- Nicht-Leerheit: Sicherheiten allein, Schuld erlassen, nichts erlassen. -/
theorem schuldErlassen666_beispiele :
    schuldErlassen666 [.pfandrecht, .buergschaft] = none ∧ schuldErlassen666 [.pfandrecht, .schuld] = some true ∧ schuldErlassen666 [] = none := by
  decide

/-- § 666 Satz 3: Hat der Verstorbene die Zahlungsfristen verlängert, müssen die Zinsen weiter bezahlt werden. Ohne Fristverlängerung trifft Satz 3 keine Aussage. -/
def zinsenWeiter666 (fristVerlaengert : Bool) : Option Bool :=
  if fristVerlaengert then some true else none

/-- **Befund (§ 666 Satz 3):** Bei Verlängerung der Zahlungsfristen müssen die Zinsen weiter bezahlt werden; sonst keine Aussage. -/
theorem fristverlaengerung_zinsen_weiter : zinsenWeiter666 true = some true ∧ zinsenWeiter666 false = none := by
  decide

end AustrianLawLean.ABGB.VermaechtnisFremdeSacheSchuld
