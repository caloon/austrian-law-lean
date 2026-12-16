import AustrianLawLean.Grundlagen.Wertung

/-!
# Fälle der Gewährleistung, Ausschlüsse und Streitverkündung (§§ 923, 928, 929, 930, 931 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 923 (`NOR12018648`), § 928 (`NOR12018653`), § 929 (`NOR12018654`), § 930 (`NOR12018655`), § 931 (`NOR12018656`). Zu den Gewährleistungsbehelfen (§ 932) und zum Kauf siehe `ABGB.Kauf` und die dortigen Verweise.

Zitate:
* **§ 923 ABGB:** „Wer also der Sache Eigenschaften beylegt, die sie nicht hat, und die ausdrücklich oder vermöge der Natur des Geschäftes stillschweigend bedungen worden sind; wer ungewöhnliche Mängel, oder Lasten derselben verschweigt; wer eine nicht mehr vorhandene, oder eine fremde Sache als die seinige veräußert; wer fälschlich vorgibt, daß die Sache zu einem bestimmten Gebrauche tauglich; oder daß sie auch von den gewöhnlichen Mängeln und Lasten frey sey; der hat, wenn das Widerspiel hervorkommt, dafür zu haften.“
* **§ 928 ABGB:** „Fallen die Mängel einer Sache in die Augen oder sind die auf der Sache haftenden Lasten aus den öffentlichen Büchern zu ersehen, so findet außer dem Falle arglistigen Verschweigens des Mangels oder einer ausdrücklichen Zusage, daß die Sache von allen Fehlern und Lasten frei sei, keine Gewährleistung statt (§ 443). Schulden und Rückstände, welche auf der Sache haften, müssen stets vertreten werden.“
* **§ 929 ABGB:** „Wer eine fremde Sache wissentlich an sich bringt, hat eben so wenig Anspruch auf eine Gewährleistung, als derjenige, welcher ausdrücklich darauf Verzicht gethan hat.“
* **§ 930 ABGB:** „Werden Sachen in Pausch und Bogen, nähmlich so, wie sie stehen und liegen, ohne Zahl, Maß und Gewicht übergeben; so ist der Uebergeber, außer dem Falle, daß eine von ihm fälschlich vorgegebene, oder von dem Empfänger bedungene Beschaffenheit mangelt, für die daran entdeckten Fehler nicht verantwortlich.“
* **§ 931 ABGB** (Überschrift „Bedingung der Gewährleistung“): „Wenn der Übernehmer wegen eines von einem Dritten auf die Sache erhobenen Anspruches von der Gewährleistung Gebrauch machen will, so muß er seinem Vormann den Streit verkündigen. Unterläßt er dies, so verliert er zwar noch nicht das Recht der Schadloshaltung, aber sein Vormann kann ihm alle wider den Dritten unausgeführt gebliebenen Einwendungen entgegensetzen und sich dadurch von der Entschädigung in dem Maße befreien, als erkannt wird, daß diese Einwendungen, wenn von ihnen der gehörige Gebrauch gemacht worden wäre, eine andere Entscheidung gegen den Dritten veranlaßt haben würden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §923"` (76 Treffer, die ersten zehn gelesen), `"ABGB §928"` (56, die ersten zehn), `"ABGB §929"` (24, die ersten zehn), `"ABGB §930"` (3, alle), `"ABGB §931"` (10, alle). Nicht abgefragt: die übrigen Treffer zu §§ 923, 928, 929, VwGH und VfGH.
* **§ 923, OGH RS0107681** (`ECLI:AT:OGH0002:1997:RS0107681`, 17 Entscheidungen, zuletzt 2024): »Die Vertragsparteien können eine Sache, die objektiv gesehen mangelhaft ist, auch als vertragsgemäß ansehen.« Nur ohne Vereinbarung über die geschuldeten Eigenschaften seien nach §§ 922 ff die gewöhnlich vorausgesetzten Eigenschaften maßgebend. **RS0107680** (`ECLI:AT:OGH0002:1997:RS0107680`, 12 Entscheidungen, zuletzt 2025): Die Mangelhaftigkeit sei nicht abstrakt, sondern immer auf Grund des konkreten Veräußerungsvertrages zu beurteilen. Beides ist Eingabe: Das Modell fragt nur, ob die Tatbestandsmerkmale vorliegen.
* **§ 923, Beispiele für Zusage und Eigenschaften:** **RS0018588** (`ECLI:AT:OGH0002:1985:RS0018588`, 12 Entscheidungen, zuletzt 2025): Katalogangaben des Reiseveranstalters gälten, wenn nichts anderes vereinbart wird, als zugesicherte Eigenschaften. **RS0018070** (`ECLI:AT:OGH0002:1980:RS0018070`, 2 Entscheidungen, zuletzt 2026): Die Zusage, die verkaufte Heizung funktioniere, umfasse nach redlicher Verkehrsübung auch den vorschriftsgemäßen Zustand. **RS0110191** (`ECLI:AT:OGH0002:1998:RS0110191`): Die Fahrbereitschaft eines Gebrauchtwagens beim gewerblichen Händler mit Werkstättenbetrieb gelte als schlüssig zugesichert. **RS0029427, RS0134605, RS0018513, RS0016268, RS0018539** (je gelesen): Baubewilligung als Rechtsmangel, bloß befürchtete Aufhebung der Typengenehmigung, Zusage durch Bevollmächtigten, gutgläubiger Eigentumserwerb, Autokauf. Nicht modelliert.
* **§ 928, OGH RS0018510** (`ECLI:AT:OGH0002:1980:RS0018510`, 6 Entscheidungen, zuletzt 2023): »Der Schlußsatz des § 928 ABGB ist keine Gewährleistungsbestimmung; er stellt die widerlegbare Vermutung auf, daß der Veräußerer die Sache lastenfrei zu machen hat.« Siehe Spannungen.
* **§ 928, OGH RS0018523** (`ECLI:AT:OGH0002:1969:RS0018523`, 49 Entscheidungen, zuletzt 2026): »Bei Zusage bestimmter Eigenschaften der Sache, auf die sich der Käufer verlassen darf, haftet der Verkäufer auch im Fall eines vereinbarten Ausschlusses der Gewährleistung.« Siehe Spannungen zu § 929.
* **§ 928, OGH RS0018517** (`ECLI:AT:OGH0002:1966:RS0018517`, 5 Entscheidungen, zuletzt 2023): Beim Werkvertrag sei für die Beurteilung, ob die Mängel in die Augen fallen, der Zeitpunkt der Ablieferung des Werkes maßgebend, nicht der des Vertragsabschlusses. **RS0018545** (`ECLI:AT:OGH0002:1952:RS0018545`, 7 Entscheidungen, zuletzt 2023): Mängel, die nur Sachkundigen erkennbar sind, seien verborgene Mängel. **RS0018508** (`ECLI:AT:OGH0002:1965:RS0018508`, 10 Entscheidungen, zuletzt 2023): Die Vereinbarung der Lastenfreiheit erstrecke sich auf bücherliche Rechte, nicht auf offenkundige Dienstbarkeiten; **RS0134685** (`ECLI:AT:OGH0002:2024:RS0134685`, 1 Entscheidung, 2023): Die Zusage des Freiseins von Servituten verpflichte auch bei offenkundigen zur Gewährleistung. **RS0018554** (`ECLI:AT:OGH0002:1968:RS0018554`, 13 Entscheidungen, zuletzt 2025): Arglist im Sinn des § 377 Abs 5 HGB setze nicht schon die Kenntnis des Mangels, sondern einen Verstoß gegen eine Aufklärungspflicht voraus; der Satz betrifft das HGB und wird nicht auf § 928 übertragen. **RS0018512** (`ECLI:AT:OGH0002:1954:RS0018512`, 7 Entscheidungen, zuletzt 2023): baupolizeiliche Aufträge als Schulden und Rückstände im Sinn des letzten Satzes. Alle nicht modelliert; das Modell fragt nur, ob die Mängel in die Augen fallen oder die Lasten aus den Büchern zu ersehen sind (Eingaben).
* **§ 929, OGH RS0018564** (`ECLI:AT:OGH0002:1971:RS0018564`, 42 Entscheidungen, zuletzt 2026): »Ein vertraglicher Verzicht auf Gewährleistungsansprüche ist auch wegen verborgener Mängel zulässig.« **RS0014900** (`ECLI:AT:OGH0002:1964:RS0014900`, 20 Entscheidungen, zuletzt 2026): Der Verzicht auf Gewährleistung schließe die Anfechtung des Vertrages wegen Irrtums nicht aus; ein Ausschluss dieser Anfechtung sei unzulässig. Die Anfechtung gehört nicht zur Gewährleistung und ist nicht modelliert (siehe `ABGB.Willenserklaerung`).
* **§ 929, OGH RS0016561** (`ECLI:AT:OGH0002:1972:RS0016561`, 24 Entscheidungen, zuletzt 2026): Vereinbarungen über die Beschränkung oder den Ausschluss der Haftung seien nach der Absicht der Parteien und der Übung des redlichen Verkehrs (§ 914) auszulegen. **RS0018561** (`ECLI:AT:OGH0002:1986:RS0018561`, 27 Entscheidungen, zuletzt 2025): Verzichtserklärungen seien im Zweifel restriktiv auszulegen; ein Gewährleistungsausschluss für Baumängel dürfe nicht auch auf Rechtsmängel erstreckt werden. **RS0018555** (`ECLI:AT:OGH0002:1987:RS0018555`, 9 Entscheidungen, zuletzt 2025): Die Klausel »besichtigt … so gekauft wie sie liegt … ohne Haftung für einen bestimmten Zustand …« verzichte im Sinn des § 929 auf alle Mängel, die durch ordnungsgemäße Untersuchung erkennbar gewesen wären. **RS0134869** (`ECLI:AT:OGH0002:2024:RS0134869`, 1 Entscheidung, 2024): Nur beim Kauf vom gewerblichen Kraftfahrzeughändler sei die Verkehrs- und Betriebssicherheit im Regelfall schlüssig zugesichert und überlagere einen nach § 9 KSchG zulässigen Verzicht. **RS0127173, RS0111546, RS0018581** (je gelesen). Nicht modelliert (Auslegung der Klausel im Einzelfall, KSchG).
* **§ 930, OGH RS0018584** (`ECLI:AT:OGH0002:1972:RS0018584`, 1 Entscheidung, 1972): Der Kauf einer umfangreichen Briefmarkensammlung als Ganzes sei ein Kauf in Pausch und Bogen; ein solcher Vertrag liege vor, wenn Sachen so, wie sie liegen und stehen, ohne Zahl, Maß und Gewicht verkauft und übergeben werden, vorausgesetzt eine Mehrheit einzelner nicht genau übersehbarer Sachen. **RS0023979** (`ECLI:AT:OGH0002:1962:RS0023979`, 1 Entscheidung, 1962): ein Kauf in Bausch und Bogen liege vor, wenn der Gegenstand eine Mehrheit von Sachen bildet und alles im Ganzen zu übernehmen ist. **RS0018144** (`ECLI:AT:OGH0002:1975:RS0018144`, 1 Entscheidung, 1975): beim Kauf in Bausch und Bogen sei zu leisten, was nach der Verkehrsanschauung (§ 914) unter dieser Bezeichnung veräußert wird. Das Modell führt das Pausch- und-Bogen-Geschäft als Wertung (`pauschal`).
* **§ 931, OGH RS0018558** (`ECLI:AT:OGH0002:1958:RS0018558`, 14 Entscheidungen, zuletzt 2020): Der Beklagte, dem im Vorprozess der Streit verkündet wurde, könne den Bestand eines zwischen dem Kläger und dem Dritten festgestellten Rechts nicht mehr bestreiten. **RS0038096** (`ECLI:AT:OGH0002:1994:RS0038096`, 13 Entscheidungen, zuletzt 2018): Wer den Streit verkündet erhielt, aber nicht beitrat, könne in jedem denselben Ausgleich betreffenden Folgeprozess keine Einwendungen erheben, die er schon im Vorprozess hätte erheben können und die dort wesentlich wären. **RS0121561** (`ECLI:AT:OGH0002:2006:RS0121561`, 1 Entscheidung, 2006): Die Bestimmung schaffe kein selbständiges Recht zur Streitverkündigung, sie sei nur anwendbar, wenn die Verfahrensordnung solche Institute vorsieht. **RS0024082** (`ECLI:AT:OGH0002:1953:RS0024082`, 1 Entscheidung, 1953): Die Nichtbeteiligung am Vorprozess trotz Streitverkündung bewirke nur, dass dem Vormann das Recht benommen sei, geltend zu machen, der Kläger hätte gewisse Einwendungen erheben sollen; eine Prozesskostenersatzpflicht treffe ihn nicht. Das Modell führt den Satz 2 des § 931 als Betragsrechnung. **RS0107338, RS0108826, RS0108827, RS0038190, RS0018568, RS0024016** (je gelesen): Interventionswirkung, Prozesskosten des Vorprozesses, Alternativverhältnis, Verallgemeinerung, Werkunternehmer, Rechtsmängel. Nicht modelliert.

