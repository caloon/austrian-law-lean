import AustrianLawLean.Grundlagen.Wertung

/-!
# Willenserklärung: stillschweigende Erklärung, Annahme durch Entsprechen, unbestellte Zusendung und wahre Einwilligung (§§ 863, 864, 869 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 863 (`NOR12018585`), § 864 (`NOR12039263`), § 869 (`NOR12018592`).

Zitate:
* **§ 863 ABGB:** „(1) Man kann seinen Willen nicht nur ausdrücklich durch Worte und allgemein angenommene Zeichen; sondern auch stillschweigend durch solche Handlungen erklären, welche mit Überlegung aller Umstände keinen vernünftigen Grund, daran zu zweifeln, übrig lassen. (2) In bezug auf die Bedeutung und Wirkung von Handlungen und Unterlassungen ist auf die im redlichen Verkehr geltenden Gewohnheiten und Gebräuche Rücksicht zu nehmen.“
* **§ 864 ABGB:** „(1) Ist eine ausdrückliche Erklärung der Annahme nach der Natur des Geschäftes oder der Verkehrssitte nicht zu erwarten, so kommt der Vertrag zustande, wenn dem Antrag innerhalb der hierfür bestimmten oder den Umständen angemessenen Frist tatsächlich entsprochen worden ist. (2) Das Behalten, Verwenden oder Verbrauchen einer Sache, die dem Empfänger ohne seine Veranlassung übersandt worden ist, gilt nicht als Annahme eines Antrags. Der Empfänger ist nicht verpflichtet, die Sache zu verwahren oder zurückzuleiten, er darf sich ihrer auch entledigen. Muß ihm jedoch nach den Umständen auffallen, daß die Sache irrtümlich an ihn gelangt ist, so hat er in angemessener Frist dies dem Absender mitzuteilen oder die Sache an den Absender zurückzuleiten.“
* **§ 869 ABGB:** „Die Einwilligung in einen Vertrag muß frey, ernstlich, bestimmt und verständlich erkläret werden. Ist die Erklärung unverständlich; ganz unbestimmt; oder erfolgt die Annahme unter andern Bestimmungen, als unter welchen das Versprechen geschehen ist; so entsteht kein Vertrag. Wer sich, um einen Andern zu bevortheilen, undeutlicher Ausdrücke bedient, oder eine Scheinhandlung unternimmt, leistet Genugthuung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §863"` (1075 Treffer, die ersten zehn mit Text gelesen), `"ABGB §864"` (14 Treffer, die ersten zehn gelesen), `"ABGB §869"` (108 Treffer, die ersten zehn gelesen). Zu RS0013978 siehe die Abfrage `"ABGB §885"`. Nicht abgefragt: VwGH und VfGH.
* **§ 863, OGH RS0014150** (`ECLI:AT:OGH0002:1975:RS0014150`, 115 Entscheidungen, zuletzt 2026): »Bei der Beurteilung von Handlungen auf ihren konkludenten Aussagegehalt ist zu bedenken, dass dieser im Sinne des § 863 ABGB eindeutig in eine bestimmte Richtung weisen muss und kein vernünftiger Grund übrig sein darf, daran zu zweifeln, dass ein Rechtsfolgewille in bestimmter Richtung vorliegt«. **RS0014146** (`ECLI:AT:OGH0002:1986:RS0014146`): »Für die Schlüssigkeit eines Verhaltens im Hinblick auf einen rechtsgeschäftlichen Willen legt § 863 ABGB einen strengen Maßstab an.« **RS0013947** (`ECLI:AT:OGH0002:1976:RS0013947`): »Bei der Beurteilung einer Handlung auf ihre konkludente Aussage ist größte Vorsicht geboten«. Das bestätigt den Wortlaut; die Wertung `keinVernuenftigerZweifel` nimmt den strengen Maßstab auf.
* **§ 863, OGH RS0014158** (`ECLI:AT:OGH0002:1966:RS0014158`, 65 Entscheidungen): Eine Willenserklärung nach § 863 könne vorliegen, »wenn derjenige, der das zu beurteilende Verhalten setzt, nicht den Willen gehabt hat, der der Erklärung entspricht«; entscheidend sei der Eindruck, den der Erklärungsempfänger haben musste. **RS0014205** (`ECLI:AT:OGH0002:1961:RS0014205`, 156 Entscheidungen): Die Rechtsfolgen seien nicht danach zu beurteilen, was der Erklärende sagen wollte oder was der Empfänger darunter verstanden hat, sondern danach, »wie die Erklärung bei objektiver Beurteilung der Sachlage zu verstehen war«. Der Maßstab ist objektiv; das Modell nimmt die Wertung als Eingabe.
* **§ 863, OGH RS0038622, RS0062077, RS0112256, RS0014171, RS0014005** (je gelesen): ÖNormen werden nur durch Vereinbarung oder Verbindlicherklärung Vertragsinhalt (RS0038622, RS0062077), Auslegung von Versicherungsbedingungen (RS0112256), Kostenvoranschlag (RS0014171), objektiver Erklärungswert bei Einigkeit der Parteien (RS0014005). Nicht modelliert.
* **§ 864, OGH RS0014580** (`ECLI:AT:OGH0002:1986:RS0014580`, 3 Entscheidungen): »§ 864 ABGB läßt für die Vertragsperfektion unter den dort genannten Voraussetzungen auch die bloße Annahmehandlung genügen, die die Annahmeerklärung ersetzt.«
* **§ 864, OGH RS0014350** (`ECLI:AT:OGH0002:1982:RS0014350`, 2 Entscheidungen, zuletzt 2003): »Die Bestimmung des § 864 ABGB ist nicht dahin zu verstehen, daß bei Fehlen einer ihrer Voraussetzungen ein Vertrag überhaupt nicht zustandekommen kann.« Deshalb heißt der Ausgang bei fehlenden Voraussetzungen `greiftNicht` und nicht „kein Vertrag“.
* **§ 864, OGH RS0014022** (`ECLI:AT:OGH0002:1982:RS0014022`, 5 Entscheidungen, zuletzt 1998): »Ist in einem Anbot bestimmt, daß es nur in schriftlicher Form angenommen werden kann, bleibt für eine Annahme durch Erfüllungshandlungen allein (§ 864 ABGB) kein Raum«. Das Modell hat dafür die Tatsache `nurSchriftlicheAnnahme` (`schriftform_verlangt_greift_nicht`).
* **§ 864, OGH RS0014581** (`ECLI:AT:OGH0002:1983:RS0014581`, 1 Entscheidung): »Bei der Versendung einer Ware ohne Bestellung ist die Entbehrlichtkeit einer Annahmeerklärung im Zweifel nicht anzunehmen.« **RS0014584** (1983): »Der Empfänger ist nicht verpflichtet auf die Zusendung unbestellter Zeitschriften zu reagieren.« Beide Entscheidungen stammen von 1983; ob sie die heutige Fassung des Abs 2 meinen, wurde nicht geprüft.
* **§ 864, OGH RS0062234, RS0029474, RS0081743, RS0131346, RS0014330** (je gelesen): konkludenter Maklervertrag (RS0062234), Auftrag an einen Steuerberater (RS0029474), Vereinbarung über Ablöse (RS0081743), Mindestvertragsdauer (RS0131346), Realoffert (RS0014330). Nicht modelliert.
* **§ 869, OGH RS0014693** (`ECLI:AT:OGH0002:1984:RS0014693`, 25 Entscheidungen): »Bestimmt ist die Erklärung, wenn ihr die wesentlichen Rechtsfolgen, die der Erklärende anstrebt, entnehmbar sind, wobei eindeutige Bestimmbarkeit genügt«. Das Modell nimmt „ganz unbestimmt“ als Tatsache.
* **§ 869, OGH RS0014704** (`ECLI:AT:OGH0002:1968:RS0014704`, 22 Entscheidungen): Ein versteckter Dissens liege vor, wenn die Parteien überzeugt sind, eine Einigung erzielt zu haben, obwohl dies nicht zutrifft; »In einem solchen Falle kommt ein Vertrag nicht zustande.« **RS0014701**: Kein Dissens bei äußerlich übereinstimmenden, ausreichend bestimmten und verständlichen Erklärungen. **RS0014711**: Der Mangel sei »heilbar« im Sinn eines neuen Vertragsschlusses, wenn ein späteres Verhalten nach § 863 eindeutige Schlüsse zulässt. Dissens und Heilung sind nicht modelliert.
* **§ 869, OGH RS0013978** (`ECLI:AT:OGH0002:1970:RS0013978`, 8 Entscheidungen, zuletzt 2012): »Wird ein Versprechen unter anderen Bedingungen angenommen, als unter welchen es gegeben wurde, entsteht kein Vertrag. Dies gilt uneingeschränkt jedoch nur, wenn sich die Abweichung auf Hauptpunkte des Antrages bezieht.« Siehe Spannungen.
* **§ 869, OGH RS0013972, RS0013984, RS0014010, RS0013954, RS0014205, RS0014696** (je gelesen): Vorbehalt einzelner Fragen (RS0013972), Einigung über Haupt- und Nebenpunkte (RS0013984), Bestimmtheit des Antrags (RS0014010, RS0013954), objektive Auslegung (RS0014205), Vergleiche (RS0014696). Nicht modelliert.
* Zu § 869 Satz 3 (Genugtuung bei Scheinhandlung und undeutlichen Ausdrücken) und zu Satz 1 (frei, ernstlich) fand sich unter den ersten zehn Rechtssätzen keiner.

