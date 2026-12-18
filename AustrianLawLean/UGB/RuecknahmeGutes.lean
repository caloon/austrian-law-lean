import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Lagergeschaeft
import AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung

/-!
# Rücknahme des Gutes, Verjährung und Lagerschein (§§ 422 bis 424 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 422 (`NOR40070046`), § 423 (`NOR40070047`), § 424 (`NOR40070048`).

Viertes Buch, Fünfter Abschnitt „Lagergeschäft“, zweiter Teil. Modelliert ist, wann der Lagerhalter die Rücknahme des Gutes verlangen kann: nicht vor dem Ablauf der bedungenen Lagerzeit und, falls keine bedungen ist, nicht vor dem Ablauf von drei Monaten nach der Einlieferung, sonst nur nach vorgängiger Kündigung mit einmonatiger Kündigungsfrist, bei wichtigem Grund jederzeit (§ 422); die Verjährung der Ansprüche gegen den Lagerhalter, die § 414 entsprechend folgt, und der Beginn bei gänzlichem Verlust mit der Anzeige (§ 423); und die Wirkung der Übergabe eines indossablen Lagerscheins (§ 424). Die Verjährung nach § 414 steht in `SpeditionFesteSpesenVerjaehrung` und wird hier wiederverwendet (Dauer, Beginn, Vorsatz, Aufrechnung nach Vollendung); die Fristenrechnung nach `Grundlagen.Fristende` (Sperre und Kündigungsfrist mit der Regel `Regel.zivilrecht` als Voreinstellung, Art 5 EuFrÜb, einheitlich mit den übrigen Fristen des Pakets; die Verjährung mit dem Fristende des Spediteurs) mit offenem Karfreitag. Der übrige Lagerhalterteil steht in `Lagergeschaeft`. Wo der Text einen unbestimmten Begriff nennt („wichtiger Grund“), ist es eine `Wertung`-Eingabe; wo er zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 422 UGB:**
  * § 422 Abs 1 Satz 1: „Der Lagerhalter kann nicht verlangen, daß der Einlagerer das Gut vor dem Ablaufe der bedungenen Lagerzeit und, falls eine solche nicht bedungen ist, daß er es vor dem Ablaufe von drei Monaten nach der Einlieferung zurücknehme.“
  * § 422 Abs 1 Satz 2: „Ist eine Lagerzeit nicht bedungen oder behält der Lagerhalter nach dem Ablaufe der bedungenen Lagerzeit das Gut auf dem Lager, so kann er die Rücknahme nur nach vorgängiger Kündigung unter Einhaltung einer Kündigungsfrist von einem Monate verlangen.“
  * § 422 Abs 2: „Der Lagerhalter ist berechtigt, die Rücknahme des Gutes vor dem Ablaufe der Lagerzeit und ohne Einhaltung einer Kündigungsfrist zu verlangen, wenn ein wichtiger Grund vorliegt.“
* **§ 423 UGB:**
  * § 423 Satz 1: „Auf die Verjährung der Ansprüche gegen den Lagerhalter wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung des Gutes finden die Vorschriften des § 414 entsprechende Anwendung.“
  * § 423 Satz 2: „Im Falle des gänzlichen Verlustes beginnt die Verjährung mit dem Ablaufe des Tages, an welchem der Lagerhalter dem Einlagerer Anzeige von dem Verluste macht.“
* **§ 424 UGB:**
  * § 424: „Ist von dem Lagerhalter ein Lagerschein ausgestellt, der durch Indossament übertragen werden kann, so hat, wenn das Gut von dem Lagerhalter übernommen ist, die Übergabe des Lagerscheins an denjenigen, welcher durch den Schein zur Empfangnahme des Gutes legitimiert wird, für den Erwerb von Rechten an dem Gute dieselben Wirkungen wie die Übergabe des Gutes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 422 (0 Treffer), § 423 (0 Treffer), § 424 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 422 bis 424 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §422“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft). Der Rechtssatz RS0132093 zur Verjährung der Ansprüche gegen den Frachtführer (zu § 439 abgefragt) betrifft nicht den Lagerhalter; er steht im Modul `Ablieferungshindernisse`.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 422 Abs 1 sagt, der Lagerhalter könne die Rücknahme „nur“ nach vorgängiger Kündigung „verlangen“, und nicht vor Ablauf der Lagerzeit: notwendige Bedingungen. Das Modell sagt, wenn eine fehlt, `nein`; sind alle erfüllt, sagt der Text nicht ausdrücklich, dass der Anspruch besteht (`offen`, `ruecknahmeNachAbs1`); nur der wichtige Grund (Abs 2) „berechtigt“ ausdrücklich zum Verlangen (`ja`).
