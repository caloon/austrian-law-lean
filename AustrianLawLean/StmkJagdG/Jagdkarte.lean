import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.Grundlagen.Hoechstdauer

/-!
# Steiermärkisches Jagdgesetz 1986: Jagdkarte, Jägerprüfung, Jagdgastkarte und Verweigerung (§§ 37, 39, 41, 42)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 15. Dezember 2026. Steiermärkisches Jagdgesetz 1986
(Gesetzesnummer 20000850, Änderungen zuletzt LGBl. Nr. 61/2026). Dokumentnummern der Einzelbestimmungen (RIS, Liste vom 15. 12. 2026, mit
Beginn der geltenden Fassung): § 37 `LST40036278` (07.07.2026), § 39 `LST40034290` (14.05.2025), § 41 `LST40033388` (29.11.2024),
§ 42 `LST40033393` (16.12.2024).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 37 Abs 4 (Satz 1 und 2):** „Die erste Ausstellung einer Jagdkarte ist davon abhängig, dass die Bewerberin/der Bewerber vor
  der Bezirksverwaltungsbehörde eine Jägerprüfung mit Erfolg abgelegt hat. Von der Ablegung der Prüfung sind Personen befreit,
  die ein positives Jagdprüfungszeugnis eines anderen Bundeslandes oder die den Besitz einer gültigen Jagdkarte eines anderen
  Bundeslandes […] nachweisen […]“
* **§ 39 Abs 2 und 3 (Gast; Abs 2 Satz 1 und 2, Abs 3 nach „[…]“):** „Zur Legitimierung solcher Jagdgäste, welche nicht im Besitz einer steirischen Jagdkarte
  sind, werden eigene Jagdgastkarten ausgegeben. […] Jagdgastkarten, von welchen die für das Revier der Behörde gegenüber
  Verantwortlichen nur innerhalb der Jagdpachtperiode […] Gebrauch machen dürfen, gelten nur im Zusammenhang mit der gültigen
  Jagdkarte eines anderen Landes und für den Jagdgast nur während eines Zeitraumes von drei Tagen oder vier Wochen, ab dem
  Zeitpunkt der Ausfolgung an den Jagdgast gerechnet, und nur für das Jagdgebiet des Ausstellers.“
* **§ 41 Einleitung:** „Die Ausstellung einer Jagdkarte ist zu verweigern:“
* **§ 41 lit a:** „Unmündigen und mündigen Minderjährigen bis zum vollendeten 16. Lebensjahr;“
* **§ 41 lit b:** „Personen zwischen dem vollendeten 16. Lebensjahr und dem vollendeten 18. Lebensjahr, insofern nicht für sie
  von ihren gesetzlichen Vertretern […] darum angesucht wird und sofern nicht die Ausnahmegenehmigung für den Besitz von Waffen
  nach dem Waffengesetz vorliegt;“
* **§ 41 lit c:** „Personen, für die ein Sachwalter bestellt ist, sofern die Gründe für die Bestellung des Sachwalters für die
  Ausübung der Jagd von Bedeutung sind;“
* **§ 41 lit d und e (Auszug):** „Personen mit einer schweren psychischen Störung […], sofern in diesen Fällen das sichere Führen
  eines Jagdgewehres nicht gewährleistet ist;“ und „Personen, deren bisheriges Verhalten besorgen läßt, daß sie die
  Schußwaffe unvorsichtig führen oder die öffentliche Sicherheit gefährden;“
* **§ 41 lit f:** „Personen, die wegen eines Verbrechens unbedingt oder teilbedingt verurteilt worden sind, für die Dauer von 5
  Jahren, gerechnet von dem Tage, an welchem die Strafe verbüßt oder nachgesehen worden ist, und Personen, die wegen eines
  Verbrechens bedingt verurteilt worden sind, für die Dauer von 3 Jahren, gerechnet von dem Tage, an welchem das Urteil in
  Rechtskraft erwachsen ist;“
* **§ 41 lit g (Auszug):** Vergehen gegen fremdes Vermögen oder nach §§ 180 bis 183 StGB, unbedingt oder teilbedingt „für die
  Dauer von 2 Jahren“, bedingt „für die Dauer von einem Jahr“, jeweils wie bei lit f gerechnet.
* **§ 41 lit h (Auszug):** „[…] wegen Tierquälerei bestraft wurden oder die wiederholt wegen Übertretungen dieses Gesetzes […]
  bestraft wurden, für die Dauer bis zu 2 Jahren, bei neuerlicher Übertretung für die Dauer von 2 bis zu 5 Jahren;“