## Spannungen

* § 863 Abs 2 verweist für die Bedeutung von Handlungen auf die „im redlichen Verkehr geltenden Gewohnheiten und Gebräuche“. Das Modell führt dies als Teil der Wertung `keinVernuenftigerZweifel`; was jeweils übliche Gewohnheit ist, wird nicht modelliert.
* § 864 Abs 1 nennt die „den Umständen angemessenen Frist“ und was „nach der Natur des Geschäftes oder der Verkehrssitte“ zu erwarten ist; beides als Eingabe (`innerhalbFrist`, `ausdruecklicheAnnahmeZuErwarten`). Eine Rechtsprechung zu diesen Merkmalen wurde nicht gelesen.
* § 864 Abs 2 Satz 3 nennt eine „angemessene Frist“ zur Mitteilung oder Rückleitung; das Modell nennt die Pflicht (`Pflicht.mitteilenOderZurueckleiten`), rechnet die Frist nicht aus.
* **§ 869 Satz 2: Abweichung der Annahme nur in Nebenpunkten.** Wortlaut: § 869 Satz 2 „… oder erfolgt die Annahme unter andern Bestimmungen, als unter welchen das Versprechen geschehen ist; so entsteht kein Vertrag.“ (`NOR12018592`) Rechtsprechung: OGH RS0013978: »Dies gilt uneingeschränkt jedoch nur, wenn sich die Abweichung auf Hauptpunkte des Antrages bezieht.« Bei Nebenpunkten komme es nach herrschender Lehre darauf an, ob angenommen werden kann, dass der Vertrag auch ohne eine Bestimmung hierüber geschlossen worden wäre. Modell: Der Wortlaut kennt keinen Unterschied zwischen Haupt- und Nebenpunkten; die Rechtsprechung macht die Folge bei Nebenpunkten von einer Wertung abhängig. Beide Lesarten sind als `LesartAbweichung` geführt (`lesarten_abweichung_weichen_nur_ab`, `lesarten_abweichung_beispiel`); bei Nebenpunkten ist der Ausgang der Rechtsprechung `offen`.

