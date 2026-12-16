import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.LetzterWilleVoraussetzungen

/-!
# Verweisende und gemeinschaftliche letztwillige Verfügungen (§§ 585, 586 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), Erbrecht: § 585 (`NOR40173036`, „Verweisende Verfügung“), § 586 (`NOR40173037`, „Gemeinschaftliche letztwillige Verfügungen“). Die Gültigkeitserfordernisse einer Verfügung stehen in `ABGB.LetzterWilleVoraussetzungen`, die Formen in `ABGB.TestamentForm`, der Widerruf in `ABGB.TestamentWiderruf`, der Erbvertrag (§ 602) in `ABGB.Erbvertrag`.

Zitate:
* **§ 585 ABGB:** „Eine Verfügung des Verstorbenen durch Verweis auf einen Zettel oder auf eine andere Urkunde ist nur wirksam, wenn eine solche Urkunde alle Gültigkeitserfordernisse einer letztwilligen Verfügung erfüllt. Sonst können derartige schriftliche Bemerkungen des Verstorbenen nur zur Auslegung seines Willens herangezogen werden.“
* **§ 586 Abs 1 ABGB:** „In der Regel gilt ein und dieselbe schriftliche letztwillige Verfügung nur für einen Verstorbenen.“
* **§ 586 Abs 2 ABGB:** „Allerdings können Ehegatten oder eingetragene Partner in einem Testament einander gegenseitig oder andere Personen als Erben einsetzen. Ein solches Testament ist widerruflich. Aus dem Widerruf der gegenseitigen Erbeinsetzung durch einen Teil kann auf den Widerruf dieser Erbeinsetzung durch den anderen geschlossen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 585 (56 Treffer) und § 586 (26 Treffer): je die ersten zehn gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. **Befund zum Rechtssatz-Index:** Alle zwanzig gelesenen Rechtssätze zu § 585 und § 586 betreffen, soweit ihr Text es erkennen lässt, das bis 2016 geltende mündliche Testament mit drei Zeugen (Zeugen, eidliche Bekräftigung, Zurückweisung der Erbserklärung) und nicht den Inhalt der heutigen Paragraphen (Verweis auf eine Urkunde, gemeinschaftliche Verfügung). Nur drei Rechtssätze kennzeichnen das ausdrücklich („ABGB aF §584“, „ABGB aF §585“, „ABGB aF §586“); die übrigen tragen die Normangabe ohne diese Kennzeichnung. Das Modell zieht sie darum nicht als Beleg für den heutigen Wortlaut heran.
* **§ 585, OGH RS0128897** (`ECLI:AT:OGH0002:2013:RS0128897`, 2Ob251/12v, 4Ob110/14a, 2014; kennzeichnet „ABGB aF §585“ und „ABGB aF §586“): zum Zeugnis über eine unbestimmte Erbeinsetzung beim mündlichen Testament; **RS0128895** und **RS0128896** (`ECLI:AT:OGH0002:2013:RS0128895`, `ECLI:AT:OGH0002:2013:RS0128896`, 2Ob251/12v): dasselbe. Nicht modelliert (altes Recht).
* **§ 585, OGH RS0012497** (`ECLI:AT:OGH0002:1936:RS0012497`, zahlreiche Entscheidungen, zuletzt 2013): »Zur Gültigkeit eines mündlichen Testamentes ist erforderlich, dass der Erblasser die Absicht hat, vor den anwesenden Zeugen seinen letzten Willen zum Ausdruck zu bringen.« Dazu **RS0012493** (`ECLI:AT:OGH0002:1949:RS0012493`, zuletzt 2022): »Ein mangels der vorgeschriebenen Form ungültiges Testament kann als mündliches Testament aufrecht erhalten werden, wenn dem für dieses geltenden Formerfordernis genügt ist.« Nicht modelliert; ob das für das Nottestament nach § 584 (`ABGB.TestamentForm`) gilt, steht nicht in diesen Rechtssätzen.
* **§ 586, OGH RS0007607** (`ECLI:AT:OGH0002:1950:RS0007607`, 11 Entscheidungen, zuletzt 2014): »Die Bestimmung des § 586 ABGB ist keine Beweisregel, sondern eine Formvorschrift; sie bildet einen zum rechtlichen Bestand der letztwilligen Erklärung erforderlichen Solennitätsakt.« Sie betrifft die eidliche Bekräftigung des mündlichen Testaments durch die Zeugen (altes Recht, nach dem Inhalt des Rechtssatzes), nicht die gemeinschaftliche Verfügung des heutigen § 586. Nicht modelliert.
* **§ 585 und § 586, OGH RS0105494, RS0007987, RS0007942, RS0116240, RS0012499, RS0008022, RS0006505, RS0012487:** gelesen (Zurückweisung der Erbserklärung bei mündlichem Testament, Beweis, Rechtsweg); nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**