* **§ 41 lit i bis k (Auszug):** Waffenverbot „für die Dauer des Waffenverbotes“; fehlende Voraussetzungen nach § 37 (lit j);
  Ausschluss aus der Steirischen Landesjägerschaft „für die Dauer ihres Ausschlusses“ (lit k).
* **§ 41 Abs 2 (nach lit k):** „Außerdem kann die Ausstellung einer Jagdkarte an Personen verweigert werden, die schon einmal
  wegen Verstoß gegen die Jagdvorschriften mit Entzug der Jagdkarte oder Ausschluß aus der Steirischen Landesjägerschaft
  bestraft worden sind und deshalb keine Gewähr für eine ordnungsmäßige und weidgerechte Ausübung der Jagd bieten.“
* **§ 42 Satz 1:** „Die Jagdkarte ist ohne Rückstellung der hiefür erlegten Gebühr von der Behörde, in deren Amtsgebiet die
  Inhaberin/der Inhaber der Jagdkarte ihren/seinen Hauptwohnsitz hat, zu entziehen, wenn nach der Ausstellung bezüglich der
  Inhaberin/des Inhabers einer der Verweigerungsgründe des § 41 eintritt oder bekannt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte Steiermark“, Vwgh (15. 12. 2026); die jüngsten Treffer mit Bezug zu § 41 gelesen. Verwendet:
* **VwGH Ra 2021/03/0320** (Entscheidung 20. 1. 2022, Stammrechtssatz): § 41 Abs 1 lit h knüpft die Verweigerung
  an die wiederholte Bestrafung (ECLI:AT:VWGH:2022:RA2021030320.L01) wegen »sonstiger Übertretungen dieses Gesetzes«. Dafür reichen nach dem Rechtssatz schon
  Bestrafungen wegen zweier selbständig zu beurteilender Straftaten nach dem Steiermärkischen Jagdgesetz 1986; ob die Bestrafungen wegen desselben Deliktes oder wegen verschiedener
  Delikte erfolgen, zeitlich eng beieinander liegen oder in einem oder zwei Straferkenntnissen vorgenommen wurden, spielt keine Rolle.
  Das ist ein Rechtsprechungssatz (Auslegung von „wiederholt“). Das Modell führt die wiederholte Bestrafung als Tatsache
  `tierquaelereiOderWiederholtBestraft`; die Rechtsprechung entscheidet, wann sie vorliegt, nicht das Modell.

## Befunde

* **Feste Fristen (lit f, g) gelten nur, solange sie laufen (`fristlaeuft_nein`, `lit_g_nein`):** Die Tatbestände der lit f und g verweigern nur,
  solange die Frist läuft; die Fristen sind fest (fünf bzw. drei Jahre, zwei Jahre bzw. ein Jahr, nicht „bis zu“), das Modell rechnet sie aus der Zeit seit
  Verbüßung, Nachsicht oder Rechtskraft (`verbrechenFristMonate`, `vergehenFristMonate`).
* **Lit h: „bis zu 2 Jahren“ ist eine Obergrenze, keine Dauer (`lit_h_ohne_festsetzung_offen`, `lit_h_neuerlich`):** „Für die Dauer bis zu 2 Jahren, bei
  neuerlicher Übertretung für die Dauer von 2 bis zu 5 Jahren“: Wie lange die Verweigerung dauert, bemisst die Behörde. Das Modell nimmt die
  bemessene Dauer als Eingabe (`Lauf`): Ab der Obergrenze (zwei, bei neuerlicher Übertretung fünf Jahre) verweigert die Karte nie mehr, bei neuerlicher
  Übertretung im ersten und zweiten Jahr immer, dazwischen entscheidet die bemessene Dauer, und ohne sie ist die Antwort `offen`.
* **Unter 16 nie, 16 bis 18 nur mit Zustimmung und Ausnahmebewilligung oder nach einer von zwei Lesarten (`unter_sechzehn_nein`, `grenze_sechzehn`, `lit_b_lesarten_offen`, `grenze_achtzehn`):**
  „Insofern nicht … angesucht wird und sofern nicht die Ausnahmegenehmigung … vorliegt“ kann alternativ (eine genügt) oder kumulativ (beide nötig)
  gelesen werden. Das Modell wählt keine: Hat eine Person nur eine der beiden, ist die Antwort `offen`; hat sie beide, `ja`; keine, `nein`
  (`altersgrundAlternativ`, `altersgrundKumulativ`, verbunden mit `zusammen`). Die Grenzen 15/16 und 17/18 sind je ein Satz.
* **Feststehender Grund schlägt offene Wertung (`verbrechen_schlaegt_offen`):** Eine feststehende Tatsache nach lit f verweigert,
  auch wenn die Gesundheit (lit d) offen ist.