## Spannungen

### § 928: letzter Satz „stets vertreten“
**Art:** Höchstgericht

**Wortlaut:** § 928 „Schulden und Rückstände, welche auf der Sache haften, müssen stets vertreten werden.“ (`NOR12018653`)

**Rechtsprechung:** OGH RS0018510: »Der Schlußsatz des § 928 ABGB ist keine Gewährleistungsbestimmung; er stellt die widerlegbare Vermutung auf, daß der Veräußerer die Sache lastenfrei zu machen hat.«

**Modell:** Der Wortlaut sagt „stets“; die Rechtsprechung macht daraus eine widerlegbare Vermutung. Beide Lesarten sind als `LesartSchulden` geführt; sie weichen nur ab, wenn Schulden oder Rückstände auf der Sache haften und die Widerlegung nicht ausgeschlossen ist (`lesarten_schulden_weichen_nur_ab`, `schulden_beispiele`).

### § 929: Verzicht trotz Zusage bestimmter Eigenschaften
**Art:** Einschränkung

**Wortlaut:** § 929 „Wer eine fremde Sache wissentlich an sich bringt, hat eben so wenig Anspruch auf eine Gewährleistung, als derjenige, welcher ausdrücklich darauf Verzicht gethan hat.“ (`NOR12018654`)

