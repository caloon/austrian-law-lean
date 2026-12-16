import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zustellungen (§§ 21 bis 31 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 21 (`NOR40254630`), § 22 (`NOR12063009`), § 23 (`NOR12063010`), § 24 (`NOR12063011`), § 25 (`NOR12063012`), § 26 (`NOR12063013`), § 27 (`NOR12063014`), § 28 (`NOR12063015`), § 29 (`NOR12063016`), § 30 (`NOR12063017`), § 31 (`NOR12063018`).

Zitate:
* **§ 21 AVG:**
  * § 21: „Zustellungen sind nach dem Zustellgesetz – ZustG, BGBl. Nr. 200/1982, vorzunehmen.“
* **§ 22 AVG:**
  * § 22 Satz 1: „Wenn wichtige Gründe hiefür vorliegen, ist eine schriftliche Ausfertigung mit Zustellnachweis zuzustellen.“
  * § 22 Satz 2: „Bei Vorliegen besonders wichtiger Gründe oder wenn es gesetzlich vorgesehen ist, ist die Zustellung zu eigenen Handen des Empfängers zu bewirken.“
* **§ 23 AVG:**
  * § 23: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 24 AVG:**
  * § 24: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 25 AVG:**
  * § 25: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 26 AVG:**
  * § 26: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 27 AVG:**
  * § 27: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 28 AVG:**
  * § 28: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 29 AVG:**
  * § 29: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 30 AVG:**
  * § 30: „(Entfällt; Art. III Abs. 2 der Kundmachung)“
* **§ 31 AVG:**
  * § 31: „(Entfällt; Art. III Abs. 2 der Kundmachung)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21 (2 Treffer), § 22 (2 Treffer), § 23 (1 Treffer), § 24 (0 Treffer), § 25 (0 Treffer), § 26 (1 Treffer), § 27 (0 Treffer), § 28 (0 Treffer), § 29 (1 Treffer), § 30 (0 Treffer), § 31 (0 Treffer); 0 Treffer heißt nur: unter dieser Norm ist im RIS Justiz nichts verzeichnet. VwGH: `ris.py judikatur "AVG §22" --gericht Vwgh --text` (69 Treffer, die ersten zehn gelesen); zu den übrigen Paragraphen beim VwGH nicht abgefragt. VfGH: nicht abgefragt.
* § 21, OGH **RS0049619** (`ECLI:AT:OGH0002:1992:RS0049619`, 10ObS221/92; 10ObS308/92; 10ObS286/94; 10ObS355/00d; 10ObS109/03g; 10ObS376/02w; 2004-04-27): »Auch Sozialversicherungsträger haben gemäß der Verweisungsnorm des § 21 AVG für Zustellungen die Vorschriften des Zustellgesetzes anzuwenden; dem Sozialversicherungsträger obliegt es, die erfolgte Zustellung nachzuweisen. Verzichtet er trotz § 22 AVG auf die Beigabe eines Zustellscheins, trägt er das Risiko einer nicht oder nicht gehörig erfolgten Zustellung. Kann etwa einem Bescheidadressaten bei fehlerhafter Zustellung nicht anderweitig bewiesen werden, dass ihm der Bescheid tatsächlich zugekommen ist, gilt der Bescheid als nicht ergangen.« Einordnung: zu § 21 (Verweisung auf das ZustG) und § 22 (Zustellschein); Beweislast der Behörde für die Zustellung und das Risiko bei Verzicht auf den Zustellschein. Das Modell rechnet keine Beweislast.
* § 21, OGH **RS0117515** (`ECLI:AT:OGH0002:2003:RS0117515`, 10ObS87/03x; 2003-03-18): »Ungeachtet des gemäß § 357 Abs 1 ASVG in Verbindung mit § 21 AVG für das Verfahren vor den Versicherungsträgern in Leistungssachen geltenden § 8a ZustG bleibt es der Behörde unbenommen, eine Zustellung an einen im Ausland wohnhaften Zustellungsbevollmächtigten vorzunehmen; von den gemäß § 357 Abs 1 ASVG anwendbaren §§ 10 bis 12 AVG wird dies nicht ausgeschlossen. Da im Verfahren vor dem Versicherungsträger §18 Abs4 AVG mit der Maßgabe anzuwenden ist, dass Ausfertigungen, die mittels elektronischer Datenverarbeitungsanlagen hergestellt werden, weder einer Unterschrift noch einer Beglaubigung bedürfen, schadet es nicht, dass dem Zustellungsbevollmächtigten des Versicherungsnehmers Bescheidkopien übersandt wurden.« Einordnung: zu § 21 (Verweisung) in Verbindung mit § 8a ZustG (damaliger Stand); Zustellung an einen im Ausland wohnhaften Zustellungsbevollmächtigten. Nicht modelliert; die Zustellung steht im ZustG.
* § 22, OGH **RS0049623** (`ECLI:AT:OGH0002:1995:RS0049623`, 10ObS286/94; 1995-03-14): »Als besonders wichtiger Grund im Sinne des § 22 AVG ist auch der im § 99 Abs 2 ASVG genannte Hinweis anzusehen, daß die Leistung auf Zeit ganz oder teilweise entzogen werden kann, wenn sich der Anspruchsberechtigte einer Nachuntersuchung oder Beobachtung entzieht.« Einordnung: Sonderfall im ASVG (besonders wichtiger Grund nach § 22 durch den Hinweis nach § 99 Abs 2 ASVG); das Modell nimmt „besonders wichtig“ als Wertung des Aufrufers.
* § 23, OGH **RS0049628** (`ECLI:AT:OGH0002:1972:RS0049628`, 13Os31/72; 1972-05-09): »Die Einberufung wird mit der Zustellung des Einberufungsbefehles wirksam. Hiefür sind die Bestimmungen des § 23 AVG 1950 maßgebend.« Einordnung: zu § 23 AVG 1950 (heute entfallen, Einberufungsbefehl); nicht modelliert.
* § 26, OGH **RS0036271** (`ECLI:AT:OGH0002:1982:RS0036271`, 2Ob545/82; 8ObA237/00m; 7Ob135/04k; 3Ob114/05v; 10Ob5/13b; 10Ob84/14x; 5Ob247/18m; 2Ob79/19k; 5Ob194/25b; 2026-01-29): »An den zuständigen Bevollmächtigten ist als Empfänger (nicht nur ersatzweise) rechtswirksam zuzustellen.« Einordnung: zu § 26 (heute entfallen); die Bevollmächtigten stehen heute in § 9 ZustG; nicht modelliert.
* § 11, OGH **RS0049581** (`ECLI:AT:OGH0002:1951:RS0049581`, 2Ob375/51; 1951-06-21): »Der Verwaltungsbehörde steht es grundsätzlich nicht frei, ob sie eine Zustellung an eine Person unbekannten Aufenthaltes zu Handen eines vom Gericht zu bestellenden Kurators oder durch öffentliche Bekanntmachung vornehmen will. Eine Ausnahme gilt für das Verfahren nach dem RLG im Hinblick auf dessen § 23.« Einordnung: betrifft die Zustellung an eine Person unbekannten Aufenthalts (heute § 16 ZustG und § 25 ZustG, nicht § 11 AVG); als Hinweis zu § 29 (entfallen) hier nur zitiert, nicht modelliert.
* **VwGH Ra 2024/12/0127** (15. September 2025, ECLI:AT:VWGH:2025:RA2024120127.L04, Stammrechtssatz): »Die Beurteilung des Vorliegens besonders wichtiger Gründe im Sinne des § 22 AVG, die eine eigenhändige Zustellung erforderlich machen, hängt von den Umständen des Einzelfalls ab« Im Modell ist „besonders wichtig“ eine Wertung des Aufrufers (`zustellart`), das Modell rechnet sie nicht aus.
* **VwGH 2013/07/0102** (29. Oktober 2015, ECLI:AT:VWGH:2015:2013070102.X02, Rechtssatz): »Gemäß § 22 AVG ist eine Zustellung zu eigenen Handen dann zu bewirken, wenn besonders wichtige Gründe vorliegen oder wenn es gesetzlich vorgesehen ist.« Das deckt sich mit dem Wortlaut; das Modell folgt ihm (`zustellart`).
* **VwGH 2009/09/0244** (14. Oktober 2011, ECLI:AT:VWGH:2011:2009090244.X01, Rechtssatz): »Aus § 22 AVG ist abzuleiten, dass es Sache der Behörde ist, die aktenmäßigen Grundlagen dafür zu schaffen, dass der Beginn eines Fristenlaufes kalendermäßig festgestellt werden kann.« Die Aktenlage ist nicht modelliert.

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung. Eine Wortlautfrage, die das Modell nicht entscheidet:

**Wortlautfragen, die das Modell offen lässt:**
* § 22 Satz 1 sagt „wenn wichtige Gründe hiefür vorliegen“, Satz 2 „besonders wichtige Gründe“; ob ein besonders wichtiger Grund zugleich ein wichtiger ist (also Satz 1 miterfüllt), sagt der Text nicht. Das Modell prüft Satz 2 zuerst und sagt bei feststehendem Satz 2 „zu eigenen Handen“, ohne Satz 1 zu fragen.

## Befunde

* **Zustellart (`zustellart_beispiele`):** Zu eigenen Handen bei besonders wichtigen Gründen oder wenn es gesetzlich vorgesehen ist; sonst Zustellnachweis bei wichtigen Gründen; sonst verlangt § 22 weder das eine noch das andere.
* **Feststehend schlägt offen (`gesetzlich_schlaegt_offen`):** Ist die eigenhändige Zustellung gesetzlich vorgesehen, bleibt das Ergebnis auch bei offenen Wertungen „zu eigenen Handen“.
* **Monotonie (`zustellart_monoton_besonders`, `zustellart_monoton_wichtig`):** Wer eine Wertung entscheidet, ändert kein entschiedenes Ergebnis.
* **Entfallene Paragraphen (§§ 23 bis 31):** Sie enthalten nur den Vermerk „Entfällt“; das Modell sagt dazu nichts.

**Annahmen:** „Wichtige Gründe“ und „besonders wichtige Gründe“ sind Wertungen ohne Voreinstellung. „Wenn es gesetzlich vorgesehen ist“ ist eine Tatsache des Aufrufers. Ist das Ergebnis `nichtVerlangt`, folgt die Zustellung dem ZustG ohne Zustellnachweis.

## Nicht modelliert

* @nicht-modelliert p21/t1: Verweisungsnorm („Zustellungen sind nach dem Zustellgesetz – ZustG … vorzunehmen“); die Regeln stehen im ZustG, siehe `AustrianLawLean.ZustG.Zustellung`.
* @nicht-modelliert p23/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p24/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p25/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p26/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p27/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p28/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p29/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p30/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).
* @nicht-modelliert p31/t1: „Entfällt“, keine Regelung (Art. III Abs. 2 der Kundmachung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 31 AVG (Verweisung auf das ZustG, Zustellnachweis, eigene Hände) | `zustellart_beispiele`, `gesetzlich_schlaegt_offen`, `zustellart_monoton_besonders`, `zustellart_monoton_wichtig`

namespace AustrianLawLean.AVG.Zustellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Zustellnachweis und eigene Hände (§ 22) -/

/-- Was § 22 AVG für die Zustellung verlangt. -/
inductive Zustellart where
  /-- § 22 verlangt weder Zustellnachweis noch Zustellung zu eigenen Handen. -/
  | nichtVerlangt
  /-- Schriftliche Ausfertigung mit Zustellnachweis (Satz 1). -/
  | mitNachweis
  /-- Zustellung zu eigenen Handen des Empfängers (Satz 2). -/
  | eigeneHaende
  /-- Es ist offen, welche Zustellart § 22 verlangt. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Zustellart := Verfeinerbar.flach Zustellart.offen

/-- § 22 AVG: Bei Vorliegen besonders wichtiger Gründe (`besonders`, Wertung) oder wenn es gesetzlich vorgesehen ist (`gesetzlich`), ist die Zustellung zu eigenen Handen zu bewirken (Satz 2); wenn wichtige Gründe vorliegen (`wichtig`, Wertung), ist eine
    schriftliche Ausfertigung mit Zustellnachweis zuzustellen (Satz 1). Satz 2 wird zuerst geprüft; steht er fest, schlägt das ein offenes Satz 1.
    @key p22/t1/satz1
    @key p22/t1/satz2 -/
def zustellart (gesetzlich : Bool) (besonders wichtig : Wertung) : Zustellart :=
  match Wertung.oder (Wertung.ofBool gesetzlich) besonders, wichtig with
  | .ja, _ => .eigeneHaende
  | .offen, _ => .offen
  | .nein, .ja => .mitNachweis
  | .nein, .offen => .offen
  | .nein, .nein => .nichtVerlangt

/-- **Grenzfälle (§ 22):** Gesetzlich vorgesehen oder besonders wichtig: eigene Hände; sonst wichtig: Zustellnachweis; sonst nichts verlangt; offene Wertungen: offen. -/
theorem zustellart_beispiele :
    zustellart true .nein .nein = .eigeneHaende ∧ zustellart false .ja .nein = .eigeneHaende ∧
    zustellart false .nein .ja = .mitNachweis ∧ zustellart false .nein .nein = .nichtVerlangt ∧
    zustellart false .offen .ja = .offen ∧ zustellart false .nein .offen = .offen := by
  decide

/-- **Satz (feststehend schlägt offen, § 22 Satz 2):** Ist die eigenhändige Zustellung gesetzlich vorgesehen, ist das Ergebnis „zu eigenen Handen“, auch wenn beide Wertungen offen sind. -/
theorem gesetzlich_schlaegt_offen (b w : Wertung) : zustellart true b w = .eigeneHaende := by
  cases b <;> cases w <;> rfl

/-- **Satz (Monotonie in „besonders wichtig“):** Wer diese Wertung entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem zustellart_monoton_besonders (g : Bool) (w : Wertung) : Monoton (fun b => zustellart g b w) := by
  intro x y h
  show zustellart g x w = .offen ∨ zustellart g x w = zustellart g y w
  rcases h with rfl | rfl
  · cases g <;> cases w <;> cases y <;> simp [zustellart, Wertung.oder, Wertung.ofBool]
  · exact Or.inr rfl

/-- **Satz (Monotonie in „wichtig“):** Wer diese Wertung entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem zustellart_monoton_wichtig (g : Bool) (b : Wertung) : Monoton (zustellart g b) := by
  intro x y h
  show zustellart g b x = .offen ∨ zustellart g b x = zustellart g b y
  rcases h with rfl | rfl
  · cases g <;> cases b <;> cases y <;> simp [zustellart, Wertung.oder, Wertung.ofBool]
  · exact Or.inr rfl

end AustrianLawLean.AVG.Zustellung