* **Ermessen ist kein zwingender Grund (`ermessen_offen`):** Die Verweigerung nach Abs 2 („kann“) bleibt eine Wertung und verweigert
  nicht von selbst.
* **Gast: drei Tage oder vier Wochen, nur mit Jagdkarte eines anderen Landes (`gast_geltung_drei_tage`, `gast_geltung_vier_wochen`, `gast_ohne_jagdkarte_nein`):** Zwei
  Geltungsarten (`Geltung`), kein Mindestalter im Gesetz; ob die Karte noch gilt, hängt an den vollendeten Tagen seit der Ausfolgung (`gastGilt`).

**Annahmen:** Tatsachen (Alter, Zustimmung, Ausnahmebewilligung, Sachwalterbestellung, Verurteilungen, Fristen, Waffenverbot, Ausschluss) sind Pflichtfelder.
Die Wertungen (lit c: Bedeutung der Gründe, lit d, e, Abs 2) entscheidet der Aufrufer. Die Frist der lit h ist ein Lauf (vollendete Monate seit
Rechtskraft der letzten Bestrafung und, wenn bekannt, die bemessene Dauer; eine bemessene Dauer außerhalb der Spanne zählt als Untergrenze
oder Obergrenze); die Fristen der lit f und g sind feste Dauern, die das Modell aus den vollendeten Monaten seit Fristbeginn rechnet (Beginn: Sache des Aufrufers). „Bis zum vollendeten 16. Lebensjahr“ (lit a) liest das Modell als
die Lesart, dass vor Vollendung des 16. Lebensjahres verweigert wird, weil lit b mit „zwischen dem vollendeten 16. Lebensjahr“ beginnt (Lesart, ohne Rechtsprechung abgefragt).
Die Entziehung nach § 42 folgt den Verweigerungsgründen des § 41 Abs 1; ob das Ermessen nach Abs 2 dazugehört, ist offen (zwei Lesarten, `entziehen`).

## Nicht modelliert

* Die Dauer der Verweigerung bei lit i (Dauer des Waffenverbotes) und lit k (Dauer des Ausschlusses) ist das Bestehen des Verbots bzw. Ausschlusses selbst; die
  der Beginn der Fristen der lit f und g (die Frage, ob eine Strafe „verbüßt oder nachgesehen“ ist) ist Tatsache des Aufrufers; die Verwaltungsverfahren (§ 42 Satz 2 bis § 46).
* § 41 Abs 2 Satz 2 (gleichartige Maßnahmen in einem anderen Bundesland): Ob der Entzug oder Ausschluss nach Abs 2 vorliegt, gibt der Aufrufer
  mit der Wertung `ermessen` ein.
* § 37 Abs 1 bis 3 (Antrag, Register, Abfragen), Abs 5 (Verordnung zur Jägerprüfung), Abs 6 und 7 (Eigenschaften der Karte),
  § 40 bis § 40a (digitale Jagdkarte, Verlust).
* § 39 Abs 1 (ermäßigte Jagdkarte für Jagdschutzorgane) und Abs 4 (Eintragungen in die Gastkarte).
* Die Befreiung von der Jägerprüfung im Einzelnen (Teil „Ausnahmen“ in § 37 Abs 4), die Jagdgastkarte im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 39, 41, 42 Steiermärkisches Jagdgesetz 1986: Jägerprüfung, Verweigerung nach lit a bis k (lit b in zwei Lesarten, lit h bis zu 2 bzw. 5 Jahre, von der Behörde bemessen), Gastkarte drei Tage oder vier Wochen; VwGH Ra 2021/03/0320 | `grenze_sechzehn`, `lit_b_lesarten_offen`, `grenze_achtzehn`, `fristlaeuft_nein`, `lit_h_ohne_festsetzung_offen`, `verbrechen_schlaegt_offen`, `ermessen_offen`, `gast_geltung_drei_tage`

namespace AustrianLawLean.StmkJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Hoechstdauer
open AustrianLawLean.Grundlagen.Lesarten (zusammen)

/-- § 41 lit a: Vor Vollendung des 16. Lebensjahres ist die Karte stets zu verweigern (Grenze der Altersregel). -/
def grenzeUnter : Nat := 16

/-- § 41 lit b: Ende des Bereichs mit Zustimmungsregel (vollendetes 18. Lebensjahr). -/
def grenzeZustimmung : Nat := 18

/-- § 41 lit h, erster Teil: Spanne der Verweigerung ohne neuerliche Übertretung („für die Dauer bis zu 2 Jahren“; eine Untergrenze nennt das Gesetz nicht). -/
def spanneLitH : Spanne := Spanne.jahre 0 2