**Rechtsprechung:** OGH RS0018523: »Bei Zusage bestimmter Eigenschaften der Sache, auf die sich der Käufer verlassen darf, haftet der Verkäufer auch im Fall eines vereinbarten Ausschlusses der Gewährleistung.«

**Modell:** Nach dem Wortlaut hat derjenige, der ausdrücklich Verzicht getan hat, keinen Anspruch. Die Rechtsprechung nimmt davon die zugesagten Eigenschaften aus, auf die sich der Käufer verlassen darf. Beide Lesarten sind als `LesartVerzicht` geführt; sie weichen nur bei Verzicht mit Zusage ab (`lesarten_verzicht_weichen_nur_ab`, `verzicht_beispiele`).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 928 sagt „in die Augen fallen“ und „aus den öffentlichen Büchern zu ersehen“, ohne den Zeitpunkt zu nennen. RS0018517 nennt ihn beim Werkvertrag (Ablieferung); für andere Verträge sagt keiner der gelesenen Rechtssätze etwas. Das Modell hat den Zeitpunkt nicht; die Merkmale sind Eingaben.
* § 931 sagt „in dem Maße befreien“, ohne das Maß zu beziffern; das Modell nimmt den Betrag, um den die unausgeführten Einwendungen den Schaden gemindert hätten, als Eingabe (Annahme 4).

