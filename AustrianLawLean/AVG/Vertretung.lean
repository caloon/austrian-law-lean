import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Handlungsfähigkeit, Vertreter und Kurator (§§ 9 bis 12 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 9 (`NOR12062995`), § 10 (`NOR40205602`), § 11 (`NOR40205603`), § 12 (`NOR12062998`).

Zitate:
* **§ 9 AVG:**
  * § 9: „Insoweit die persönliche Rechts- und Handlungsfähigkeit von Beteiligten in Frage kommt, ist sie von der Behörde, wenn in den Verwaltungsvorschriften nicht anderes bestimmt ist, nach den Vorschriften des bürgerlichen Rechts zu beurteilen.“
* **§ 10 AVG:**
  * § 10 Abs 1 Satz 1: „Die Beteiligten und ihre gesetzlichen Vertreter können sich, sofern nicht ihr persönliches Erscheinen ausdrücklich gefordert wird, durch natürliche Personen, die volljährig und handlungsfähig sind und für die in keinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam ist, durch juristische Personen oder durch eingetragene Personengesellschaften vertreten lassen.“
  * § 10 Abs 1 Satz 2: „Bevollmächtigte haben sich durch eine schriftliche, auf Namen oder Firma lautende Vollmacht auszuweisen.“
  * § 10 Abs 1 Satz 3: „Vor der Behörde kann eine Vollmacht auch mündlich erteilt werden; zu ihrer Beurkundung genügt ein Aktenvermerk.“
  * § 10 Abs 1 Satz 4: „Schreitet eine zur berufsmäßigen Parteienvertretung befugte Person ein, so ersetzt die Berufung auf die ihr erteilte Vollmacht deren urkundlichen Nachweis.“
  * § 10 Abs 2 Satz 1: „Inhalt und Umfang der Vertretungsbefugnis richten sich nach den Bestimmungen der Vollmacht; hierüber auftauchende Zweifel sind nach den Vorschriften des bürgerlichen Rechts zu beurteilen.“
  * § 10 Abs 2 Satz 2: „Die Behörde hat die Behebung etwaiger Mängel unter sinngemäßer Anwendung des § 13 Abs. 3 von Amts wegen zu veranlassen.“
  * § 10 Abs 3: „Als Bevollmächtigte sind solche Personen nicht zuzulassen, die unbefugt die Vertretung anderer zu Erwerbszwecken betreiben.“
  * § 10 Abs 4: „Die Behörde kann von einer ausdrücklichen Vollmacht absehen, wenn es sich um die Vertretung durch amtsbekannte Angehörige (§ 36a), Haushaltsangehörige, Angestellte oder durch amtsbekannte Funktionäre von beruflichen oder anderen Organisationen handelt und Zweifel über Bestand und Umfang der Vertretungsbefugnis nicht obwalten.“
  * § 10 Abs 5: „Die Beteiligten können sich eines Rechtsbeistandes bedienen und auch in seiner Begleitung vor der Behörde erscheinen.“
  * § 10 Abs 6: „Die Bestellung eines Bevollmächtigten schließt nicht aus, daß der Vollmachtgeber im eigenen Namen Erklärungen abgibt.“
* **§ 11 AVG:**
  * § 11: „Soll von Amts wegen oder auf Antrag gegen einen schutzberechtigten Beteiligten, der eines gesetzlichen Vertreters entbehrt, oder gegen eine Person, deren Aufenthalt unbekannt ist, eine Amtshandlung vorgenommen werden, so kann die Behörde, wenn die Wichtigkeit der Sache es erfordert, die Betrauung einer Person mit der Obsorge oder die Bestellung eines gerichtlichen Erwachsenenvertreters oder Kurators beim zuständigen Gericht (§ 109 JN) veranlassen.“
* **§ 12 AVG:**
  * § 12: „Die Vorschriften dieses Bundesgesetzes über die Beteiligten sind auch auf deren gesetzliche Vertreter und Bevollmächtigte zu beziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 9 (6 Treffer), § 10 (3), § 11 (2), § 12 (0 Treffer; das heißt nur: unter „AVG §12“ ist im RIS Justiz nichts verzeichnet). VwGH: `ris.py judikatur "AVG §9" --gericht Vwgh --text`
(914 Treffer) und `"AVG §10"` (die ersten zehn gelesen); zu §§ 11 und 12 beim VwGH nicht abgefragt. VfGH: nicht abgefragt.
* § 9, OGH **RS0049573** (`ECLI:AT:OGH0002:1992:RS0049573`, 10ObS87/92; 1992-04-28): »Ob eine Partei handlungsfähig und damit auch prozeßfähig ist, bestimmt sich primär nach den Verwaltungsvorschriften, subsidär nach den Vorschriften des bürgerlichen Rechtes.« Einordnung: Anwendung von § 9 (die Verwaltungsvorschriften gehen vor, subsidiär das bürgerliche Recht); genau das ist `handlungsfaehig`.
* § 9, OGH **RS0111334** (`ECLI:AT:OGH0002:1998:RS0111334`, 10ObS202/98y; 1998-12-01): »Die in § 361 Abs 2 ASVG mündigen Minderjährigen eingeräumte Antragsbefugnis (und damit eingeschränkte verfahrensrechtliche Handlungsfähigkeit) beschränkt sich ausschließlich auf den das Leistungsverfahren auslösenden Rechtsakt.« Einordnung: Beispiel einer Verwaltungsvorschrift, die „anderes bestimmt“ (§ 361 Abs 2 ASVG, enge Ausnahme für mündige Minderjährige); im Modell der Eingang `vorschrift` der Definition `handlungsfaehig`. Der Inhalt des ASVG ist nicht modelliert.
* § 10, OGH **RS0049578** (`ECLI:AT:OGH0002:1992:RS0049578`, 1Ob4/92; 1992-02-19): »Die Bestimmungen des bürgerlichen Rechts regeln auch das Erlöschen der Vollmacht.« Einordnung: Bestätigt § 10 Abs 2 Satz 1 (bürgerliches Recht regelt Bestand und Umfang der Vollmacht); das Erlöschen ist nicht modelliert.
* § 10, OGH **RS0014583** (`ECLI:AT:OGH0002:1983:RS0014583`, 7Ob609/83; 1983-11-17): »Zum Abschluß eines Übereinkommens vor der Verwaltungsbehörde über die Höhe der Enteignungsentschädigung reicht eine ( schlüssig erklärte ) Verhandlungsvollmacht nicht aus.« Einordnung: Anwendung von § 10 Abs 2 Satz 1 auf den Umfang einer Verhandlungsvollmacht; nicht modelliert.
* § 11, OGH **RS0125498** (`ECLI:AT:OGH0002:2009:RS0125498`, 5Ob149/09m; 8Ob92/09a; 7Nc2/23p; 4Nc23/24f; 2024-11-19): »Die Veranlassung der Bestellung eines Kurators durch die Behörde nach § 11 AVG zur Wahrung der Rechte eines vermeintlich Abwesenden entspricht der in § 270 (§ 276 ABGB vor dem SWRÄG 2006) 1. Fall ABGB idF des SWRÄG 2006 vorgesehenen Konstellation der Bestellung eines Kurators für Abwesende zur Vermeidung einer Gefährdung ihrer Rechte. Die Behörde hat nur ein bloßes Anregungsrecht nach § 11 AVG, welches dieser keine Rechtsmittellegitimation gegen einen abweisenden Beschluss vermittelt. § 11 2. Fall AVG räumt der Behörde nicht die Rechtsstellung einer Amtspartei ein.« Einordnung: zu § 11: Die Behörde hat nur ein Anregungsrecht; das Modell sagt „kann veranlassen“ und kennt keine Rechtsmittelstellung der Behörde.
* § 11, OGH **RS0049581** (`ECLI:AT:OGH0002:1951:RS0049581`, 2Ob375/51; 1951-06-21): »Der Verwaltungsbehörde steht es grundsätzlich nicht frei, ob sie eine Zustellung an eine Person unbekannten Aufenthaltes zu Handen eines vom Gericht zu bestellenden Kurators oder durch öffentliche Bekanntmachung vornehmen will. Eine Ausnahme gilt für das Verfahren nach dem RLG im Hinblick auf dessen § 23.« Einordnung: betrifft die Zustellung an eine Person unbekannten Aufenthalts (heute § 16 ZustG, nicht § 11 AVG); als Hinweis zu § 29 AVG (entfallen) im Modul `AustrianLawLean.AVG.Zustellung` behandelt, hier nicht modelliert.
* **VwGH Ra 2025/08/0080** (2. September 2026, ECLI:AT:VWGH:2026:RA2025080080.L01, Stammrechtssatz): »Der Beschluss über die Bestellung eines Erwachsenenvertreters hat konstitutive Wirkung und führt ab seiner Erlassung - innerhalb des Wirkungskreises des Erwachsenenvertreters - zur eingeschränkten Geschäfts- und Handlungsfähigkeit des Betroffenen.« Zu § 9; das bürgerliche Recht liefert die Wertung `buergerlich`.
* **VwGH Ra 2025/08/0080** (ECLI:AT:VWGH:2026:RA2025080080.L02): »Namentlich für die Frage der Wirksamkeit einer Zustellung kommt es darauf an, ob der Zustellungsempfänger handlungsfähig war, und nicht darauf, ob für ihn bereits ein Erwachsenenvertreter bestellt worden ist« Maßgeblich ist also die Handlungsfähigkeit, nicht die Bestellung; im Modell hängt `handlungsfaehig` nur an den Wertungen, nie an einem Bestellungsvermerk.
* **VwGH Ra 2025/11/0065** (28. April 2026, ECLI:AT:VWGH:2026:RA2025110065.L01, Stammrechtssatz), zu § 10 Abs 1 Satz 1 und Abs 3: »Gemäß § 10 Abs 1 erster Satz AVG kann als Vertreter auch eine natürliche Person, eine juristische Person oder eine eingetragene Personengesellschaft die kein befugter Parteienvertreter ist, vor Verwaltungsbehörden einschreiten, solange die Vertretung anderer nach § 10 Abs 3 AVG nicht zu Erwerbszwecken erfolgt« Das Modell stellt die Erwerbszwecke als Wertung `unbefugtErwerbsmaessig` ein (der Begriff „zu Erwerbszwecken“ wird nach dem Rechtssatz mit § 1 GewO 1994 bestimmt; nicht modelliert).
* **VwGH Ra 2025/11/0065** (ECLI:AT:VWGH:2026:RA2025110065.L02, Stammrechtssatz): »Inwieweit eine Person zur berufsmäßigen Parteienvertretung vor österreichischen Behörden befugt ist, ergibt sich aus dem jeweiligen Berufsrecht« Im Modell ein Tatsachenfeld (`berufsmaessigerParteienvertreter`), das der Aufrufer nach dem Berufsrecht setzt.
* **VwGH Ra 2026/11/0014** (8. September 2026, ECLI:AT:VWGH:2026:RA2026110014.L02, Stammrechtssatz), zu § 10 Abs 2 Satz 2: »Bestehen konkrete Zweifel, ob der betreffende Parteienvertreter tatsächlich bevollmächtigt war, so hat die Behörde von Amts wegen entsprechende Ermittlungen vorzunehmen« Im Modell der Ausgang `mangelBehebungVeranlassen`.
* **VwGH Ra 2026/11/0014** (ECLI:AT:VWGH:2026:RA2026110014.L04): »Eine Vollmacht kann nach allgemeinen zivilrechtlichen Grundsätzen nicht nur ausdrücklich, sondern auch konkludent erteilt werden« Das betrifft das Bestehen der Vollmacht nach bürgerlichem Recht (Abs 2 Satz 1); der Nachweis nach Abs 1 Satz 2 bis 4 ist davon getrennt und im Modell eine eigene Frage (`nachweis`). Kein belegter Widerspruch.
* **VwGH Ra 2026/18/0128** (8. Juli 2026, ECLI:AT:VWGH:2026:RA2026180128.L03, Stammrechtssatz): »Für die Wirksamkeit einer durch einen Vertreter vorgenommenen fristgebundenen Verfahrenshandlung wäre dagegen das Vorliegen einer entsprechenden Bevollmächtigung durch den Vertretenen zum Zeitpunkt der Verfahrenshandlung erforderlich.« Der Zeitbezug der Vollmacht ist nicht modelliert.
Gelesen und gestrichen: RS0047228 (nur ein Satzanfang zur Vertretung der Ehegattin, kein Inhalt), RS0111333, RS0111332 und RS0111331 (Prozessfähigkeit mündiger Minderjähriger im ASVG-Verfahren: Auslegung des § 361 ASVG, nicht des AVG).

## Spannungen

Keine belegte Spannung zwischen Wortlaut und Rechtsprechung.

## Befunde

* **Verwaltungsvorschriften gehen dem bürgerlichen Recht vor (`vorschrift_geht_vor`, `ohne_vorschrift_buergerliches_recht`):** Hat eine Verwaltungsvorschrift die Handlungsfähigkeit anders bestimmt, gilt sie, auch wenn das bürgerliche Recht anders ausgeht.
* **Der Nachweis der Vollmacht hat vier Wege (`nachweis_wege`):** Schriftliche, auf Namen oder Firma lautende Vollmacht; mündlich vor der Behörde mit Aktenvermerk; Berufung des berufsmäßigen Parteienvertreters; ausnahmsweise Absehen der Behörde (Abs 4). Fehlt jeder, folgt kein Zurückweisen, sondern die Behebung des Mangels von Amts wegen (`mangel_ist_verbesserung`).
* **Persönliches Erscheinen schließt die Vertretung aus, unbefugte Erwerbsvertretung auch (`persoenliches_erscheinen_schliesst_aus`, `unbefugte_erwerbsvertretung_nie_zugelassen`):** In beiden Fällen ist das Ergebnis `nein`, auch wenn Handlungsfähigkeit oder Unbefugtheit offen sind (feststehend schlägt offen).
* **Eine Erwachsenenvertretung im Bereich schließt eine natürliche Person als Vertreter aus (`erwachsenenvertretung_schliesst_aus`),** die juristische Person und die eingetragene Personengesellschaft nicht (`juristische_personen_ohne_alterspruefung`).
* **Der Vollmachtgeber bleibt erklärungsbefugt (`bestellung_schliesst_nicht_aus`):** Die Bestellung eines Bevollmächtigten schließt Erklärungen des Vollmachtgebers im eigenen Namen nicht aus (§ 10 Abs 6); die Wirksamkeit bestimmt § 9, nicht Abs 6.

**Annahmen:** Volljährigkeit, Erwachsenenvertretung, Bestellung und mündliche Erteilung sind Tatsachen ohne Voreinstellung. Handlungsfähigkeit nach bürgerlichem Recht, „unbefugt“ (Abs 3), „Wichtigkeit der Sache“ (§ 11) und „amtsbekannt“ (Abs 4: als Tatsache `voraussetzungAbs4`) sind Rechts- oder Tatfragen, die der Aufrufer entscheidet. Andere Vertreterarten als die drei in Abs 1 Satz 1 genannten sind im Modell `offen` (das Gesetz sagt dazu nichts).

## Nicht modelliert

* Das bürgerliche Recht der Handlungsfähigkeit und der Vollmacht (ABGB, anderes Paket), das Erlöschen und der Umfang der Vollmacht (RS0049578, RS0014583), die konkludente Erteilung und der Zeitbezug.
* Das gerichtliche Verfahren über die Bestellung (Obsorge, Erwachsenenvertreter, Kurator) nach § 109 JN und AußStrG; der Antrag der Behörde ist nur als Befugnis `kannVeranlassen` abgebildet.
* Zustellungsvollmacht (§ 9 ZustG, anderes Modul).
* @nicht-modelliert p10/abs2/satz1: Inhalt und Umfang der Vertretungsbefugnis richten sich nach der Vollmacht, Zweifel nach bürgerlichem Recht (Verweis auf §§ 1002 ff ABGB); das Modell führt keinen eigenen Rechenschritt (RS0014583 zeigt den Einzelfall).
* @nicht-modelliert p10/abs2/satz2: Die sinngemäße Anwendung des § 13 Abs 3 ist als Ausgang `mangelBehebungVeranlassen` abgebildet; das Verbesserungsverfahren selbst steht im Modul `AustrianLawLean.AVG.Anbringen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 12 AVG (Handlungsfähigkeit, Vertreter, Vollmacht, Rechtsbeistand, Kurator) | `vorschrift_geht_vor`, `erwachsenenvertretung_schliesst_aus`, `mangel_ist_verbesserung`, `bestellung_schliesst_nicht_aus`

namespace AustrianLawLean.AVG.Vertretung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-! ## Handlungsfähigkeit (§ 9) -/

/-- § 9 AVG: Die Handlungsfähigkeit von Beteiligten wird, wenn die Verwaltungsvorschriften nichts anderes bestimmen (`vorschrift`: `some w` heißt, sie bestimmen `w`), nach den Vorschriften des
    bürgerlichen Rechts beurteilt (`buergerlich`).
    @key p9/t1 -/
def handlungsfaehig (vorschrift : Option Wertung) (buergerlich : Wertung) : Wertung :=
  match vorschrift with
  | some w => w
  | none => buergerlich

/-- **Satz (§ 9, Vorrang):** Eine Verwaltungsvorschrift geht vor, gleich was das bürgerliche Recht sagt. -/
theorem vorschrift_geht_vor (w b : Wertung) : handlungsfaehig (some w) b = w := by
  rfl

/-- **Satz (§ 9, Auffangregel):** Ohne Verwaltungsvorschrift gilt das bürgerliche Recht; ist es offen, bleibt es offen. -/
theorem ohne_vorschrift_buergerliches_recht (b : Wertung) : handlungsfaehig none b = b := by
  rfl

/-- **Satz (Monotonie):** Wer die bürgerlich-rechtliche Wertung entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem handlungsfaehig_monoton (v : Option Wertung) : Monoton (handlungsfaehig v) := by
  intro a b h
  cases v with
  | none => exact h
  | some w => exact Wertung.verfeinert_refl w

/-! ## Vertreter (§ 10) -/

/-- Die Art des Vertreters nach § 10 Abs 1 Satz 1. -/
inductive Vertreterart where
  | natuerlichePerson
  | juristischePerson
  | eingetragenePersonengesellschaft
  /-- Jede andere Art (etwa eine nicht eingetragene Gesellschaft): Der Satz nennt sie nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Ein Vertreter mit den Tatsachen und Wertungen, auf die § 10 Abs 1 Satz 1 und Abs 3 abstellen. Alle Felder sind vom Aufrufer zu setzen (keine Voreinstellung). -/
structure Vertreter where
  art : Vertreterart
  /-- Nur bei natürlichen Personen: volljährig. -/
  volljaehrig : Bool
  /-- Nur bei natürlichen Personen: handlungsfähig (§ 9, bürgerliches Recht). -/
  handlungsfaehig : Wertung
  /-- Für die Person ist in irgendeinem Bereich ein gerichtlicher Erwachsenenvertreter bestellt oder eine gewählte oder gesetzliche Erwachsenenvertretung oder Vorsorgevollmacht wirksam. -/
  erwachsenenvertretungInIrgendeinemBereich : Bool
  /-- Abs 3: Betreibt unbefugt die Vertretung anderer zu Erwerbszwecken (Wertung). -/
  unbefugtErwerbsmaessig : Wertung

/-- § 10 Abs 1 Satz 1, Abs 3 AVG: Kann der Beteiligte sich durch diesen Vertreter vertreten lassen? Nicht, wenn sein persönliches Erscheinen ausdrücklich gefordert wird (`erscheinenGefordert`); natürliche Personen nur,
    wenn sie volljährig und handlungsfähig sind und in keinem Bereich eine Erwachsenenvertretung besteht; juristische Personen und eingetragene Personengesellschaften ohne weitere Voraussetzung; andere Arten: das
    Gesetz sagt nichts (`offen`). Unbefugte Erwerbsvertretung (Abs 3) schließt die Zulassung aus.
    @key p10/abs1/satz1
    @key p10/abs3 -/
def kannVertreten (erscheinenGefordert : Bool) (v : Vertreter) : Wertung :=
  if erscheinenGefordert then .nein
  else
    let art : Wertung :=
      match v.art with
      | .natuerlichePerson =>
        if v.volljaehrig && !v.erwachsenenvertretungInIrgendeinemBereich then v.handlungsfaehig else .nein
      | .juristischePerson => .ja
      | .eingetragenePersonengesellschaft => .ja
      | .andere => .offen
    Wertung.und art (Wertung.nicht v.unbefugtErwerbsmaessig)

/-- Eine volljährige, handlungsfähige natürliche Person ohne Erwachsenenvertretung und ohne unbefugte Erwerbsvertretung. -/
def beispielNatuerlich : Vertreter :=
  { art := .natuerlichePerson, volljaehrig := true, handlungsfaehig := .ja, erwachsenenvertretungInIrgendeinemBereich := false,
    unbefugtErwerbsmaessig := .nein }

/-- **Satz (Abs 1 Satz 1, Grenzfälle):** Natürliche Person: zugelassen, wenn volljährig, handlungsfähig und ohne Erwachsenenvertretung; je eine fehlende Voraussetzung schließt aus. -/
theorem natuerliche_person_grenzfaelle :
    kannVertreten false beispielNatuerlich = .ja ∧
    kannVertreten false { beispielNatuerlich with volljaehrig := false } = .nein ∧
    kannVertreten false { beispielNatuerlich with handlungsfaehig := .nein } = .nein ∧
    kannVertreten false { beispielNatuerlich with handlungsfaehig := .offen } = .offen ∧
    kannVertreten false { beispielNatuerlich with erwachsenenvertretungInIrgendeinemBereich := true } = .nein := by
  decide

/-- **Satz (Erwachsenenvertretung):** Besteht in irgendeinem Bereich eine Erwachsenenvertretung, ist eine natürliche Person nie als Vertreter zugelassen. -/
theorem erwachsenenvertretung_schliesst_aus (v : Vertreter) (h : v.art = .natuerlichePerson)
    (e : v.erwachsenenvertretungInIrgendeinemBereich = true) : kannVertreten false v = .nein := by
  simp [kannVertreten, h, e, Wertung.und]

/-- **Satz:** Juristische Personen und eingetragene Personengesellschaften brauchen keine Alters- oder Handlungsfähigkeitsprüfung; sie sind zugelassen, sofern nicht unbefugt Erwerbsvertretung betrieben wird. -/
theorem juristische_personen_ohne_alterspruefung (v : Vertreter) (h : v.art = .juristischePerson ∨ v.art = .eingetragenePersonengesellschaft)
    (u : v.unbefugtErwerbsmaessig = .nein) : kannVertreten false v = .ja := by
  rcases h with h | h <;> simp [kannVertreten, h, u, Wertung.und, Wertung.nicht]

/-- **Satz (Abs 1 Satz 1):** Wird das persönliche Erscheinen ausdrücklich gefordert, ist die Vertretung nie zulässig, gleichgültig, was sonst offen ist. -/
theorem persoenliches_erscheinen_schliesst_aus (v : Vertreter) : kannVertreten true v = .nein := by
  rfl

/-- **Satz (Abs 3):** Wer unbefugt die Vertretung anderer zu Erwerbszwecken betreibt, ist nicht zuzulassen. -/
theorem unbefugte_erwerbsvertretung_nie_zugelassen (e : Bool) (v : Vertreter) (h : v.unbefugtErwerbsmaessig = .ja) :
    kannVertreten e v = .nein := by
  cases e
  · cases hv : v.art <;> cases hb : (v.volljaehrig && !v.erwachsenenvertretungInIrgendeinemBereich) <;>
      simp [kannVertreten, h, hv, hb, Wertung.und, Wertung.nicht] <;> cases v.handlungsfaehig <;> rfl
  · rfl

/-- **Satz (andere Vertreterarten):** Das Gesetz nennt sie nicht; das Modell sagt `offen`, nie `nein`. -/
theorem andere_art_offen (v : Vertreter) (h : v.art = .andere) (u : v.unbefugtErwerbsmaessig = .nein) :
    kannVertreten false v = .offen := by
  simp [kannVertreten, h, u, Wertung.und, Wertung.nicht]

/-! ## Nachweis der Vollmacht (§ 10 Abs 1 Satz 2 bis 4, Abs 2 Satz 2, Abs 4) -/

/-- Die Tatsachen zum Nachweis der Bevollmächtigung. Keine Voreinstellung. -/
structure Vollmachtslage where
  /-- Eine schriftliche Vollmacht liegt vor. -/
  schriftlich : Bool
  /-- Sie lautet auf Namen oder Firma. -/
  lautetAufNamenOderFirma : Bool
  /-- Die Vollmacht wurde mündlich vor der Behörde erteilt. -/
  muendlichVorBehoerde : Bool
  /-- Die Behörde hat darüber einen Aktenvermerk gemacht. -/
  aktenvermerk : Bool
  /-- Eine zur berufsmäßigen Parteienvertretung befugte Person schreitet ein. -/
  berufsmaessigerParteienvertreter : Bool
  /-- Sie beruft sich auf die ihr erteilte Vollmacht. -/
  beruftSichAufVollmacht : Bool
  /-- Abs 4: Es handelt sich um amtsbekannte Angehörige (§ 36a), Haushaltsangehörige, Angestellte oder amtsbekannte Funktionäre, und Zweifel über Bestand und Umfang bestehen nicht. -/
  voraussetzungAbs4 : Bool
  /-- Abs 4: Die Behörde sieht von einer ausdrücklichen Vollmacht ab (Ermessen, hier eine Tatsache der Behörde). -/
  behoerdeSiehtAb : Bool

/-- Ergebnis der Prüfung des Nachweises. -/
inductive Nachweis where
  /-- Der Nachweis ist erbracht (oder die Behörde sieht nach Abs 4 ab). -/
  | erbracht
  /-- Kein Nachweis: Die Behörde hat die Behebung des Mangels von Amts wegen zu veranlassen (Abs 2 Satz 2 mit § 13 Abs 3), sie weist nicht sofort zurück. -/
  | mangelBehebungVeranlassen
  deriving DecidableEq, Repr

/-- § 10 Abs 1 Satz 2 bis 4, Abs 4: Der Nachweis ist erbracht durch eine schriftliche, auf Namen oder Firma lautende Vollmacht, durch mündliche Erteilung vor der Behörde mit Aktenvermerk, durch die
    Berufung eines berufsmäßigen Parteienvertreters auf seine Vollmacht oder wenn die Behörde unter den Voraussetzungen des Abs 4 absieht; sonst Mangel nach Abs 2 Satz 2.
    @key p10/abs1/satz2
    @key p10/abs1/satz3
    @key p10/abs1/satz4
    @key p10/abs2/satz2
    @key p10/abs4 -/
def nachweis (l : Vollmachtslage) : Nachweis :=
  if (l.schriftlich && l.lautetAufNamenOderFirma) || (l.muendlichVorBehoerde && l.aktenvermerk) ||
      (l.berufsmaessigerParteienvertreter && l.beruftSichAufVollmacht) || (l.voraussetzungAbs4 && l.behoerdeSiehtAb) then
    .erbracht
  else .mangelBehebungVeranlassen

/-- Eine Lage ohne jeden Nachweis. -/
def lageOhneNachweis : Vollmachtslage :=
  { schriftlich := false, lautetAufNamenOderFirma := false, muendlichVorBehoerde := false, aktenvermerk := false,
    berufsmaessigerParteienvertreter := false, beruftSichAufVollmacht := false, voraussetzungAbs4 := false, behoerdeSiehtAb := false }

/-- **Satz (jeder Weg und jede fehlende Voraussetzung):** Jeder der vier Wege genügt allein; fehlt von den zwei Merkmalen eines Wegs eines, genügt er nicht. -/
theorem nachweis_wege :
    nachweis { lageOhneNachweis with schriftlich := true, lautetAufNamenOderFirma := true } = .erbracht ∧
    nachweis { lageOhneNachweis with schriftlich := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with lautetAufNamenOderFirma := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with muendlichVorBehoerde := true, aktenvermerk := true } = .erbracht ∧
    nachweis { lageOhneNachweis with muendlichVorBehoerde := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with aktenvermerk := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with berufsmaessigerParteienvertreter := true, beruftSichAufVollmacht := true } = .erbracht ∧
    nachweis { lageOhneNachweis with berufsmaessigerParteienvertreter := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with beruftSichAufVollmacht := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with voraussetzungAbs4 := true, behoerdeSiehtAb := true } = .erbracht ∧
    nachweis { lageOhneNachweis with voraussetzungAbs4 := true } = .mangelBehebungVeranlassen ∧
    nachweis { lageOhneNachweis with behoerdeSiehtAb := true } = .mangelBehebungVeranlassen := by
  decide

/-- **Satz (Abs 2 Satz 2):** Ohne Nachweis folgt die Behebung des Mangels, nie ein anderer Ausgang. -/
theorem mangel_ist_verbesserung : nachweis lageOhneNachweis = .mangelBehebungVeranlassen := by
  decide

/-! ## Rechtsbeistand und Erklärungen des Vollmachtgebers (§ 10 Abs 5, 6) und Rollen (§ 12) -/

/-- § 10 Abs 5 AVG: Die Beteiligten können sich eines Rechtsbeistandes bedienen und in seiner Begleitung vor der Behörde erscheinen; für Nichtbeteiligte sagt die Vorschrift nichts (`none`).
    @key p10/abs5 -/
def rechtsbeistandErlaubt (beteiligter : Bool) : Option Bool :=
  if beteiligter then some true else none

/-- **Satz (Abs 5):** Beteiligte dürfen, für Dritte sagt § 10 Abs 5 nichts. -/
theorem rechtsbeistand_beispiele : rechtsbeistandErlaubt true = some true ∧ rechtsbeistandErlaubt false = none := by
  decide

/-- § 10 Abs 6 AVG: Die Bestellung eines Bevollmächtigten (`bevollmaechtigterBestellt`) schließt nicht aus, dass der Vollmachtgeber im eigenen Namen Erklärungen abgibt. Ergebnis: `some true`, wenn die Bestellung die Erklärung
    nicht ausschließt; `none`, wenn keine Bestellung vorliegt (dann sagt Abs 6 nichts). Ob die Erklärung wirksam ist, sagt Abs 6 nicht; das richtet sich nach § 9 (Handlungsfähigkeit).
    @key p10/abs6 -/
def vollmachtgeberErklaerungNichtAusgeschlossen (bevollmaechtigterBestellt : Bool) : Option Bool :=
  if bevollmaechtigterBestellt then some true else none

/-- **Satz (Abs 6):** Mit Bestellung schließt § 10 Abs 6 die Erklärung nicht aus; ohne Bestellung sagt er nichts. -/
theorem bestellung_schliesst_nicht_aus :
    vollmachtgeberErklaerungNichtAusgeschlossen true = some true ∧ vollmachtgeberErklaerungNichtAusgeschlossen false = none := by
  decide

/-- Die Rollen, auf die § 12 abstellt. -/
inductive Rolle where
  | beteiligter
  | gesetzlicherVertreter
  | bevollmaechtigter
  /-- Jede andere Rolle (Zeuge, Sachverständiger, …). -/
  | andere
  deriving DecidableEq, Repr

/-- § 12 AVG: Die Vorschriften des AVG über die Beteiligten sind auch auf deren gesetzliche Vertreter und Bevollmächtigte zu beziehen; für andere Rollen sagt § 12 nichts (`none`).
    @key p12/t1 -/
def beteiligtenvorschriftenGelten (r : Rolle) : Option Bool :=
  match r with
  | .beteiligter => some true
  | .gesetzlicherVertreter => some true
  | .bevollmaechtigter => some true
  | .andere => none

/-- **Satz (§ 12):** Gesetzliche Vertreter und Bevollmächtigte sind den Beteiligten gleichgestellt; für andere Rollen bleibt es ungeregelt, nicht „gilt nicht“. -/
theorem gleichstellung_beispiele :
    beteiligtenvorschriftenGelten .beteiligter = some true ∧ beteiligtenvorschriftenGelten .gesetzlicherVertreter = some true ∧ beteiligtenvorschriftenGelten .bevollmaechtigter = some true ∧
    beteiligtenvorschriftenGelten .andere = none := by
  decide

/-! ## Kurator und Obsorge (§ 11) -/

/-- Die Befugnis der Behörde nach § 11. -/
inductive Befugnis where
  /-- Die Behörde kann die Betrauung mit der Obsorge oder die Bestellung eines Erwachsenenvertreters oder Kurators beim zuständigen Gericht veranlassen. -/
  | kannVeranlassen
  /-- Weder der erste noch der zweite Fall liegt vor, oder die Sache ist nicht wichtig genug: § 11 gibt die Befugnis nicht. -/
  | keineBefugnisNachDieserVorschrift
  /-- Die Wichtigkeit der Sache ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 AVG: Soll gegen einen schutzberechtigten Beteiligten ohne gesetzlichen Vertreter (`schutzberechtigtOhneVertreter`) oder gegen eine Person unbekannten Aufenthalts (`aufenthaltUnbekannt`) eine
    Amtshandlung vorgenommen werden, kann die Behörde, wenn die Wichtigkeit der Sache es erfordert (`wichtigkeit`, Wertung), die Bestellung beim zuständigen Gericht veranlassen.
    @key p11/t1 -/
def kuratorBefugnis (schutzberechtigtOhneVertreter aufenthaltUnbekannt : Bool) (wichtigkeit : Wertung) : Befugnis :=
  if schutzberechtigtOhneVertreter || aufenthaltUnbekannt then
    match wichtigkeit with
    | .ja => .kannVeranlassen
    | .nein => .keineBefugnisNachDieserVorschrift
    | .offen => .offen
  else .keineBefugnisNachDieserVorschrift

instance : Verfeinerbar Befugnis := Verfeinerbar.flach Befugnis.offen

/-- **Satz (§ 11, Grenzfälle):** Beide Fälle, Wichtigkeit ja, nein und offen; ohne einen der Fälle nie die Befugnis, auch bei Wichtigkeit. -/
theorem kurator_beispiele :
    kuratorBefugnis true false .ja = .kannVeranlassen ∧ kuratorBefugnis false true .ja = .kannVeranlassen ∧
    kuratorBefugnis true false .nein = .keineBefugnisNachDieserVorschrift ∧ kuratorBefugnis true false .offen = .offen ∧
    kuratorBefugnis false false .ja = .keineBefugnisNachDieserVorschrift ∧ kuratorBefugnis false false .offen = .keineBefugnisNachDieserVorschrift := by
  decide

/-- **Satz (Monotonie):** Wer die Wichtigkeit entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem kurator_monoton (s a : Bool) : Monoton (kuratorBefugnis s a) := by
  intro w w' h
  show kuratorBefugnis s a w = .offen ∨ kuratorBefugnis s a w = kuratorBefugnis s a w'
  rcases h with rfl | rfl
  · cases s <;> cases a <;> simp [kuratorBefugnis]
  · exact Or.inr rfl

end AustrianLawLean.AVG.Vertretung