/-- § 41 lit h, zweiter Teil: Spanne der Verweigerung bei neuerlicher Übertretung („für die Dauer von 2 bis zu 5 Jahren“). -/
def spanneLitHNeuerlich : Spanne := Spanne.jahre 2 5

/-- § 41 lit f und g: Eine Verurteilung mit der Zeit seit dem Fristbeginn. -/
structure Verurteilung where
  /-- `true`: nur bedingt verurteilt (Frist ab Rechtskraft des Urteils); `false`: unbedingt oder teilbedingt (Frist ab dem Tag, an dem die Strafe
      verbüßt oder nachgesehen worden ist). -/
  bedingt : Bool
  /-- Vollendete Monate seit dem Fristbeginn (bei `bedingt` seit Rechtskraft, sonst seit Verbüßung oder Nachsicht). -/
  vergangeneMonate : Nat
  deriving Repr, DecidableEq

/-- § 41 lit f: Die Frist nach einem Verbrechen in Monaten: fünf Jahre (unbedingt oder teilbedingt), drei Jahre (bedingt). -/
def verbrechenFristMonate (v : Verurteilung) : Nat := if v.bedingt then 36 else 60

/-- § 41 lit g: Die Frist nach einem Vergehen in Monaten: zwei Jahre (unbedingt oder teilbedingt), ein Jahr (bedingt). -/
def vergehenFristMonate (v : Verurteilung) : Nat := if v.bedingt then 12 else 24

/-- § 41 lit f und g: Die Verweigerung wegen einer Verurteilung läuft noch, wenn weniger als die Frist vergangen ist (`none`: keine solche Verurteilung). -/
def fristLaeuft (frist : Verurteilung → Nat) : Option Verurteilung → Bool
  | none => false
  | some v => v.vergangeneMonate < frist v

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 37 Abs 4: Jägerprüfung bestanden oder Befreiung nachgewiesen. -/
  pruefungOderBefreit : Bool
  /-- § 41 lit b: der gesetzliche Vertreter (oder die Schulleitung usw.) hat die Ausstellung angesucht. -/
  zustimmungVertreter : Bool
  /-- § 41 lit b: Ausnahmegenehmigung für den Besitz von Waffen nach dem Waffengesetz liegt vor. -/
  waffenAusnahme : Bool
  /-- § 41 lit c: Für die Person ist ein Sachwalter bestellt (Tatsache). -/
  sachwalterBestellt : Bool
  /-- § 41 lit c: Die Gründe für die Bestellung des Sachwalters sind für die Ausübung der Jagd von Bedeutung (Wertung, nur bedeutsam,
      wenn ein Sachwalter bestellt ist). -/
  sachwalterBedeutsam : Wertung
  /-- § 41 lit d: schwere psychische Störung oder Krankheit, sodass das sichere Führen nicht gewährleistet ist (Wertung). -/
  gesundheitGefaehrdet : Wertung
  /-- § 41 lit e: bisheriges Verhalten lässt besorgen, dass die Schusswaffe unvorsichtig geführt oder die öffentliche Sicherheit
      gefährdet wird (Wertung). -/
  verhaltenGefahr : Wertung
  /-- § 41 lit f: `none`, wenn nicht wegen eines Verbrechens verurteilt; sonst die Verurteilung (unbedingt, teilbedingt oder bedingt) mit der Zeit seit
      Verbüßung oder Nachsicht bzw. seit Rechtskraft. Die Frist (fünf bzw. drei Jahre) rechnet das Modell (`verbrechenFristMonate`). -/
  verbrechen : Option Verurteilung
  /-- § 41 lit g: `none`, wenn nicht wegen eines Vergehens gegen fremdes Vermögen oder nach §§ 180 bis 183 StGB verurteilt; sonst die Verurteilung mit der Zeit
      seit Fristbeginn. Die Frist (zwei bzw. ein Jahr) rechnet das Modell (`vergehenFristMonate`). -/
  vermoegensvergehen : Option Verurteilung
  /-- § 41 lit h: `none`, wenn weder wegen Tierquälerei bestraft noch wiederholt wegen Übertretungen dieses Gesetzes, einer hiezu erlassenen Verordnung
      oder einer zum Schutze von Tierarten erlassenen Vorschrift bestraft wurde; sonst der Lauf der Verweigerung (bis zu zwei Jahre, bei
      neuerlicher Übertretung zwei bis zu fünf Jahre): vollendete Monate seit Rechtskraft der letzten Bestrafung und die bemessene Dauer, falls bekannt. -/
  tierquaelereiOderWiederholtBestraft : Option Lauf
  /-- § 41 lit h: Es handelt sich um eine neuerliche Übertretung (Tatsache; dann gilt die Spanne zwei bis zu fünf Jahre). -/
  neuerlicheUebertretung : Bool
  /-- § 41 lit i: Waffenverbot besteht. -/
  waffenverbot : Bool
  /-- § 41 lit j: eine der in § 37 geforderten Voraussetzungen fehlt. -/
  voraussetzungFehlt : Bool
  /-- § 41 lit k: Ausschluss aus der Steirischen Landesjägerschaft durch den Disziplinarrat (für die Dauer des Ausschlusses). -/
  landesjaegerschaftAusgeschlossen : Bool
  /-- § 41 Abs 2: „kann verweigert werden“ wegen früherem Entzug oder Ausschluss (Wertung, Ermessen). -/
  ermessen : Wertung
  deriving Repr