## Befunde

* **§ 923: Die fünf Fälle (Beilegen von Eigenschaften, Verschweigen ungewöhnlicher Mängel oder Lasten, Veräußern einer nicht mehr vorhandenen oder fremden Sache, falsches Vorgeben der Tauglichkeit, falsches Vorgeben der Freiheit von gewöhnlichen Mängeln und Lasten) begründen die Haftung, wenn das Widerspiel hervorkommt; ohne Widerspiel nicht (`jeder_fall_genuegt`, `ohne_widerspiel_keine_haftung`, `kein_fall_keine_haftung`).**
* **§ 928 Satz 1: Fallen die Mängel in die Augen oder sind die Lasten aus den Büchern zu ersehen, findet keine Gewährleistung statt, außer bei arglistigem Verschweigen oder ausdrücklicher Zusage, die Sache sei fehler- und lastenfrei (`offenkundig_keine_gewaehrleistung`, `arglist_hebt_ausschluss_auf`, `zusage_hebt_ausschluss_auf`, `nicht_offenkundig_nicht_erfasst`).**
* **§ 928 Satz 2: Schulden und Rückstände sind nach dem Wortlaut stets zu vertreten, nach der Rechtsprechung widerlegbar (`schulden_beispiele`).**
* **§ 929: Wer eine fremde Sache wissentlich an sich bringt oder ausdrücklich auf Gewährleistung verzichtet, hat keinen Anspruch (`wissentlich_ausgeschlossen`, `verzicht_ausgeschlossen`, `weder_noch_nicht_erfasst`); die Rechtsprechung nimmt zugesagte Eigenschaften aus (`verzicht_beispiele`).**
* **§ 930: Beim Pausch und Bogen ist der Übergeber für die entdeckten Fehler nicht verantwortlich, außer eine vorgegebene oder bedungene Beschaffenheit mangelt (`pauschal_nicht_verantwortlich`, `vorgegebene_beschaffenheit_nimmt_aus`, `kein_pauschal_nicht_erfasst`).**
* **§ 931: Mit Streitverkündung bleibt die Entschädigung voll; ohne sie bleibt das Recht der Schadloshaltung, sie mindert sich aber um den Betrag, den die unausgeführten Einwendungen gespart hätten, höchstens bis zum vollen Betrag (`mit_verkuendung_voll`, `ohne_verkuendung_gemindert`, `ohne_wirksame_einwendungen_voll`, `entschaedigung_hoechstens_schaden`, `entschaedigung_beispiele`).**