* § 422 Abs 1 Satz 2 spricht von einer Kündigung, wenn der Lagerhalter das Gut „nach dem Ablaufe der bedungenen Lagerzeit“ auf dem Lager behält. Ob eine Kündigung schon während der bedungenen Lagerzeit wirkt, sagt der Text nicht; das Modell lässt die Wirkung einer Kündigung vor dem Ablauf offen (`kuendigungWirksam`).
* § 422 Abs 1: Die Dreimonatsfrist und die Kündigungsfrist von einem Monat sind **reiner Zeitablauf** (keine Handlung ist vor Ablauf vorzunehmen): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nicht auf den nächsten Werktag (Erläuternder Bericht zum EuFrÜb, Nr 30; `Grundlagen.Fristende`). Das Modell rechnet sie mit der Regel `Regel.keine` als Voreinstellung der Eingabe `r` (`Lagergeschaeft.zeitraumEnde`, Näheres dort); wer die Verschiebung nach Art 5 EuFrÜb vergleichen will, wählt `Regel.zivilrecht` ausdrücklich. Die Verjährung (§ 423) übernimmt das Fristende des Spediteurs (verschoben nach `Fristfunktion.zivilrecht`, `SpeditionFesteSpesenVerjaehrung`), nicht diese Regel.
* § 423 Satz 1 verweist auf § 414 „entsprechende“ Anwendung. Das Modell wendet § 414 Abs 1 bis 4 insgesamt an (Dauer ein Jahr und Verlängerung durch Vertrag, Beginn, Aufrechnung nach Vollendung, Vorsatz) und setzt nur den Beginn bei gänzlichem Verlust nach Satz 2 an die Stelle; eine vereinbarte Verkürzung bleibt wie dort `offen`.
* § 423 Satz 2 sagt nur, die Verjährung beginne bei gänzlichem Verlust „mit dem Ablaufe des Tages, an welchem der Lagerhalter dem Einlagerer Anzeige von dem Verluste macht“. Was ohne Anzeige gilt, sagt der Text nicht: Die Verjährung könnte nie beginnen, nach Satz 1 mit § 414 Abs 2 (Tag, an dem die Ablieferung hätte erfolgen müssen) laufen oder nach der allgemeinen Verjährung des ABGB (nicht modelliert). Das Modell führt die Lesart als Eingabe `OhneAnzeigeLesart` mit der Voreinstellung `.offen`: ohne Anzeige ist die Verjährung dann `offen`; `beginntNie` ergibt `nein` (nie verjährt), `beginntNachSatz1` rechnet wie bei § 414 Abs 2 (`verjaehrung_ohne_anzeige`). Mit Anzeige gilt Satz 2 unabhängig von der Lesart.
* § 424 nennt als Voraussetzungen einen durch Indossament übertragbaren Lagerschein, die Übernahme des Gutes und die Übergabe an den durch den Schein zur Empfangnahme Legitimierten; sind sie erfüllt, hat die Übergabe „dieselben Wirkungen wie die Übergabe des Gutes“ (`ja`); fehlt eine, folgt daraus nichts (`offen`).

## Befunde