/-- § 41 lit a und b, Lesart „alternativ“: Unter 16 nie (auch mit Zustimmung); von 16 bis 18 verweigert nur, wer weder Zustimmung noch
    Waffen-Ausnahme hat (eine der beiden genügt: „insofern nicht … und sofern nicht …“ als Alternativen). -/
def altersgrundAlternativ (b : Bewerber) : Bool :=
  b.lebensjahre < grenzeUnter
    || (grenzeUnter ≤ b.lebensjahre && b.lebensjahre < grenzeZustimmung
        && !(b.zustimmungVertreter || b.waffenAusnahme))

/-- § 41 lit a und b, Lesart „kumulativ“: Unter 16 nie; von 16 bis 18 verweigert, wer nicht beides hat (Zustimmung und Waffen-Ausnahme). -/
def altersgrundKumulativ (b : Bewerber) : Bool :=
  b.lebensjahre < grenzeUnter
    || (grenzeUnter ≤ b.lebensjahre && b.lebensjahre < grenzeZustimmung
        && !(b.zustimmungVertreter && b.waffenAusnahme))

/-- § 41 lit a und b: Der Altersgrund. Die beiden Lesarten von lit b („und sofern nicht“) sind verbunden (`zusammen`): Gehen sie gleich aus,
    ist das das Ergebnis, sonst `offen`. -/
def altersgrund (b : Bewerber) : Wertung :=
  zusammen (ofBool (altersgrundAlternativ b)) (ofBool (altersgrundKumulativ b))

/-- § 41 lit h: Die Spanne der Verweigerung (bis zu 2 Jahre, bei neuerlicher Übertretung 2 bis zu 5 Jahre). -/
def spanneH (b : Bewerber) : Spanne := if b.neuerlicheUebertretung then spanneLitHNeuerlich else spanneLitH

/-- § 41 lit f bis h: Verurteilung und Frist laufen noch (lit f, g: feste Frist, die das Modell rechnet; lit h: Dauer bis zur Obergrenze). -/
def strafGrund (b : Bewerber) : Wertung :=
  oder (ofBool (fristLaeuft verbrechenFristMonate b.verbrechen || fristLaeuft vergehenFristMonate b.vermoegensvergehen))
    ((spanneH b).wirktBei b.tierquaelereiOderWiederholtBestraft)

/-- § 41 lit c: Ein Sachwalter ist bestellt, und die Gründe sind für die Jagd von Bedeutung. Ohne Bestellung steht `nein` fest. -/
def sachwalterGrund (b : Bewerber) : Wertung := und (ofBool b.sachwalterBestellt) b.sachwalterBedeutsam

/-- § 41 Abs 1: Die zwingenden Verweigerungsgründe (ohne das Ermessen nach Abs 2). Feststehende Gründe (Alter, Strafe, Waffenverbot,
    Voraussetzung, Ausschluss) gehen vor; die Wertungen (lit c, d, e) bleiben offen, wenn niemand sie entscheidet. -/
def verweigertAbs1 (b : Bewerber) : Wertung :=
  oder (altersgrund b)
    (oder (strafGrund b)
      (oder (ofBool (b.waffenverbot || b.voraussetzungFehlt || b.landesjaegerschaftAusgeschlossen))
        (oder (sachwalterGrund b) (oder b.gesundheitGefaehrdet b.verhaltenGefahr))))

/-- § 41: Die Verweigerung, Abs 1 und das Ermessen nach Abs 2 („kann“; Wertung `ermessen`). -/
def verweigert (b : Bewerber) : Wertung := oder (verweigertAbs1 b) b.ermessen

/-- § 37 Abs 4 und § 41: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. -/
def ausstellbar (b : Bewerber) : Wertung := und (ofBool b.pruefungOderBefreit) (nicht (verweigert b))