**Annahmen:** (1) Alle Tatbestandsmerkmale (Fälle des § 923, in die Augen fallen, aus den Büchern zu ersehen, Arglist, Zusage, Schulden und Rückstände, wissentlicher Erwerb, Verzicht, Pausch und Bogen, vorgegebene Beschaffenheit) sind Wertungen (`ja`, `nein`, `offen`). (2) Ob die Streitverkündung erfolgt ist, und die Beträge (ganze Cent) sind Eingaben. (3) Die Gewährleistung „findet nicht statt“ heißt im Modell: Nach § 928 kein Anspruch; `nichtErfasst` heißt: § 928 sagt dazu nichts. (4) Das „Maß“ der Befreiung nach § 931 ist ein vorgegebener Betrag, der höchstens den Schaden ausmacht. (5) Der Ausschluss in § 928 gilt für Mängel und Lasten gleich; die Unterscheidung (Mängel „in die Augen“, Lasten „aus den Büchern“) wird als ein Merkmal `offenkundig` geführt.

## Nicht modelliert

* § 923: Die Auslegung der Zusage und der Eigenschaften im Einzelfall (RS0018588, RS0018070, RS0110191, RS0018513), Rechtsmängel (RS0029427, RS0134605, RS0016268), die Rechtsfolgen der Haftung (siehe § 932, nicht in diesem Modul).
* § 928: Arglist (RS0018554), Zeitpunkt der Offenkundigkeit (RS0018517), verborgene Mängel (RS0018545), Dienstbarkeiten (RS0018508, RS0134685), baupolizeiliche Aufträge (RS0018512).
* § 929: Auslegung von Haftungsausschlüssen (RS0016561, RS0018561, RS0018555), Irrtumsanfechtung (RS0014900), Händlerhaftung für Verkehrssicherheit (RS0134869), KSchG-Grenzen.
* § 930: Abgrenzung des Pausch- und-Bogen-Geschäfts im Einzelfall (RS0018584, RS0023979, RS0018144).
* § 931: Bindungswirkung der Streitverkündung (RS0018558, RS0038096, RS0107338, RS0108827), Prozesskosten (RS0108826, RS0024082), Verfahrensrecht (RS0121561), Solidarschuld (RS0038190).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 923, 928, 929, 930, 931 ABGB, OGH RS0018510, RS0018523, RS0018584, RS0018558 | `jeder_fall_genuegt`, `lesarten_schulden_weichen_nur_ab`, `lesarten_verzicht_weichen_nur_ab`, `entschaedigung_hoechstens_schaden`

namespace AustrianLawLean.ABGB.GewaehrleistungFaelle

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Hilfssatz: Ein `ja` rechts entscheidet „oder“. -/
theorem oder_ja_rechts (a : Wertung) : a.oder .ja = .ja := by
  cases a <;> rfl

/-- Hilfssatz: Ein `ja` links entscheidet „oder“. -/
theorem oder_ja_links (a : Wertung) : Wertung.oder .ja a = .ja := by
  cases a <;> rfl

/-! ## Fälle der Haftung (§ 923) -/

/-- Die Tatbestände des § 923 und das Widerspiel. -/
structure Lage923 where
  /-- Beilegen von Eigenschaften, die die Sache nicht hat und die ausdrücklich oder stillschweigend bedungen sind. -/
  eigenschaftBeigelegt : Wertung
  /-- Verschweigen ungewöhnlicher Mängel oder Lasten. -/
  ungewoehnlichesVerschwiegen : Wertung
  /-- Veräußern einer nicht mehr vorhandenen Sache als die eigene. -/
  nichtMehrVorhandene : Wertung
  /-- Veräußern einer fremden Sache als die eigene. -/
  fremdeSache : Wertung
  /-- Fälschliches Vorgeben der Tauglichkeit zu einem bestimmten Gebrauch. -/
  falschTauglich : Wertung
  /-- Fälschliches Vorgeben der Freiheit von gewöhnlichen Mängeln und Lasten. -/
  falschMaengelfrei : Wertung
  /-- Das Widerspiel kommt hervor. -/
  widerspiel : Wertung
  deriving DecidableEq, Repr

/-- Ist einer der fünf Fälle (sechs Tatbestände) erfüllt? -/
def Lage923.einFall (l : Lage923) : Wertung :=
  l.eigenschaftBeigelegt.oder (l.ungewoehnlichesVerschwiegen.oder (l.nichtMehrVorhandene.oder
    (l.fremdeSache.oder (l.falschTauglich.oder l.falschMaengelfrei))))

/-- § 923: Wer in einem der Fälle handelt, hat, wenn das Widerspiel hervorkommt, dafür zu haften. -/
def haftet923 (l : Lage923) : Wertung := l.einFall.und l.widerspiel

/-- **Befund (§ 923):** Jeder der sechs Tatbestände genügt für die Haftung, wenn das Widerspiel hervorkommt. -/
theorem jeder_fall_genuegt (l : Lage923) (hw : l.widerspiel = .ja) :
    (l.eigenschaftBeigelegt = .ja → haftet923 l = .ja) ∧ (l.ungewoehnlichesVerschwiegen = .ja → haftet923 l = .ja) ∧
    (l.nichtMehrVorhandene = .ja → haftet923 l = .ja) ∧ (l.fremdeSache = .ja → haftet923 l = .ja) ∧
    (l.falschTauglich = .ja → haftet923 l = .ja) ∧ (l.falschMaengelfrei = .ja → haftet923 l = .ja) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro h <;>
    simp [haftet923, Lage923.einFall, hw, h, oder_ja_links, oder_ja_rechts, Wertung.und]