* **§ 586 „In der Regel“:** Der Wortlaut von Abs 1 lässt offen, ob es außer Abs 2 weitere Ausnahmen gibt. Das Modell kennt nur die Ausnahme des Abs 2 und führt andere Personen (auch Verlobte) im Regelfall des Abs 1; es sagt nicht, dass ein gemeinsames Testament anderer Personen verboten oder ungültig ist (die Regel gilt nur für einen Verstorbenen, mehr nicht).
* **§ 586 Abs 1 „schriftliche“:** Die Regel nennt die schriftliche letztwillige Verfügung; das Modell prüft die Schriftform nicht und gibt für mündliche Verfügungen keine Aussage.
* **§ 586 Abs 2 Satz 1 „als Erben einsetzen“:** Der Wortlaut nennt nur die Erbeinsetzung (gegenseitig oder andere Personen); ob auch ein Vermächtnis in einem gemeinsamen Testament zugelassen ist, sagt er nicht, und das Modell prüft es nicht.
* **§ 586 Abs 1 „für einen Verstorbenen“:** Der Wortlaut sagt nicht, für welchen der beiden Verfassenden eine gemeinsame Urkunde von Personen außerhalb des Abs 2 gilt. Das Modell gibt dann nur den Regelfall an (`geltung586`).
* **§ 586 Abs 2 „Ein solches Testament ist widerruflich“:** Der Wortlaut sagt nicht, ob der Widerruf von der Zustimmung des anderen abhängt oder wie er erklärt wird (Form des Widerrufs: `ABGB.TestamentWiderruf`). Das Modell führt nur die Widerruflichkeit.
* **§ 586 Abs 2 Satz 3 „kann geschlossen werden“:** Der Wortlaut lässt offen, ob der Schluss auf den Widerruf durch den anderen eine Auslegungsregel mit Vermutungswirkung oder nur eine Möglichkeit ist. Das Modell führt den Schluss als Wertung (Eingabe), nicht als Vermutung (`schlussWiderruf586`). Satz 3 knüpft an das Testament nach Satz 1 an; das Modell gibt nur für Ehegatten und eingetragene Partner eine Aussage.
* **§ 585 „alle Gültigkeitserfordernisse“:** Der Wortlaut sagt nicht, ob dazu auch die Testierfähigkeit des Verstorbenen bei Errichtung der Urkunde gehört oder nur die Form; das Modell führt die Gültigkeit der Urkunde als Ganzes (`ABGB.LetzterWilleVoraussetzungen`).

## Befunde

