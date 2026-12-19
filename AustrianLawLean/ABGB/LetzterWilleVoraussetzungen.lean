import AustrianLawLean.Grundlagen.Wertung

/-!
# Letzter Wille: Höchstpersönlichkeit, Mangelfreiheit, Testierunfähigkeit, Zeitpunkt und Formmangel (§§ 564, 565, 567, 575, 576, 601 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 564 (`NOR40172843`, „Höchstpersönliche Willenserklärung“), § 565 (`NOR40172844`, „Bestimmtheit und Mangelfreiheit“), § 567 (`NOR40172846`), § 575 (`NOR40172852`, „Zeitpunkt für die Beurteilung der Gültigkeit“), § 576 (`NOR40172853`), § 601 (`NOR40172866`, „Formungültige letztwillige Verfügungen“). Die Testierfähigkeit (§§ 566, 568, 569) steht in `ABGB.Testierfaehigkeit`, die Formen (§§ 577 bis 591) in `ABGB.TestamentForm`, der Irrtum (§§ 570 bis 572) in `ABGB.LetzterWilleIrrtum`, die verweisende und die gemeinschaftliche Verfügung (§§ 585, 586) in `ABGB.TestamentVerweisGemeinschaft`. Die Schenkung auf den Todesfall (§ 603) steht in `ABGB.SchenkungTodesfallNotariatsakt`; der Erbvertrag (§ 602) in `ABGB.Erbvertrag`.

