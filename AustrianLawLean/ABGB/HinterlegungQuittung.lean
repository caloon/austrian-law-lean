import AustrianLawLean.Grundlagen.Wertung

/-!
# Gerichtliche Hinterlegung, Quittung und Schuldschein (§§ 1425 bis 1430 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1425 (`NOR12019171`), § 1426 (`NOR12019172`), § 1427 (`NOR12019173`), § 1428 (`NOR12019174`), § 1429 (`NOR12019175`), § 1430 (`NOR12019176`). Zahlung von wem und an wen (§§ 1421 bis 1424) steht in `ABGB.ZahlungPerson`.

Zitate:
* **§ 1425 ABGB (Gerichtliche Hinterlegung der Schuld):** „Kann eine Schuld aus dem Grunde, weil der Gläubiger unbekannt, abwesend, oder mit dem Angebothenen unzufrieden ist, oder aus andern wichtigen Gründen nicht bezahlet werden; so steht dem Schuldner bevor, die abzutragende Sache bey dem Gerichte zu hinterlegen; oder, wenn sie dazu nicht geeignet ist, die gerichtliche Einleitung zu deren Verwahrung anzusuchen. Jede dieser Handlungen; wenn sie rechtmäßig geschehen und dem Gläubiger bekannt gemacht worden ist, befreyt den Schuldner von seiner Verbindlichkeit, und wälzt die Gefahr der geleisteten Sache auf den Gläubiger.“
* **§ 1426 ABGB (Quittungen):** „Der Zahler ist in allen Fällen berechtiget, von dem Befriedigten eine Quittung, nähmlich ein schriftliches Zeugniß der erfüllten Verbindlichkeit, zu verlangen. In der Quittung muß der Nahme des Schuldners und des Gläubigers, so wie der Ort, die Zeit und der Gegenstand der getilgten Schuld ausgedrückt, und sie muß von dem Gläubiger, oder dessen Machthaber unterschrieben werden. Die Kosten der Quittung hat, wenn nichts anderes vereinbart ist, der Gläubiger zu tragen.“
* **§ 1427 ABGB:** „Eine Quittung über das bezahlte Capital gründet die Vermuthung, daß auch die Zinsen davon bezahlt worden seyn.“
* **§ 1428 ABGB:** „Besitzt der Gläubiger von dem Schuldner einen Schuldschein; so ist er nebst Ausstellung einer Quittung verbunden, denselben zurück zu geben, oder die allenfalls geleistete Abschlagszahlung auf dem Schuldscheine selbst abschreiben zu lassen. Der zurück erhaltene Schuldschein ohne Quittung gründet für den Schuldner die rechtliche Vermuthung der geleisteten Zahlung; er schließt aber den Gegenbeweis nicht aus. Ist der Schuldschein, welcher zurück gegeben werden soll, in Verlust gerathen; so ist der Zahlende berechtiget, Sicherstellung zu fordern, oder den Betrag gerichtlich zu hinterlegen, und zu verlangen, daß der Gläubiger die Tödtung des Schuldscheines der Gerichtsordnung gemäß bewirke.“
* **§ 1429 ABGB:** „Eine Quittung, die der Gläubiger dem Schuldner für eine abgetragene neuere Schuldpost ausgestellt hat, beweiset zwar nicht, daß auch andere ältere Posten abgetragen worden seyn: wenn es aber gewisse Gefälle, Renten, oder solche Zahlungen betrifft, welche, wie Geld- Grund- Haus- oder Capitals-Zinsen, aus eben demselben Titel und zu einer gewissen Zeit geleistet werden sollen; so wird vermuthet, daß derjenige, welcher sich mit der Quittung des letzt verfallenen Termines ausweiset, auch die früher verfallenen berichtiget habe.“
* **§ 1430 ABGB:** „Eben so wird von Handels- und Gewerbsleuten, welche mit ihren Abnehmern (Kunden) zu gewissen Fristen die Rechnungen abzuschließen pflegen, vermuthet, daß ihnen, wenn sie über die Rechnung aus einer späteren Frist quittirt haben, auch die früheren Rechnungen bezahlt seyn.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1425"` (247 Treffer, die ersten zehn mit Text gelesen), `"ABGB §1426"` (23 Treffer, die ersten zehn gelesen), `"ABGB §1427"` (kein Treffer), `"ABGB §1428"` (5 Treffer, alle gelesen), `"ABGB §1429"` (1 Treffer), `"ABGB §1430"` (1 Treffer, beide gelesen). Nicht abgefragt: die übrigen 237 Treffer zu § 1425 und 13 zu § 1426, VwGH und VfGH.
* **§ 1425, OGH RS0033463** (`ECLI:AT:OGH0002:1991:RS0033463`, 8 Entscheidungen, zuletzt 2026): »Bestreitet der Schuldner (vorläufig) einen Anspruch des Erlagsgegners und will er diesem deshalb nicht leisten, dann liegt kein Erlagsgrund vor.« Das Modell führt es (`Hinterlegung.erlagsgrund`).
* **§ 1425, OGH RS0033610** (`ECLI:AT:OGH0002:1957:RS0033610`, zuletzt 2026): »Sowohl Unklarheit der Rechtslage als auch Auftreten von mehreren Forderungsprätendenten bilden einen rechtlichen Grund zum Gerichtserlag im Sinne des § 1425 ABGB.« **RS0033597** (`ECLI:AT:OGH0002:1953:RS0033597`, zuletzt 2026): Beim Auftreten mehrerer Forderungsprätendenten sei der Gerichtserlag berechtigt, »wenn dem Schuldner objektiv nach verständigem Ermessen nicht zugemutet werden kann, den in Ansehung seiner Leistung Berechtigten auch bei sorgfältiger Prüfung zu erkennen«. **RS0033644** (`ECLI:AT:OGH0002:1952:RS0033644`): Das Auftreten mehrerer Prätendenten berechtige nicht, wenn die konkurrierenden Ansprüche offenkundig unbegründet sind. Das sind ‚andere wichtige Gründe‘; das Modell führt sie als Wertung (`sonstigerGrund`).
* **§ 1425, OGH RS0033495** (`ECLI:AT:OGH0002:1955:RS0033495`, 22 Entscheidungen, zuletzt 2026): »Die Rechtmäßigkeit des Erlages ist im Erlagsverfahren nicht zu prüfen.« **RS0112198** (`ECLI:AT:OGH0002:1999:RS0112198`): Das Erlagsgericht habe zu prüfen, ob ein Grund wie der angegebene an sich taugt, nicht aber, ob er tatsächlich gegeben ist. Das betrifft das Verfahren; das Modell führt die Rechtmäßigkeit des Erlages als Wertung (`rechtmaessig`). Prozessrecht ist nicht modelliert.
* **§ 1425, OGH RS0118340, RS0127187, RS0110882, RS0001098** (je gelesen): Begriff des Forderungsprätendenten (RS0118340), Schlüssigkeitsprüfung (RS0127187), Rechtsmittellegitimation des Erlagsgegners (RS0110882), Forderungsexekution (RS0001098). Nicht modelliert.
* **§ 1426, OGH RS0016315** (`ECLI:AT:OGH0002:1958:RS0016315`, 7 Entscheidungen, zuletzt 2021): »Keine Anwendung der Regeln der §§ 871 ff ABGB auf eine (unrichtige) Quittung. Sie hat reinen Beweischarakter und ist daher widerlegbar.« **RS0033779** (`ECLI:AT:OGH0002:1963:RS0033779`): Das in der Quittung liegende Geständnis des Gläubigers könne durch den Nachweis entkräftet werden, dass die Schuld zur Zeit der Quittungserteilung noch bestanden hat. **RS0116725** (`ECLI:AT:OGH0002:2002:RS0116725`): »Die Quittierung hat Zug um Zug gegen Zahlung zu erfolgen.«
* **§ 1426, OGH RS0114048** (`ECLI:AT:OGH0002:2000:RS0114048`, 8 Ob 315/99b, 7. 9. 2000): »Der Aufdruck des Poststempels auf einen Empfangsschein der Österreichischen Postsparkasse stellt auch, ohne dass ihm die Unterschrift des Postbediensteten beigesetzt wurde, eine Quittung gemäß § 1426 ABGB dar, deren Beweiskraft nur durch einen gelungenen Gegenbeweis erschüttert werden kann.« Siehe Spannungen.
* **§ 1426, OGH RS0013962, RS0016134, RS0014936, RS0014872, RS0031938, RW0000921** (je gelesen): Wissenserklärung des Bürgen (RS0013962), Rechnung als Beweisurkunde (RS0016134, RS0014872), Schlussrechnung (RS0014936), Fälligkeit bei überhöhter Rechnung (RS0031938), Auskunftspflicht des Versicherers (RW0000921, OLG Wien). Nicht modelliert.
* **§ 1428, OGH RS0033812** (`ECLI:AT:OGH0002:1960:RS0033812`, 1960): »Der Besitz des Schuldscheines durch den Gläubiger begründet keine rechtliche Vermutung dafür, daß die Schuld noch nicht getilgt sei.« **RS0033808** (`ECLI:AT:OGH0002:1992:RS0033808`, 2 Ob 588/92, 28. 10. 1992): »Das Nichtvorweisen des Schuldscheines durch den Gläubiger führt zu keiner Beweislastumkehr.« Das Modell führt beides (`Zahlungsvermutung.keine`).
* **§ 1428, OGH RS0033816, RS0032811, RS0025190** (je gelesen): Verlängerungswechsel (RS0033816), Wechselvorlage (RS0032811), Wechsel und Schuldschein (RS0025190). Nicht modelliert (Wechselrecht).
* **§ 1429, OGH RS0033281** (`ECLI:AT:OGH0002:1970:RS0033281`, 2 Ob 57/70; 5 Ob 260/01y; 27. 11. 2001): Der Gläubiger sei in Verzug, wenn der Schuldner einen richtig errechneten Betrag als Vollzahlung leisten, der Gläubiger ihn jedoch nur als Teilzahlung annehmen will, weil er unrichtig einen höheren Schuldbetrag errechnet hat. Betrifft die Widmung der Zahlung, nicht die Vermutung; nicht modelliert.
* **§ 1430, OGH RS0033821** (`ECLI:AT:OGH0002:1958:RS0033821`, 3 Ob 43/58, 13. 2. 1958): Der Rechtssatz lautet nur »Zur Widerlegung der Rechtsvermutung des § 1430 ABGB.« Mehr steht im Rechtssatz nicht; das Modell führt die Gegenbeweismöglichkeit (`Zahlungsvermutung.widerlegt`).

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1425 sagt „oder aus andern wichtigen Gründen“; was ein wichtiger Grund ist, regelt der Wortlaut nicht; das Modell führt es als Wertung (`Hinterlegung.sonstigerGrund`). Unklare Rechtslage und mehrere Forderungsprätendenten sind nach RS0033610 solche Gründe.
* § 1425 sagt „wenn sie rechtmäßig geschehen und dem Gläubiger bekannt gemacht worden ist“; ob die Befreiung mit der Hinterlegung oder erst mit der Bekanntmachung eintritt, sagt der Wortlaut nicht. Das Modell führt nur den Zustand, in dem beides vorliegt, und keine Zeitpunkte.
* § 1427 sagt „gründet die Vermuthung“; ob sie widerlegbar ist, sagt der Wortlaut nicht (§ 1428 sagt es für den Schuldschein ausdrücklich). Rechtsprechung dazu fand sich nicht (0 Treffer); RS0016315 nennt die Quittung allgemein widerlegbar. Das Modell lässt den Gegenbeweis zu (`zinsenVermutung`).
* § 1428 Satz 1 sagt „denselben zurück zu geben, oder die allenfalls geleistete Abschlagszahlung auf dem Schuldscheine selbst abschreiben zu lassen“; das Modell liest die Rückgabe als Folge der Volltilgung und die Abschreibung als Folge der Abschlagszahlung, nicht als freie Wahl des Gläubigers (`pflicht1428`).
* § 1429 sagt „derjenige, welcher sich mit der Quittung des letzt verfallenen Termines ausweiset“; ob „letzt verfallen“ den letzten bis heute oder den letzten vor der Quittung meint, sagt der Wortlaut nicht; das Modell führt den letzten bis zum Stichtag verfallenen Termin als Eingabe (`vermutung1429`).