/-- **Befund (§ 923):** Kommt das Widerspiel nicht hervor, folgt aus § 923 keine Haftung. -/
theorem ohne_widerspiel_keine_haftung (l : Lage923) (h : l.widerspiel = .nein) : haftet923 l = .nein := by
  cases h' : l.einFall <;> simp [haftet923, h, h', Wertung.und]

/-- **Befund (§ 923):** Liegt keiner der Tatbestände vor, folgt aus § 923 keine Haftung, auch wenn das Widerspiel hervorkommt. -/
theorem kein_fall_keine_haftung (w : Wertung) :
    haftet923 ⟨.nein, .nein, .nein, .nein, .nein, .nein, w⟩ = .nein := by
  cases w <;> decide

/-! ## Ausschluss wegen offenkundiger Mängel und Lasten (§ 928) -/

/-- Ergebnis zu § 928 Satz 1 und § 929. -/
inductive Anspruch where
  /-- Die Gewährleistung findet nicht statt (kein Anspruch). -/
  | ausgeschlossen
  /-- Die Vorschrift trifft keine Aussage. -/
  | nichtErfasst
  /-- Es hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Hilfsabbildung: Wertung des Ausschlusses auf das Ergebnis. -/
def Anspruch.ofWertung : Wertung → Anspruch
  | .ja => .ausgeschlossen
  | .nein => .nichtErfasst
  | .offen => .offen

/-- § 928 Satz 1: Fallen die Mängel in die Augen (`inDieAugen`) oder sind die Lasten aus den öffentlichen Büchern zu ersehen (`ausBuechern`), findet außer dem Fall arglistigen Verschweigens (`arglist`) oder einer ausdrücklichen Zusage der Fehler- und Lastenfreiheit (`zusageFrei`) keine Gewährleistung statt. -/
def gewaehrleistung928 (inDieAugen ausBuechern arglist zusageFrei : Wertung) : Anspruch :=
  Anspruch.ofWertung ((inDieAugen.oder ausBuechern).und (arglist.oder zusageFrei).nicht)

/-- **Befund (§ 928 Satz 1):** Fallen die Mängel in die Augen, und liegt weder Arglist noch eine Zusage vor, findet keine Gewährleistung statt; dasselbe, wenn die Lasten aus den Büchern zu ersehen sind. -/
theorem offenkundig_keine_gewaehrleistung :
    gewaehrleistung928 .ja .nein .nein .nein = .ausgeschlossen ∧ gewaehrleistung928 .nein .ja .nein .nein = .ausgeschlossen := by
  decide

/-- **Befund (§ 928 Satz 1):** Arglistiges Verschweigen hebt den Ausschluss auf. -/
theorem arglist_hebt_ausschluss_auf (a b z : Wertung) : gewaehrleistung928 a b .ja z = .nichtErfasst ∨ (a.oder b) = .nein := by
  cases a <;> cases b <;> cases z <;> simp [gewaehrleistung928, Anspruch.ofWertung, Wertung.oder, Wertung.und, Wertung.nicht]

/-- **Befund (§ 928 Satz 1):** Die ausdrückliche Zusage der Fehler- und Lastenfreiheit hebt den Ausschluss auf. -/
theorem zusage_hebt_ausschluss_auf (a b g : Wertung) : gewaehrleistung928 a b g .ja = .nichtErfasst ∨ (a.oder b) = .nein := by
  cases a <;> cases b <;> cases g <;> simp [gewaehrleistung928, Anspruch.ofWertung, Wertung.oder, Wertung.und, Wertung.nicht]

/-- **Befund (§ 928 Satz 1):** Fallen weder Mängel in die Augen noch sind die Lasten aus den Büchern zu ersehen, trifft § 928 Satz 1 keine Aussage. -/
theorem nicht_offenkundig_nicht_erfasst (g z : Wertung) : gewaehrleistung928 .nein .nein g z = .nichtErfasst := by
  cases g <;> cases z <;> decide

/-- Lesart zu § 928 Satz 2: Wortlaut oder mit RS0018510. -/
inductive LesartSchulden where
  /-- „müssen stets vertreten werden“ -/
  | wortlaut
  /-- widerlegbare Vermutung, dass der Veräußerer die Sache lastenfrei zu machen hat (RS0018510) -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 928 Satz 2: Muss der Veräußerer Schulden und Rückstände, die auf der Sache haften (`haften`), vertreten? `widerlegt`: die Vermutung ist widerlegt. -/