Zitate:
* **§ 564 ABGB:** „Man kann seinen letzten Willen nur selbst erklären, den Erben nur selbst einsetzen und diese Erklärungen nicht einer dritten Person überlassen. Auch genügt die bloße Bejahung des Vorschlags einer dritten Person nicht.“
* **§ 565 ABGB:** „Der letzte Wille muss bestimmt, mit Überlegung, ernst sowie frei von Drohung, List und wesentlichem Irrtum erklärt werden.“
* **§ 567 ABGB:** „Hat der Verstorbene seinen letzten Willen in einem die Testierfähigkeit ausschließenden Zustand erklärt, etwa unter dem Einfluss einer psychischen Krankheit oder im Rausch, so ist die letztwillige Verfügung ungültig.“
* **§ 575 ABGB:** „Die Voraussetzungen der Gültigkeit einer letztwilligen Verfügung müssen bei deren Errichtung vorliegen.“
* **§ 576 ABGB:** „Eine anfänglich ungültige letztwillige Verfügung wird durch den späteren Wegfall des Hindernisses nicht gültig. Wird in diesem Fall keine neue Verfügung getroffen, so tritt die gesetzliche Erbfolge ein.“
* **§ 601 ABGB:** „Wurde bei Errichtung einer letztwilligen Verfügung eine zwingende Formvorschrift nicht eingehalten, so ist die letztwillige Verfügung ungültig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 564 (11 Treffer), § 565 (47 Treffer), § 601 (15 Treffer): je die ersten zehn gelesen; § 567 (5 Treffer): alle gelesen; § 575 und § 576: je 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Viele Rechtssätze mit der Normangabe § 565 stammen aus der Zeit vor dem Erbrechts-Änderungsgesetz 2015, als § 565 die Testierfähigkeit regelte; sie sind unten so bezeichnet und nur gelesen, nicht modelliert.
* **§ 564, OGH RS0012380** (`ECLI:AT:OGH0002:1985:RS0012380`, 8 Entscheidungen, zuletzt 2009): »Die Person des Erben muss nicht namentlich genannt sein, sondern es genügt Bestimmbarkeit. Ob eine ausreichende Bestimmbarkeit vorliegt, ist eine mit Hilfe der Auslegung zu lösende Frage.« Das Modell führt die Bestimmbarkeit als Wertung (Bezeichnung mit Bestimmbarkeit). **RS0012350** (`ECLI:AT:OGH0002:1980:RS0012350`, am 15. 12. 2026 am RIS gelesen): Lasse sich der letztwilligen Verfügung nur entnehmen, dass der Nachlass einer von zwei bestimmten Personen zufallen solle, nicht aber welcher, so schließe dies die Bestimmbarkeit aus; eine nachträgliche Einigung der beiden habe keine Bedeutung. Das Modell führt es als eigene Art der Bezeichnung (»einer von zwei bestimmten Personen«), nicht als Eigenschaft der Wertung „bestimmbar“.
* **§ 564, OGH RS0012394** (`ECLI:AT:OGH0002:1960:RS0012394`, 11 Entscheidungen, zuletzt 2014): »Der Erblasser kann die Auswahl des Nacherben nicht dem Vorerben überlassen. Tut er es dennoch, dann liegt in dieser Verfügung nur eine Auflage.« Das stützt die Höchstpersönlichkeit (Überlassen an Dritte). **RS0012376** (`ECLI:AT:OGH0002:1983:RS0012376`): Erklärungen, die nur ausdrücken sollten, wie der Erblasser künftig verfügen werde oder bereits verfügt habe, seien keine Rechtsgeschäfte von Todes wegen. **RS0012379**, **RS0012378**, **RS0012377**: bedingte Erbeinsetzung, auch mit Bedingungen nach dem Tod, solange der Personenkreis bestimmt oder bestimmbar ist: gelesen, nicht modelliert. **RS0120034**, **RS0012351**: Testiergebot und Auflage zur Nacherbschaft: siehe `ABGB.NacherbschaftVorerbe`. **RS0015357**: Stellvertretung beim Erbverzicht: gelesen, nicht modelliert.
* **§ 565, OGH RS0012420** (`ECLI:AT:OGH0002:1979:RS0012420`, 14 Entscheidungen, zuletzt 2026): zum Irrtum im Beweggrund (§ 572): siehe `ABGB.LetzterWilleIrrtum`. **RS0012352** (`ECLI:AT:OGH0002:1984:RS0012352`, 6 Entscheidungen, zuletzt 2024): »Maßgebend ist nicht der Wille des Testators schlechthin sondern nur sein gültig erklärter Wille, weil andernfalls die Formvorschriften umgangen würden.« **RS0012342** (`ECLI:AT:OGH0002:1975:RS0012342`): Die zum Ausdruck gebrachte Absicht sei nach dem wahren Willen des Erklärenden zu beurteilen. Nicht modelliert (Auslegung).
* **§ 565, ältere Fassung (Testierfähigkeit), OGH RS0012415** (zuletzt 2025): »Da die Testierfähigkeit erfahrungsgemäß die Regel bildet, muss, wer ihr Fehlen behauptet, dies beweisen.« **RS0012408** (zuletzt 2025): Testierfähigkeit sei an und für sich eine Rechtsfrage, zu beantworten auf Grund der Feststellungen über den Geisteszustand und den Grad der Beeinträchtigung der Willensbildung. **RS0012402** (`ECLI:AT:OGH0002:1978:RS0012402`, 15 Entscheidungen, zuletzt 2024): »Die Testierfähigkeit fehlt nur dann, wenn der Erblasser nicht einmal das Bewusstsein hatte, eine letztwillige Anordnung zu treffen und ihm das Verständnis ihres Inhaltes zur Gänze abging.« **RS0012400**: Der Sachverständige habe nicht über die Testierfähigkeit abzusprechen, sondern sich zum Grad der Besonnenheit zu äußern. Die Testierfähigkeit selbst steht in `ABGB.Testierfaehigkeit`.
* **§ 567, OGH RS0012424** (`ECLI:AT:OGH0002:1990:RS0012424`, 6 Entscheidungen, zuletzt 2020): »Testierunfähigkeit ist anzunehmen, wenn Wahnvorstellungen des Erblassers den Bereich der letztwilligen Verfügung unmittelbar und offensichtlich berührten.« Es könne aber »der Gegenbeweis geführt werden, dass die Geistesstörung den konkreten letzten Willen trotz der augenscheinlichen Tangenz nicht beeinflussen konnte«. **RS0012434** (`ECLI:AT:OGH0002:1960:RS0012434`, 6 Entscheidungen, zuletzt 2009): Wer behaupte, der Testator habe sich in einem Dauerzustand der Testierunfähigkeit befunden, habe das zu beweisen; sei das gelungen, treffe den Gegner die Beweispflicht für einen lichten Zwischenraum. **RS0012403** (`ECLI:AT:OGH0002:1978:RS0012403`, zuletzt 2003): Habe der Kläger eine die Testierfähigkeit ausschließende geistige Erkrankung bewiesen, obliege dem Testamentserben der Gegenbeweis des lichten Augenblicks. **RS0007992** (Entmündigte, alte Rechtslage): nicht modelliert. Beweislast und lichter Augenblick: nicht modelliert (siehe `ABGB.Testierfaehigkeit`, § 568).
* **§ 601, OGH RS0012514** (`ECLI:AT:OGH0002:1985:RS0012514`, 13 Entscheidungen, zuletzt 2023): »Die Errichtung letztwilliger Verfügungen ist an strenge, zwingende Formvorschriften gebunden. […] Wurde die Form nicht gewahrt, so ist die Anordnung des Erblassers selbst bei klarem und eindeutig erweisbarem Willen ungültig.« **RS0012452** (`ECLI:AT:OGH0002:1974:RS0012452`): Der Grundsatz, dass dem wahren Willen zu entsprechen sei, habe seine Grenze bei den Formvorschriften; »An der kategorischen Bestimmung des § 601 ABGB findet jede Auslegung eine unübersteigliche Schranke.« **RS0012454**, **RS0012453**: dasselbe; auch der hypothetische Testierwille dürfe nicht beachtet werden. Das Modell führt es als Bedingung der Gültigkeit.
* **§ 601, OGH RS0012513** (`ECLI:AT:OGH0002:1986:RS0012513`, 2 Entscheidungen, 1987): Im Erbrechtsstreit sei ein Formmangel, auf den sich keine Partei stütze, nicht von Amts wegen wahrzunehmen; die Formungültigkeit sei »nur dann wahrzunehmen, wenn sie von einem Anfechtungsberechtigten geltend gemacht wird«. **RS0012512** (`ECLI:AT:OGH0002:1961:RS0012512`, 7 Entscheidungen, zuletzt 2007): »Ein formwidriges Testament, das von den gesetzlichen Erben anerkannt wird, ist der Abhandlung zugrunde zu legen«. **RS0012511**: Bei Anerkennung eines wegen Formmangels ungültigen letzten Willens erfolge ohne weitere Prüfung ein Anerkenntnisurteil. Siehe Spannungen.
* **§ 601, OGH RS0012406** (`ECLI:AT:OGH0002:1985:RS0012406`): »Die Unwirksamkeit einer bestimmten Anordnung in einer letztwilligen Verfügung beeinträchtigt die Gültigkeit der übrigen Verfügungen nicht.« **RS0012354** (`ECLI:AT:OGH0002:1984:RS0012354`): Die Ungültigkeit von Legaten beeinflusse die Wirksamkeit der Erbseinsetzung (oder einer Substitution) nicht. **RS0012510**: verstümmelte Urkunde, Beweislast: gelesen, nicht modelliert.