### § 1426: Eine Quittung ohne Unterschrift
**Art:** Höchstgericht

**Wortlaut:** § 1426 „[…] und sie muß von dem Gläubiger, oder dessen Machthaber unterschrieben werden.“ (`NOR12019172`)

**Rechtsprechung:** OGH RS0114048 (8 Ob 315/99b, 7. 9. 2000): »Der Aufdruck des Poststempels auf einen Empfangsschein der Österreichischen Postsparkasse stellt auch, ohne dass ihm die Unterschrift des Postbediensteten beigesetzt wurde, eine Quittung gemäß § 1426 ABGB dar«.

**Modell:** Der Wortlaut verlangt die Unterschrift; der OGH lässt beim Poststempelaufdruck auf dem Empfangsschein die Unterschrift entfallen. Beide Lesarten sind als `LesartQuittung` geführt (`lesarten_quittung_weichen_ab_gdw`, `poststempel_beispiel`); wie weit die Entscheidung über den Empfangsschein hinaus reicht, hat der Rechtssatz nicht gesagt, das Modell ist darum auf den Poststempelaufdruck beschränkt.

## Befunde

* **§ 1425: Befreit und gefahrentragend zum Nachteil des Gläubigers wirkt nur die rechtmäßige, dem Gläubiger bekannt gemachte Hinterlegung aus einem Erlagsgrund; bestreitet der Schuldner nur den Anspruch, liegt kein Erlagsgrund vor; feststehende Mängel gehen offenen Wertungen vor (`befreit_nur_mit_allem`, `bestreiten_kein_grund`, `mangel_schlaegt_offen`, `gefahr_folgt_befreiung`).**
* **§ 1426: Die Quittung muss Namen, Ort, Zeit, Gegenstand und Unterschrift enthalten (`vollstaendig_streng`); der Poststempel ersetzt nach dem OGH die Unterschrift (`lesarten_quittung_weichen_ab_gdw`); die Kosten trägt im Zweifel der Gläubiger (`kosten_im_zweifel_glaeubiger`).**
* **§ 1427: Die Quittung über das Kapital begründet die Vermutung der Zinszahlung, widerlegbar durch Gegenbeweis (`zinsen_vermutet`).**
* **§ 1428: Der zurückerhaltene Schuldschein ohne Quittung begründet die Vermutung der Zahlung, widerlegbar; der Besitz des Gläubigers begründet keine Vermutung der Nichtzahlung (`zurueckgegeben_vermutet`, `besitz_keine_vermutung`).**
* **§§ 1429, 1430: Die Quittung über eine neuere Schuldposten beweist nichts über ältere; bei gleichem Titel und periodischer Leistung sowie bei Rechnungsabschlüssen von Handels- und Gewerbsleuten wird die Zahlung früherer Termine vermutet, nie die späterer (`neuere_posten_keine_vermutung`, `fruehere_termine_vermutet`, `spaetere_nie_vermutet`).**
* **Nicht-Leerheit:** `hinterlegung_beispiele` und `quittung_beispiele` erreichen jeden Ausgang.

