import AustrianLawLean.Grundlagen.Wertung

/-!
# Telefonische Vertragsabschlüsse bei Gewinnzusagen und Verbindlichkeit von Gewinnzusagen (§§ 5b, 5c KSchG)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Konsumentenschutzgesetz (KSchG, Gesetzesnummer `10002462`):
§ 5b (`NOR40162134`) und § 5c (`NOR40162146`), beide in der Fassung BGBl. I Nr. 33/2014. Die gleichlautende Vorgängerbestimmung zu § 5c war § 5j (`NOR12041210`, Fassung vom 1. 1. 2014).

Zitate:
* **§ 5b KSchG:** „Verträge, die während eines vom Unternehmer eingeleiteten Anrufs im Zusammenhang mit Gewinnzusagen oder Wett- und Lotteriedienstleistungen ausgehandelt werden, sind nichtig. Auf die Ungültigkeit des
  Vertrags kann sich nur der Verbraucher berufen. Für Leistungen, die der Unternehmer trotz der Nichtigkeit derartiger Verträge erbracht hat, kann er weder ein Entgelt noch eine Wertminderung verlangen. Der Verbraucher
  kann alle Zahlungen und Leistungen, die vom Unternehmer entgegen dieser Bestimmung angenommen wurden, zurückfordern.“
* **§ 5c KSchG:** „Unternehmer, die Gewinnzusagen oder andere vergleichbare Mitteilungen an bestimmte Verbraucher senden und durch die Gestaltung dieser Zusendungen den Eindruck erwecken, daß der Verbraucher einen
  bestimmten Preis gewonnen habe, haben dem Verbraucher diesen Preis zu leisten; er kann auch gerichtlich eingefordert werden.“
* **§ 5j KSchG (Fassung vom 1. 1. 2014, Vorgänger von § 5c):** „Unternehmer, die Gewinnzusagen oder andere vergleichbare Mitteilungen an bestimmte Verbraucher senden und durch die Gestaltung dieser Zusendungen den Eindruck
  erwecken, daß der Verbraucher einen bestimmten Preis gewonnen habe, haben dem Verbraucher diesen Preis zu leisten; er kann auch gerichtlich eingefordert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026: `ris.py judikatur "KSchG §5b"` (Justiz, 2 Treffer) und `ris.py judikatur "KSchG §5c"` (13 Treffer, die ersten 10 gelesen), alle mit Text. **Warnung zur Fassung:** Die meisten Rechtssätze unter „KSchG §5b“ und „§5c“ betreffen
die Vorgängerbestimmungen (Fernabsatz-Informationen: § 5b alt mit Ausnahmen, § 5c alt „Der Verbraucher muß rechtzeitig vor Abgabe seiner Vertragserklärung über folgende Informationen verfügen: […]“, Fassung vom 1. 1. 2014, `NOR12041203`) und sind
für den heutigen Wortlaut nicht heranzuziehen. Heranzuziehen sind die Rechtssätze zur Gewinnzusage, die sich auf § 5j beziehen und deren Wortlaut mit dem heutigen § 5c übereinstimmt, sowie RS0130884, der § 5c in der heutigen Fassung nennt.
* **§ 5c (früher § 5j), OGH RS0117343** (`ECLI:AT:OGH0002:2003:RS0117343`, 1 Ob 303/02v u. a.; zuletzt 4 Ob 140/25d, 28. 1. 2026): »Gesetzeszweck des § 5j KSchG ist es, auch die Verständigung ‚von angeblichen ‚Gewinnen‘ verschiedenster Art‘ als verpönte
  Werbemethode durch das Gewähren klagbarer Erfüllungsansprüche des Verbrauchers hintanzuhalten. Nur solche Zusendungen sind vom Anwendungsbereich der Regelung ausgenommen, die schon von vornherein ‚keine Zweifel offen lassen‘, dass der Gewinner eines
  Preisausschreibens erst in einer Ziehung oder auf andere Weise ermittelt werden muss.« Das Modell bildet das als `ziehungVonVornhereinKlar` ab.