## Spannungen

### § 601: Der Wortlaut macht die formwidrige Verfügung ungültig, die Rechtsprechung beachtet den Formmangel nur auf Geltendmachung
**Art:** Einschränkung

**Wortlaut:** § 601 „Wurde bei Errichtung einer letztwilligen Verfügung eine zwingende Formvorschrift nicht eingehalten, so ist die letztwillige Verfügung ungültig.“ (`NOR40172866`)

**Rechtsprechung:** OGH RS0012513 (6Ob602/86, 7Ob637/87, 30. 7. 1987): »Die Formungültigkeit einer letztwilligen Verfügung gemäß § 601 ABGB ist vielmehr nur dann wahrzunehmen, wenn sie von einem Anfechtungsberechtigten geltend gemacht wird.« Dazu OGH RS0012512 (zuletzt 3Ob142/07i, 23. 10. 2007): »Ein formwidriges Testament, das von den gesetzlichen Erben anerkannt wird, ist der Abhandlung zugrunde zu legen«.

**Modell:** `formmangelWirkt` mit der Lesart Wortlaut lässt jeden Formmangel wirken; mit der Lesart Rechtsprechung wirkt er nur, wenn ein Anfechtungsberechtigter ihn geltend macht und die gesetzlichen Erben das Testament nicht anerkennen (`lesarten_601_weichen_nur_ab`). Die Gültigkeit nach § 601 (`gueltig_folgt_mangelfreiheit`) bleibt materiell wortlautgetreu; die Lesarten betreffen nur, ob das Verfahren den Mangel aufgreift.

**Wortlautfragen, die das Modell offenlässt:**
* § 564: Der Wortlaut sagt nicht, welche Folge die Verletzung der Höchstpersönlichkeit hat; RS0012394 sieht bei der Auswahl des Nacherben durch den Vorerben nur eine Auflage. Das Modell behandelt eine Verletzung als fehlende wirksame Erklärung (Bedingung der Gültigkeit) und sagt nichts über Umdeutung.
* § 565, Folge eines Willensmangels: Der Wortlaut sagt nur, wie der letzte Wille erklärt werden „muss“, und nennt keine Rechtsfolge eines Mangels (bestimmt, Überlegung, Ernst, Freiheit von Drohung, List, wesentlichem Irrtum); die Ungültigkeit ergibt sich für den Irrtum aus § 570 (`ABGB.LetzterWilleIrrtum`), für die Form aus § 601. Das Modell liest einen feststehenden Mangel als Ungültigkeit (Wertung `nein`), wie bei § 564 (Annahme 3).
* § 565 „bestimmt“: Der Wortlaut verlangt Bestimmtheit, RS0012380 lässt Bestimmbarkeit genügen. Das Modell nimmt die Bestimmbarkeit als Wertung (Bezeichnung mit Bestimmbarkeit); der Wortlaut sagt nicht, ob schon die Bestimmbarkeit zur Zeit der Errichtung oder erst zur Zeit des Todes gegeben sein muss. § 575 verlangt die Voraussetzungen „bei Errichtung“.
* § 565 „mit Überlegung“, „ernst“: unbestimmte Rechtsbegriffe; das Modell führt sie als Wertung, nicht als Tatsache.
* § 567 „etwa“: Die Aufzählung (psychische Krankheit, Rausch) ist nicht abschließend; ob ein die Testierfähigkeit ausschließender Zustand vorlag, ist nach RS0012408 eine Rechtsfrage; das Modell nimmt die Testierfähigkeit bei Errichtung als Wertung (ja, nein, offen) als Eingabe (§ 566, `ABGB.Testierfaehigkeit`) und prüft die Zustände nicht.
* § 576 Satz 2 „neue Verfügung“: Der Wortlaut sagt nur, dass ohne neue Verfügung die gesetzliche Erbfolge eintritt; ob eine neue Verfügung gültig ist, die alte ersetzt oder ergänzt oder wie sie sich auswirkt, sagt er nicht. Das Modell gibt dafür keine Aussage (eigener Ausgang für die neue Verfügung ohne Aussage): Wird eine neue Verfügung getroffen, ist die gesetzliche Erbfolge nicht ausgesprochen, mehr nicht.
* § 601 „zwingende Formvorschrift“: Welche Formvorschriften zwingend sind, sagt § 601 nicht; das Modell nimmt die Einhaltung als Eingabe (Formen: `ABGB.TestamentForm`).

