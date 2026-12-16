import AustrianLawLean.Grundlagen.Wertung

/-!
# Übergangsbestimmungen aus BGBl. I Nr. 50/2013 (Art. 9 MRG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, MRG (Gesetzesnummer `10002531`): Art. 9 (`NOR40148631`).

Zitate:
* **Art. 9 MRG (BGBl. I Nr. 50/2013):**
  * Art 9: „Mit diesem Bundesgesetz werden die Richtlinie 2011/7/EU zur Bekämpfung von Zahlungsverzug im Geschäftsverkehr, ABl. Nr. L 48 vom 23. Februar 2011, S. 1, und die Richtlinie 2011/90/EU zur Änderung von Anhang I Teil II der Richtlinie 2008/48/EG mit zusätzlichen Annahmen für die Berechnung des effektiven Jahreszinses, ABl. Nr. L 296 vom 15. November 2011, S. 35, umgesetzt.“


Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Das RIS führt keine Rechtsprechung zu dieser Bestimmung unter „MRG Art. 9“ (eine Abfrage ergibt dort keine Treffer, was nicht »keine Rechtsprechung« hieße); eine Suche unter dem Änderungsgesetz (BGBl. I Nr. 50/2013) wurde nicht gemacht. VwGH und VfGH nicht abgefragt.
* Art. 9: nicht abgefragt (Übergangsbestimmung aus BGBl. I Nr. 147/1999. Das RIS führt Rechtsprechung dazu nicht unter „MRG Art. 9“ (eine solche Abfrage ergibt 0 Treffer, das hieße nicht „keine Rechtsprechung“), sondern allenfalls unter dem Änderungsgesetz; von Hand suchen, etwa `python3 tools/ris.py judikatur --suchworte "BGBl. I Nr. 147/1999" --text`, oder als nicht abgefragt vermerken)

## Spannungen



## Befunde

* **Umsetzungshinweis (Art. 9; `umgesetzt_zwei`):** Das Bundesgesetz BGBl. I Nr. 50/2013 setzt zwei Richtlinien um; der Hinweis trägt keine Rechenregel.

**Annahmen:** Der Hinweis ist reine Aufzählung; welche Bestimmungen des MRG die Richtlinien umsetzen, nennt Art. 9 nicht.

## Nicht modelliert

* Welche Bestimmungen des MRG die Richtlinien umsetzen: Art. 9 nennt sie nicht; Inhalt und Umsetzung der Richtlinien (Zahlungsverzug, effektiver Jahreszins) bleiben außerhalb.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsbestimmungen aus BGBl. I Nr. 50/2013 (Art. 9 MRG) (Übergang, Stichtage) | `umgesetzt_zwei`

namespace AustrianLawLean.MRG.Uebergang2013

/-- Die Richtlinien, die das Bundesgesetz BGBl. I Nr. 50/2013 umsetzt (Art. 9). -/
inductive Richtlinie where
  /-- Richtlinie 2011/7/EU zur Bekämpfung von Zahlungsverzug im Geschäftsverkehr (ABl. Nr. L 48 vom 23. Februar 2011, S. 1). -/
  | zahlungsverzug2011
  /-- Richtlinie 2011/90/EU zur Änderung von Anhang I Teil II der Richtlinie 2008/48/EG (effektiver Jahreszins; ABl. Nr. L 296 vom 15. November 2011, S. 35). -/
  | jahreszins2011
  deriving DecidableEq, Repr

/-- Art. 9 (BGBl. I Nr. 50/2013):
    @key art9@NOR40148631/t1
    Die Umsetzungshinweise: Das Bundesgesetz setzt die Richtlinien 2011/7/EU und 2011/90/EU um. Der Hinweis hat keine Rechtsfolge mit Tag, Betrag oder Frist. -/
def umgesetzt : List Richtlinie := [.zahlungsverzug2011, .jahreszins2011]

/-- Der Umsetzungshinweis nennt zwei verschiedene Richtlinien. -/
theorem umgesetzt_zwei : umgesetzt.length = 2 ∧ umgesetzt.eraseDups = umgesetzt := by
  decide

end AustrianLawLean.MRG.Uebergang2013
