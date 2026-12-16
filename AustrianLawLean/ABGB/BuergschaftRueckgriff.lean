import AustrianLawLean.ABGB.Solidarschuld

/-!
# Rückgriff des Bürgen und Zahlers: Eintritt in die Rechte, Mitbürgen, Einwendungen des Hauptschuldners und Entschädigungsbürge (§§ 1358, 1359, 1361, 1362 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1358 (`NOR12019103`), § 1359 (`NOR12019104`), § 1361 (`NOR12019106`), § 1362 (`NOR12019107`). Die Inanspruchnahme des Bürgen steht in `ABGB.BuergschaftInanspruchnahme`, der Rückgriff unter Mitschuldnern (§ 896) in `ABGB.Solidarschuld`, die Schutzpflichten des Gläubigers (§§ 1360, 1364 bis 1366) in `ABGB.BuergschaftSchutz`.

Zitate:
* **§ 1358 ABGB:** „Wer eine fremde Schuld bezahlt, für die er persönlich oder mit bestimmten Vermögensstücken haftet, tritt in die Rechte des Gläubigers und ist befugt, von dem Schuldner den Ersatz der bezahlten Schuld zu fordern. Zu diesem Ende ist der befriedigte Gläubiger verbunden, dem Zahler alle vorhandenen Rechtsbehelfe und Sicherungsmittel auszuliefern.“
* **§ 1359 ABGB:** „Haben für den nähmlichen ganzen Betrag mehrere Personen Bürgschaft geleistet; so haftet jede für den ganzen Betrag. Hat aber Eine von ihnen die ganze Schuld abgetragen; so gebührt ihr gleich dem Mitschuldner (§. 896) das Recht des Rückersatzes gegen die übrigen.“
* **§ 1361 ABGB:** „Hat der Bürge oder Zahler den Gläubiger befriediget, ohne sich mit dem Hauptschuldner einzuverstehen; so kann dieser Alles gegen jene einwenden, was er gegen den Gläubiger hätte einwenden können.“
* **§ 1362 ABGB:** „Der Bürge kann von dem Entschädigungsbürgen nur dann Entschädigung verlangen, wenn er sich den Schaden nicht durch sein eigenes Verschulden zugezogen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §1358"` (125 Treffer), `"ABGB §1359"` (25 Treffer), `"ABGB §1361"` (4 Treffer, alle gelesen), `"ABGB §1362"` (0 Treffer); bei §§ 1358 und 1359 die ersten zehn mit Text gelesen. Nicht abgefragt: die übrigen 115 Treffer zu § 1358 und 15 zu § 1359, VwGH und VfGH.
* **§ 1358, OGH RS0019889** (`ECLI:AT:OGH0002:1954:RS0019889`, 3 Ob 113/54 u. a.; zuletzt 28. 9. 2026, auch zu §§ 1042, 1422): »Das Rückgriffsrecht setzt voraus, dass der Rückgriffsberechtigte bereits Zahlung geleistet hat.« **RS0112742** (`ECLI:AT:OGH0002:1999:RS0112742`, 4 Ob 284/99i u. a.; zuletzt 28. 9. 2026): »§ 1358 ABGB geht - entgegen seinem Wortlaut - weit über die Regelung des Bürgenregresses hinaus und findet ganz allgemein auf jeden Anwendung, der eine fremde Schuld begleicht, für die er persönlich oder mit bestimmten Vermögensstücken haftet.« Das ist `zahlerWirkung`.
* **§ 1358, OGH RS0011276** (`ECLI:AT:OGH0002:1975:RS0011276`, 5 Ob 158/75 u. a.; zuletzt 20. 10. 2026): »Eine Hypothek geht ohne bücherliche Übertragung gem den §§ 1358 und 1422 ABGB auf den Zahler über, der die Forderung einlöst«; der bücherlichen Eintragung komme nur deklarative Bedeutung zu. **RS0107384** (`ECLI:AT:OGH0002:1997:RS0107384`, zuletzt 19. 11. 2024): Die Bank, die aufgrund einer von ihr ausgestellten Bankgarantie an den Begünstigten gezahlt hat, könne beim Schuldner gemäß § 1358 Rückgriff nehmen. **RS0030848** (`ECLI:AT:OGH0002:1980:RS0030848`): Der Arbeitgeber zahle mit der Abfuhr der Lohnsteuer eine fremde Schuld im Sinne des § 1358. Nicht modelliert (die Anwendung auf den Einzelfall).
* **§ 1358, OGH RS0084550, RS0022789, RS0122954, RS0016154, RS0010749** (je gelesen): Pfändbarkeit von Rückgriffsansprüchen als bedingte Forderungen (RS0084550), Leistungen Dritter aufgrund familienrechtlicher Verpflichtungen (RS0022789), Legalzession und Quotenvorrecht (RS0122954), Eintragungsart bei außerbücherlichem Hypothekenübergang (RS0016154), Einlösungsrecht nach § 364c (RS0010749). Nicht modelliert.
* **§ 1359, OGH RS0017571** (`ECLI:AT:OGH0002:1993:RS0017571`, 1 Ob 514/93 u. a.; zuletzt 3. 7. 2013): »Der Rückgriff bestimmt sich primär nach dem Innenverhältnis. Hat einer der Sicherungsgeber (Mitbürgen) ein unmittelbares eigenes Interesse am gesicherten Kredit (zB Hauptaktionär einer AG) muss er das Ausfallsrisiko allein tragen.« **RS0111694** (`ECLI:AT:OGH0002:1999:RS0111694`, 1 Ob 271/98d u. a.; zuletzt 29. 8. 2012): »Ein Mitbürge kann gegen solidarisch haftende Mitbürgen erst dann Rückgriff nehmen, wenn er mehr als den im Innenverhältnis auf ihn entfallenden Teil bezahlt hat.« Die Höhe der Regressforderung sei mit dem Umfang der teilweisen Befreiung des Mitbürgen und, sofern nicht die Quoten verpflichtungsunfähiger oder zahlungsunfähiger Mitschuldner anteilsmäßig aufzuteilen sind, mit der Höhe des im Innenverhältnis auf ihn entfallenden Teils begrenzt.
* **§ 1359, OGH RS0124760** (`ECLI:AT:OGH0002:2009:RS0124760`, 1 Ob 54/09m; 5. 5. 2009): »Hat einer von mehreren Interzedenten (Bürge, Drittpfandbesteller) geleistet, so kann er grundsätzlich nur anteiligen Regress gegen die Übrigen nehmen.« **RS0017488** (`ECLI:AT:OGH0002:1983:RS0017488`, 1 Ob 772/82, 7 Ob 201/06v; 27. 9. 2006): Dem Bürgen (und Zahler) stehe ein Regressrecht auch gegen den zu, der der Schuld eines anderen zu Sicherungszwecken als Mitschuldner beigetreten ist; der Regressanspruch werde durch die Entlassung dieses Mitschuldners aus der Haftung durch den Gläubiger nicht berührt. **RS0017514** (`ECLI:AT:OGH0002:1953:RS0017514`, zuletzt 26. 4. 2024): Beim Rückgriff eines nach § 1302 solidarisch verurteilten Beschädigers gelange § 896 zur Anwendung.
* **§ 1359, OGH RS0003469, RS0003647, RS0003559, RS0109835, RS0123739** (je gelesen): Simultanpfandgläubiger und Nachhypothekar (RS0003469, RS0003647, RS0003559, zu § 896 analog), Tilgungsfolge nach § 1416 beim Regress gegen einen Mitbürgen (RS0109835), Zinsforderung des Erstehers (RS0123739). Nicht modelliert.
* **§ 1361, OGH RS0032323** (`ECLI:AT:OGH0002:1963:RS0032323`, 8 Ob 30/63 u. a.; zuletzt 26. 2. 1996, auch zu § 1358): »Der Bürge kann vom Hauptschuldner nur den Ersatz der bezahlten Schuld, jedoch nicht den Ersatz seiner sonstigen Schäden und Kosten verlangen, soferne nicht das besondere Verhältnis zwischen Bürgen und Hauptschuldner einen weitergehenden Anspruch begründet«, etwa wenn der Hauptschuldner zugesagt hat, dass den Bürgen keinerlei Schaden treffen werde, wenn der Bürge auf Auftrag des Hauptschuldners gebürgt oder in dessen offensichtlichem Interesse als Geschäftsführer ohne Auftrag gehandelt hat. **RS0032277** (`ECLI:AT:OGH0002:1930:RS0032277`, 3 Ob 52/30 u. a.; zuletzt 19. 10. 1976): Der Hauptschuldner hafte mangels besonderer Abrede nicht für den Schaden, der dem Bürgen durch einen fruchtlosen Rechtsstreit mit dem Gläubiger und eine Vermögensverschleuderung bei der Zwangsvollstreckung erwächst.
* **§ 1361, OGH RS0032283** (`ECLI:AT:OGH0002:1976:RS0032283`, 3 Ob 577/76; 19. 10. 1976): »Der Hauptschuldner kann dem Bürgen keine Einwendungen aus dem zwischen ihm und dem Gläubiger bestehenden Rechtsverhältnis entgegensetzen, wenn er sich mit der Befriedigung des Gläubigers durch den Bürgen einverstanden erklärt hat.« **RS0038190** (`ECLI:AT:OGH0002:1990:RS0038190`, 9 ObA 145/90, 3 Ob 511/94; 7. 9. 1994): Die Grundgedanken der §§ 931, 1361 und der §§ 3 Abs 4, 4 Abs 4 DHG seien überall dort verallgemeinerungsfähig, wo zwischen Schädiger und Geschädigtem schon vor der Schädigung ein Schuldverhältnis bestand. Nicht modelliert.
* Zu § 1362 gibt es unter „Justiz“ keinen Rechtssatz im RIS.