## Befunde

* **§§ 564, 565, 567, 601: Eine letztwillige Verfügung ist bei Errichtung (Annahme 3: für §§ 564 und 565 nennt der Text keine Ungültigkeitsfolge; das Modell setzt sie) nur dann gültig, wenn der Wille höchstpersönlich erklärt wurde, die Testierfähigkeit vorlag und die zwingende Form eingehalten wurde, und wenn kein Mangel des Willens (Bestimmtheit, Überlegung, Ernst, Freiheit von Drohung, List und wesentlichem Irrtum) feststeht. Fehlt eine feststehende Voraussetzung, ist die Verfügung ungültig, auch wenn eine Wertung offen ist (`formmangel_ungueltig`, `testierunfaehig_ungueltig`, `hoechstpersoenlich_verletzt_ungueltig`, `mangel_schlaegt_offen`); stehen Höchstpersönlichkeit und Form fest und ist die Testierfähigkeit gegeben, folgt das Ergebnis der Mangelfreiheit (`gueltig_folgt_mangelfreiheit`, `offen_bleibt_offen`), bei offener Testierfähigkeit bleibt es offen (`testierfaehigkeit_offen_bleibt_offen`).**
* **§ 564 Satz 2: Die bloße Bejahung des Vorschlags einer dritten Person genügt nicht, auch wenn der Verstorbene sonst alles selbst erklärt hat (`bejahung_genuegt_nicht`).**
* **§ 565 und RS0012380: Bestimmbarkeit genügt (`bestimmbarkeit_genuegt`); lässt sich nur entnehmen, dass eine von zwei bestimmten Personen gemeint ist, nicht welche, fehlt sie nach RS0012350 (`zwei_moegliche_unbestimmt`).**
* **§§ 575, 576: Maßgeblich sind die Voraussetzungen bei Errichtung, spätere Zeitpunkte sind unerheblich (`spaeteres_unerheblich`); ein späterer Verlust schadet nicht (`spaeterer_verlust_schadet_nicht`), ein späterer Wegfall des Hindernisses heilt nicht (`wegfall_heilt_nicht`), ohne neue Verfügung tritt die gesetzliche Erbfolge ein (`ohne_neue_verfuegung_gesetzlich`); bei einer neuen Verfügung trifft § 576 keine Aussage (`neue_verfuegung_keine_aussage`).**
* **§ 601 und RS0012513: Der Formmangel wirkt im Verfahren nur auf Geltendmachung, nicht von Amts wegen (`lesarten_601_weichen_nur_ab`, `mangel_ohne_geltendmachung_unbeachtet`).**

**Annahmen:** (1) Ob der Wille selbst erklärt wurde, ob die zwingende Form eingehalten wurde, ob ein Anfechtungsberechtigter den Formmangel geltend macht, der Zeitpunkt der Errichtung und ob die Voraussetzungen zu einem Zeitpunkt vorlagen, sind Tatsachen und Eingaben ohne Voreinstellung. (2) Testierfähigkeit bei Errichtung (§ 566), Bestimmbarkeit, Überlegung, Ernst, Freiheit von Drohung, List und wesentlichem Irrtum sind Wertungen (`ja`, `nein`, `offen`); ein Irrtum im Sinn des § 565 wird in `ABGB.LetzterWilleIrrtum` weiter aufgeschlüsselt. (3) Die Folge einer Verletzung der Höchstpersönlichkeit und eines Willensmangels wird als Ungültigkeit gelesen (siehe Wortlautfragen). (4) Zeitpunkte sind ganze Zahlen (Tage).

## Nicht modelliert