def vertreten928 (l : LesartSchulden) (haften widerlegt : Wertung) : Wertung :=
  match l with
  | .wortlaut => haften
  | .mitRechtsprechung => haften.und widerlegt.nicht

/-- **Befund (Lesarten zu § 928 Satz 2):** Die Lesarten weichen nur ab, wenn Schulden oder Rückstände haften und die Widerlegung nicht ausgeschlossen ist. -/
theorem lesarten_schulden_weichen_nur_ab (h w : Wertung) (hne : vertreten928 .wortlaut h w ≠ vertreten928 .mitRechtsprechung h w) :
    h ≠ .nein ∧ w ≠ .nein := by
  cases h <;> cases w <;> simp_all [vertreten928, Wertung.und, Wertung.nicht]

/-- Beispiele: Haften Schulden und ist die Vermutung nicht widerlegt, ist es in beiden Lesarten ja; ist sie widerlegt, nur nach dem Wortlaut ja; haften keine, nein. -/
theorem schulden_beispiele :
    vertreten928 .wortlaut .ja .nein = .ja ∧ vertreten928 .mitRechtsprechung .ja .nein = .ja ∧
    vertreten928 .wortlaut .ja .ja = .ja ∧ vertreten928 .mitRechtsprechung .ja .ja = .nein ∧
    vertreten928 .mitRechtsprechung .nein .ja = .nein := by
  decide

/-! ## Verzicht und wissentlicher Erwerb (§ 929) -/

/-- Lesart zu § 929: Wortlaut oder mit RS0018523 (Zusage bestimmter Eigenschaften). -/
inductive LesartVerzicht where
  | wortlaut
  | mitZusage
  deriving DecidableEq, Repr

/-- § 929: Wer eine fremde Sache wissentlich an sich bringt (`wissentlichFremd`) oder ausdrücklich auf Gewährleistung verzichtet hat (`verzicht`), hat keinen Anspruch. In der Lesart mit RS0018523 nimmt die Zusage bestimmter Eigenschaften, auf die sich der Käufer verlassen darf (`zusage`), den Verzicht aus. -/
def anspruch929 (l : LesartVerzicht) (wissentlichFremd verzicht zusage : Wertung) : Anspruch :=
  let verzichtWirkt := match l with
    | .wortlaut => verzicht
    | .mitZusage => verzicht.und zusage.nicht
  Anspruch.ofWertung (wissentlichFremd.oder verzichtWirkt)

/-- **Befund (§ 929):** Wer eine fremde Sache wissentlich an sich bringt, hat keinen Anspruch, in beiden Lesarten. -/
theorem wissentlich_ausgeschlossen (l : LesartVerzicht) (v z : Wertung) : anspruch929 l .ja v z = .ausgeschlossen := by
  cases l <;> simp [anspruch929, oder_ja_links, Anspruch.ofWertung]

/-- **Befund (§ 929):** Wer ausdrücklich verzichtet hat (ohne Zusage), hat keinen Anspruch, in beiden Lesarten. -/
theorem verzicht_ausgeschlossen (l : LesartVerzicht) :
    anspruch929 l .nein .ja .nein = .ausgeschlossen := by
  cases l <;> simp [anspruch929, Anspruch.ofWertung, Wertung.oder, Wertung.und, Wertung.nicht]

/-- **Befund (§ 929):** Weder wissentlicher Erwerb noch Verzicht: § 929 trifft keine Aussage. -/
theorem weder_noch_nicht_erfasst (l : LesartVerzicht) (z : Wertung) : anspruch929 l .nein .nein z = .nichtErfasst := by
  cases l <;> cases z <;> simp [anspruch929, Anspruch.ofWertung, Wertung.oder, Wertung.und]

/-- **Befund (Lesarten zu § 929):** Die Lesarten weichen nur ab, wenn der Erwerb nicht wissentlich fremd war, der Verzicht nicht ausgeschlossen ist und die Zusage nicht ausgeschlossen ist. -/
theorem lesarten_verzicht_weichen_nur_ab (w v z : Wertung) (h : anspruch929 .wortlaut w v z ≠ anspruch929 .mitZusage w v z) :
    w ≠ .ja ∧ v ≠ .nein ∧ z ≠ .nein := by
  cases w <;> cases v <;> cases z <;> simp_all [anspruch929, Anspruch.ofWertung, Wertung.oder, Wertung.und, Wertung.nicht]