## Befunde

* **§ 863: Ausdrücklich Erklärtes gilt unabhängig von der Wertung (`ausdruecklich_genuegt`); ohne Handlung ist nichts erklärt, auch bei offener Wertung (`ohne_handlung_nichts`); bei einer Handlung entscheidet die Wertung ‚kein vernünftiger Grund zum Zweifel‘ (`handlung_nach_wertung`).**
* **§ 864 Abs 1: Der Vertrag kommt durch tatsächliches Entsprechen zustande, wenn fristgerecht entsprochen wurde und eine ausdrückliche Annahme nicht zu erwarten war (`entsprechen_gdw`); verspätetes Entsprechen begründet ihn nicht (`verspaetet_greift_nicht`); bei im Antrag verlangter schriftlicher Annahme greift Abs 1 nicht (`schriftform_verlangt_greift_nicht`).**
* **§ 864 Abs 2: Bei unbestellter Zusendung ist Behalten, Verwenden oder Verbrauchen keine Annahme (`unbestellt_keine_annahme`); die Mitteilungs- oder Rückleitungspflicht trifft nur, wem die irrtümliche Zusendung auffallen muss (`pflicht_nach_wertung`); auf Veranlassung Gesendetes ist nicht erfasst, auch bei offener Wertung (`veranlasst_nicht_erfasst`, `veranlasst_keine_aussage`).**
* **§ 869: Kein Vertrag bei Unverständlichkeit, völliger Unbestimmtheit oder abweichender Annahme (`keinVertrag_gdw`); Lesarten zur Abweichung (`lesarten_abweichung_weichen_nur_ab`); Genugtuung bei Bevorteilungsabsicht und undeutlichen Ausdrücken oder Scheinhandlung (`genugtuung_gdw`).**
* **Nicht-Leerheit:** `entsprechen_beispiele`, `erklaerung_beispiele`, `lesarten_abweichung_beispiel`.