* **Rücknahme (`ruecknahme_beispiele`, `ruecknahme_wichtiger_grund`, `ruecknahme_bedungene_lagerzeit`):** Vor Ablauf der Dreimonatsfrist (am Ende selbst und davor) kann die Rücknahme nicht verlangt werden; ohne Kündigung auch danach nicht; bei Kündigung muss auch die Kündigungsfrist von einem Monat abgelaufen sein. Ein wichtiger Grund berechtigt jederzeit.
* **Fristende am Wochenende (`ruecknahme_wochenende`):** Endet die Dreimonatsfrist an einem Samstag, rückt das Ende nicht (Voreinstellung `Regel.keine`): am Samstag noch gesperrt, ab Sonntag nicht mehr; nach `Regel.zivilrecht` (zum Vergleich) bis Montag gesperrt, ab Dienstag nicht mehr.
* **Verjährung (`verjaehrung_beispiele`, `verjaehrung_verlust_anzeige`, `verjaehrung_ohne_anzeige`, `verjaehrung_wie_spediteur`):** Die Ansprüche verjähren in einem Jahr nach dem Beginn, den § 414 Abs 2 bestimmt; bei gänzlichem Verlust ab der Anzeige des Lagerhalters (ohne Anzeige je nach Lesart `offen`, nie oder wie Satz 1); Vorsatz nimmt die Vorschriften aus (`offen`).
* **Aufrechnung nach Vollendung (`aufrechnung_beispiele`):** Wie bei § 414 Abs 3 bleibt eine Anzeige oder ein gleichgestellter Schritt vor dem Ende der Verjährung erhalten, die Aufrechnung danach ist sonst ausgeschlossen.
* **Lagerschein (`lagerschein_beispiele`):** Die Übergabe wirkt wie die Übergabe des Gutes, wenn alle drei Voraussetzungen vorliegen.

**Annahmen:**
* Die Fristen rechnen in Kalendertagen nach `Grundlagen.Datum`; die Lagerzeit „bedungen“ ist als letzter Tag der Lagerzeit Eingabe; der Tag der Anzeige und der Einlieferung sind Eingaben.
* Die Verjährungsdauer ist in Monaten gerechnet (ein Jahr = 12 Monate), die vertragliche Verlängerung mindestens 12 Monate (wie bei § 414).

## Nicht modelliert

* Der Inhalt der Kündigung (Form, Zugang) und die Ausübung der Kündigung durch den Einlagerer; die Rechtsfolgen einer Rücknahme (Herausgabe, Lagerkosten: `Lagergeschaeft`).
* Die Haftung des Lagerhalters dem Grunde und der Höhe nach und die Voraussetzungen der Aufrechnung nach dem ABGB; die Hemmung und Unterbrechung der Verjährung.
* Der Erwerb von Rechten am Gut selbst (§ 424: nur die Gleichstellung der Übergabe des Scheins mit der Übergabe des Gutes; der Rechtserwerb im Einzelnen nach dem ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 422 bis 424 UGB (Rücknahme des Gutes mit Kündigungsfrist und wichtigem Grund, Verjährung wie beim Spediteur mit Beginn bei gänzlichem Verlust, Übergabe des Lagerscheins) | `ruecknahme_beispiele`, `ruecknahme_wochenende`, `ruecknahme_wichtiger_grund`, `verjaehrung_beispiele`, `verjaehrung_verlust_anzeige`, `lagerschein_beispiele`

namespace AustrianLawLean.UGB.RuecknahmeGutes

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel)
open AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung (Schadensart)

/-! ## § 422: Rücknahme des Gutes -/

/-- Der letzte Tag der Sperre nach § 422 Abs 1 Satz 1: der letzte Tag der bedungenen Lagerzeit, falls eine bedungen ist, sonst das rechnerische Ende von drei Monaten nach der Einlieferung. -/
def sperreEnde (einlieferung : Datum) (bedungenesEnde : Option Datum) : Datum :=
  match bedungenesEnde with
  | some e => e
  | none => Datum.plusMonate einlieferung 3

/-- § 422 Abs 1 Satz 1: Der Lagerhalter kann nicht verlangen, dass der Einlagerer das Gut vor dem Ablauf der bedungenen Lagerzeit und, falls keine bedungen ist, vor dem Ablauf von drei Monaten nach der Einlieferung zurücknehme: Ist die Sperre am `tag` abgelaufen? `nein` bis zum Ende einschließlich, `ja` danach; ein Ende an einem freien Tag rückt nach der Regel `r` (Voreinstellung `Regel.zivilrecht`), bei offenem Karfreitag dazwischen `offen`.
    @key p422/abs1/satz1 -/
def sperreAbgelaufen (einlieferung : Datum) (bedungenesEnde : Option Datum) (tag : Datum) (r : Regel := Regel.keine) : Wertung :=
  Lagergeschaeft.zeitraumAbgelaufen (sperreEnde einlieferung bedungenesEnde) tag r

/-- § 422 Abs 1 Satz 2: Ist eine Lagerzeit nicht bedungen oder behält der Lagerhalter nach dem Ablauf der bedungenen Lagerzeit das Gut auf dem Lager, ist eine Kündigung erforderlich.
    @key p422/abs1/satz2 -/