/-- Beispiele (Spannung zu RS0018523): Verzicht mit Zusage: nach dem Wortlaut ausgeschlossen, mit der Rechtsprechung nicht; Verzicht ohne Zusage in beiden ausgeschlossen. -/
theorem verzicht_beispiele :
    anspruch929 .wortlaut .nein .ja .ja = .ausgeschlossen ∧ anspruch929 .mitZusage .nein .ja .ja = .nichtErfasst ∧
    anspruch929 .wortlaut .nein .ja .nein = .ausgeschlossen ∧ anspruch929 .mitZusage .nein .ja .nein = .ausgeschlossen := by
  decide

/-! ## Pausch und Bogen (§ 930) -/

/-- § 930: Werden Sachen in Pausch und Bogen übergeben (`pauschal`), ist der Übergeber für die entdeckten Fehler nicht verantwortlich, außer eine von ihm fälschlich vorgegebene oder vom Empfänger bedungene Beschaffenheit mangelt (`beschaffenheitMangelt`). -/
def verantwortung930 (pauschal beschaffenheitMangelt : Wertung) : Anspruch :=
  Anspruch.ofWertung (pauschal.und beschaffenheitMangelt.nicht)

/-- **Befund (§ 930):** Beim Pausch und Bogen ohne mangelnde vorgegebene oder bedungene Beschaffenheit ist der Übergeber nicht verantwortlich. -/
theorem pauschal_nicht_verantwortlich : verantwortung930 .ja .nein = .ausgeschlossen := by decide

/-- **Befund (§ 930):** Mangelt eine vorgegebene oder bedungene Beschaffenheit, gilt die Ausnahme: § 930 nimmt den Übergeber nicht aus. -/
theorem vorgegebene_beschaffenheit_nimmt_aus : verantwortung930 .ja .ja = .nichtErfasst := by decide

/-- **Befund (§ 930):** Ohne Pausch und Bogen trifft § 930 keine Aussage. -/
theorem kein_pauschal_nicht_erfasst (b : Wertung) : verantwortung930 .nein b = .nichtErfasst := by
  cases b <;> decide

/-! ## Streitverkündung (§ 931) -/

/-- § 931: Die Entschädigung des Übernehmers in Cent. Hat er dem Vormann den Streit verkündet (`verkuendet`), bleibt es beim vollen Schaden. Sonst kann der Vormann die unausgeführt gebliebenen Einwendungen entgegensetzen und sich um den Betrag befreien, um den diese Einwendungen die Entscheidung gegen den Dritten geändert hätten (`befreiungCent`); höchstens um den ganzen Schaden. -/
def entschaedigung931 (verkuendet : Bool) (schadenCent befreiungCent : Nat) : Nat :=
  if verkuendet then schadenCent else schadenCent - min befreiungCent schadenCent

/-- **Befund (§ 931 Satz 1):** Mit Streitverkündung bleibt die Entschädigung voll. -/
theorem mit_verkuendung_voll (s b : Nat) : entschaedigung931 true s b = s := by
  simp [entschaedigung931]

/-- **Befund (§ 931 Satz 2):** Ohne Streitverkündung mindert sich die Entschädigung um den Betrag der Befreiung, höchstens bis null. -/
theorem ohne_verkuendung_gemindert (s b : Nat) : entschaedigung931 false s b + min b s = s := by
  simp only [entschaedigung931, Bool.false_eq_true, ite_false]
  omega

/-- **Befund (§ 931 Satz 2):** Das Recht der Schadloshaltung geht nicht schon verloren: Hätten die Einwendungen nichts geändert, bleibt die Entschädigung voll. -/
theorem ohne_wirksame_einwendungen_voll (s : Nat) : entschaedigung931 false s 0 = s := by
  simp [entschaedigung931]

/-- **Befund (§ 931):** Die Entschädigung übersteigt den Schaden nie. -/
theorem entschaedigung_hoechstens_schaden (v : Bool) (s b : Nat) : entschaedigung931 v s b ≤ s := by
  unfold entschaedigung931
  split <;> omega

/-- Beispiele (Grenzen): Schaden 1000, Befreiung 300: 700; Befreiung 1000: 0; Befreiung 1500: 0; mit Streitverkündung bei Befreiung 300: 1000. -/
theorem entschaedigung_beispiele :
    entschaedigung931 false 1000 300 = 700 ∧ entschaedigung931 false 1000 1000 = 0 ∧
    entschaedigung931 false 1000 1500 = 0 ∧ entschaedigung931 true 1000 300 = 1000 := by
  decide

/-- **Befund (§§ 928, 929, 930):** Steht die Voraussetzung nicht fest, ist auch das Ergebnis offen. -/
theorem offen_bleibt_offen :
    gewaehrleistung928 .offen .nein .nein .nein = .offen ∧ anspruch929 .wortlaut .nein .offen .nein = .offen ∧ verantwortung930 .offen .nein = .offen := by
  decide

end AustrianLawLean.ABGB.GewaehrleistungFaelle