**Annahmen:** (1) Die Tatsachen (Hinterlegung oder Verwahrungsantrag, Bekanntmachung, Inhalt der Quittung, Rückgabe des Schuldscheins, Gegenbeweis, Termine) sind Eingaben. (2) „Wichtiger Grund“ und „rechtmäßig“ sind Wertungen (`ja`, `nein`, `offen`); ein feststehender Mangel (keine Bekanntmachung, bestrittener Anspruch, `nein` bei einer der Wertungen) ergibt ‚nicht befreit‘, auch wenn anderes offen ist. (3) Das Ergebnis ‚nein‘ bei der Befreiung heißt nur: nicht nach § 1425 befreit. (4) Termine sind Zahlen; ein kleinerer Termin ist ein früherer. (5) Der Gegenbeweis ist eine Tatsache (gelungen oder nicht).

## Nicht modelliert

* § 1425: Das Erlagsverfahren (RS0112198, RS0033495, RS0127187, RS0110882, RS0001098), der Begriff des Prätendenten (RS0118340), die Verwahrung nicht hinterlegungsfähiger Sachen im Einzelnen, die übrigen 237 nicht abgefragten Treffer.
* § 1426: Der Anspruch auf Quittung im Einzelnen, Zug um Zug (RS0116725), der Beweiswert im Einzelnen (RS0016315, RS0033779), Rechnungen (RS0016134, RS0014872, RS0014936), die übrigen 13 nicht abgefragten Treffer.
* § 1427: Rechtsprechung (0 Treffer).
* § 1428: Der Verlust des Schuldscheins (Sicherstellung, Hinterlegung, Kraftloserklärung), Wechsel (RS0032811, RS0033816, RS0025190).
* § 1429 und § 1430: Die Widmung der Zahlung (RS0033281), die Beweiswürdigung im Einzelnen (RS0033821, im RIS nur als Hinweis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1425–1430 ABGB, OGH RS0033463, RS0033610, RS0033597, RS0033644 | `befreit_nur_mit_allem`, `bestreiten_kein_grund`, `mangel_schlaegt_offen`, `gefahr_folgt_befreiung`

namespace AustrianLawLean.ABGB.HinterlegungQuittung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gerichtliche Hinterlegung (§ 1425 ABGB) -/

/-- Die Lage einer Hinterlegung. Keine Voreinstellungen. -/
structure Hinterlegung where
  /-- Der Schuldner hat hinterlegt oder die gerichtliche Verwahrung beantragt. -/
  vorgenommen : Bool
  /-- Der Gläubiger ist unbekannt. -/
  glaeubigerUnbekannt : Bool
  /-- Der Gläubiger ist abwesend. -/
  glaeubigerAbwesend : Bool
  /-- Der Gläubiger ist mit dem Angebotenen unzufrieden. -/
  glaeubigerUnzufrieden : Bool
  /-- Ein anderer wichtiger Grund (Wertung; etwa unklare Rechtslage oder mehrere Prätendenten, RS0033610). -/
  sonstigerGrund : Wertung
  /-- Der Schuldner bestreitet den Anspruch und will deshalb nicht leisten (RS0033463). -/
  schuldnerBestreitet : Bool
  /-- Die Hinterlegung ist rechtmäßig geschehen (Wertung). -/
  rechtmaessig : Wertung
  /-- Die Hinterlegung wurde dem Gläubiger bekannt gemacht. -/
  bekanntGemacht : Bool
  deriving DecidableEq, Repr

/-- § 1425 Satz 1 und RS0033463: Besteht ein Erlagsgrund (unbekannter, abwesender oder unzufriedener Gläubiger, oder ein anderer wichtiger Grund)? Bestreitet der Schuldner nur den Anspruch, liegt kein Grund vor. -/
def Hinterlegung.erlagsgrund (h : Hinterlegung) : Wertung :=
  if h.schuldnerBestreitet then .nein
  else if h.glaeubigerUnbekannt || h.glaeubigerAbwesend || h.glaeubigerUnzufrieden then .ja
  else h.sonstigerGrund

/-- Wirkung der Hinterlegung. -/
structure Wirkung where
  /-- Der Schuldner ist von seiner Verbindlichkeit befreit. -/
  befreit : Wertung
  /-- Die Gefahr der geleisteten Sache liegt beim Gläubiger. -/
  gefahrBeimGlaeubiger : Wertung
  deriving DecidableEq, Repr

/-- § 1425 Satz 2: Die Hinterlegung befreit den Schuldner und wälzt die Gefahr auf den Gläubiger, wenn sie rechtmäßig geschehen und dem Gläubiger bekannt gemacht worden ist und ein Erlagsgrund besteht. Feststehende Mängel (nicht vorgenommen, nicht bekannt gemacht) gehen offenen Wertungen vor. -/
def Hinterlegung.wirkung (h : Hinterlegung) : Wirkung :=
  let w : Wertung :=
    if !h.vorgenommen || !h.bekanntGemacht then .nein
    else Wertung.und h.erlagsgrund h.rechtmaessig
  { befreit := w, gefahrBeimGlaeubiger := w }

/-- **Befund (§ 1425):** Befreit ist der Schuldner nur, wenn vorgenommen, bekannt gemacht, ein Grund und Rechtmäßigkeit feststehen; fehlt eines davon, steht ‚befreit‘ nicht fest. -/
theorem befreit_nur_mit_allem (h : Hinterlegung) :
    h.wirkung.befreit = .ja ↔
      (h.vorgenommen = true ∧ h.bekanntGemacht = true ∧ h.erlagsgrund = .ja ∧ h.rechtmaessig = .ja) := by
  unfold Hinterlegung.wirkung
  cases h.vorgenommen <;> cases h.bekanntGemacht <;> cases h.erlagsgrund <;> cases h.rechtmaessig <;> simp [Wertung.und]

/-- **Befund (RS0033463):** Bestreitet der Schuldner nur den Anspruch, liegt kein Erlagsgrund vor, selbst wenn der Gläubiger abwesend ist. -/
theorem bestreiten_kein_grund (h : Hinterlegung) (hb : h.schuldnerBestreitet = true) : h.erlagsgrund = .nein := by
  simp [Hinterlegung.erlagsgrund, hb]

/-- **Befund (§ 1425, feststehend schlägt offen):** Ist die Hinterlegung nicht bekannt gemacht, ist der Schuldner nicht befreit, auch wenn Grund und Rechtmäßigkeit offen sind. -/
theorem mangel_schlaegt_offen (h : Hinterlegung) (hb : h.bekanntGemacht = false) : h.wirkung.befreit = .nein := by
  simp [Hinterlegung.wirkung, hb]

/-- **Befund (§ 1425 Satz 2):** Die Gefahr geht genau dann auf den Gläubiger über, wenn der Schuldner befreit ist. -/
theorem gefahr_folgt_befreiung (h : Hinterlegung) : h.wirkung.gefahrBeimGlaeubiger = h.wirkung.befreit := rfl

/-- **Befund (§ 1425), Nicht-Leerheit:** Alle drei Ausgänge. -/
theorem hinterlegung_beispiele :
    (Hinterlegung.mk true false true false .nein false .ja true).wirkung.befreit = .ja ∧
    (Hinterlegung.mk true false true false .nein false .ja false).wirkung.befreit = .nein ∧
    (Hinterlegung.mk true false false false .nein true .ja true).wirkung.befreit = .nein ∧
    (Hinterlegung.mk true false false false .offen false .ja true).wirkung.befreit = .offen ∧
    (Hinterlegung.mk true false true false .nein false .nein true).wirkung.befreit = .nein ∧
    (Hinterlegung.mk false false true false .nein false .ja true).wirkung.befreit = .nein := by
  decide

/-! ## Quittung (§§ 1426 und 1427 ABGB) -/

/-- Inhalt einer Quittung. Keine Voreinstellungen. -/
structure Quittung where
  /-- Name des Schuldners. -/
  nameSchuldner : Bool
  /-- Name des Gläubigers. -/
  nameGlaeubiger : Bool
  /-- Ort. -/
  ort : Bool
  /-- Zeit. -/
  zeit : Bool
  /-- Gegenstand der getilgten Schuld. -/
  gegenstand : Bool
  /-- Unterschrift des Gläubigers oder seines Machthabers. -/
  unterschrift : Bool
  /-- Poststempelaufdruck auf einem Empfangsschein (RS0114048). -/
  poststempel : Bool
  deriving DecidableEq, Repr

/-- Wie die Unterschrift gelesen wird. -/
inductive LesartQuittung where
  /-- Nur der Wortlaut des § 1426: Die Unterschrift ist stets erforderlich. -/
  | wortlaut
  /-- Mit RS0114048: Der Poststempelaufdruck auf dem Empfangsschein ersetzt die Unterschrift. -/
  | mitPoststempel
  deriving DecidableEq, Repr

/-- § 1426 Satz 2: Die Quittung muss Namen von Schuldner und Gläubiger, Ort, Zeit und Gegenstand ausdrücken und unterschrieben sein. -/
def Quittung.vollstaendig (l : LesartQuittung) (q : Quittung) : Bool :=
  q.nameSchuldner && q.nameGlaeubiger && q.ort && q.zeit && q.gegenstand &&
    (match l with
     | .wortlaut => q.unterschrift
     | .mitPoststempel => q.unterschrift || q.poststempel)

/-- **Befund (§ 1426 Satz 2):** Nach dem Wortlaut ist die Quittung vollständig genau dann, wenn alle sechs Angaben vorliegen. -/
theorem vollstaendig_streng (q : Quittung) :
    q.vollstaendig .wortlaut = true ↔
      (q.nameSchuldner = true ∧ q.nameGlaeubiger = true ∧ q.ort = true ∧ q.zeit = true ∧ q.gegenstand = true ∧ q.unterschrift = true) := by
  cases q with
  | mk a b c d e f g => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> simp [Quittung.vollstaendig]

/-- **Befund (Lesarten zu § 1426):** Die Lesarten gehen genau dann verschieden aus, wenn die Unterschrift fehlt, der Poststempel aber da ist und die übrigen Angaben vollständig sind. -/
theorem lesarten_quittung_weichen_ab_gdw (q : Quittung) :
    q.vollstaendig .wortlaut ≠ q.vollstaendig .mitPoststempel ↔
      (q.nameSchuldner = true ∧ q.nameGlaeubiger = true ∧ q.ort = true ∧ q.zeit = true ∧ q.gegenstand = true ∧
        q.unterschrift = false ∧ q.poststempel = true) := by
  cases q with
  | mk a b c d e f g => cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp [Quittung.vollstaendig]

/-- **Befund (RS0114048), Beispiel:** Ein Empfangsschein mit allen Angaben und Poststempel, aber ohne Unterschrift, ist nach dem Wortlaut unvollständig, nach dem OGH eine Quittung. -/
theorem poststempel_beispiel :
    (Quittung.mk true true true true true false true).vollstaendig .wortlaut = false ∧
    (Quittung.mk true true true true true false true).vollstaendig .mitPoststempel = true ∧
    (Quittung.mk true true true true true false false).vollstaendig .mitPoststempel = false := by
  decide

/-- Wer eine Partei ist. -/
inductive Partei where
  | glaeubiger
  | schuldner
  deriving DecidableEq, Repr

/-- § 1426 Satz 3: Die Kosten der Quittung hat, wenn nichts anderes vereinbart ist, der Gläubiger zu tragen. -/
def kostenTraeger (vereinbart : Option Partei) : Partei := vereinbart.getD .glaeubiger

/-- **Befund (§ 1426 Satz 3):** Ohne Vereinbarung trägt der Gläubiger die Kosten; eine Vereinbarung geht vor. -/
theorem kosten_im_zweifel_glaeubiger :
    kostenTraeger none = .glaeubiger ∧ kostenTraeger (some .schuldner) = .schuldner ∧ kostenTraeger (some .glaeubiger) = .glaeubiger := by
  decide

/-- Beweislage einer Vermutung. -/
inductive Zahlungsvermutung where
  /-- Die Zahlung wird vermutet. -/
  | vermutet
  /-- Die Vermutung ist durch Gegenbeweis widerlegt. -/
  | widerlegt
  /-- Das Gesetz begründet keine Vermutung. -/
  | keine
  deriving DecidableEq, Repr

/-- § 1427: Eine Quittung über das bezahlte Kapital gründet die Vermutung, dass auch die Zinsen bezahlt wurden; der Gegenbeweis ist zugelassen (siehe Spannungen). -/
def zinsenVermutung (quittungUeberKapital gegenbeweisGelungen : Bool) : Zahlungsvermutung :=
  if quittungUeberKapital then (if gegenbeweisGelungen then .widerlegt else .vermutet) else .keine

/-- **Befund (§ 1427):** Mit Quittung über das Kapital werden die Zinsen vermutet, bei gelungenem Gegenbeweis nicht mehr; ohne Quittung gibt es keine Vermutung. -/
theorem zinsen_vermutet :
    zinsenVermutung true false = .vermutet ∧ zinsenVermutung true true = .widerlegt ∧ zinsenVermutung false false = .keine := by
  decide

/-! ## Schuldschein (§ 1428 ABGB) -/

/-- § 1428 Satz 2 mit RS0033812 und RS0033808: Der zurück erhaltene Schuldschein ohne Quittung begründet die Vermutung der Zahlung (widerlegbar); der Besitz des Schuldscheins beim Gläubiger begründet keine Vermutung der Nichtzahlung; mit Quittung gelten die Quittungsregeln. -/
def schuldscheinVermutung (schuldscheinZurueck quittung gegenbeweisGelungen : Bool) : Zahlungsvermutung :=
  if schuldscheinZurueck && !quittung then (if gegenbeweisGelungen then .widerlegt else .vermutet) else .keine

/-- **Befund (§ 1428 Satz 2):** Zurück erhaltener Schuldschein ohne Quittung: Zahlung vermutet, Gegenbeweis möglich. -/
theorem zurueckgegeben_vermutet :
    schuldscheinVermutung true false false = .vermutet ∧ schuldscheinVermutung true false true = .widerlegt := by
  decide

/-- **Befund (RS0033812, RS0033808):** Besitzt der Gläubiger den Schuldschein noch, besteht keine Vermutung, dass nicht gezahlt wurde; ebenso nicht, wenn eine Quittung vorliegt. -/
theorem besitz_keine_vermutung (q g : Bool) : schuldscheinVermutung false q g = .keine ∧ schuldscheinVermutung true true g = .keine := by
  cases q <;> cases g <;> decide

/-- Was der Gläubiger neben der Quittung schuldet. -/
inductive Pflicht1428 where
  /-- Den Schuldschein zurückgeben (Volltilgung). -/
  | rueckgabe
  /-- Die Abschlagszahlung auf dem Schuldschein abschreiben lassen. -/
  | abschreibung
  deriving DecidableEq, Repr

/-- § 1428 Satz 1: Nebst Quittung ist der Schuldschein zurückzugeben oder die Abschlagszahlung abzuschreiben (hier gelesen als: Rückgabe bei Volltilgung, Abschreibung bei Abschlag). -/
def pflicht1428 (volltilgung : Bool) : Pflicht1428 := if volltilgung then .rueckgabe else .abschreibung

/-- **Befund (§ 1428 Satz 1):** Bei Volltilgung die Rückgabe, bei Abschlagszahlung die Abschreibung. -/
theorem rueckgabe_oder_abschreibung : pflicht1428 true = .rueckgabe ∧ pflicht1428 false = .abschreibung := by decide

/-! ## Ältere Posten und frühere Termine (§§ 1429 und 1430 ABGB) -/

/-- Was quittiert wurde. -/
inductive Posten where
  /-- Gewisse Gefälle, Renten oder Zahlungen aus demselben Titel zu gewisser Zeit (§ 1429 Halbsatz 2). -/
  | periodisch
  /-- Rechnungen von Handels- und Gewerbsleuten, die mit Abnehmern zu gewissen Fristen abschließen (§ 1430). -/
  | rechnungsabschluss
  /-- Sonstige Schuldposten (§ 1429 Halbsatz 1). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1429 und § 1430: Wird die Zahlung des früheren Termins vermutet? `quittiert`: Termin der quittierten Post, `letzterVerfallen` der letzte bis zum Stichtag verfallene Termin, `frueher` der Termin, nach dem gefragt wird. Bei periodischen Posten gilt die Vermutung nur, wenn mit der Quittung des letzt verfallenen Termins ausgewiesen wird (§ 1429), bei Rechnungsabschlüssen für jede spätere quittierte Frist (§ 1430); sonst beweist die Quittung nichts über ältere Posten. -/
def vermutung1429 (p : Posten) (quittiert letzterVerfallen frueher : Nat) : Zahlungsvermutung :=
  match p with
  | .periodisch => if quittiert = letzterVerfallen && frueher < quittiert then .vermutet else .keine
  | .rechnungsabschluss => if frueher < quittiert then .vermutet else .keine
  | .sonstige => .keine

/-- **Befund (§ 1429 Halbsatz 1):** Bei sonstigen Schuldposten beweist die Quittung über die neuere Post nichts über ältere. -/
theorem neuere_posten_keine_vermutung (q l f : Nat) : vermutung1429 .sonstige q l f = .keine := rfl

/-- **Befund (§§ 1429, 1430):** Frühere Termine werden vermutet, an der Grenze genau der unmittelbar davor. -/
theorem fruehere_termine_vermutet (t : Nat) :
    vermutung1429 .periodisch (t + 1) (t + 1) t = .vermutet ∧ vermutung1429 .rechnungsabschluss (t + 1) 0 t = .vermutet := by
  simp [vermutung1429]

/-- **Befund (§§ 1429, 1430):** Der quittierte Termin selbst und spätere Termine werden durch die Vermutung nie erfasst. -/
theorem spaetere_nie_vermutet (p : Posten) (t d : Nat) :
    vermutung1429 p t t t = .keine ∧ vermutung1429 p t t (t + d + 1) = .keine := by
  cases p <;> simp [vermutung1429] <;> omega

/-- **Befund (§ 1429):** Hat der Schuldner nur die Quittung eines früheren als des letzt verfallenen Termins, wird nichts vermutet. -/
theorem nur_letzter_termin_zaehlt : vermutung1429 .periodisch 3 4 2 = .keine ∧ vermutung1429 .periodisch 4 4 2 = .vermutet := by
  decide

/-- **Befund (Nicht-Leerheit):** Ausgänge der Quittungs- und Vermutungsfunktionen. -/
theorem quittung_beispiele :
    vermutung1429 .periodisch 4 4 3 = .vermutet ∧ vermutung1429 .periodisch 4 4 4 = .keine ∧
    vermutung1429 .rechnungsabschluss 4 6 1 = .vermutet ∧ vermutung1429 .sonstige 4 4 1 = .keine ∧
    schuldscheinVermutung true false false = .vermutet ∧ schuldscheinVermutung false false false = .keine ∧
    kostenTraeger none = .glaeubiger := by
  decide

end AustrianLawLean.ABGB.HinterlegungQuittung