def kuendigungErforderlich (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool) : Bool :=
  bedungenesEnde.isNone || gutNachAblaufBehalten

/-- § 422 Abs 1 Satz 2: Wirkt die Kündigung am Tag `kuendigung`? Bei einer bedungenen Lagerzeit nur, wenn sie nach deren Ablauf erklärt wurde (`ja`); davor oder am letzten Tag der Lagerzeit sagt der Text nichts (`offen`); ohne bedungene Lagerzeit jederzeit (`ja`).
    @key p422/abs1/satz2 -/
def kuendigungWirksam (bedungenesEnde : Option Datum) (kuendigung : Datum) : Wertung :=
  match bedungenesEnde with
  | none => .ja
  | some e => if Datum.lt e kuendigung then .ja else .offen

/-- § 422 Abs 1 Satz 2: Ist die Kündigungsfrist von einem Monat (Monatsfrist ab der Kündigung) am `tag` abgelaufen? -/
def kuendigungsfristAbgelaufen (kuendigung tag : Datum) (r : Regel := Regel.keine) : Wertung :=
  Lagergeschaeft.zeitraumAbgelaufen (Datum.plusMonate kuendigung 1) tag r

/-- § 422 Abs 1: Die notwendigen Bedingungen für das Verlangen der Rücknahme (ohne wichtigen Grund): Sperre abgelaufen und, wo eine Kündigung erforderlich ist, eine wirksame Kündigung, deren Frist abgelaufen ist. Fehlt eine feststehend, `nein`; sind sie erfüllt, sagt der Text nicht, dass der Anspruch besteht (`offen`, „nur“ ist eine notwendige Bedingung).
    @key p422/abs1/satz1, p422/abs1/satz2 -/
def ruecknahmeNachAbs1 (einlieferung : Datum) (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool)
    (kuendigungAm : Option Datum) (tag : Datum) (r : Regel := Regel.keine) : Wertung :=
  let sperre := sperreAbgelaufen einlieferung bedungenesEnde tag r
  let kuendigung :=
    if kuendigungErforderlich bedungenesEnde gutNachAblaufBehalten then
      (match kuendigungAm with
        | none => Wertung.nein
        | some k => Wertung.und (kuendigungWirksam bedungenesEnde k) (kuendigungsfristAbgelaufen k tag r))
    else Wertung.ja
  Wertung.und (Wertung.und sperre kuendigung) .offen

/-- § 422 Abs 2: Der Lagerhalter ist berechtigt, die Rücknahme des Gutes vor dem Ablauf der Lagerzeit und ohne Einhaltung einer Kündigungsfrist zu verlangen, wenn ein wichtiger Grund vorliegt: Ein wichtiger Grund (`ja`) berechtigt, auch wenn Abs 1 `nein` sagt (feststehend schlägt offen); sonst gilt Abs 1.
    @key p422/abs2 -/
def ruecknahmeVerlangbar (einlieferung : Datum) (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool)
    (kuendigungAm : Option Datum) (wichtigerGrund : Wertung) (tag : Datum) (r : Regel := Regel.keine) : Wertung :=
  Wertung.oder (ruecknahmeNachAbs1 einlieferung bedungenesEnde gutNachAblaufBehalten kuendigungAm tag r) wichtigerGrund

/-- Beispiele (Einlieferung am Freitag, 15. 1. 2027; die Dreimonatsfrist endet am Donnerstag, 15. 4. 2027): Ohne Kündigung ist die Rücknahme nie verlangbar; mit Kündigung am 1. 2. 2027 (Frist bis 1. 3. 2027) ist sie am Ende der Sperre selbst `nein`, am Tag danach `offen`; mit Kündigung am 20. 3. 2027 (Frist bis 20. 4. 2027) am 20. 4. noch `nein`, am 21. 4. `offen`. -/
theorem ruecknahme_beispiele :
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false none ⟨2027, 6, 1⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 15⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 16⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 16⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 20⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 21⟩ = .offen := by decide +kernel