**Annahmen:** (1) Tatsachen (ausdrückliche Erklärung, Handlung, tatsächliches Entsprechen, Veranlassung, Schriftlichkeitsklausel, Unverständlichkeit) sind Eingaben. (2) Die Merkmale ‚kein vernünftiger Grund zum Zweifel‘, ‚ausdrückliche Annahme zu erwarten‘ und „auffallen muß“ sind Wertungen (`ja`, `nein`, `offen`). (3) § 864 Abs 2 Satz 1: „kein Annahme“ ist als `some false` geführt; `none` heißt, dass Abs 2 nichts aussagt. (4) § 869 Satz 1 (frei, ernstlich) und die Rechtsfolge der Genugtuung sind nicht modelliert; das Ergebnis `keinMangelNachSatz2` heißt nicht „Vertrag entstanden“.

## Nicht modelliert

* § 863: Auslegung von Erklärungen nach dem Empfängerhorizont (RS0014158, RS0014205), Bedeutung von Handlungen und Unterlassungen im Einzelnen (Abs 2), ÖNormen (RS0038622).
* § 864: Inhalt der Verkehrssitte, Angemessenheit der Frist, Verhältnis zu den Verbraucherschutzvorschriften über unbestellte Waren (nicht abgefragt).
* § 869: Freiheit und Ernstlichkeit der Einwilligung (Satz 1), Höhe der Genugtuung, Dissens (RS0014704, RS0014701), Bestimmtheit (RS0014693).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 863, 864, 869 ABGB, OGH RS0014150, RS0014022, RS0013978 | `ausdruecklich_genuegt`, `entsprechen_gdw`, `unbestellt_keine_annahme`, `lesarten_abweichung_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Willenserklaerung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Ausdrückliche und stillschweigende Erklärung (§ 863 ABGB) -/

/-- Die Tatsachen einer Willenserklärung nach § 863 Abs 1. Keine Voreinstellungen. -/
structure Handlung where
  /-- Der Wille wurde ausdrücklich durch Worte oder allgemein angenommene Zeichen erklärt. -/
  ausdruecklich : Bool
  /-- Es liegt eine Handlung (oder Unterlassung) vor, aus der der Wille geschlossen werden soll. -/
  handlungVorhanden : Bool
  /-- Die Handlung lässt mit Überlegung aller Umstände keinen vernünftigen Grund, daran zu zweifeln, übrig (Wertung; Abs 2 verweist
      dafür auf die im redlichen Verkehr geltenden Gewohnheiten und Gebräuche). -/
  keinVernuenftigerZweifel : Wertung
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung, ob ein Wille erklärt wurde. -/
inductive Erklaert where
  /-- Ausdrücklich erklärt. -/
  | ausdruecklich
  /-- Stillschweigend durch Handlung erklärt. -/
  | stillschweigend
  /-- Nicht erklärt: weder ausdrücklich noch eine Handlung, die keinen vernünftigen Zweifel lässt. -/
  | nichtErklaert
  /-- Ob die Handlung eine stillschweigende Erklärung ist, hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 863 Abs 1: Der Wille kann ausdrücklich oder stillschweigend erklärt werden; stillschweigend nur durch Handlungen, die keinen
    vernünftigen Grund zum Zweifel übrig lassen. Ausdrücklich Erklärtes schlägt die offene Wertung; ohne Handlung ist
    stillschweigend nichts erklärt. -/
def Handlung.erklaert (h : Handlung) : Erklaert :=
  if h.ausdruecklich then .ausdruecklich
  else if !h.handlungVorhanden then .nichtErklaert
  else match h.keinVernuenftigerZweifel with
    | .ja => .stillschweigend
    | .nein => .nichtErklaert
    | .offen => .offen

/-- **Befund (§ 863 Abs 1):** Ausdrückliche Erklärungen sind unabhängig von der Wertung erklärt. -/
theorem ausdruecklich_genuegt (h : Handlung) (hh : h.ausdruecklich = true) : h.erklaert = .ausdruecklich := by
  simp [Handlung.erklaert, hh]

/-- **Befund (§ 863 Abs 1):** Ohne ausdrückliche Erklärung und ohne Handlung ist nichts erklärt, auch bei offener Wertung (feststehend schlägt offen). -/
theorem ohne_handlung_nichts (w : Wertung) : (Handlung.mk false false w).erklaert = .nichtErklaert := by
  simp [Handlung.erklaert]

/-- **Befund (§ 863 Abs 1):** Bei einer Handlung entscheidet die Wertung: kein vernünftiger Zweifel heißt stillschweigend erklärt, sonst
    nicht; offen bleibt offen. -/
theorem handlung_nach_wertung :
    (Handlung.mk false true .ja).erklaert = .stillschweigend ∧ (Handlung.mk false true .nein).erklaert = .nichtErklaert ∧
    (Handlung.mk false true .offen).erklaert = .offen := by
  decide

/-! ## Annahme durch tatsächliches Entsprechen und unbestellte Zusendung (§ 864 ABGB) -/

/-- Die Tatsachen für § 864 Abs 1. -/
structure Entsprechen where
  /-- Eine ausdrückliche Annahmeerklärung ist nach der Natur des Geschäfts oder der Verkehrssitte zu erwarten (Wertung). -/
  ausdruecklicheAnnahmeZuErwarten : Wertung
  /-- Dem Antrag wurde tatsächlich entsprochen. -/
  tatsaechlichEntsprochen : Bool
  /-- Das Entsprechen erfolgte innerhalb der bestimmten oder den Umständen angemessenen Frist. -/
  innerhalbFrist : Bool
  /-- Im Antrag ist bestimmt, dass er nur in schriftlicher Form angenommen werden kann (dann bleibt nach RS0014022 für Abs 1 kein Raum). -/
  nurSchriftlicheAnnahme : Bool
  deriving DecidableEq, Repr

/-- Ausgang nach § 864 Abs 1. `greiftNicht` heißt nur: Abs 1 begründet den Vertrag nicht; ob er auf anderem Weg zustande kam, sagt
    der Absatz nicht. -/
inductive Abs1 where
  /-- Der Vertrag kommt durch tatsächliches Entsprechen zustande. -/
  | vertrag
  /-- Abs 1 begründet den Vertrag nicht. -/
  | greiftNicht
  /-- Es hängt an der offenen Wertung, ob eine ausdrückliche Annahme zu erwarten ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 864 Abs 1: Ist eine ausdrückliche Annahme nach Natur oder Verkehrssitte nicht zu erwarten, kommt der Vertrag zustande, wenn dem
    Antrag innerhalb der Frist tatsächlich entsprochen worden ist. Fehlt das Entsprechen oder die Frist, steht fest, dass Abs 1 nicht
    greift (vor der offenen Wertung). -/
def Entsprechen.ausgang (e : Entsprechen) : Abs1 :=
  if !e.tatsaechlichEntsprochen || !e.innerhalbFrist || e.nurSchriftlicheAnnahme then .greiftNicht
  else match e.ausdruecklicheAnnahmeZuErwarten with
    | .nein => .vertrag
    | .ja => .greiftNicht
    | .offen => .offen

/-- **Befund (§ 864 Abs 1):** Der Vertrag kommt zustande genau dann, wenn tatsächlich und fristgerecht entsprochen wurde und eine
    ausdrückliche Annahme nicht zu erwarten war. -/
theorem entsprechen_gdw (e : Entsprechen) :
    e.ausgang = .vertrag ↔
      e.tatsaechlichEntsprochen = true ∧ e.innerhalbFrist = true ∧ e.nurSchriftlicheAnnahme = false ∧
        e.ausdruecklicheAnnahmeZuErwarten = .nein := by
  obtain ⟨w, a, b, c⟩ := e
  cases w <;> cases a <;> cases b <;> cases c <;> simp [Entsprechen.ausgang]

/-- **Befund (§ 864 Abs 1):** Verspätetes Entsprechen begründet den Vertrag nicht, auch wenn die Wertung offen ist. -/
theorem verspaetet_greift_nicht (w : Wertung) (c : Bool) : (Entsprechen.mk w true false c).ausgang = .greiftNicht := by
  simp [Entsprechen.ausgang]

/-- **Befund (§ 864 Abs 1, RS0014022):** Ist im Antrag nur schriftliche Annahme zugelassen, begründet das tatsächliche Entsprechen den Vertrag nicht. -/
theorem schriftform_verlangt_greift_nicht (w : Wertung) : (Entsprechen.mk w true true true).ausgang = .greiftNicht := by
  simp [Entsprechen.ausgang]

/-- Beispiele (alle Ausgänge zu Abs 1). -/
theorem entsprechen_beispiele :
    (Entsprechen.mk .nein true true false).ausgang = .vertrag ∧ (Entsprechen.mk .ja true true false).ausgang = .greiftNicht ∧
    (Entsprechen.mk .offen true true false).ausgang = .offen ∧ (Entsprechen.mk .nein true true true).ausgang = .greiftNicht := by
  decide

/-- Die Tatsachen für § 864 Abs 2: eine Sache wurde dem Empfänger übersandt. -/
structure Zusendung where
  /-- Die Sache wurde dem Empfänger ohne seine Veranlassung übersandt. -/
  ohneVeranlassung : Bool
  /-- Dem Empfänger muss nach den Umständen auffallen, dass die Sache irrtümlich an ihn gelangt ist (Wertung). -/
  irrtuemlichAufgefallen : Wertung
  deriving DecidableEq, Repr

/-- Pflichten des Empfängers nach § 864 Abs 2. -/
inductive Pflicht where
  /-- Keine Pflicht, die Sache zu verwahren oder zurückzuleiten; er darf sie sich entledigen. -/
  | keine
  /-- Er hat dem Absender in angemessener Frist mitzuteilen oder die Sache zurückzuleiten (Satz 3). -/
  | mitteilenOderZurueckleiten
  /-- Ob die Mitteilungspflicht besteht, hängt an der offenen Wertung. -/
  | offen
  /-- Die Sache wurde auf Veranlassung des Empfängers gesendet: Abs 2 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 864 Abs 2 Satz 2 und 3. Satz 1 (Behalten, Verwenden, Verbrauchen ist keine Annahme) steht in `behaltenIstAnnahme`. -/
def Zusendung.pflicht (z : Zusendung) : Pflicht :=
  if !z.ohneVeranlassung then .nichtErfasst
  else match z.irrtuemlichAufgefallen with
    | .nein => .keine
    | .ja => .mitteilenOderZurueckleiten
    | .offen => .offen

/-- § 864 Abs 2 Satz 1: Gilt das Behalten, Verwenden oder Verbrauchen einer unbestellt übersandten Sache als Annahme eines Antrags?
    Nein, wenn sie ohne Veranlassung übersandt wurde; sonst trifft Abs 2 keine Aussage (`none`). -/
def behaltenIstAnnahme (ohneVeranlassung : Bool) : Option Bool :=
  if ohneVeranlassung then some false else none

/-- **Befund (§ 864 Abs 2 Satz 1):** Bei unbestellter Zusendung ist Behalten, Verwenden oder Verbrauchen keine Annahme. -/
theorem unbestellt_keine_annahme : behaltenIstAnnahme true = some false := rfl

/-- **Befund (§ 864 Abs 2 Satz 1):** Wurde die Sache auf Veranlassung des Empfängers gesendet, sagt Abs 2 nichts (kein „doch Annahme“). -/
theorem veranlasst_keine_aussage : behaltenIstAnnahme false = none := rfl

/-- **Befund (§ 864 Abs 2 Satz 2 und 3):** Die Mitteilungs- oder Rückleitungspflicht trifft den Empfänger nur, wenn ihm auffallen muss,
    dass die Sache irrtümlich an ihn gelangt ist; sonst darf er sich der Sache entledigen. -/
theorem pflicht_nach_wertung :
    (Zusendung.mk true .ja).pflicht = .mitteilenOderZurueckleiten ∧ (Zusendung.mk true .nein).pflicht = .keine ∧
    (Zusendung.mk true .offen).pflicht = .offen ∧ (Zusendung.mk false .ja).pflicht = .nichtErfasst := by
  decide

/-- **Befund (§ 864 Abs 2):** Auf Veranlassung des Empfängers Gesendetes ist nicht von Abs 2 erfasst, auch bei offener Wertung. -/
theorem veranlasst_nicht_erfasst (w : Wertung) : (Zusendung.mk false w).pflicht = .nichtErfasst := by
  simp [Zusendung.pflicht]

/-! ## Wahre Einwilligung (§ 869 ABGB) -/

/-- Wie weit die Annahme vom Antrag abweicht (§ 869 Satz 2: „unter andern Bestimmungen“). -/
inductive Abweichung where
  /-- Annahme ohne Abweichung. -/
  | keine
  /-- Die Abweichung betrifft einen Hauptpunkt des Antrags. -/
  | hauptpunkt
  /-- Die Abweichung betrifft nur einen Nebenpunkt. -/
  | nebenpunkt
  deriving DecidableEq, Repr

/-- Wie „unter andern Bestimmungen“ gelesen wird: Der Wortlaut nennt jede Abweichung; die Rechtsprechung sagt, die Folge gelte uneingeschränkt nur
    bei Hauptpunkten (RS0013978). -/
inductive LesartAbweichung where
  /-- Jede Abweichung der Annahme verhindert den Vertrag. -/
  | jede
  /-- Nur die Abweichung in Hauptpunkten verhindert ihn sicher; bei Nebenpunkten bleibt es offen. -/
  | nurHauptpunkte
  deriving DecidableEq, Repr

/-- Die Tatsachen der Erklärung nach § 869 Satz 2. Keine Voreinstellungen. -/
structure Erklaerung where
  /-- Die Erklärung ist unverständlich. -/
  unverstaendlich : Bool
  /-- Die Erklärung ist ganz unbestimmt. -/
  ganzUnbestimmt : Bool
  /-- Die Annahme weicht vom Antrag ab. -/
  abweichung : Abweichung
  deriving DecidableEq, Repr

/-- Ausgang nach § 869 Satz 2. `keinMangelNachSatz2` heißt nur: Satz 2 schließt den Vertrag nicht aus; ob ein Vertrag entsteht, sagt
    er nicht allein (andere Voraussetzungen, etwa Freiheit und Ernstlichkeit nach Satz 1, sind nicht modelliert). -/
inductive Ausgang where
  /-- „so entsteht kein Vertrag“. -/
  | keinVertrag
  /-- Keiner der Fälle des Satzes 2 liegt vor. -/
  | keinMangelNachSatz2
  /-- Es hängt an der Lesart: Abweichung in einem Nebenpunkt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 869 Satz 2: Kein Vertrag, wenn die Erklärung unverständlich oder ganz unbestimmt ist oder die Annahme unter anderen Bestimmungen
    erfolgt. Unverständlich oder unbestimmt schlägt eine offene Abweichung (feststehend schlägt offen). -/
def Erklaerung.ausgang (l : LesartAbweichung) (e : Erklaerung) : Ausgang :=
  if e.unverstaendlich || e.ganzUnbestimmt then .keinVertrag
  else match e.abweichung with
    | .keine => .keinMangelNachSatz2
    | .hauptpunkt => .keinVertrag
    | .nebenpunkt => (match l with | .jede => .keinVertrag | .nurHauptpunkte => .offen)

/-- **Befund (§ 869 Satz 2):** Nach dem Wortlaut (jede Abweichung) entsteht kein Vertrag genau dann, wenn die Erklärung unverständlich oder
    ganz unbestimmt ist oder die Annahme abweicht. -/
theorem keinVertrag_gdw (e : Erklaerung) :
    e.ausgang .jede = .keinVertrag ↔ e.unverstaendlich = true ∨ e.ganzUnbestimmt = true ∨ e.abweichung ≠ .keine := by
  obtain ⟨a, b, c⟩ := e
  cases a <;> cases b <;> cases c <;> simp [Erklaerung.ausgang]

/-- **Befund (Lesarten zu „unter andern Bestimmungen“):** Die Lesarten weichen nur bei einer Abweichung in einem Nebenpunkt ab, wenn die Erklärung
    verständlich und bestimmt ist. -/
theorem lesarten_abweichung_weichen_nur_ab (e : Erklaerung) (h : e.ausgang .jede ≠ e.ausgang .nurHauptpunkte) :
    e.abweichung = .nebenpunkt ∧ e.unverstaendlich = false ∧ e.ganzUnbestimmt = false := by
  obtain ⟨a, b, c⟩ := e
  cases a <;> cases b <;> cases c <;> simp_all [Erklaerung.ausgang]

/-- **Befund (Lesarten zu „unter andern Bestimmungen“), Nicht-Leerheit:** Abweichung nur in einem Nebenpunkt: kein Vertrag nach dem Wortlaut, offen nach
    der Rechtsprechung; in einem Hauptpunkt in beiden kein Vertrag. -/
theorem lesarten_abweichung_beispiel :
    (Erklaerung.mk false false .nebenpunkt).ausgang .jede = .keinVertrag ∧ (Erklaerung.mk false false .nebenpunkt).ausgang .nurHauptpunkte = .offen ∧
    (Erklaerung.mk false false .hauptpunkt).ausgang .nurHauptpunkte = .keinVertrag := by
  decide

/-- § 869 Satz 3: Genugtuung leistet, wer sich, um einen anderen zu bevorteilen, undeutlicher Ausdrücke bedient oder eine Scheinhandlung
    unternimmt. Ob und in welcher Höhe, ist hier nicht berechnet; nur, ob die Pflicht dem Grunde nach besteht. -/
def genugtuungspflichtig (bevorteilungsabsicht undeutlicheAusdruecke scheinhandlung : Bool) : Bool :=
  bevorteilungsabsicht && (undeutlicheAusdruecke || scheinhandlung)

/-- **Befund (§ 869 Satz 3):** Ohne Absicht, den anderen zu bevorteilen, besteht keine Genugtuungspflicht nach Satz 3; ohne undeutliche
    Ausdrücke oder Scheinhandlung ebenfalls nicht. -/
theorem genugtuung_gdw (b u s : Bool) : genugtuungspflichtig b u s = true ↔ b = true ∧ (u = true ∨ s = true) := by
  cases b <;> cases u <;> cases s <;> simp [genugtuungspflichtig]

/-- Beispiele (alle Ausgänge): drei Mängel einzeln, keiner; Genugtuung mit und ohne Absicht. -/
theorem erklaerung_beispiele :
    (Erklaerung.mk true false .keine).ausgang .jede = .keinVertrag ∧ (Erklaerung.mk false true .keine).ausgang .jede = .keinVertrag ∧
    (Erklaerung.mk false false .hauptpunkt).ausgang .jede = .keinVertrag ∧ (Erklaerung.mk false false .keine).ausgang .jede = .keinMangelNachSatz2 ∧
    genugtuungspflichtig true true false = true ∧ genugtuungspflichtig true false true = true ∧
    genugtuungspflichtig false true true = false ∧ genugtuungspflichtig true false false = false := by
  decide

end AustrianLawLean.ABGB.Willenserklaerung