/-- § 42 Satz 1: Die Entziehung ist zwingend, wenn „einer der Verweigerungsgründe des § 41 eintritt oder bekannt wird“. Ob die Kann-Bestimmung des
    § 41 Abs 2 dazu zählt, sagt der Text nicht: Lesart 1 schließt sie aus (nur Abs 1), Lesart 2 nimmt sie auf (`verweigert`). Beide sind
    verbunden (`zusammen`): Gehen sie verschieden aus, ist die Antwort `offen`. -/
def entziehen (b : Bewerber) : Wertung := zusammen (verweigertAbs1 b) (verweigert b)

/-- Musterperson: erwachsen, Prüfung bestanden, kein Grund; Wertungen auf `nein` bzw. wie angegeben. -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  pruefungOderBefreit := true
  zustimmungVertreter := false
  waffenAusnahme := false
  sachwalterBestellt := false
  sachwalterBedeutsam := nein
  gesundheitGefaehrdet := nein
  verhaltenGefahr := nein
  verbrechen := none
  vermoegensvergehen := none
  tierquaelereiOderWiederholtBestraft := none
  neuerlicheUebertretung := false
  waffenverbot := false
  voraussetzungFehlt := false
  landesjaegerschaftAusgeschlossen := false
  ermessen := nein

/-- § 41 lit a: Unter 16 ohne jede weitere Tatsache verweigert; eine Zustimmung hilft nicht. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : ausstellbar b = nein := by
  have h16 : b.lebensjahre < grenzeUnter := by unfold grenzeUnter; omega
  have ha : altersgrund b = ja := by
    unfold altersgrund altersgrundAlternativ altersgrundKumulativ
    simp [h16, ofBool, zusammen]
  have h1 : verweigertAbs1 b = ja := by unfold verweigertAbs1; simp [ha, oder]
  have hv : verweigert b = ja := by unfold verweigert; rw [h1]; rfl
  unfold ausstellbar
  rw [hv]
  cases b.pruefungOderBefreit <;> rfl

/-- § 41 lit a und b an den Grenzen: 15 Jahre nein; 16 Jahre ohne Zustimmung und Ausnahme ebenfalls nein; mit beiden ja. -/
theorem grenze_sechzehn :
    ausstellbar (beispiel 15) = nein ∧
    ausstellbar (beispiel 16) = nein ∧
    ausstellbar { beispiel 16 with zustimmungVertreter := true, waffenAusnahme := true } = ja := by
  decide

/-- § 41 lit b: „Insofern nicht … und sofern nicht …“ lässt zwei Lesarten zu (alternativ: eine genügt; kumulativ: beide nötig). Hat eine
    17-Jährige nur die Zustimmung oder nur die Waffen-Ausnahme, ist die Antwort `offen`, nicht `ja`. -/
theorem lit_b_lesarten_offen :
    ausstellbar { beispiel 17 with waffenAusnahme := true } = offen ∧
    ausstellbar { beispiel 17 with zustimmungVertreter := true } = offen := by
  decide

/-- § 41 lit b: Die Altersgrenze 18 endet den Bereich der Zustimmungsregel (17 Jahre nein, 18 Jahre ja). -/
theorem grenze_achtzehn :
    ausstellbar (beispiel 17) = nein ∧ ausstellbar (beispiel 18) = ja := by
  decide

/-- § 41 lit f: Ein Verbrechen, dessen Frist noch läuft (unbedingt, 24 Monate seit Verbüßung), verweigert; die offene Gesundheit (lit d) ändert nichts. -/
theorem verbrechen_schlaegt_offen :
    ausstellbar { beispiel 30 with verbrechen := some ⟨false, 24⟩, gesundheitGefaehrdet := offen } = nein := by
  decide

/-- § 41 lit f: Die Frist beträgt fünf Jahre (60 Monate) nach unbedingter oder teilbedingter, drei Jahre (36 Monate) nach bedingter Strafe: Nach 59
    bzw. 35 Monaten verweigert die Karte, nach 60 bzw. 36 nicht mehr. -/
theorem fristlaeuft_nein :
    ausstellbar { beispiel 30 with verbrechen := some ⟨false, 59⟩ } = nein ∧
    ausstellbar { beispiel 30 with verbrechen := some ⟨false, 60⟩ } = ja ∧
    ausstellbar { beispiel 30 with verbrechen := some ⟨true, 35⟩ } = nein ∧
    ausstellbar { beispiel 30 with verbrechen := some ⟨true, 36⟩ } = ja := by
  decide

/-- § 41 lit g: Die Frist beträgt zwei Jahre (24 Monate) nach unbedingter oder teilbedingter, ein Jahr (12 Monate) nach bedingter Strafe: Nach 23
    bzw. 11 Monaten verweigert die Karte, nach 24 bzw. 12 nicht mehr. -/