/-- Beispiel (Ende am Wochenende, Zeitablauf ohne Verschiebung): Einlieferung am Sonntag, 17. 1. 2027; die Sperre endet rechnerisch am Samstag, 17. 4. 2027 und rückt nicht (Voreinstellung `Regel.keine`): am Samstag noch gesperrt, ab Sonntag, 18. 4., abgelaufen. Mit früher Kündigung (alle Bedingungen erfüllt; der Anspruch selbst bleibt offen): am Samstag `nein`, am Sonntag `offen`. Zum Vergleich nach `Regel.zivilrecht` (Art 5 EuFrÜb, wenn man die Regel für Handlungsfristen auch hier anwendete) endet sie am Montag, 19. 4.: bis Montag `nein`, am Dienstag `ja`. Nach `Regel.abgb903` endet sie am Samstag wie ohne Verschiebung. -/
theorem ruecknahme_wochenende :
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 17⟩ = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 18⟩ = .ja ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 19⟩ Regel.zivilrecht = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 20⟩ Regel.zivilrecht = .ja ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 17⟩ Regel.abgb903 = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 18⟩ Regel.abgb903 = .ja ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 17⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 18⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 19⟩ Regel.zivilrecht = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 20⟩ Regel.zivilrecht = .offen := by decide +kernel

