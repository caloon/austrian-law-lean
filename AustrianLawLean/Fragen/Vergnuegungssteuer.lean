import AustrianLawLean.GemeindeAbg.VergnuegungssteuerAllaussagen

/-!
# Fragen: Vergnügungssteuer der Gemeinden (Salzburg, Burgenland, Kärnten)

Beispielfragen an das Modul `GemeindeAbg.VergnuegungssteuerAllaussagen`. Die Antworten gelten im Modell (Annahmen im Dateikopf von `GemeindeAbg.Vergnuegungssteuer`,
Stand 7. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vergnuegungssteuer

open GemeindeAbg.Vergnuegungssteuer GemeindeAbg.VergnuegungssteuerAllaussagen

/-- **Frage:** Wir geben für eine Veranstaltung in Salzburg, für die die Freikartenregel gilt (§ 9 Abs 2 gilt nur für bestimmte Veranstaltungen nach § 2 Abs 2, nicht für alle; das Modell prüft das nicht), mehr Karten aus (20 statt 19), darunter 5 Freikarten für Beteiligte und 1 sonstige. Können dadurch weniger Karten in die Bemessung der Kartensteuer kommen?
**Antwort:** Ja. Im Modell (Salzburg § 9 Abs 2 Vergnügungssteuergesetz 1998: Freikarten bis zu bestimmten Hundertteilen der ausgegebenen Karten, sonstige höchstens 50 Stück) sind es bei 5 Berufs- und 1 sonstigen
Freikarte 15 Karten bei 19 ausgegebenen und 14 bei 20, weil beide Obergrenzen mit der Zahl der Karten steigen: Bei 19 Karten sind höchstens 4 Berufs-Freikarten (25 %) und keine sonstige (5 % von 19, abgerundet 0) außer Betracht, bei 20 Karten 5 und 1. Eine Karte mehr ausgegeben, zwei Karten mehr außer Betracht. Beim Schritt auf eine Karte mehr beträgt der Rückgang höchstens eine Karte; ab zwei zusätzlichen Karten gibt es keinen Rückgang mehr (bei 21 Karten sind es wieder 15).
Annahme: Die Zahl der tatsächlich vergebenen Freikarten bleibt gleich. -/
theorem frage_mehr_karten_weniger_bemessung :
    kartenInBemessung .salzburg 19 5 1 = some 15 ∧ kartenInBemessung .salzburg 20 5 1 = some 14 ∧
    (∀ a b c x y, kartenInBemessung .salzburg a b c = some x →
      kartenInBemessung .salzburg (a + 1) b c = some y → x ≤ y + 1) ∧
    (∀ a a' b c x y, a + 2 ≤ a' → kartenInBemessung .salzburg a b c = some x →
      kartenInBemessung .salzburg a' b c = some y → x ≤ y) :=
  ⟨by decide, by decide, fun a b c x y hx hy => sbg_karten_fast_monoton a b c x y hx hy,
    fun a a' b c x y h hx hy => sbg_karten_ab_zwei_mehr_nie_weniger a a' b c x y h hx hy⟩

/-- **Frage:** Ist die Kartensteuer in Salzburg immer ein auf 10 Cent genauer Betrag, und um wie viel weicht sie von der ungerundeten Steuer ab?
**Antwort:** Ja, sie ist immer durch 10 Cent teilbar (§ 7 Abs 4: auf den nächsten durch 10 teilbaren Centbetrag, ab 5 Cent auf). Im Modell weicht sie von der auf ganze Cent abgerundeten Abgabe (Grundlage mal Satz geteilt durch 100) um höchstens
5 Cent nach oben und 4 Cent nach unten ab. Beispiel: Grundlage 10,20 Euro bei 25 Hundertteilen: 2,55 Euro werden 2,60 Euro. -/
theorem frage_salzburg_zehn_cent :
    (∀ g s, kartenabgabe .salzburg g s % 10 = 0) ∧
    (∀ g s, kartenabgabe .salzburg g s ≤ g * s / 100 + 5 ∧ g * s / 100 ≤ kartenabgabe .salzburg g s + 4) ∧
    kartenabgabe .salzburg 1020 25 = 260 :=
  ⟨sbg_kartenabgabe_vielfaches, sbg_kartenabgabe_abstand, by decide⟩

/-- **Frage:** Eine Karte kostet 9,01 Euro einschließlich einer Vergnügungssteuer von 25 Hundertteilen (Kärnten). Ist die Summe aus Grundlage und Steuer immer genau der Kartenpreis?
**Antwort:** Nein, im Modell nicht immer: Durch das Abrunden fehlen bei einem beliebigen Hundertsatz unter 100 höchstens 2 Cent (2 Cent werden erst bei kleinen Sätzen erreicht, etwa 3 Hundertteilen und 0,35 Euro oder 15 Hundertteilen und 0,08 Euro; bei den Höchstsätzen 25 und 10 Hundertteilen fehlt höchstens 1 Cent), nie ist die Summe höher als der Preis. Bei 9,01 Euro sind es 7,20 Euro Grundlage und 1,80 Euro Steuer, zusammen
9 Euro. Annahmen: Die Steuer ist im Kartenpreis enthalten (Lesart des Moduls); die Umsatzsteuer bleibt in Kärnten außer Betracht (§ 5 Abs 1) und ist hier nicht enthalten. -/
theorem frage_kartenpreis_rundung :
    grundlageAusKartenpreis .kaernten 901 25 + abgabeAusKartenpreis .kaernten 901 25 = 900 ∧
    (∀ p s, s < 100 → grundlageAusKartenpreis .kaernten p s + abgabeAusKartenpreis .kaernten p s ≤ p ∧
      p ≤ grundlageAusKartenpreis .kaernten p s + abgabeAusKartenpreis .kaernten p s + 2) ∧
    (∀ p, p ≤ grundlageAusKartenpreis .kaernten p 25 + abgabeAusKartenpreis .kaernten p 25 + 1) ∧
    (∀ p, p ≤ grundlageAusKartenpreis .kaernten p 10 + abgabeAusKartenpreis .kaernten p 10 + 1) :=
  ⟨by decide, fun p s h => kartenpreis_abstand p s h, fun p => (kartenpreis_abstand_25 p).2,
    fun p => (kartenpreis_abstand_10 p).2⟩

/-- **Frage:** Ist die Flächenabgabe für ein Fest im Freien auf 25 m² in Salzburg bei 1,34 Euro Satz höher als in einem Saal?
**Antwort:** Nein. Im Modell (Salzburg § 18 Abs 1: im Freien die Hälfte des Satzes, je angefangene 10 m²) beträgt sie im Freien 2 Euro, im Saal 4 Euro (jeweils auf 10 Cent gerundet); im Freien ist sie
für jede Fläche nie höher. Annahmen: Die Gemeinde hat die Bauschabgabe nach § 18 Abs 1 festgelegt ("kann"), die Hälfte wird abgerundet (das Gesetz regelt es nicht). -/
theorem frage_flaeche_freien :
    flaechenabgabe .salzburg 25 true 134 = some 200 ∧ flaechenabgabe .salzburg 25 false 134 = some 400 ∧
    (∀ m2 s x y, flaechenabgabe .salzburg m2 true s = some x → flaechenabgabe .salzburg m2 false s = some y → x ≤ y) :=
  ⟨by decide, by decide, fun m2 s x y hx hy => flaechenabgabe_freien_nie_mehr .salzburg m2 s x y hx hy⟩

end AustrianLawLean.Fragen.Vergnuegungssteuer