theorem lit_g_nein :
    ausstellbar { beispiel 30 with vermoegensvergehen := some ⟨false, 23⟩ } = nein ∧
    ausstellbar { beispiel 30 with vermoegensvergehen := some ⟨false, 24⟩ } = ja ∧
    ausstellbar { beispiel 30 with vermoegensvergehen := some ⟨true, 11⟩ } = nein ∧
    ausstellbar { beispiel 30 with vermoegensvergehen := some ⟨true, 12⟩ } = ja := by
  decide

/-- § 41 lit h: „Bis zu 2 Jahren“ ist eine Obergrenze. Ohne bemessene Dauer ist die Antwort im zweiten Jahr `offen` (im ersten und zweiten
    Jahr ohne neuerliche Übertretung, nach 20 Monaten), nach zwei Jahren (24 Monate) verweigert die Karte nicht mehr; mit bemessener Dauer
    (18 Monate) entscheidet diese. -/
theorem lit_h_ohne_festsetzung_offen :
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 20) } = offen ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 24) } = ja ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.mit 12 18) } = nein ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.mit 18 18) } = ja := by
  decide

/-- § 41 lit h: Ohne neuerliche Übertretung gibt das Gesetz keine Untergrenze: Schon nach 6 Monaten ohne bemessene Dauer ist die Antwort `offen`,
    nicht `nein`; bei neuerlicher Übertretung ist sie bis zur Obergrenze offen (59 Monate) und danach `ja` (60 Monate). -/
theorem lit_h_ohne_untergrenze :
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 6) } = offen ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 59), neuerlicheUebertretung := true } = offen := by
  decide

/-- § 41 lit h: Bei neuerlicher Übertretung gilt „2 bis zu 5 Jahre“: In den ersten zwei Jahren verweigert die Karte immer, danach
    entscheidet die bemessene Dauer, ohne sie ist es `offen`, ab fünf Jahren (60 Monate) nicht mehr. -/
theorem lit_h_neuerlich :
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 20), neuerlicheUebertretung := true } = nein ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 30), neuerlicheUebertretung := true } = offen ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.mit 30 36), neuerlicheUebertretung := true } = nein ∧
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.ohne 60), neuerlicheUebertretung := true } = ja := by
  decide

/-- § 41 lit h: Die Verweigerung wirkt ohne neuerliche Übertretung höchstens zwei, mit neuerlicher Übertretung höchstens fünf Jahre, wie auch die Behörde
    die Dauer bemisst (jeder Lauf). -/
theorem lit_h_hoechstens (b : Bewerber) (l : Lauf) (h : (spanneH b).wirkt l = ja) :
    l.vergangen < 24 ∨ (b.neuerlicheUebertretung = true ∧ l.vergangen < 60) := by
  have := ja_nur_vor_obergrenze (spanneH b) l h
  unfold spanneH at this
  cases hb : b.neuerlicheUebertretung <;> simp [hb, spanneLitH, spanneLitHNeuerlich, Spanne.jahre] at this ⊢ <;> omega

/-- § 41 lit h: Ein Verweigerungsgrund der lit h schlägt die offene Gesundheit (lit d), solange die bemessene Dauer läuft. -/
theorem lit_h_schlaegt_offen :
    ausstellbar { beispiel 30 with tierquaelereiOderWiederholtBestraft := some (Lauf.mit 12 18), gesundheitGefaehrdet := offen } = nein := by
  decide

/-- § 41 lit c: Ist kein Sachwalter bestellt, steht `nein` fest, auch wenn die Bedeutung der Gründe offen oder bejaht ist; ist einer bestellt, entscheidet
    die Bedeutung. -/
theorem lit_c_sachwalter :
    ausstellbar { beispiel 30 with sachwalterBestellt := false, sachwalterBedeutsam := ja } = ja ∧
    ausstellbar { beispiel 30 with sachwalterBestellt := false, sachwalterBedeutsam := offen } = ja ∧
    ausstellbar { beispiel 30 with sachwalterBestellt := true, sachwalterBedeutsam := ja } = nein ∧
    ausstellbar { beispiel 30 with sachwalterBestellt := true, sachwalterBedeutsam := offen } = offen := by
  decide

/-- § 41 lit d und e: Jede der beiden Wertungen genügt für sich (bejaht: `nein`). -/
theorem lit_d_e_je_fuer_sich :
    ausstellbar { beispiel 30 with gesundheitGefaehrdet := ja } = nein ∧
    ausstellbar { beispiel 30 with verhaltenGefahr := ja } = nein := by
  decide

/-- § 41 Abs 2: Das Ermessen ist kein zwingender Grund; bei offenem Ermessen bleibt die Karte offen. -/
theorem ermessen_offen : ausstellbar { beispiel 30 with ermessen := offen } = offen := by
  decide