/-- Beispiele zur bedungenen Lagerzeit (letzter Tag Mittwoch, 30. 6. 2027): Wird das Gut nicht über das Ende hinaus behalten, braucht es keine Kündigung, aber die Sperre muss abgelaufen sein; wird es behalten, braucht es eine Kündigung nach dem Ablauf (am 10. 7. 2027, Frist bis 10. 8. 2027); eine Kündigung davor (1. 6. 2027) bleibt `offen`. -/
theorem ruecknahme_bedungene_lagerzeit :
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) false none ⟨2027, 6, 30⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) false none ⟨2027, 7, 1⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true none ⟨2027, 7, 1⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 7, 10⟩) ⟨2027, 8, 10⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 7, 10⟩) ⟨2027, 8, 11⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 6, 1⟩) ⟨2027, 8, 11⟩ = .offen ∧
    kuendigungWirksam (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .offen ∧ kuendigungWirksam (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = .ja ∧
    kuendigungWirksam none ⟨2027, 1, 16⟩ = .ja := by decide +kernel

/-- Der wichtige Grund (`ja`) berechtigt jederzeit, auch vor dem Ende der Sperre und ohne Kündigung; ist er verneint, gilt Abs 1 allein; ist er offen, bleibt ein `nein` aus Abs 1 offen. -/
theorem ruecknahme_wichtiger_grund :
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .ja ⟨2027, 1, 20⟩ = .ja ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .nein ⟨2027, 1, 20⟩ = .nein ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .offen ⟨2027, 1, 20⟩ = .offen ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true none .nein ⟨2027, 7, 1⟩ = .nein ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) .nein ⟨2027, 4, 16⟩ = .offen := by decide +kernel

/-! ## § 423: Verjährung -/

/-- Worauf sich der Anspruch gegen den Lagerhalter stützt: gänzlicher Verlust des Gutes (Satz 2), oder ein anderer Schaden (Minderung, Beschädigung, verspätete Ablieferung, teilweiser Verlust: Satz 1 mit § 414 Abs 2). -/
inductive Anspruchsgrund where
  /-- Gänzlicher Verlust des Gutes. -/
  | gaenzlicherVerlust
  /-- Ein anderer Schaden. -/
  | anderer (art : Schadensart)
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 423 Satz 2, wenn bei gänzlichem Verlust keine Anzeige des Lagerhalters vorliegt: Der Text sagt nur, wann die Verjährung mit Anzeige beginnt, nicht, was ohne sie gilt. Das Modell entscheidet nicht (Voreinstellung `.offen`). -/
inductive OhneAnzeigeLesart where
  /-- Offen, ob und wann die Verjährung ohne Anzeige beginnt (Voreinstellung). -/
  | offen
  /-- Ohne Anzeige beginnt die Verjährung nie. -/
  | beginntNie
  /-- Ohne Anzeige beginnt sie nach Satz 1 mit § 414 Abs 2 an dem Tag, an dem die Ablieferung hätte erfolgen müssen. -/
  | beginntNachSatz1
  deriving DecidableEq, Repr

/-- § 423 Satz 1 und 2: Der Beginn der Verjährung: bei gänzlichem Verlust mit Anzeige der Ablauf des Tages der Anzeige des Verlustes an den Einlagerer; ohne Anzeige sagt der Text nichts: je nach Lesart `none` (`offen`, `beginntNie`: es gibt keinen Beginn) oder wie nach § 414 Abs 2 (`beginntNachSatz1`); bei anderen Schäden nach § 414 Abs 2 (entsprechend).
    @key p423/t1/satz1, p423/t1/satz2 -/
def verjaehrungsbeginn (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (l : OhneAnzeigeLesart := .offen) : Option Datum :=
  match g with
  | .gaenzlicherVerlust =>
    (match anzeigeDesVerlustes with
      | some a => some a
      | none =>
        (match l with
          | .beginntNachSatz1 => some (SpeditionFesteSpesenVerjaehrung.verjaehrungsbeginn .verlust ablieferung ablieferungHaetteSeinMuessen)
          | _ => none))
  | .anderer art => some (SpeditionFesteSpesenVerjaehrung.verjaehrungsbeginn art ablieferung ablieferungHaetteSeinMuessen)

/-- § 423 Satz 1 (mit § 414 Abs 1): Das Ende der Verjährung: Beginn plus die Dauer in Monaten (zwölf oder die vertraglich verlängerte), mit dem auf den nächsten Werktag verschobenen Fristende (`OGGesellschafterpflichten.verjaehrungsende`); `none`, wenn sie nicht oder nicht bestimmbar beginnt oder die vereinbarte Dauer nicht geregelt ist.
    @key p423/t1/satz1 -/
def verjaehrungsende (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (vereinbarteMonate : Option Nat) (l : OhneAnzeigeLesart := .offen) : Option Ende :=
  match verjaehrungsbeginn g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes l,
    SpeditionFesteSpesenVerjaehrung.dauerInMonaten vereinbarteMonate with
  | some b, some m => some (OGGesellschafterpflichten.verjaehrungsende (Datum.plusMonate b m))
  | _, _ => none

/-- § 423 (mit § 414 Abs 1 und 4): Ist der Anspruch am `tag` verjährt? Bei Vorsatz des Lagerhalters gelten die Vorschriften nicht (`offen`); beginnt die Verjährung bei gänzlichem Verlust ohne Anzeige nicht bestimmbar, `offen` (Lesart `offen`) oder `nein` (Lesart `beginntNie`); ist die vereinbarte Dauer nicht geregelt, `offen`; sonst `nein` bis zum Ende, `ja` danach, dazwischen `offen`.
    @key p423/t1/satz1, p423/t1/satz2 -/
def anspruchVerjaehrt (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (vereinbarteMonate : Option Nat) (lagerhalterHandeltVorsaetzlich : Bool) (tag : Datum) (l : OhneAnzeigeLesart := .offen) : Wertung :=
  if lagerhalterHandeltVorsaetzlich then .offen
  else match verjaehrungsbeginn g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes l with
    | none => (match l with | .beginntNie => .nein | _ => .offen)
    | some _ =>
      (match verjaehrungsende g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes vereinbarteMonate l with
        | none => .offen
        | some e => Wertung.nicht (e.rechtzeitig tag.toTag))

/-- § 423 Satz 1 (mit § 414 Abs 3): Die Aufrechnung nach der Vollendung der Verjährung ist ausgeschlossen, wenn vorher keine Anzeige abgesendet und kein gleichgestellter Schritt gesetzt wurde: wie beim Spediteur (`SpeditionFesteSpesenVerjaehrung.aufrechnungAusgeschlossen`); beginnt die Verjährung nicht oder ist die Dauer nicht geregelt (`none`), ist die Frage offen.
    @key p423/t1/satz1 -/
def aufrechnungAusgeschlossen (e : Option Ende) (lagerhalterHandeltVorsaetzlich : Bool) (aufrechnungstag : Datum) (anzeigeTag : Option Datum) : Wertung :=
  match e with
  | none => .offen
  | some e => SpeditionFesteSpesenVerjaehrung.aufrechnungAusgeschlossen e lagerhalterHandeltVorsaetzlich aufrechnungstag anzeigeTag

/-- Beispiele (Beschädigung, Ablieferung am Montag, 15. 3. 2027): Wie beim Spediteur endet die Verjährung am Mittwoch, 15. 3. 2028: am Ende selbst nicht verjährt, am Tag danach verjährt; bei Vorsatz `offen`; eine vereinbarte Dauer von elf Monaten ist `offen`. -/
theorem verjaehrung_beispiele :
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none false ⟨2028, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none false ⟨2028, 3, 16⟩ = .ja ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none true ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 11) false ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 24) false ⟨2029, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 24) false ⟨2029, 3, 16⟩ = .ja := by decide +kernel

/-- Beispiele zum gänzlichen Verlust (§ 423 Satz 2) mit Anzeige: Die Verjährung beginnt mit der Anzeige des Lagerhalters am 10. 5. 2027 (Montag) und endet am 10. 5. 2028 (Mittwoch); die Lesart zur fehlenden Anzeige spielt dabei keine Rolle. -/
theorem verjaehrung_verlust_anzeige :
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 10⟩ = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 11⟩ = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 10⟩ .beginntNie = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 11⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none true ⟨2028, 5, 11⟩ = .offen ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) = some ⟨2027, 5, 10⟩ := by decide +kernel