* § 564: Bedingte Erbeinsetzung und Bestimmbarkeit im Einzelfall (RS0012379, RS0012378, RS0012377), Auslegung der zum Ausdruck gebrachten Absicht (RS0012342, RS0012352), Stellvertretung beim Erbverzicht (RS0015357).
* § 565: Die einzelnen Mangelformen (Drohung, List) und die Abgrenzung des wesentlichen Irrtums: Irrtum siehe `ABGB.LetzterWilleIrrtum`; Drohung und List nur als Wertungen.
* § 567: Beweislast und lichter Augenblick (RS0012434, RS0012403, § 568: `ABGB.Testierfaehigkeit`), Wahnvorstellungen im Einzelfall (RS0012424), Sachverständige (RS0012400).
* § 565: Die Rechtsfolge eines Willensmangels über die Ungültigkeit hinaus (der Wortlaut nennt keine).
* § 575: Der Zeitpunkt der Errichtung im Einzelnen (Tag der Unterschrift, Nachtrag).
* § 576: Inhalt, Gültigkeit und Wirkung einer neuen Verfügung.
* § 601: Teilungültigkeit (RS0012406, RS0012354), Formmangel bei verstümmelter Urkunde (RS0012510), welche Formvorschriften zwingend sind (Formen: `ABGB.TestamentForm`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 564, 565, 567, 575, 576, 601 ABGB, OGH RS0012513, RS0012512 | `hoechstpersoenlichkeit_noetig`, `gueltig_folgt_mangelfreiheit`, `wegfall_heilt_nicht`, `lesarten_601_weichen_nur_ab`

namespace AustrianLawLean.ABGB.LetzterWilleVoraussetzungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Höchstpersönlichkeit (§ 564 ABGB) -/

/-- Wie der letzte Wille zustande kam (§ 564). Keine Voreinstellungen. -/
structure Zustandekommen where
  /-- Der Verstorbene hat seinen letzten Willen selbst erklärt (Satz 1, erster Teil). -/
  willeSelbstErklaert : Bool
  /-- Der Verstorbene hat den Erben selbst eingesetzt (Satz 1, zweiter Teil). -/
  erbeSelbstEingesetzt : Bool
  /-- Die Erklärungen wurden einer dritten Person überlassen (Satz 1, Ende). -/
  ueberlassenAnDritte : Bool
  /-- Der Verstorbene hat nur den Vorschlag einer dritten Person bejaht (Satz 2). -/
  nurBejahungVorschlag : Bool
  deriving DecidableEq, Repr

/-- § 564: Der letzte Wille ist höchstpersönlich, wenn der Verstorbene ihn und die Erbeneinsetzung selbst erklärt,
    nichts einer dritten Person überlassen und nicht bloß einen Vorschlag einer dritten Person bejaht hat. -/
def hoechstpersoenlichGewahrt (z : Zustandekommen) : Bool :=
  z.willeSelbstErklaert && z.erbeSelbstEingesetzt && !z.ueberlassenAnDritte && !z.nurBejahungVorschlag

/-- **Befund (§ 564):** Die Höchstpersönlichkeit ist gewahrt genau dann, wenn alle vier Bedingungen zutreffen. -/
theorem hoechstpersoenlichkeit_noetig (z : Zustandekommen) :
    hoechstpersoenlichGewahrt z = true ↔
      z.willeSelbstErklaert = true ∧ z.erbeSelbstEingesetzt = true ∧ z.ueberlassenAnDritte = false ∧
        z.nurBejahungVorschlag = false := by
  cases z with
  | mk a b c d => cases a <;> cases b <;> cases c <;> cases d <;> simp [hoechstpersoenlichGewahrt]

/-- **Befund (§ 564 Satz 2):** Die bloße Bejahung des Vorschlags einer dritten Person genügt nicht, auch wenn sonst alles selbst erklärt wurde. -/
theorem bejahung_genuegt_nicht (z : Zustandekommen) (h : z.nurBejahungVorschlag = true) :
    hoechstpersoenlichGewahrt z = false := by
  cases z with
  | mk a b c d =>
    simp at h
    subst h
    cases a <;> cases b <;> cases c <;> simp [hoechstpersoenlichGewahrt]

/-! ## Bestimmtheit und Mangelfreiheit (§ 565 ABGB) -/

/-- Wie die bedachte Person bezeichnet ist (§ 565 „bestimmt“, OGH RS0012380). -/
inductive Bezeichnung where
  /-- Namentlich genannt. -/
  | namentlich
  /-- Umschrieben; ob sie bestimmbar ist, ist eine Wertung (Auslegung). -/
  | umschrieben (bestimmbar : Wertung)
  /-- Der Verfügung ist nur zu entnehmen, dass eine von zwei bestimmten Personen gemeint ist, nicht welche (RS0012350; eine nachträgliche Einigung der beiden
      ändert nichts). -/
  | einerVonZweiPersonen
  deriving DecidableEq, Repr

/-- Ist die Bezeichnung bestimmt im Sinn des § 565 (Bestimmbarkeit genügt, RS0012380)? -/
def Bezeichnung.bestimmt : Bezeichnung → Wertung
  | .namentlich => ja
  | .umschrieben w => w
  | .einerVonZweiPersonen => nein

/-- **Rechtsprechung (OGH RS0012380, `ECLI:AT:OGH0002:1985:RS0012380`):** Namentliche Nennung ist nicht nötig; ist die Person bestimmbar,
    genügt es. -/
theorem bestimmbarkeit_genuegt :
    (Bezeichnung.umschrieben ja).bestimmt = ja ∧ Bezeichnung.namentlich.bestimmt = ja := by
  decide

/-- **Rechtsprechung (OGH RS0012350, `ECLI:AT:OGH0002:1980:RS0012350`):** Kommen nur zwei bestimmte Personen in Frage, ohne dass sich
    ergibt, welche gemeint ist, fehlt die Bestimmbarkeit. Das gilt nach der Eingabe der Bezeichnung, unabhängig von jeder Wertung; eine offene Wertung
    „bestimmbar“ bei einer anderen Umschreibung bleibt offen. -/
theorem zwei_moegliche_unbestimmt :
    Bezeichnung.einerVonZweiPersonen.bestimmt = nein ∧ (Bezeichnung.umschrieben offen).bestimmt = offen := by
  decide

/-- Die Eigenschaften des letzten Willens nach § 565. Alle Felder sind Pflichtfelder; die Voreinstellung wäre eine stille Wertung. -/
structure Mangelfreiheit where
  /-- „bestimmt“ -/
  bezeichnung : Bezeichnung
  /-- „mit Überlegung“ -/
  mitUeberlegung : Wertung
  /-- „ernst“ -/
  ernst : Wertung
  /-- „frei von Drohung“ -/
  freiVonDrohung : Wertung
  /-- „frei von List“ -/
  freiVonList : Wertung
  /-- frei von wesentlichem Irrtum (Wortlaut des § 565) -/
  freiVonWesentlichemIrrtum : Wertung
  deriving DecidableEq, Repr

/-- § 565: Der letzte Wille ist mangelfrei, wenn alle sechs Eigenschaften erfüllt sind (Kleene-Und: ein `nein` entscheidet). -/
def Mangelfreiheit.ergebnis (m : Mangelfreiheit) : Wertung :=
  und m.bezeichnung.bestimmt
    (und m.mitUeberlegung (und m.ernst (und m.freiVonDrohung (und m.freiVonList m.freiVonWesentlichemIrrtum))))

theorem und_nein_rechts (a : Wertung) : und a nein = nein := by cases a <;> rfl

theorem und_nein_links (a : Wertung) : und nein a = nein := rfl

/-- **Befund (§ 565):** Steht eine der sechs Eigenschaften als fehlend fest, ist der letzte Wille mangelhaft, auch wenn die übrigen offen sind. -/
theorem mangel_schlaegt_offen (m : Mangelfreiheit)
    (h : m.bezeichnung.bestimmt = nein ∨ m.mitUeberlegung = nein ∨ m.ernst = nein ∨ m.freiVonDrohung = nein ∨
      m.freiVonList = nein ∨ m.freiVonWesentlichemIrrtum = nein) :
    m.ergebnis = nein := by
  unfold Mangelfreiheit.ergebnis
  rcases h with h | h | h | h | h | h <;> simp [h, und_nein_rechts, und_nein_links]

/-- Nicht-Leerheit: Sind alle Eigenschaften erfüllt, ist der Wille mangelfrei; ist eine offen und keine fehlend, bleibt es offen. -/
theorem mangelfreiheit_beispiele :
    (Mangelfreiheit.mk .namentlich ja ja ja ja ja).ergebnis = ja ∧
    (Mangelfreiheit.mk (.umschrieben offen) ja ja ja ja ja).ergebnis = offen ∧
    (Mangelfreiheit.mk .namentlich ja ja nein offen ja).ergebnis = nein := by
  decide

/-! ## Gültigkeit bei Errichtung (§§ 564, 565, 567, 601 ABGB) -/

/-- Die Lage bei Errichtung der letztwilligen Verfügung. Keine Voreinstellungen. -/
structure Errichtung where
  /-- Höchstpersönlichkeit (§ 564). -/
  zustandekommen : Zustandekommen
  /-- Testierfähigkeit bei Errichtung (§ 566; § 567: Zustand, der die Testierfähigkeit ausschließt, liegt nicht vor): eine Wertung, denn ob ein solcher Zustand vorlag,
      ist nach RS0012408 eine Rechtsfrage. -/
  testierfaehig : Wertung
  /-- Die zwingenden Formvorschriften wurden eingehalten (§ 601). -/
  zwingendeFormEingehalten : Bool
  /-- Bestimmtheit und Mangelfreiheit (§ 565). -/
  mangelfreiheit : Mangelfreiheit
  deriving DecidableEq, Repr

/-- Die feststehenden Voraussetzungen: Höchstpersönlichkeit und Form. -/
def Errichtung.festeVoraussetzungen (e : Errichtung) : Bool :=
  hoechstpersoenlichGewahrt e.zustandekommen && e.zwingendeFormEingehalten

/-- Ist die letztwillige Verfügung bei Errichtung gültig? `ja`, `nein` oder `offen` (wenn nur eine Wertung ausfällt). -/
def Errichtung.gueltig (e : Errichtung) : Wertung :=
  und (ofBool e.festeVoraussetzungen) (und e.testierfaehig e.mangelfreiheit.ergebnis)

theorem und_ofBool_true (a : Wertung) : und (ofBool true) a = a := by cases a <;> rfl

theorem und_ja_links (a : Wertung) : und ja a = a := by cases a <;> rfl

/-- **Befund (§ 601):** Wurde eine zwingende Formvorschrift nicht eingehalten, ist die Verfügung ungültig, auch wenn der Wille klar und
    jede Wertung offen ist. -/
theorem formmangel_ungueltig (e : Errichtung) (h : e.zwingendeFormEingehalten = false) : e.gueltig = nein := by
  simp [Errichtung.gueltig, Errichtung.festeVoraussetzungen, h, ofBool, und]

/-- **Befund (§ 567):** Wurde der letzte Wille in einem die Testierfähigkeit ausschließenden Zustand erklärt (Wertung `nein`), ist die Verfügung ungültig,
    auch wenn jede andere Wertung offen ist. -/
theorem testierunfaehig_ungueltig (e : Errichtung) (h : e.testierfaehig = nein) : e.gueltig = nein := by
  simp [Errichtung.gueltig, h, und_nein_links, und_nein_rechts]

/-- **Befund (§ 564):** Ohne Höchstpersönlichkeit ist die Verfügung nicht gültig. -/
theorem hoechstpersoenlich_verletzt_ungueltig (e : Errichtung) (h : hoechstpersoenlichGewahrt e.zustandekommen = false) :
    e.gueltig = nein := by
  simp [Errichtung.gueltig, Errichtung.festeVoraussetzungen, h, ofBool, und]

/-- **Befund:** Stehen Höchstpersönlichkeit und Form fest und ist die Testierfähigkeit gegeben, folgt die Gültigkeit der Mangelfreiheit. -/
theorem gueltig_folgt_mangelfreiheit (e : Errichtung) (h : e.festeVoraussetzungen = true) (ht : e.testierfaehig = ja) :
    e.gueltig = e.mangelfreiheit.ergebnis := by
  simp [Errichtung.gueltig, h, ht, und_ofBool_true, und_ja_links]

/-- **Befund:** Ist nur eine Wertung offen und keine fehlend, bleibt die Gültigkeit offen (nicht `ja`). -/
theorem offen_bleibt_offen (e : Errichtung) (h : e.festeVoraussetzungen = true) (ht : e.testierfaehig = ja)
    (hm : e.mangelfreiheit.ergebnis = offen) : e.gueltig = offen := by
  simp [Errichtung.gueltig, h, ht, hm, und_ofBool_true, und_ja_links]

/-- **Befund (§ 567):** Ist die Testierfähigkeit offen, aber alles andere erfüllt, bleibt die Gültigkeit offen. -/
theorem testierfaehigkeit_offen_bleibt_offen (e : Errichtung) (h : e.festeVoraussetzungen = true) (ht : e.testierfaehig = offen)
    (hm : e.mangelfreiheit.ergebnis = ja) : e.gueltig = offen := by
  simp only [Errichtung.gueltig, h, ht, hm]
  rfl

/-- Nicht-Leerheit: eine gültige, eine formungültige und eine offene Verfügung. -/
theorem errichtung_beispiele :
    (Errichtung.mk ⟨true, true, false, false⟩ ja true ⟨.namentlich, ja, ja, ja, ja, ja⟩).gueltig = ja ∧
    (Errichtung.mk ⟨true, true, false, false⟩ ja false ⟨.namentlich, ja, ja, ja, ja, ja⟩).gueltig = nein ∧
    (Errichtung.mk ⟨true, true, false, false⟩ ja true ⟨.namentlich, ja, offen, ja, ja, ja⟩).gueltig = offen ∧
    (Errichtung.mk ⟨true, true, false, false⟩ nein true ⟨.namentlich, ja, offen, ja, ja, ja⟩).gueltig = nein ∧
    (Errichtung.mk ⟨true, true, false, false⟩ offen true ⟨.namentlich, ja, ja, ja, ja, ja⟩).gueltig = offen := by
  decide

/-! ## Zeitpunkt der Beurteilung und späterer Wegfall (§§ 575, 576 ABGB) -/

/-- Die Lage einer letztwilligen Verfügung im Zeitverlauf. Keine Voreinstellungen. -/
structure Verfuegung where
  /-- Zeitpunkt der Errichtung (Tage). -/
  errichtetAm : Nat
  /-- Lagen zu diesem Zeitpunkt (Tage) alle Voraussetzungen der Gültigkeit vor? -/
  voraussetzungenAm : Nat → Bool
  /-- Nach dem Wegfall eines anfänglichen Hindernisses wurde eine neue Verfügung getroffen (§ 576 Satz 2). -/
  neueVerfuegung : Bool

/-- Ergebnis der Beurteilung nach §§ 575, 576. -/
inductive Bestand where
  /-- Die Verfügung ist gültig. -/
  | gueltig
  /-- Anfänglich ungültig, keine neue Verfügung: die gesetzliche Erbfolge tritt ein (§ 576 Satz 2). -/
  | ungueltigGesetzlicheErbfolge
  /-- Anfänglich ungültig, aber neue Verfügung getroffen: § 576 trifft dazu keine Aussage (weder über ihre Gültigkeit noch über ihre Wirkung). -/
  | ungueltigNeueVerfuegungKeineAussage
  deriving DecidableEq, Repr

/-- §§ 575, 576: Maßgeblich sind die Voraussetzungen bei Errichtung; ein späterer Wegfall des Hindernisses macht eine anfänglich ungültige
    Verfügung nicht gültig. -/
def Verfuegung.bestand (v : Verfuegung) : Bestand :=
  if v.voraussetzungenAm v.errichtetAm then .gueltig
  else if v.neueVerfuegung then .ungueltigNeueVerfuegungKeineAussage
  else .ungueltigGesetzlicheErbfolge

/-- **Befund (§ 575):** Nur die Voraussetzungen zum Zeitpunkt der Errichtung zählen: Ändern sich sie nur zu anderen Zeitpunkten, bleibt das Ergebnis gleich. -/
theorem spaeteres_unerheblich (v : Verfuegung) (f : Nat → Bool) (h : f v.errichtetAm = v.voraussetzungenAm v.errichtetAm) :
    ({ v with voraussetzungenAm := f } : Verfuegung).bestand = v.bestand := by
  simp [Verfuegung.bestand, h]

/-- **Befund (§ 575):** Lagen die Voraussetzungen bei Errichtung vor, schadet ein späterer Verlust nicht. -/
theorem spaeterer_verlust_schadet_nicht (v : Verfuegung) (h : v.voraussetzungenAm v.errichtetAm = true) :
    v.bestand = .gueltig := by
  simp [Verfuegung.bestand, h]

/-- **Befund (§ 576 Satz 1):** Fehlten sie bei Errichtung, macht auch ihr späteres Vorliegen zu jedem späteren Zeitpunkt die Verfügung nicht gültig. -/
theorem wegfall_heilt_nicht (v : Verfuegung) (h : v.voraussetzungenAm v.errichtetAm = false) :
    ∀ t, v.errichtetAm < t → v.voraussetzungenAm t = true → v.bestand ≠ .gueltig := by
  intro _ _ _
  cases hn : v.neueVerfuegung <;> simp [Verfuegung.bestand, h, hn]

/-- **Befund (§ 576 Satz 2):** Ohne neue Verfügung tritt bei anfänglicher Ungültigkeit die gesetzliche Erbfolge ein. -/
theorem ohne_neue_verfuegung_gesetzlich (v : Verfuegung) (h : v.voraussetzungenAm v.errichtetAm = false)
    (hn : v.neueVerfuegung = false) : v.bestand = .ungueltigGesetzlicheErbfolge := by
  simp [Verfuegung.bestand, h, hn]

/-- **Befund (§ 576 Satz 2):** Mit neuer Verfügung trifft § 576 keine Aussage: Die gesetzliche Erbfolge ist nicht ausgesprochen, die neue Verfügung auch nicht
    für gültig erklärt. -/
theorem neue_verfuegung_keine_aussage (v : Verfuegung) (h : v.voraussetzungenAm v.errichtetAm = false)
    (hn : v.neueVerfuegung = true) : v.bestand = .ungueltigNeueVerfuegungKeineAussage ∧ v.bestand ≠ .ungueltigGesetzlicheErbfolge := by
  simp [Verfuegung.bestand, h, hn]

/-- Nicht-Leerheit: alle drei Ausgänge; die Voraussetzungen liegen erst ab Tag 10 vor, die Verfügung wird an Tag 3 errichtet (ungültig, auch wenn später alles
    vorliegt) oder an Tag 10 (gültig). -/
theorem bestand_beispiele :
    (Verfuegung.mk 10 (fun t => decide (10 ≤ t)) false).bestand = .gueltig ∧
    (Verfuegung.mk 3 (fun t => decide (10 ≤ t)) false).bestand = .ungueltigGesetzlicheErbfolge ∧
    (Verfuegung.mk 3 (fun t => decide (10 ≤ t)) true).bestand = .ungueltigNeueVerfuegungKeineAussage ∧
    (Verfuegung.mk 10 (fun t => decide (t ≤ 10)) false).bestand = .gueltig := by
  decide

/-! ## Formmangel im Verfahren (§ 601 ABGB, OGH RS0012513, RS0012512) -/

/-- Wie ein Formmangel im Verfahren aufgegriffen wird (siehe Spannungen). -/
inductive Lesart601 where
  /-- Wortlaut: Jeder Formmangel macht die Verfügung ungültig. -/
  | wortlaut
  /-- Rechtsprechung: Der Mangel wirkt nur, wenn ein Anfechtungsberechtigter ihn geltend macht und das Testament nicht anerkannt wird. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- Wirkt der Formmangel im Verfahren? Eingaben: Es liegt ein Formmangel vor, ein Anfechtungsberechtigter macht ihn geltend, die gesetzlichen
    Erben erkennen das Testament an. -/
def formmangelWirkt (les : Lesart601) (formmangel geltendGemacht anerkannt : Bool) : Bool :=
  match les with
  | .wortlaut => formmangel
  | .mitRechtsprechung => formmangel && geltendGemacht && !anerkannt

/-- **Befund (Lesarten):** Die Lesarten weichen nur ab, wenn ein Formmangel vorliegt und der Mangel nicht geltend gemacht oder das Testament
    anerkannt wird; dann wirkt er nach der Rechtsprechung nicht. -/
theorem lesarten_601_weichen_nur_ab (f g a : Bool) :
    formmangelWirkt .wortlaut f g a ≠ formmangelWirkt .mitRechtsprechung f g a ↔
      f = true ∧ (g = false ∨ a = true) := by
  cases f <;> cases g <;> cases a <;> simp [formmangelWirkt]

/-- **Rechtsprechung (OGH RS0012513, `ECLI:AT:OGH0002:1986:RS0012513`):** Ein Formmangel, auf den sich keine Partei stützt, ist nicht von Amts
    wegen wahrzunehmen. -/
theorem mangel_ohne_geltendmachung_unbeachtet (f a : Bool) :
    formmangelWirkt .mitRechtsprechung f false a = false := by
  cases f <;> simp [formmangelWirkt]

/-- **Rechtsprechung (OGH RS0012512, `ECLI:AT:OGH0002:1961:RS0012512`):** Erkennen die gesetzlichen Erben ein formwidriges Testament an, ist es
    der Abhandlung zugrunde zu legen: Der Mangel wirkt dann nicht. -/
theorem anerkannt_mangel_unbeachtet (f g : Bool) : formmangelWirkt .mitRechtsprechung f g true = false := by
  cases f <;> cases g <;> simp [formmangelWirkt]

end AustrianLawLean.ABGB.LetzterWilleVoraussetzungen