/-- § 37 Abs 4: Ohne bestandene Prüfung und ohne Befreiung scheidet die erste Ausstellung aus. -/
theorem ohne_pruefung_nein : ausstellbar { beispiel 30 with pruefungOderBefreit := false } = nein := by
  decide

/-- § 41 lit i: Ein Waffenverbot verweigert, auch wenn die Wertungen offen sind. -/
theorem waffenverbot_schlaegt_offen :
    ausstellbar { beispiel 30 with waffenverbot := true, gesundheitGefaehrdet := offen } = nein := by
  decide

/-- § 41 lit j und k: Das Fehlen einer Voraussetzung nach § 37 und der Ausschluss aus der Landesjägerschaft verweigern, auch wenn die Wertungen offen sind. -/
theorem lit_j_k_nein :
    ausstellbar { beispiel 30 with voraussetzungFehlt := true, gesundheitGefaehrdet := offen } = nein ∧
    ausstellbar { beispiel 30 with landesjaegerschaftAusgeschlossen := true, gesundheitGefaehrdet := offen } = nein := by
  decide

/-- § 42 Satz 1: Ohne Ermessen (Abs 2 verneint) folgt die Entziehung denselben Tatbeständen wie die Verweigerung. -/
theorem entziehen_wie_verweigern (b : Bewerber) (h : b.ermessen = nein) : entziehen b = verweigert b := by
  have hv : verweigert b = verweigertAbs1 b := by
    unfold verweigert
    rw [h]
    cases verweigertAbs1 b <;> rfl
  unfold entziehen
  rw [hv]
  cases verweigertAbs1 b <;> rfl

/-- § 42 Satz 1: Bejaht das Ermessen nach § 41 Abs 2 (und liegt kein Grund nach Abs 1 vor), ist die Entziehung `offen`, nicht `ja`: Ob Abs 2
    ein „Verweigerungsgrund“ im Sinn des § 42 ist, sagt der Text nicht. Ein Grund nach Abs 1 entzieht in jedem Fall. -/
theorem entziehen_ermessen_offen :
    entziehen { beispiel 30 with ermessen := ja } = offen ∧
    entziehen { beispiel 30 with ermessen := ja, waffenverbot := true } = ja ∧
    entziehen (beispiel 30) = nein := by
  decide

/-! ## Jagdgastkarte (§ 39 Abs 2 und 3) -/

/-- § 39 Abs 3: Geltungsarten der Jagdgastkarte. -/
inductive Geltung where
  /-- Drei Tage ab Ausfolgung. -/
  | dreiTage
  /-- Vier Wochen ab Ausfolgung. -/
  | vierWochen
  deriving DecidableEq, Repr

/-- Anzahl der Tage der Geltung. -/
def Geltung.tage : Geltung → Nat
  | .dreiTage => 3
  | .vierWochen => 28

/-- § 39 Abs 3: Gilt die Jagdgastkarte? Sie gilt nur zusammen mit der gültigen Jagdkarte eines anderen Landes und nur während der Geltung ab
    Ausfolgung (Eingabe: vollendete Tage seit der Ausfolgung an den Jagdgast). Jagdpachtperiode und Jagdgebiet des Ausstellers prüft das Modell
    nicht, `true` heißt daher nur, dass die Bindung an die Jagdkarte und die Dauer erfüllt sind. -/
def gastGilt (jagdkarteAnderesLand : Bool) (g : Geltung) (vergangeneTage : Nat) : Bool :=
  jagdkarteAnderesLand && vergangeneTage < g.tage

/-- § 39 Abs 3: Ohne Jagdkarte eines anderen Landes gilt die Gastkarte nicht, gleich wie lange sie schon ausgefolgt ist. -/
theorem gast_ohne_jagdkarte_nein (g : Geltung) (tage : Nat) : gastGilt false g tage = false := by
  simp [gastGilt]

/-- § 39 Abs 3: Die Geltung „drei Tage“ gilt nach zwei vollendeten Tagen noch, nach drei nicht mehr. -/
theorem gast_geltung_drei_tage :
    gastGilt true .dreiTage 2 = true ∧ gastGilt true .dreiTage 3 = false := by
  decide

/-- § 39 Abs 3: Die Geltung „vier Wochen“ gilt nach 27 vollendeten Tagen noch, nach 28 nicht mehr. -/
theorem gast_geltung_vier_wochen :
    gastGilt true .vierWochen 27 = true ∧ gastGilt true .vierWochen 28 = false := by
  decide

end AustrianLawLean.StmkJagdG.Jagdkarte