/-- Ohne Anzeige sagt der Text nichts (`verjaehrung_ohne_anzeige`): Mit der Voreinstellung (`.offen`) ist die Verjährung zu jedem Zeitpunkt `offen`; nach der Lesart `beginntNie` nie verjährt (`nein`); nach der Lesart `beginntNachSatz1` beginnt sie am Tag, an dem die Ablieferung hätte erfolgen müssen (hier 3. 5. 2027), und endet am 3. 5. 2028: am Ende selbst nicht verjährt, am Tag danach verjährt. Die Lesarten gehen auseinander (2030: `offen`, `nein`, `ja`). -/
theorem verjaehrung_ohne_anzeige :
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ = .offen ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .offen = .offen ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .beginntNie = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2028, 5, 3⟩ .beginntNachSatz1 = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2028, 5, 4⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none true ⟨2028, 5, 4⟩ .beginntNie = .offen ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none = none ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none .beginntNie = none ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none .beginntNachSatz1 = some ⟨2027, 5, 3⟩ := by decide +kernel

/-- Ein anderer Schaden als der gänzliche Verlust verjährt beim Lagerhalter wie beim Spediteur (§ 423 Satz 1: „entsprechende Anwendung“ von § 414): Das Ergebnis ist das von `SpeditionFesteSpesenVerjaehrung.verjaehrt` (ohne Vorsatz). -/
theorem verjaehrung_wie_spediteur (art : Schadensart) (abl haette : Datum) (anzeige : Option Datum) (m : Option Nat) (tag : Datum) :
    anspruchVerjaehrt (.anderer art) abl haette anzeige m false tag =
      SpeditionFesteSpesenVerjaehrung.verjaehrt art abl haette m false tag := by
  simp only [anspruchVerjaehrt, verjaehrungsbeginn, verjaehrungsende, SpeditionFesteSpesenVerjaehrung.verjaehrt,
    SpeditionFesteSpesenVerjaehrung.endeDerVerjaehrung]
  cases SpeditionFesteSpesenVerjaehrung.dauerInMonaten m <;> simp

theorem aufrechnung_beispiele :
    aufrechnungAusgeschlossen none false ⟨2028, 3, 16⟩ none = .offen ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 16⟩ none = .ja ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 16⟩ (some ⟨2028, 3, 15⟩) = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 15⟩ none = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) true ⟨2028, 3, 16⟩ none = .offen := by decide +kernel

/-! ## § 424: Übergabe des Lagerscheins -/

/-- § 424: Ist ein durch Indossament übertragbarer Lagerschein ausgestellt und das Gut vom Lagerhalter übernommen, hat die Übergabe des Scheins an den durch ihn zur Empfangnahme Legitimierten für den Erwerb von Rechten an dem Gut dieselben Wirkungen wie die Übergabe des Gutes (`ja`); fehlt eine Voraussetzung, folgt daraus nichts (`offen`).
    @key p424/t1 -/
def uebergabeWieGutUebergabe (lagerscheinDurchIndossamentUebertragbar gutVomLagerhalterUebernommen scheinAnLegitimiertenUebergeben : Bool) : Wertung :=
  if lagerscheinDurchIndossamentUebertragbar && gutVomLagerhalterUebernommen && scheinAnLegitimiertenUebergeben then .ja else .offen

theorem lagerschein_beispiele :
    uebergabeWieGutUebergabe true true true = .ja ∧ uebergabeWieGutUebergabe false true true = .offen ∧
    uebergabeWieGutUebergabe true false true = .offen ∧ uebergabeWieGutUebergabe true true false = .offen := by decide

end AustrianLawLean.UGB.RuecknahmeGutes