* **§ 5c (früher § 5j), OGH RS0117775** (`ECLI:AT:OGH0002:2003:RS0117775`, 1 Ob 118/03i u. a.; zuletzt 1 Ob 159/16p, 19. 10. 2016): »Der Erfüllungsanspruch des Verbrauchers gemäß § 5j KSchG setzt eine unmittelbar mit der Anbahnung des Kaufs von Waren verknüpfte
  Gewinnzusage des Unternehmers nicht voraus. Es genügt vielmehr jede, auf einer erkennbaren Gewinnabsicht beruhende unseriöse Gewinnzusage, mit der der Unternehmer das Verhalten von Verbrauchern am Markt unsachlich beeinflussen will.« Das Modell bildet das als Feld `verknuepftMitWarenkauf` ab,
  das keinen Einfluss hat.
* **§ 5c, OGH RS0130884** (`ECLI:AT:OGH0002:2016:RS0130884`, 4 Ob 7/16g; 9 Ob 51/18t, 30. 8. 2018): »‚Sender‘ einer Gewinnzusage ist derjenige Unternehmer, den ein durchschnittlicher Verbraucher in der Lage des Empfängers einer Gewinnzusage als Versprechenden ansieht.« Es sei nicht jeder
  als „Sender“ anzusehen, der sich an der Übermittlung beteilige; sonst fiele auch das Postunternehmen darunter. Das Modell führt das als Wertung `senderIstUnternehmer`.
* **Zu § 5b:** Beide Treffer betreffen die Vorfassung (RS0128568 zu § 5b Z 4 alt, „Versteigerung“; RS0123547 zu den Fernabsatz-Bestimmungen der §§ 5a bis 5j alt); zum heutigen § 5b wurde keine Rechtsprechung gefunden.

## Spannungen

Keine belegt. Dass die Rechtssätze zur Gewinnzusage noch unter der alten Nummer § 5j geführt werden, ist ein Hinweis auf die Fassung, keine Spannung (der Wortlaut ist, wie oben zitiert, gleich).

## Befunde

* **§ 5b: Ein vom Unternehmer eingeleiteter Anruf, in dem ein Vertrag im Zusammenhang mit Gewinnzusagen oder Wett- und Lotteriedienstleistungen ausgehandelt wird, macht ihn nichtig (`nichtig_gdw`); der Unternehmer kann dann weder Entgelt noch Wertminderung verlangen
  und der Verbraucher alles zurückfordern (`folge_nichtig`); nur der Verbraucher kann sich auf die Nichtigkeit berufen (`nur_verbraucher_beruft_sich`).** Ob der „Zusammenhang“ besteht, ist Wertung; steht fest, dass der Anruf nicht vom Unternehmer eingeleitet wurde, ist
  der Vertrag nicht nach § 5b nichtig, auch wenn der Zusammenhang offen ist (`kein_eigener_anruf_nicht_nichtig`).
* **§ 5c: Die Leistungspflicht besteht, wenn die Zusendung an einen bestimmten Verbraucher geht, der Sender Unternehmer ist und der Eindruck erweckt wird, der Verbraucher habe gewonnen (`leistungspflicht_gdw_ja`).** Eine von vornherein klare Ziehung schließt sie aus (`klare_ziehung_keine_pflicht`, RS0117343),
  eine Verknüpfung mit einem Warenkauf ist nicht nötig (`unabhaengig_von_kaufverknuepfung`, RS0117775), wer nicht „Sender“ ist, schuldet nichts (`kein_sender_keine_pflicht`, RS0130884). Eine Entscheidung offener Wertungen verändert eine bestimmte Folge nicht
  (`pflicht_bestimmt_bleibt`).
* **Nicht-Leerheit:** `telefon_beispiele` und `zusage_beispiele` erreichen alle Ausgänge.

**Annahmen:** (1) „Im Zusammenhang mit Gewinnzusagen oder Wett- und Lotteriedienstleistungen“ und „den Eindruck erwecken“ sind Wertungen und haben die Voreinstellung `offen`. (2) ‚Ausgehandelt während des Anrufs‘ ist als Tatsache `waehrendDesAnrufsAusgehandelt` geführt.
(3) Die Rückforderung des Verbrauchers umfasst alle gezahlten Beträge (der Wortlaut nennt „alle Zahlungen und Leistungen“; Sachleistungen sind nicht bewertet).