* **§ 585: Eine Verfügung durch Verweis auf einen Zettel oder eine andere Urkunde ist nur wirksam, wenn die Urkunde selbst alle Gültigkeitserfordernisse erfüllt; sonst bleibt nur die Auslegung des Willens (`verweis_wirksam_gdw`, `formungueltige_urkunde_nur_auslegung`, `verweis_offen`).**
* **§ 586 Abs 2: Ein gemeinsames Testament in einer Urkunde ist für Ehegatten und eingetragene Partner ausdrücklich vorgesehen und widerruflich; für Verlobte und andere Personen bleibt es beim Regelfall des Abs 1, ohne dass das Modell es für sie ausschließt (`abs2_vorgesehen_gdw`, `verlobte_im_regelfall`, `geltung_beispiele`).**
* **§ 586 Abs 2 Satz 3: Satz 3 spricht vom Widerruf einer gegenseitigen Erbeinsetzung im Testament von Ehegatten oder eingetragenen Partnern; sonst trifft Satz 3 keine Aussage; ob der Schluss gerechtfertigt ist, ist Wertung (`schluss_nur_bei_gegenseitiger_einsetzung`, `schluss_nur_im_testament_nach_abs2`, `schluss_folgt_wertung`).**
* **§ 586 gegen § 602: Der Kreis des Abs 2 (Ehegatten, eingetragene Partner) ist enger als der des Erbvertrags nach § 602 (zusätzlich Verlobte; `ABGB.Erbvertrag`); für ein gemeinsames Testament zweier Verlobter sieht § 586 Abs 2 nichts vor (`verlobte_im_regelfall`).**

**Annahmen:** (1) Die Beziehung der Verfassenden, ob eine Erbeinsetzung gegenseitig ist, ob ein Teil sie widerrufen hat, und ob die Urkunde ihrerseits gültig ist, sind Tatsachen und Eingaben ohne Voreinstellung. (2) Die Gültigkeit der Urkunde ist eine Wertung (`ja`, `nein`, `offen`), aus `ABGB.LetzterWilleVoraussetzungen`; ob der Schluss auf den Widerruf des anderen gerechtfertigt ist, ist ebenfalls eine Wertung. (3) Der Ausgang `none` heißt: Die Vorschrift trifft keine Aussage oder der Fall ist offen.

## Nicht modelliert

* § 585: Auslegung der schriftlichen Bemerkungen im Einzelfall; Anforderungen an die Bezeichnung der Urkunde.
* § 586: Die Schriftform der Verfügung in Abs 1, die Beschränkung des Abs 2 Satz 1 auf die Erbeinsetzung (Vermächtnisse), Form und Wirkung des Widerrufs eines gemeinsamen Testaments (`ABGB.TestamentWiderruf`), Bindungswirkung (kein Erbvertrag: `ABGB.Erbvertrag`), Wechselbezüglichkeit der Verfügungen und der Fall, dass nur ein Teil stirbt.
* Rechtsprechung zu den heutigen Paragraphen: keine gefunden (alle gelesenen Rechtssätze betreffen das frühere mündliche Testament).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 585, 586 ABGB | `verweis_wirksam_gdw`, `abs2_vorgesehen_gdw`, `schluss_nur_bei_gegenseitiger_einsetzung`

namespace AustrianLawLean.ABGB.TestamentVerweisGemeinschaft

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.LetzterWilleVoraussetzungen

/-! ## Verweisende Verfügung (§ 585 ABGB) -/

/-- Folge einer Verfügung durch Verweis auf eine Urkunde (§ 585). -/
inductive Folge585 where
  /-- Die Verfügung ist wirksam (Satz 1). -/
  | wirksameVerfuegung
  /-- Die schriftlichen Bemerkungen dienen nur der Auslegung des Willens (Satz 2). -/
  | nurAuslegungshilfe
  deriving DecidableEq, Repr

/-- § 585: Wirksam ist der Verweis nur, wenn die Urkunde alle Gültigkeitserfordernisse erfüllt (`ja`); sonst (`nein`) kommen die
    Bemerkungen nur zur Auslegung in Betracht. Ist die Gültigkeit der Urkunde offen, bleibt das Ergebnis offen (`none`). -/