## Spannungen

**Wortlautfragen (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 1358 nennt „Wer eine fremde Schuld bezahlt“, nicht den Bürgen; die Rechtsprechung (RS0112742) betont, die Vorschrift gehe über den Bürgenregress hinaus. Das Modell wendet sie auf jeden Zahler einer fremden Schuld an, der „persönlich oder mit bestimmten Vermögensstücken“ haftet (Eingaben „fremde Schuld“ und „haftet“).
* § 1358 Satz 2 sagt, der befriedigte Gläubiger sei „verbunden“, die Rechtsbehelfe und Sicherungsmittel auszuliefern; wann und wie, sagt der Wortlaut nicht. Das Modell führt nur, dass die Pflicht mit der Befriedigung entsteht.
* § 1359 Satz 2 spricht vom Recht des Rückersatzes „gegen die übrigen“ und verweist auf § 896; der Wortlaut nennt weder die Höhe noch den Maßstab. Das Modell gibt die gleichen Teile des § 896 Satz 1 wieder, soweit nicht ein anderes Innenverhältnis besteht (RS0017571).
* § 1361 beginnt mit „Hat der Bürge oder Zahler den Gläubiger befriediget“; ob mit „Zahler“ auch der Bürge und Zahler (§ 1357) gemeint ist, sagt der Text nicht. Das Modell behandelt beide gleich.
* § 1361 regelt nur den Fall, dass der Bürge zahlt, ohne sich mit dem Hauptschuldner „einzuverstehen“; für den Fall des Einverständnisses sagt der Wortlaut nichts. RS0032283 schließt die Einwendungen dann aus; das Modell folgt dem (`hauptschuldnerKannEinwenden`).
* § 1362 nennt „sein eigenes Verschulden“ des Bürgen, ohne den Grad zu nennen; das Modell nimmt es als Wertung.

## Befunde

* **§ 1358: Wer eine fremde Schuld bezahlt, für die er haftet, tritt in die Rechte des Gläubigers ein, kann Ersatz des bezahlten Betrags fordern und der Gläubiger muss die Rechtsbehelfe herausgeben (`zahler_tritt_ein_und_fordert`); ohne Zahlung (`ohne_zahlung_kein_regress`), bei eigener Schuld (`eigene_schuld_kein_regress`) und ohne eigene Haftung (`ohne_haftung_kein_regress`) gibt § 1358 den Anspruch nicht; der Ersatz übersteigt nie das Gezahlte (`ersatz_hoechstens_gezahlt`).**
* **§ 1359: Jeder Mitbürge haftet dem Gläubiger für den Rest des ganzen Betrags (`jeder_haftet_fuer_ganzes`); zahlt einer die ganze Schuld, schuldet jeder der übrigen bei gleichen Teilen seinen Teil (`regress_gleiche_teile`), die Summe übersteigt nie das Gezahlte (`regress_summe_hoechstens_gezahlt`), der Zahler trägt mindestens seinen eigenen Anteil (`zahler_traegt_mindestens_anteil`); bei besonderem Innenverhältnis sagt § 1359 nichts (`besonderes_innenverhaeltnis_keine_aussage`); ohne Mitbürgen kein Rückersatz (`ohne_mitbuergen_kein_regress`, Grenze beidseitig).**
* **§ 1361: Ohne Einverständnis kann der Hauptschuldner gegen den Zahler alles einwenden, was er gegen den Gläubiger konnte; mit Einverständnis nichts (`einwendungen_nach_einverstaendnis`); ohne Einwendung gegen den Gläubiger hat er auch nichts einzuwenden (`ohne_einwendung_nichts`).**
* **§ 1361, RS0032323: Der Bürge bekommt nur das Bezahlte ersetzt, bei besonderem Verhältnis (Zusage, Auftrag, Geschäftsführung ohne Auftrag) auch seine sonstigen Schäden (`ersatz_bezahltes_nur`, `ersatz_mit_besonderem_verhaeltnis`, `ersatz_grenze`).**
* **§ 1362: Der Entschädigungsbürge schuldet Entschädigung nur, wenn den Bürgen kein eigenes Verschulden trifft (`entschaedigung_nach_verschulden`); ist das Verschulden offen, bleibt es offen (`verschulden_offen_bleibt_offen`).**
* **Nicht-Leerheit:** `rueckgriff_beispiele` erreicht jeden Ausgang jeder Entscheidungsfunktion.

**Annahmen:** (1) Zahlung, fremde Schuld, eigene Haftung, Einverständnis, Einwendung, Betrag und das besondere Verhältnis sind Tatsachen als Eingaben. (2) Das eigene Verschulden des Bürgen (§ 1362) ist eine Wertung (`ja`, `nein`, `offen`). (3) Beträge sind ganze Cent, abgerundet; § 1359 verweist auf § 896, der nicht sagt, wer einen Rest trägt; der Zahler trägt das Ungeteilte (`zahlerTraegtCent`). (4) Die Mitbürgen haften zu gleichen Teilen, soweit nicht ein anderes Innenverhältnis besteht (RS0017571); Ausfälle von Mitbürgen (§ 896 Satz 2, Quoten unfähiger Mitschuldner) sind nicht modelliert (siehe `ABGB.Solidarschuld`). (5) Der Rückersatz des Mitbürgen ist nach RS0111694 auf den Betrag über seinen Anteil hinaus begrenzt; das Modell rechnet den Fall der Zahlung der ganzen Schuld (Wortlaut des § 1359 Satz 2).

## Nicht modelliert

* § 1358: Anwendung auf die einzelnen Fälle (Bankgarantie RS0107384, Lohnsteuer RS0030848, Hypothek RS0011276, RS0016154), Pfändbarkeit (RS0084550), Legalzession, Quotenvorrecht (RS0122954), Leistungen aus familienrechtlichen Verpflichtungen (RS0022789), Einlösungsrecht (RS0010749), Rechtsbehelfe und Sicherungsmittel im Einzelnen (§ 1422 ABGB, nicht gelesen).
* § 1359: Rückgriff unter Pfandbestellern (RS0003469, RS0003647, RS0003559), Tilgungsfolge nach § 1416 (RS0109835), Teilzahlung des Mitbürgen (RS0111694), Interzedenten und Drittpfandbesteller (RS0124760), Regress gegen den beigetretenen Mitschuldner (RS0017488).
* § 1361: Streitverkündung (RS0032283), Schaden aus fruchtlosem Rechtsstreit (RS0032277), Verallgemeinerung der Grundgedanken (RS0038190), Voraussetzungen des Auftrags und der Geschäftsführung ohne Auftrag (`ABGB.GeschaeftsfuehrungOhneAuftrag`).
* § 1362: Höhe der Entschädigung, Verschuldensmaßstab.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1358, 1359, 1361, 1362 ABGB | `regress_gleiche_teile`, `regress_summe_hoechstens_gezahlt`, `ohne_zahlung_kein_regress`, `entschaedigung_nach_verschulden`

namespace AustrianLawLean.ABGB.BuergschaftRueckgriff

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Eintritt in die Rechte des Gläubigers (§ 1358 ABGB) -/

/-- Eine Zahlung auf eine Schuld. Keine Voreinstellungen. -/
structure Zahlung where
  /-- Die bezahlte Schuld ist eine fremde (§ 1358). -/
  fremdeSchuld : Bool
  /-- Der Zahler haftet für sie persönlich oder mit bestimmten Vermögensstücken (§ 1358). -/
  haftet : Bool
  /-- Der Zahler hat bereits bezahlt (RS0019889). -/
  bezahlt : Bool
  /-- Gezahlter Betrag in Cent. -/
  betragCent : Nat
  deriving DecidableEq, Repr

/-- Wirkung der Zahlung nach § 1358. -/
structure Wirkung where
  /-- Der Zahler kann vom Schuldner Ersatz in dieser Höhe fordern (Satz 1). -/
  ersatzCent : Nat
  /-- Der Zahler tritt in die Rechte des Gläubigers ein (Satz 1). -/
  trittInRechteEin : Bool
  /-- Der befriedigte Gläubiger muss die Rechtsbehelfe und Sicherungsmittel ausliefern (Satz 2). -/
  glaeubigerLiefertAus : Bool
  deriving DecidableEq, Repr

/-- § 1358: Wer eine fremde Schuld bezahlt, für die er persönlich oder mit bestimmten Vermögensstücken haftet, tritt in die Rechte des Gläubigers ein und kann den Ersatz der bezahlten Schuld fordern; der Gläubiger muss ihm die Rechtsbehelfe und Sicherungsmittel ausliefern. Voraussetzung ist die Zahlung (RS0019889). Fehlt eine Voraussetzung, gibt § 1358 den Anspruch nicht (`none`); andere Anspruchsgrundlagen (etwa § 1042) sind damit nicht ausgeschlossen. -/
def zahlerWirkung (z : Zahlung) : Option Wirkung :=
  if z.fremdeSchuld && z.haftet && z.bezahlt then
    some { ersatzCent := z.betragCent, trittInRechteEin := true, glaeubigerLiefertAus := true }
  else none

/-- **Befund (§ 1358):** Der Zahler einer fremden Schuld, für die er haftet, tritt in die Rechte ein, fordert den gezahlten Betrag und der Gläubiger liefert die Rechtsbehelfe aus. -/
theorem zahler_tritt_ein_und_fordert (b : Nat) :
    zahlerWirkung ⟨true, true, true, b⟩ = some ⟨b, true, true⟩ := by
  simp [zahlerWirkung]

/-- **Befund (§ 1358, RS0019889):** Ohne bereits geleistete Zahlung gibt § 1358 keinen Rückgriff. -/
theorem ohne_zahlung_kein_regress (f h : Bool) (b : Nat) : zahlerWirkung ⟨f, h, false, b⟩ = none := by
  simp [zahlerWirkung]

/-- **Befund (§ 1358, „eine fremde Schuld“):** Wer eine eigene Schuld bezahlt, hat keinen Rückgriff nach § 1358. -/
theorem eigene_schuld_kein_regress (h z : Bool) (b : Nat) : zahlerWirkung ⟨false, h, z, b⟩ = none := by
  simp [zahlerWirkung]

/-- **Befund (§ 1358, „für die er persönlich oder mit bestimmten Vermögensstücken haftet“):** Wer nicht haftet, hat keinen Rückgriff nach § 1358. -/
theorem ohne_haftung_kein_regress (f z : Bool) (b : Nat) : zahlerWirkung ⟨f, false, z, b⟩ = none := by
  simp [zahlerWirkung]

/-- **Befund (§ 1358):** Der Ersatzanspruch übersteigt nie das Gezahlte. -/
theorem ersatz_hoechstens_gezahlt (z : Zahlung) (w : Wirkung) (h : zahlerWirkung z = some w) : w.ersatzCent ≤ z.betragCent := by
  unfold zahlerWirkung at h
  split at h
  · cases h; exact Nat.le_refl _
  · cases h

/-! ## Mehrere Bürgen (§ 1359 ABGB) -/

/-- Wie die Mitbürgen untereinander stehen. -/
inductive Innenverhaeltnis where
  /-- Gleiche Teile (§ 896 Satz 1, auf den § 1359 verweist). -/
  | gleicheTeile
  /-- Ein anderes besonderes Verhältnis (RS0017571): Es bestimmt den Rückgriff, nicht § 1359. -/
  | besonderes
  deriving DecidableEq, Repr

/-- § 1359 Satz 1: Haben mehrere Personen für den ganzen Betrag gebürgt, so haftet jede für den ganzen Betrag: Jeder Mitbürge haftet dem Gläubiger für den noch offenen Rest des Ganzen (Cent). -/
def haftungJederBuergeCent (gesamtCent gezahltCent : Nat) : Nat :=
  Solidarschuld.restforderungCent gesamtCent gezahltCent

/-- **Befund (§ 1359 Satz 1):** Vor jeder Zahlung haftet jeder Mitbürge für das Ganze. -/
theorem jeder_haftet_fuer_ganzes (g : Nat) :
    haftungJederBuergeCent g 0 = g ∧ haftungJederBuergeCent 1000 400 = 600 ∧ haftungJederBuergeCent 1000 1000 = 0 := by
  refine ⟨?_, by decide, by decide⟩
  simp [haftungJederBuergeCent, Solidarschuld.restforderungCent]

/-- § 1359 Satz 2: Hat einer von `n` Mitbürgen die ganze Schuld abgetragen, kann er gleich einem Mitschuldner von jedem der übrigen den gleichen Teil ersetzt verlangen (Cent, abgerundet); bei einem anderen besonderen Innenverhältnis oder ohne Mitbürgen (`n ≤ 1`) sagt § 1359 nichts (`none`). -/
def regressJeMitbuergeCent (iv : Innenverhaeltnis) (gezahltCent n : Nat) : Option Nat :=
  match iv with
  | .gleicheTeile => if n ≤ 1 then none else some (gezahltCent / n)
  | .besonderes => none

/-- Was der zahlende Mitbürge nach dem Rückgriff selbst trägt (Cent): das Gezahlte abzüglich der Ersatzbeträge der `n - 1` übrigen. -/
def zahlerTraegtCent (gezahltCent n : Nat) : Nat := gezahltCent - (n - 1) * (gezahltCent / n)

/-- **Befund (§ 1359 Satz 2):** Bei drei Mitbürgen und 300 Cent schuldet jeder der beiden übrigen 100 Cent, der Zahler trägt 100; bei 301 Cent schuldet jeder der übrigen 100, der Zahler trägt 101 (der Rest bleibt beim Zahler). -/
theorem regress_gleiche_teile :
    regressJeMitbuergeCent .gleicheTeile 300 3 = some 100 ∧ zahlerTraegtCent 300 3 = 100 ∧
    regressJeMitbuergeCent .gleicheTeile 301 3 = some 100 ∧ zahlerTraegtCent 301 3 = 101 := by decide

/-- **Befund (§ 1359 Satz 2):** Die Summe der Ersatzbeträge der übrigen übersteigt das Gezahlte nie. -/
theorem regress_summe_hoechstens_gezahlt (g n r : Nat) (h : regressJeMitbuergeCent .gleicheTeile g n = some r) :
    (n - 1) * r ≤ g := by
  unfold regressJeMitbuergeCent at h
  by_cases hn : n ≤ 1
  · simp [hn] at h
  · simp [hn] at h
    subst h
    calc (n - 1) * (g / n) ≤ n * (g / n) := Nat.mul_le_mul_right _ (Nat.sub_le n 1)
      _ = g / n * n := Nat.mul_comm _ _
      _ ≤ g := Nat.div_mul_le_self g n

/-- **Befund (§ 1359 Satz 2):** Der Zahler trägt mindestens seinen eigenen Anteil, also mindestens so viel wie jeder der übrigen (bei mindestens zwei Mitbürgen). -/
theorem zahler_traegt_mindestens_anteil (g n : Nat) (hn : 1 ≤ n) : g / n ≤ zahlerTraegtCent g n := by
  have h1 : (n - 1) * (g / n) + g / n = n * (g / n) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    simp [Nat.succ_mul]
  have h2 : n * (g / n) ≤ g := by
    calc n * (g / n) = g / n * n := Nat.mul_comm _ _
      _ ≤ g := Nat.div_mul_le_self g n
  unfold zahlerTraegtCent
  omega

/-- **Befund (RS0017571):** Bei einem besonderen Innenverhältnis bestimmt dieses den Rückgriff: § 1359 trifft keine Aussage. -/
theorem besonderes_innenverhaeltnis_keine_aussage (g n : Nat) : regressJeMitbuergeCent .besonderes g n = none := rfl

/-- **Befund (§ 1359, Grenze beidseitig):** Ohne Mitbürgen (einer allein) gibt es keinen Rückersatz; mit zwei Mitbürgen schuldet der andere die Hälfte. -/
theorem ohne_mitbuergen_kein_regress :
    regressJeMitbuergeCent .gleicheTeile 300 1 = none ∧ regressJeMitbuergeCent .gleicheTeile 300 2 = some 150 := by decide

/-! ## Einwendungen des Hauptschuldners und Ersatz des Bürgen (§ 1361 ABGB) -/

/-- § 1361: Hat der Bürge oder Zahler den Gläubiger befriedigt, „ohne sich mit dem Hauptschuldner einzuverstehen“, so kann dieser alles gegen ihn einwenden, was er gegen den Gläubiger hätte einwenden können. Mit Einverständnis kann er es nicht (RS0032283). -/
def hauptschuldnerKannEinwenden (einverstanden einwendungGegenGlaeubiger : Bool) : Bool :=
  !einverstanden && einwendungGegenGlaeubiger

/-- **Befund (§ 1361, RS0032283, Grenze beidseitig):** Ohne Einverständnis kann der Hauptschuldner die Einwendung auch gegen den Zahler erheben, mit Einverständnis nicht. -/
theorem einwendungen_nach_einverstaendnis :
    hauptschuldnerKannEinwenden false true = true ∧ hauptschuldnerKannEinwenden true true = false := by decide

/-- **Befund (§ 1361):** Hatte der Hauptschuldner gegen den Gläubiger nichts einzuwenden, hat er auch gegen den Zahler nichts einzuwenden. -/
theorem ohne_einwendung_nichts (e : Bool) : hauptschuldnerKannEinwenden e false = false := by
  simp [hauptschuldnerKannEinwenden]

/-- Das besondere Verhältnis zwischen Bürgen und Hauptschuldner (RS0032323). -/
inductive BesonderesVerhaeltnis where
  /-- Keines. -/
  | keines
  /-- Der Hauptschuldner hat zugesagt, dass den Bürgen aus der Bürgschaft kein Schaden trifft. -/
  | zusageKeinSchaden
  /-- Der Bürge hat auf Auftrag des Hauptschuldners gebürgt. -/
  | auftrag
  /-- Der Bürge hat im offensichtlichen Interesse des Hauptschuldners als Geschäftsführer ohne Auftrag gehandelt. -/
  | geschaeftsfuehrungOhneAuftrag
  deriving DecidableEq, Repr

/-- Begründet das Verhältnis einen weitergehenden Anspruch (RS0032323)? -/
def weitergehend : BesonderesVerhaeltnis → Bool
  | .keines => false
  | _ => true

/-- RS0032323: Der Bürge kann vom Hauptschuldner nur den Ersatz der bezahlten Schuld verlangen, bei einem besonderen Verhältnis auch den Ersatz seiner sonstigen Schäden und Kosten (Cent). -/
def buergenErsatzCent (bezahltCent sonstigerSchadenCent : Nat) (v : BesonderesVerhaeltnis) : Nat :=
  if weitergehend v then bezahltCent + sonstigerSchadenCent else bezahltCent

/-- **Befund (RS0032323):** Ohne besonderes Verhältnis bekommt der Bürge nur das Bezahlte ersetzt. -/
theorem ersatz_bezahltes_nur (b s : Nat) : buergenErsatzCent b s .keines = b := rfl

/-- **Befund (RS0032323):** Mit besonderem Verhältnis (Zusage, Auftrag, Geschäftsführung ohne Auftrag) bekommt er auch die sonstigen Schäden und Kosten ersetzt. -/
theorem ersatz_mit_besonderem_verhaeltnis (b s : Nat) :
    buergenErsatzCent b s .zusageKeinSchaden = b + s ∧ buergenErsatzCent b s .auftrag = b + s ∧
    buergenErsatzCent b s .geschaeftsfuehrungOhneAuftrag = b + s := by
  simp [buergenErsatzCent, weitergehend]

/-- **Befund (RS0032323, Grenze beidseitig):** Bezahlt 1 000, sonstiger Schaden 200: ohne besonderes Verhältnis 1 000, mit 1 200; bei sonstigem Schaden 0 gleich 1 000 mit und ohne. -/
theorem ersatz_grenze :
    buergenErsatzCent 1000 200 .keines = 1000 ∧ buergenErsatzCent 1000 200 .auftrag = 1200 ∧
    buergenErsatzCent 1000 0 .auftrag = 1000 := by decide

/-! ## Der Entschädigungsbürge (§ 1362 ABGB) -/

/-- § 1362: Der Bürge kann vom Entschädigungsbürgen nur dann Entschädigung verlangen, wenn er sich den Schaden nicht durch sein eigenes Verschulden zugezogen hat: die Verneinung der Wertung „eigenes Verschulden“. -/
def entschaedigungVerlangbar (eigenesVerschulden : Wertung) : Wertung := nicht eigenesVerschulden

/-- **Befund (§ 1362):** Trifft den Bürgen kein Verschulden, kann er Entschädigung verlangen; trifft es ihn, nicht. -/
theorem entschaedigung_nach_verschulden :
    entschaedigungVerlangbar .nein = .ja ∧ entschaedigungVerlangbar .ja = .nein := by decide

/-- **Befund (§ 1362, offene Wertung):** Ist das Verschulden nicht entschieden, bleibt der Anspruch offen. -/
theorem verschulden_offen_bleibt_offen : entschaedigungVerlangbar .offen = .offen := rfl

/-- **Befund (Nicht-Leerheit):** Jeder Ausgang jeder Entscheidungsfunktion dieses Moduls kommt vor: Wirkung der Zahlung und kein Anspruch, Rückgriff und kein Rückgriff, Einwendung und keine, Ersatz mit und ohne besonderes Verhältnis, Entschädigung ja, nein und offen. -/
theorem rueckgriff_beispiele :
    zahlerWirkung ⟨true, true, true, 500⟩ = some ⟨500, true, true⟩ ∧ zahlerWirkung ⟨true, true, false, 500⟩ = none ∧
    regressJeMitbuergeCent .gleicheTeile 300 3 = some 100 ∧ regressJeMitbuergeCent .besonderes 300 3 = none ∧
    hauptschuldnerKannEinwenden false true = true ∧ hauptschuldnerKannEinwenden true true = false ∧
    buergenErsatzCent 1000 200 .keines = 1000 ∧ buergenErsatzCent 1000 200 .zusageKeinSchaden = 1200 ∧
    entschaedigungVerlangbar .nein = .ja ∧ entschaedigungVerlangbar .ja = .nein ∧ entschaedigungVerlangbar .offen = .offen := by
  decide

end AustrianLawLean.ABGB.BuergschaftRueckgriff