## Nicht modelliert

* § 5b: Der Begriff des Wett- und Lotteriedienstleistungsvertrags und des „Gewinnzusage“; Beweislast; Sachleistungen (nur Geldzahlungen sind gerechnet); Fristen für die Berufung auf die Nichtigkeit (der Wortlaut nennt keine).
* § 5c: Die Gestaltung der Zusendung im Einzelnen („Eindruck“, durchschnittlicher Verbraucher); der Preis selbst (nur als Betrag in Cent); die Klagbarkeit steht im Wortlaut und wird nur als Teil der Folge geführt (Prozess nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5b, 5c KSchG, § 5j alt (NOR12041210), OGH RS0117343, RS0117775, RS0130884 | `nichtig_gdw`, `kein_eigener_anruf_nicht_nichtig`, `klare_ziehung_keine_pflicht`, `unabhaengig_von_kaufverknuepfung`, `kein_sender_keine_pflicht`

namespace AustrianLawLean.KSchG.Gewinnzusagen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Telefonische Vertragsabschlüsse (§ 5b KSchG) -/

/-- Sachverhalt eines Telefonvertrags (§ 5b Satz 1). -/
structure Telefonvertrag where
  /-- Der Anruf wurde vom Unternehmer eingeleitet. -/
  vomUnternehmerEingeleitet : Bool
  /-- Der Vertrag wurde während des Anrufs ausgehandelt (Annahme 2). -/
  waehrendDesAnrufsAusgehandelt : Bool
  /-- Der Vertrag steht im Zusammenhang mit Gewinnzusagen oder Wett- und Lotteriedienstleistungen (Wertung, Annahme 1). -/
  imZusammenhang : Wertung := .offen

/-- § 5b Satz 1: Ist der Vertrag nichtig? -/
def nichtig (v : Telefonvertrag) : Wertung :=
  und (ofBool (v.vomUnternehmerEingeleitet && v.waehrendDesAnrufsAusgehandelt)) v.imZusammenhang

/-- Wer kann sich auf die Nichtigkeit berufen? -/
inductive Partei where
  | verbraucher
  | unternehmer
  deriving DecidableEq, Repr

/-- § 5b Satz 2: Auf die Ungültigkeit kann sich nur der Verbraucher berufen. -/
def darfSichBerufen : Partei → Bool
  | .verbraucher => true
  | .unternehmer => false

/-- Folge eines Telefonvertrags nach § 5b. -/
inductive Folge5b where
  /-- Nichtig: Der Unternehmer kann Entgelt und Wertminderung nicht verlangen (0), der Verbraucher kann die gezahlten Beträge zurückfordern. -/
  | nichtig (unternehmerForderungCent : Nat) (rueckforderungCent : Nat)
  /-- Nach § 5b nicht nichtig (andere Regeln können gelten, hier nicht modelliert). -/
  | nichtNachParagraph5b
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5b Satz 3 und 4: Folgen der Nichtigkeit, gerechnet mit dem vom Verbraucher gezahlten Betrag (Annahme 3). -/
def folge (v : Telefonvertrag) (gezahltCent : Nat) : Folge5b :=
  match nichtig v with
  | .ja => .nichtig 0 gezahltCent
  | .nein => .nichtNachParagraph5b
  | .offen => .offen

/-- Befund (§ 5b): Nichtig genau dann, wenn nach Anruf, Aushandeln und Zusammenhang alles gegeben ist. -/
theorem nichtig_gdw (v : Telefonvertrag) :
    nichtig v = .ja ↔ (v.vomUnternehmerEingeleitet = true ∧ v.waehrendDesAnrufsAusgehandelt = true ∧ v.imZusammenhang = .ja) := by
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> simp [nichtig, ofBool, und]

/-- Befund (§ 5b Satz 1): Wurde der Anruf nicht vom Unternehmer eingeleitet, ist der Vertrag nicht nach § 5b nichtig, auch wenn der Zusammenhang offen ist. -/
theorem kein_eigener_anruf_nicht_nichtig (v : Telefonvertrag) (h : v.vomUnternehmerEingeleitet = false) (z : Nat) :
    folge v z = .nichtNachParagraph5b := by
  simp [folge, nichtig, h, ofBool, und]

/-- Befund (§ 5b Satz 3 und 4): Ist der Vertrag nichtig, kann der Unternehmer weder Entgelt noch Wertminderung verlangen, und der Verbraucher kann alles Gezahlte zurückfordern. -/
theorem folge_nichtig (v : Telefonvertrag) (h : nichtig v = .ja) (z : Nat) : folge v z = .nichtig 0 z := by
  simp [folge, h]

/-- Befund (§ 5b Satz 2): Nur der Verbraucher kann sich auf die Nichtigkeit berufen. -/
theorem nur_verbraucher_beruft_sich : darfSichBerufen .verbraucher = true ∧ darfSichBerufen .unternehmer = false := by
  decide

/-- Beispiele (alle Ausgänge): Anruf des Unternehmers, Vertrag im Anruf ausgehandelt, Zusammenhang gegeben: nichtig, bei 20 000 Cent gezahlt Rückforderung 20 000. Zusammenhang offen: offen. Kein eigener Anruf: nicht nach § 5b.
    Zusammenhang verneint: nicht nach § 5b. -/
theorem telefon_beispiele :
    folge ⟨true, true, .ja⟩ 20000 = .nichtig 0 20000 ∧ folge ⟨true, true, .offen⟩ 20000 = .offen ∧
    folge ⟨false, true, .ja⟩ 20000 = .nichtNachParagraph5b ∧ folge ⟨true, true, .nein⟩ 20000 = .nichtNachParagraph5b := by
  decide

/-! ## Gewinnzusagen (§ 5c KSchG) -/

/-- Sachverhalt einer Gewinnzusage (§ 5c). -/
structure Zusendung where
  /-- Die Zusendung geht an einen bestimmten Verbraucher. -/
  anBestimmtenVerbraucher : Bool
  /-- Der Unternehmer ist „Sender“: derjenige, den ein durchschnittlicher Verbraucher als Versprechenden ansieht (RS0130884; Wertung). -/
  senderIstUnternehmer : Wertung := .offen
  /-- Die Gestaltung erweckt den Eindruck, der Verbraucher habe einen bestimmten Preis gewonnen (Wertung). -/
  eindruckGewonnen : Wertung := .offen
  /-- Die Zusendung lässt von vornherein keine Zweifel offen, dass der Gewinner erst in einer Ziehung oder auf andere Weise ermittelt werden muss (RS0117343). -/
  ziehungVonVornhereinKlar : Bool
  /-- Die Zusage ist mit der Anbahnung eines Warenkaufs verknüpft (RS0117775: nicht erforderlich). -/
  verknuepftMitWarenkauf : Bool
  /-- Der zugesagte Preis in Cent. -/
  preisCent : Nat

/-- Folge einer Gewinnzusage. -/
inductive Folge5c where
  /-- Der Unternehmer hat den Preis zu leisten (auch gerichtlich einforderbar). -/
  | preisZuLeisten (cent : Nat)
  /-- Keine Leistungspflicht nach § 5c. -/
  | keinePflicht
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5c: Ist der Preis zu leisten? -/
def leistungspflicht (z : Zusendung) : Wertung :=
  und (ofBool z.anBestimmtenVerbraucher) (und z.senderIstUnternehmer (und z.eindruckGewonnen (ofBool (!z.ziehungVonVornhereinKlar))))

/-- § 5c: Die Folge der Zusendung. -/
def folge5c (z : Zusendung) : Folge5c :=
  match leistungspflicht z with
  | .ja => .preisZuLeisten z.preisCent
  | .nein => .keinePflicht
  | .offen => .offen

/-- Befund (§ 5c): Die Pflicht besteht genau dann, wenn alle vier Voraussetzungen feststehen. -/
theorem leistungspflicht_gdw_ja (z : Zusendung) :
    leistungspflicht z = .ja ↔ (z.anBestimmtenVerbraucher = true ∧ z.senderIstUnternehmer = .ja ∧ z.eindruckGewonnen = .ja ∧ z.ziehungVonVornhereinKlar = false) := by
  obtain ⟨a, b, c, d, e, f⟩ := z
  cases a <;> cases b <;> cases c <;> cases d <;> simp [leistungspflicht, ofBool, und]

/-- Rechtsprechungssatz (RS0117343): Eine Zusendung, die von vornherein keine Zweifel offen lässt, dass der Gewinner erst ermittelt werden muss, löst keine Pflicht aus, auch wenn die Wertungen sonst offen sind. -/
theorem klare_ziehung_keine_pflicht (z : Zusendung) (h : z.ziehungVonVornhereinKlar = true) : folge5c z = .keinePflicht := by
  simp [folge5c, leistungspflicht, h, ofBool, und]
  cases z.anBestimmtenVerbraucher <;> cases z.senderIstUnternehmer <;> cases z.eindruckGewonnen <;> rfl

/-- Rechtsprechungssatz (RS0117775): Eine Verknüpfung mit der Anbahnung eines Warenkaufs ist nicht erforderlich; die Folge hängt nicht davon ab. -/
theorem unabhaengig_von_kaufverknuepfung (z : Zusendung) (b : Bool) :
    folge5c { z with verknuepftMitWarenkauf := b } = folge5c z := rfl

/-- Rechtsprechungssatz (RS0130884): Wer nicht „Sender“ ist, schuldet den Preis nicht (nicht jeder, der sich an der Übermittlung beteiligt). -/
theorem kein_sender_keine_pflicht (z : Zusendung) (h : z.senderIstUnternehmer = .nein) : folge5c z = .keinePflicht := by
  obtain ⟨a, b, c, d, e, f⟩ := z
  simp only at h
  subst h
  cases a <;> simp [folge5c, leistungspflicht, ofBool, und]

/-- Befund (§ 5c), Gegenstück: Sind alle vier Voraussetzungen gegeben, ist der Preis zu leisten, in voller Höhe. -/
theorem preis_in_voller_hoehe (z : Zusendung) (h : leistungspflicht z = .ja) : folge5c z = .preisZuLeisten z.preisCent := by
  simp [folge5c, h]

/-- Satz (Monotonie): Eine bereits bestimmte Folge bleibt, wenn man offene Wertungen entscheidet. -/
theorem pflicht_bestimmt_bleibt (z : Zusendung) (s s' e e' : Wertung) (hs : s ⊑ s') (he : e ⊑ e') (c : Folge5c) (hc : c ≠ .offen)
    (h : folge5c { z with senderIstUnternehmer := s, eindruckGewonnen := e } = c) :
    folge5c { z with senderIstUnternehmer := s', eindruckGewonnen := e' } = c := by
  obtain ⟨a, b, c', d, f, g⟩ := z
  cases a <;> cases d <;> cases s <;> cases s' <;> cases e <;> cases e' <;> cases c <;>
    simp_all [folge5c, leistungspflicht, ofBool, und, Verfeinert]

/-- Beispiele (alle Ausgänge): Ein Schreiben ‚Sie haben 10 000 Euro gewonnen‘ an einen bestimmten Verbraucher, vom Unternehmer, mit Eindruck: 10 000 Euro (1 000 000 Cent). Klare Ziehung: nichts. Sender verneint: nichts.
    Eindruck offen: offen. -/
theorem zusage_beispiele :
    let z : Zusendung :=
      { anBestimmtenVerbraucher := true, senderIstUnternehmer := .ja, eindruckGewonnen := .ja, ziehungVonVornhereinKlar := false,
        verknuepftMitWarenkauf := false, preisCent := 1000000 }
    folge5c z = .preisZuLeisten 1000000 ∧ folge5c { z with ziehungVonVornhereinKlar := true } = .keinePflicht ∧
    folge5c { z with senderIstUnternehmer := .nein } = .keinePflicht ∧ folge5c { z with eindruckGewonnen := .offen } = .offen ∧
    folge5c { z with verknuepftMitWarenkauf := true } = .preisZuLeisten 1000000 := by
  decide

end AustrianLawLean.KSchG.Gewinnzusagen