def folge585 (urkundeGueltig : Wertung) : Option Folge585 :=
  match urkundeGueltig with
  | .ja => some .wirksameVerfuegung
  | .nein => some .nurAuslegungshilfe
  | .offen => none

/-- **Befund (§ 585):** § 585 Satz 1 nennt die Erfüllung der Erfordernisse als notwendige Bedingung („nur wirksam, wenn“); dass sie auch hinreicht, ist die Umkehr, die das Modell als Annahme trifft: wirksam genau dann, wenn die Urkunde alle Erfordernisse erfüllt. -/
theorem verweis_wirksam_gdw (u : Wertung) :
    folge585 u = some .wirksameVerfuegung ↔ u = ja := by
  cases u <;> simp [folge585]

/-- **Befund (§ 585 Satz 2):** Eine Urkunde, die eine zwingende Formvorschrift nicht einhält, ist nicht gültig; der Verweis wirkt dann nur
    als Auslegungshilfe, auch wenn jede Wertung offen ist. -/
theorem formungueltige_urkunde_nur_auslegung (e : Errichtung) (h : e.zwingendeFormEingehalten = false) :
    folge585 e.gueltig = some .nurAuslegungshilfe := by
  rw [formmangel_ungueltig e h]
  rfl

/-- **Befund (§ 585):** Ist die Gültigkeit der Urkunde offen, ist es auch die Folge. -/
theorem verweis_offen : folge585 offen = none := rfl

/-- Nicht-Leerheit: beide Folgen und der offene Fall. -/
theorem folge585_beispiele :
    folge585 ja = some .wirksameVerfuegung ∧ folge585 nein = some .nurAuslegungshilfe ∧ folge585 offen = none := by
  decide

/-! ## Gemeinschaftliche letztwillige Verfügung (§ 586 ABGB) -/

/-- Beziehung der Verfassenden einer gemeinsamen Urkunde. -/
inductive Beziehung586 where
  | ehegatten
  | eingetragenePartner
  | verlobte
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung einer gemeinsamen Urkunde. -/
inductive Geltung586 where
  /-- Gemeinsames Testament nach Abs 2 (Ehegatten, eingetragene Partner), widerruflich. -/
  | gemeinsamesTestamentWiderruflich
  /-- Regel des Abs 1: Die Urkunde gilt in der Regel nur für einen Verstorbenen (keine Aussage, dass ein gemeinsames Testament dieser Personen unzulässig ist). -/
  | regelNurEinVerstorbener
  deriving DecidableEq, Repr

/-- § 586 Abs 2: Ehegatten und eingetragene Partner dürfen in einem Testament einander gegenseitig oder andere Personen als Erben einsetzen (ausdrücklich vorgesehen);
    für Verlobte und andere Personen sieht Abs 2 nichts vor (`false` heißt „in Abs 2 nicht vorgesehen“, nicht „verboten“). -/
def gemeinsamesTestamentInAbs2Vorgesehen (b : Beziehung586) : Bool :=
  match b with
  | .ehegatten => true
  | .eingetragenePartner => true
  | .verlobte => false
  | .andere => false

/-- § 586: Geltung der gemeinsamen Urkunde nach der Beziehung: Abs 2 für Ehegatten und eingetragene Partner, sonst die Regel des Abs 1. -/
def geltung586 (b : Beziehung586) : Geltung586 :=
  if gemeinsamesTestamentInAbs2Vorgesehen b then .gemeinsamesTestamentWiderruflich else .regelNurEinVerstorbener

/-- **Befund (§ 586 Abs 2):** Ein gemeinsames Testament ist in Abs 2 ausdrücklich vorgesehen für Ehegatten und eingetragene Partner. -/
theorem abs2_vorgesehen_gdw (b : Beziehung586) :
    gemeinsamesTestamentInAbs2Vorgesehen b = true ↔ b = .ehegatten ∨ b = .eingetragenePartner := by
  cases b <;> simp [gemeinsamesTestamentInAbs2Vorgesehen]

/-- **Befund (§ 586 gegen § 602):** Für Verlobte sieht Abs 2 (anders als der Erbvertrag nach § 602) nichts vor: Es bleibt bei der Regel des Abs 1. -/
theorem verlobte_im_regelfall : geltung586 .verlobte = .regelNurEinVerstorbener := rfl

/-- Nicht-Leerheit: beide Ausgänge. -/
theorem geltung_beispiele :
    geltung586 .ehegatten = .gemeinsamesTestamentWiderruflich ∧
    geltung586 .eingetragenePartner = .gemeinsamesTestamentWiderruflich ∧
    geltung586 .verlobte = .regelNurEinVerstorbener ∧
    geltung586 .andere = .regelNurEinVerstorbener := by
  decide

/-- § 586 Abs 2 Satz 3: Aus dem Widerruf der gegenseitigen Erbeinsetzung durch einen Teil kann auf den Widerruf durch den anderen geschlossen werden (im Testament nach
    Satz 1, also von Ehegatten oder eingetragenen Partnern). Ergebnis: Ist der Schluss auf den Widerruf des anderen gerechtfertigt (Wertung)? `none`: Satz 3 trifft keine Aussage
    (kein Testament nach Abs 2, die Einsetzung war nicht gegenseitig oder kein Teil hat widerrufen). -/
def schlussWiderruf586 (b : Beziehung586) (gegenseitigeErbeinsetzung widerrufDurchEinenTeil : Bool) (schlussGerechtfertigt : Wertung) :
    Option Wertung :=
  if gemeinsamesTestamentInAbs2Vorgesehen b && gegenseitigeErbeinsetzung && widerrufDurchEinenTeil then some schlussGerechtfertigt else none

/-- **Befund (§ 586 Abs 2 Satz 3):** Ohne gegenseitige Erbeinsetzung oder ohne Widerruf trifft die Vorschrift keine Aussage. -/
theorem schluss_nur_bei_gegenseitiger_einsetzung (b : Beziehung586) (g w : Bool) (s : Wertung) (h : g = false ∨ w = false) :
    schlussWiderruf586 b g w s = none := by
  rcases h with h | h <;> simp [schlussWiderruf586, h]

/-- **Befund (§ 586 Abs 2 Satz 3):** Außerhalb des Testaments nach Abs 2 (Verlobte, andere Personen) trifft die Vorschrift keine Aussage. -/
theorem schluss_nur_im_testament_nach_abs2 (b : Beziehung586) (g w : Bool) (s : Wertung) (h : b = .verlobte ∨ b = .andere) :
    schlussWiderruf586 b g w s = none := by
  rcases h with h | h <;> simp [schlussWiderruf586, h, gemeinsamesTestamentInAbs2Vorgesehen]

/-- **Befund (§ 586 Abs 2 Satz 3):** Sind die Voraussetzungen erfüllt, folgt das Ergebnis der Wertung, auch wenn sie offen ist. -/
theorem schluss_folgt_wertung (b : Beziehung586) (h : b = .ehegatten ∨ b = .eingetragenePartner) (s : Wertung) :
    schlussWiderruf586 b true true s = some s := by
  rcases h with h | h <;> simp [schlussWiderruf586, h, gemeinsamesTestamentInAbs2Vorgesehen]

/-- Nicht-Leerheit: Schluss gerechtfertigt, offen, nicht anwendbar (Verlobte, keine Gegenseitigkeit, kein Widerruf). -/
theorem schluss586_beispiele :
    schlussWiderruf586 .ehegatten true true ja = some ja ∧ schlussWiderruf586 .eingetragenePartner true true offen = some offen ∧
    schlussWiderruf586 .verlobte true true ja = none ∧ schlussWiderruf586 .ehegatten false true ja = none ∧
    schlussWiderruf586 .ehegatten true false ja = none := by
  decide

end AustrianLawLean.ABGB.TestamentVerweisGemeinschaft
