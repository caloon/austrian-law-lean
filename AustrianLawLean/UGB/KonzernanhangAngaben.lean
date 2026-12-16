import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.RechnungslegungBausteine
import AustrianLawLean.UGB.KonsolidierungZusammenfassung

/-!
# Konzernanhang: Methoden, Unternehmen, Anteilsbesitz und weitere Angaben (§§ 265, 266 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 265 (`NOR40167698`), § 266 (`NOR40181529`).

Achter Titel des Dritten Abschnitts. Modelliert sind die Fälle, in denen der Konzernanhang eine Angabe machen muss, weglassen darf oder anders zu beziehen hat: die Pflichtangaben je Sachverhalt, die Erleichterungen bei nicht wesentlichem
und nicht offenlegungspflichtigem Anteilsbesitz, die Schutzklausel und die Besonderheiten des § 266. Wiederverwendet sind `KonsolidierungZusammenfassung.wesentlichkeitsausnahme` und der Baustein `RechnungslegungBausteine.befugnis`.

Zitate:
* **§ 265 UGB:**
  * § 265 Abs 1 Satz 1: „Im Konzernanhang sind die Konzernbilanz und die Konzern-Gewinn- und Verlustrechnung sowie die darauf angewandten Bilanzierungs- und Bewertungsmethoden so zu erläutern, daß ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Konzerns vermittelt wird.“
  * § 265 Abs 1 Satz 2: „Insbesondere sind anstelle der Angabe nach § 237 Abs. 1 Z 1 anzugeben:“
  * § 265 Abs 1 Z 1: „die auf die Posten der Konzernbilanz und der Konzern-Gewinn- und Verlustrechnung angewandten Bilanzierungs- und Bewertungsmethoden;“
  * § 265 Abs 1 Z 2: „die Grundlagen für die Umrechnung in Euro, sofern der Konzernabschluß Posten enthält, denen Beträge zugrunde liegen, die auf fremde Währung lauten oder ursprünglich auf fremde Währung lauteten;“
  * § 265 Abs 1 Z 3: „Änderungen der Bilanzierungs-, Bewertungs- und Zusammenfassungs(Konsolidierungs)methoden; diese sind zu begründen und ihr Einfluß auf die Vermögens-, Finanz- und Ertragslage des Konzerns ist gesondert darzustellen.“
  * § 265 Abs 2 Satz 1: „Im Konzernanhang sind ferner anstelle der Angabe nach § 238 Abs. 1 Z 4 anzugeben:“
  * § 265 Abs 2 Z 1 Satz 1: „Name und Sitz der in den Konzernabschluß einbezogenen Unternehmen, der Anteil am Kapital der Tochterunternehmen, der dem Mutterunternehmen und den in den Konzernabschluß einbezogenen Tochterunternehmen gehört oder für Rechnung dieser Unternehmen von einer anderen Person gehalten wird, sowie der zur Einbeziehung in den Konzernabschluß verpflichtende Sachverhalt, sofern die Einbeziehung nicht auf einer der Kapitalbeteiligung entsprechenden Mehrheit der Stimmrechte beruht.“
  * § 265 Abs 2 Z 1 Satz 2: „Diese Angaben sind auch für Tochterunternehmen zu machen, die gemäß § 249 nicht einbezogen worden sind;“
  * § 265 Abs 2 Z 2 Satz 1: „Name und Sitz der assoziierten Unternehmen, der Anteil am Kapital der assoziierten Unternehmen, der dem Mutterunternehmen und den in den Konzernabschluß einbezogenen Tochter unternehmen gehört oder für Rechnung dieser Unternehmen von einer anderen Person gehalten wird.“
  * § 265 Abs 2 Z 2 Satz 2: „Die Anwendung des § 263 Abs. 2 ist jeweils anzugeben und zu begründen;“
  * § 265 Abs 2 Z 3: „Name und Sitz der Unternehmen, die gemäß § 262 nur anteilmäßig in den Konzernabschluß einbezogen worden sind, der Tatbestand, aus dem sich die Anwendung dieser Vorschrift ergibt, sowie der Anteil am Kapital dieser Unternehmen, der dem Mutterunternehmen und den in den Konzernabschluß einbezogenen Tochterunternehmen gehört oder für Rechnung dieser Unternehmen von einer anderen Person gehalten wird;“
  * § 265 Abs 2 Z 4 Satz 1: „Name und Sitz anderer als der unter den Z 1 bis 3 bezeichneten Unternehmen, bei denen das Mutterunternehmen, ein Tochterunternehmen oder für Rechnung eines dieser Unternehmen eine andere Person eine Beteiligung (§ 189a Z 2) besitzt, unter Angabe des Anteils am Kapital sowie der Höhe des Eigenkapitals und des Ergebnisses des letzten Geschäftsjahrs, für das ein Abschluß aufgestellt worden ist.“
  * § 265 Abs 2 Z 4 Satz 2: „Diese Angaben brauchen nicht gemacht zu werden“ (der Satz nennt weiter die Unwesentlichkeit nach § 189a Z 10; im RIS-Text steht dort „n icht“, deshalb nicht wörtlich zitiert)
  * § 265 Abs 2 Z 4 Satz 3: „Das Eigenkapital und das Ergebnis brauchen nicht angegeben zu werden, wenn das in Anteilsbesitz stehende Unternehmen seinen Jahresabschluß nicht offenzulegen hat und das Mutterunternehmen, das Tochterunternehmen oder die andere Person weniger als die Hälfte der Anteile an diesem Unternehmen besitzt.“
  * § 265 Abs 3 Satz 1: „Die in Abs. 2 verlangten Angaben können insoweit unterlassen werden, soweit die Angaben nach vernünftiger unternehmerischer Beurteilung geeignet sind, dem Mutterunternehmen, einem Tochterunternehmen oder einem anderen in Abs. 2 bezeichneten Unternehmen einen erheblichen Nachteil zuzufügen.“
  * § 265 Abs 3 Satz 2: „Die Anwendung der Ausnahmeregelung ist im Konzernanhang anzugeben.“
  * § 265 Abs 4 Satz 1: „Die Angaben gemäß Abs. 2 dürfen statt im Anhang auch in einer Aufstellung des Anteilsbesitzes gesondert gemacht werden.“
  * § 265 Abs 4 Satz 2: „Die Aufstellung ist Bestandteil des Anhangs.“
  * § 265 Abs 4 Satz 3: „Auf die besondere Aufstellung des Anteilsbesitzes und den Ort ihrer Hinterlegung ist im Anhang hinzuweisen.“
* **§ 266 UGB:**
  * § 266 Satz 1: „Bei den Angaben, die gemäß § 251 Abs. 1 in Verbindung mit den §§ 237 bis 240 zu machen sind, gelten folgende Besonderheiten:“
  * § 266 Z 1: „die Angabe nach § 238 Abs. 1 Z 9 hat sich auf das Ergebnis des Mutterunternehmens zu beziehen;“
  * § 266 Z 2 Satz 1: „bei den Angaben nach § 237 Abs. 1 Z 3 und nach § 239 Abs. 1 Z 4 ist nur die Höhe der Beträge anzugeben, die das Mutterunternehmen und seine Tochterunternehmen den Mitgliedern des Vorstands, des Aufsichtsrats oder ähnlicher Einrichtungen des Mutterunternehmens gewährt haben.“
  * § 266 Z 2 Satz 2: „§ 239 Abs. 1 Z 4 lit. a dritter Satz bleibt unberücksichtigt.“
  * § 266 Z 2 Satz 3: „§ 242 Abs. 4 ist sinngemäß anzuwenden.“
  * § 266 Z 2 Satz 4: „Außer den Bezügen für das Geschäftsjahr sind die weiteren Bezüge anzugeben, die im Geschäftsjahr gewährt, bisher aber in keinem Konzernabschluss angegeben worden sind;“
  * § 266 Z 3: „bei der Angabe nach § 237 Abs. 1 Z 5 ist auf Verbindlichkeiten Bedacht zu nehmen, für die von den in den Konzernabschluss einbezogenen Unternehmen dingliche Sicherheiten bestellt sind;“
  * § 266 Z 4: „bei den Angaben nach § 237 Abs. 1 Z 6 und § 239 Abs. 1 Z 1 und 3 ist auf die Beschäftigten der in den Konzernabschluss einbezogenen Unternehmen Bezug zu nehmen; die durchschnittliche Zahl der Arbeitnehmer von gemäß § 262 nur anteilig einbezogenen Unternehmen ist gesondert anzugeben;“
  * § 266 Z 5: „bei der Angabe von Geschäften von in den Konzernabschluss einbezogenen Unternehmen und mit nahe stehenden Unternehmen und Personen (§ 238 Abs. 1 Z 12) werden Geschäfte, die bei der Konsolidierung weggelassen werden, nicht berücksichtigt; § 238 Abs. 3 ist nicht anzuwenden;“
  * § 266 Z 6: „die Angaben nach § 238 Abs. 1 Z 15 bis 17 und 19 bis 21, § 239 Abs. 1 Z 2 und Z 5 und § 241 Z 2, 4, 5 und 6 können unterbleiben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 265 (0 Treffer), § 266 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* Keine Rechtssätze: Unter der Norm „UGB §N“ ist im RIS (Justiz) nichts verzeichnet; das heißt nur, dass unter dieser Norm nichts steht, nicht, dass es keine Rechtsprechung gibt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (Rechtsprechung zu diesen Paragraphen ist unter „UGB §N“ nicht verzeichnet):
* § 265 Abs 2 Z 4 Satz 3: „wenn das in Anteilsbesitz stehende Unternehmen seinen Jahresabschluß nicht offenzulegen hat und das Mutterunternehmen, das Tochterunternehmen oder die andere Person weniger als die Hälfte der Anteile an diesem Unternehmen besitzt“: Das Modell liest „und“ als beide Voraussetzungen zugleich und „weniger als die Hälfte“ als unter 500 Promille.
* § 265 Abs 3 Satz 1: „können insoweit unterlassen werden, soweit“ ist teilbar (einzelne Angaben); das Modell entscheidet je Angabe. Der „Nachteil“ nach „vernünftiger unternehmerischer Beurteilung“ ist eine Wertung.
* § 265 Abs 2 Z 1 Satz 2 endet mit einem Strichpunkt und schließt an Satz 1 an: Das Modell führt die Angabe zu nicht einbezogenen Tochterunternehmen als eigene Pflichtangabe.
* § 266 Z 2: Satz 1 spricht von den Beträgen für „Mitgliedern des Vorstands, des Aufsichtsrats oder ähnlicher Einrichtungen des Mutterunternehmens“; ob Beträge für Organmitglieder von Tochterunternehmen erfasst sind, sagt er nicht (das Modell: nein, nur Organe des Mutterunternehmens).
* § 266 Z 5 nimmt Geschäfte aus, die bei der Konsolidierung weggelassen werden; was für die übrigen gilt, regelt § 238 Abs 1 Z 12, das hier nicht modelliert ist (`none`).

## Befunde

* **Pflichtangaben (`angabepflicht`, `anhang_pflichtangaben_beispiele`, `anhang_befreiung_nur_bei_assoziierten`):** Methoden und einbezogene Unternehmen sind immer anzugeben; Umrechnung, Methodenänderung, nicht einbezogene Tochterunternehmen, assoziierte und nur anteilmäßig einbezogene Unternehmen nur, wenn es sie gibt; die Befreiung des § 263 Abs 2 nur bei assoziierten Unternehmen.
* **Übriger Anteilsbesitz (`uebrigerAnteilsbesitz`, `anhang_besitz_monoton`, `eigenkapitalUndErgebnis`, `anhang_ek_grenzen`, `anhang_ek_erleichterung_schlaegt_offen`, `anhang_ek_monoton`):** Name, Sitz und Anteil entfallen bei Unwesentlichkeit; Eigenkapital und Ergebnis zusätzlich, wenn das Unternehmen nicht offenlegungspflichtig ist und der Anteil unter der Hälfte (499 Promille: entbehrlich, 500: anzugeben). Die Erleichterung des Satzes 3 steht fest vor der offenen Wesentlichkeit.
* **Schutzklausel (`schutzklausel`, `anhang_schutz_beidseitig`, `anhang_schutz_monoton`, `schutzklauselHinweisPflicht`, `anhang_schutz_hinweis`):** Nur Angaben nach Abs 2 können unterbleiben, und nur bei erheblichem Nachteil; die Angaben nach Abs 1 sind nicht erfasst (`ausgeschlossen`, auch bei offener Wertung). Das Unterlassen ist im Anhang anzugeben.
* **Aufstellung des Anteilsbesitzes (`ortZulaessig`, `istBestandteilDesAnhangs`, `hinweisImAnhangPflicht`, `anhang_ort`):** Beide Orte sind zulässig; die Aufstellung ist Bestandteil des Anhangs; der Hinweis ist nur bei der besonderen Aufstellung nötig.
* **Besonderheiten des § 266 (`bezug`, `anhang_bezug_beispiele`, `bezugAngabepflichtig`, `anhang_bezug_angabe`, `sicherheitErfasst`, `arbeitnehmerGesondert`, `geschaeftBerücksichtigt`, `anhang_z3_z4_z5`, `kannUnterbleiben`, `anhang_unterbleiben_grenzen`):** Je Angabe nennt § 266 einen Bezug (Mutterunternehmen, Organe des Mutterunternehmens, einbezogene Unternehmen); für alle anderen Angaben sagt er nichts (`none`). Z 6 ist eine Liste von Ziffern mit Lücken (§ 238 Abs 1 Z 18, § 239 Abs 1 Z 1, 3 und 4, § 241 Z 1 und 3 gehören nicht dazu).

**Annahmen:**
* Alle Tatsachen sind Eingaben (`Konzern`, `Bezugsposten` ohne Voreinstellungen); Wesentlichkeit und erheblicher Nachteil sind `Wertung`. Anteile in Promille.
* Die Ziffern der §§ 237 bis 241 sind als Zahlen (Paragraph, Ziffer) geführt; der Inhalt dieser Angaben ist nicht Gegenstand dieses Moduls (andere Pakete).
* Die Schutzklausel liest „können … soweit“ wie der Baustein `befugnis`: Die Voraussetzung ist notwendig; das Ermessen ist nicht modelliert.

## Mutationstest

`tools/mutiere.py` (123 Mutanten, 115 gültig, 8 ungültig, alle 115 gültigen getötet; im ersten Lauf überlebten 7, die Ausgangswerte (`schlichterKonzern`, `bezugsposten`), den Anteilsbesitz und die Ziffern des § 241 betrafen; `anhang_mutationstest` hält sie fest). Satz ohne brechenden Mutanten: `anhang_besitz_monoton` (Monotoniesatz).

## Nicht modelliert

* @nicht-modelliert p265/abs1/satz1: Das Erläuterungsziel („so zu erläutern, daß ein möglichst getreues Bild der Vermögens-, Finanz- und Ertragslage des Konzerns vermittelt wird“) ist ein unbestimmter Maßstab ohne Zahl, Frist oder prüfbares Merkmal; die konkreten Pflichtangaben stehen in Satz 2 und in Abs 2 und sind modelliert (`angabepflicht`).
* @nicht-modelliert p266/z2/satz2: Verweis auf § 239 Abs 1 Z 4 lit a dritter Satz (bleibt unberücksichtigt); der Inhalt dieser Ausnahme liegt in § 239 (anderes Paket), hier gäbe es nur den Verweis.
* @nicht-modelliert p266/z2/satz3: Verweis auf § 242 Abs 4 (sinngemäße Anwendung); der Inhalt liegt in § 242 (anderes Paket), hier gäbe es nur den Verweis.
* Der Inhalt der Angaben nach den §§ 237 bis 241 (nur die Besonderheiten des § 266 sind modelliert), die Berechnung der Anteile am Kapital und der Ausweis im Einzelnen.
* Das Ermessen, ob die Schutzklausel in Anspruch genommen wird, und die Teilung der Angaben („soweit“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 265, 266 UGB (Konzernanhang: Pflichtangaben, Anteilsbesitz, Schutzklausel, Besonderheiten; keine Rechtsprechung unter „UGB §N“) | `anhang_pflichtangaben_beispiele`, `anhang_ek_grenzen`, `anhang_schutz_beidseitig`, `anhang_bezug_beispiele`, `anhang_unterbleiben_grenzen`

namespace AustrianLawLean.UGB.KonzernanhangAngaben

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.UGB.RechnungslegungBausteine (Befugnis befugnis befugnis_monoton)
open AustrianLawLean.UGB.KonsolidierungZusammenfassung (Anwendung wesentlichkeitsausnahme)

/-! ## § 265 Abs 1: Angaben zu Methoden -/

/-- Eine Pflichtangabe nach § 265 Abs 1 und Abs 2. -/
inductive Angabe where
  /-- Abs 1 Z 1: die auf die Posten angewandten Bilanzierungs- und Bewertungsmethoden. -/
  | bilanzierungsBewertungsmethoden
  /-- Abs 1 Z 2: die Grundlagen für die Umrechnung in Euro. -/
  | umrechnungInEuro
  /-- Abs 1 Z 3: Änderungen der Bilanzierungs-, Bewertungs- und Konsolidierungsmethoden, begründet, mit Einfluss auf die Vermögens-, Finanz- und Ertragslage. -/
  | methodenaenderung
  /-- Abs 2 Z 1 Satz 1: Name, Sitz und Kapitalanteil der einbezogenen Unternehmen, bei einer Einbeziehung nicht aufgrund der Stimmrechtsmehrheit der zur Einbeziehung verpflichtende Sachverhalt. -/
  | einbezogeneUnternehmen
  /-- Abs 2 Z 1 Satz 2: dieselben Angaben für Tochterunternehmen, die nach § 249 nicht einbezogen sind. -/
  | nichtEinbezogeneTochterunternehmen
  /-- Abs 2 Z 2 Satz 1: Name, Sitz und Kapitalanteil der assoziierten Unternehmen. -/
  | assoziierteUnternehmen
  /-- Abs 2 Z 2 Satz 2: Anwendung und Begründung der Befreiung nach § 263 Abs 2. -/
  | befreiungAssoziierte
  /-- Abs 2 Z 3: Name, Sitz, Tatbestand und Kapitalanteil der nur anteilmäßig einbezogenen Unternehmen. -/
  | anteilmaessigEinbezogene
  deriving DecidableEq, Repr

/-- Die Tatsachen des Konzerns, von denen die Pflichtangaben abhängen. -/
structure Konzern where
  /-- Z 2: Der Konzernabschluss enthält Posten, denen Beträge in fremder Währung zugrunde liegen oder lagen. -/
  fremdwaehrungsposten : Bool
  /-- Z 3: Bilanzierungs-, Bewertungs- oder Konsolidierungsmethoden haben sich geändert. -/
  methodenGeaendert : Bool
  /-- Abs 2 Z 1 Satz 2: Es gibt Tochterunternehmen, die gemäß § 249 nicht einbezogen sind. -/
  tochterNichtEinbezogen : Bool
  /-- Abs 2 Z 2: Es gibt assoziierte Unternehmen. -/
  assoziierteVorhanden : Bool
  /-- Abs 2 Z 2 Satz 2: Die Befreiung des § 263 Abs 2 wurde angewandt. -/
  befreiungAngewandt : Bool
  /-- Abs 2 Z 3: Es gibt nur anteilmäßig (§ 262) einbezogene Unternehmen. -/
  anteilmaessigVorhanden : Bool
  deriving DecidableEq, Repr

/-- § 265 Abs 1 Satz 2 Z 1 bis 3 und Abs 2 Z 1 bis 3: Welche Angabe der Konzernanhang machen muss. Z 1 und die Angaben zu den einbezogenen Unternehmen gelten immer; die übrigen nur, wenn ihr Sachverhalt vorliegt
    („sofern“, „nicht einbezogen“, „assoziiert“, „anteilmäßig“): Fehlt er, ist die Vorschrift nicht einschlägig (`nein`), nicht „offen“.
    @key 10001702/p265/abs1/satz2, 10001702/p265/abs1/z1, 10001702/p265/abs1/z2, 10001702/p265/abs1/z3, 10001702/p265/abs2/satz1, 10001702/p265/abs2/z1/satz1, 10001702/p265/abs2/z1/satz2,
    @key 10001702/p265/abs2/z2/satz1, 10001702/p265/abs2/z2/satz2, 10001702/p265/abs2/z3 -/
def angabepflicht (k : Konzern) : Angabe → Bool
  | .bilanzierungsBewertungsmethoden => true
  | .umrechnungInEuro => k.fremdwaehrungsposten
  | .methodenaenderung => k.methodenGeaendert
  | .einbezogeneUnternehmen => true
  | .nichtEinbezogeneTochterunternehmen => k.tochterNichtEinbezogen
  | .assoziierteUnternehmen => k.assoziierteVorhanden
  | .befreiungAssoziierte => k.assoziierteVorhanden && k.befreiungAngewandt
  | .anteilmaessigEinbezogene => k.anteilmaessigVorhanden

/-- Ein Konzern ohne Sonderfälle: nur die immer verlangten Angaben. -/
def schlichterKonzern : Konzern :=
  { fremdwaehrungsposten := false, methodenGeaendert := false, tochterNichtEinbezogen := false, assoziierteVorhanden := false,
    befreiungAngewandt := false, anteilmaessigVorhanden := false }

/-- Ein Konzern mit allen Sonderfällen. -/
def vollerKonzern : Konzern :=
  { fremdwaehrungsposten := true, methodenGeaendert := true, tochterNichtEinbezogen := true, assoziierteVorhanden := true,
    befreiungAngewandt := true, anteilmaessigVorhanden := true }

theorem anhang_pflichtangaben_beispiele :
    angabepflicht schlichterKonzern .bilanzierungsBewertungsmethoden = true ∧ angabepflicht schlichterKonzern .einbezogeneUnternehmen = true ∧
    angabepflicht schlichterKonzern .umrechnungInEuro = false ∧ angabepflicht schlichterKonzern .methodenaenderung = false ∧
    angabepflicht schlichterKonzern .nichtEinbezogeneTochterunternehmen = false ∧ angabepflicht schlichterKonzern .assoziierteUnternehmen = false ∧
    angabepflicht schlichterKonzern .anteilmaessigEinbezogene = false ∧
    angabepflicht vollerKonzern .umrechnungInEuro = true ∧ angabepflicht vollerKonzern .methodenaenderung = true ∧
    angabepflicht vollerKonzern .nichtEinbezogeneTochterunternehmen = true ∧ angabepflicht vollerKonzern .assoziierteUnternehmen = true ∧
    angabepflicht vollerKonzern .befreiungAssoziierte = true ∧ angabepflicht vollerKonzern .anteilmaessigEinbezogene = true := by decide

/-- Die Befreiung nach § 263 Abs 2 ist nur bei assoziierten Unternehmen anzugeben. -/
theorem anhang_befreiung_nur_bei_assoziierten (k : Konzern) (h : k.assoziierteVorhanden = false) : angabepflicht k .befreiungAssoziierte = false := by
  simp [angabepflicht, h]

/-! ## § 265 Abs 2 Z 4: Übriger Anteilsbesitz -/

/-- § 265 Abs 2 Z 4: Name und Sitz anderer Unternehmen, an denen das Mutterunternehmen, ein Tochterunternehmen oder für deren Rechnung eine andere Person eine Beteiligung (§ 189a Z 2) besitzt, mit Anteil am Kapital
    (Satz 1); diese Angaben brauchen nicht gemacht zu werden, wenn sie nicht wesentlich sind (Satz 2). `besitz` heißt: Es gibt einen solchen Anteilsbesitz.
    @key 10001702/p265/abs2/z4/satz1, 10001702/p265/abs2/z4/satz2 -/
def uebrigerAnteilsbesitz (besitz : Bool) (wesentlich : Wertung) : Anwendung :=
  if besitz then wesentlichkeitsausnahme wesentlich else .nichtEinschlaegig

theorem anhang_besitz_monoton (b : Bool) : Monoton (uebrigerAnteilsbesitz b) := by
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show uebrigerAnteilsbesitz b w = Anwendung.offen ∨ uebrigerAnteilsbesitz b w = uebrigerAnteilsbesitz b w'
  rcases h' with rfl | rfl
  · cases b <;> simp [uebrigerAnteilsbesitz, wesentlichkeitsausnahme]
  · exact Or.inr rfl

/-- § 265 Abs 2 Z 4 Satz 1 und 3: Das Eigenkapital und das Ergebnis des letzten Geschäftsjahrs, für das ein Abschluss aufgestellt worden ist, sind zusätzlich anzugeben (Satz 1), brauchen aber nicht angegeben zu werden,
    wenn das in Anteilsbesitz stehende Unternehmen seinen Jahresabschluss nicht offenzulegen hat und der Konzern weniger als die Hälfte der Anteile besitzt (Satz 3, beide Voraussetzungen; unter 500 Promille). Die Erleichterung
    des Satzes 3 steht fest vor der offenen Wesentlichkeit: Greift sie, ist das Ergebnis entbehrlich, auch wenn die Wesentlichkeit offen ist.
    @key 10001702/p265/abs2/z4/satz3 -/
def eigenkapitalUndErgebnis (besitz : Bool) (wesentlich : Wertung) (offenlegungspflichtig : Bool) (anteilPromille : Nat) : Anwendung :=
  if !besitz then .nichtEinschlaegig
  else
    let erleichtert := !offenlegungspflichtig && anteilPromille < 500
    match wesentlichkeitsausnahme wesentlich with
    | .entbehrlich => .entbehrlich
    | .offen => if erleichtert then .entbehrlich else .offen
    | _ => if erleichtert then .entbehrlich else .anzuwenden

theorem anhang_ek_monoton (b o : Bool) (p : Nat) : Monoton (fun w => eigenkapitalUndErgebnis b w o p) := by
  intro w w' h
  have h' : w = .offen ∨ w = w' := h
  show eigenkapitalUndErgebnis b w o p = Anwendung.offen ∨ eigenkapitalUndErgebnis b w o p = eigenkapitalUndErgebnis b w' o p
  rcases h' with rfl | rfl
  · cases b <;> cases o <;> cases w' <;> by_cases hp : p < 500 <;> simp [eigenkapitalUndErgebnis, wesentlichkeitsausnahme, hp]
  · exact Or.inr rfl

/-- Beidseitig an 500 Promille: Mit der Hälfte der Anteile besteht die Erleichterung nicht, darunter nur, wenn das Unternehmen nicht offenlegungspflichtig ist. -/
theorem anhang_ek_grenzen :
    eigenkapitalUndErgebnis true .ja false 499 = .entbehrlich ∧ eigenkapitalUndErgebnis true .ja false 500 = .anzuwenden ∧
    eigenkapitalUndErgebnis true .ja true 499 = .anzuwenden ∧ eigenkapitalUndErgebnis true .nein true 600 = .entbehrlich ∧
    eigenkapitalUndErgebnis false .ja false 499 = .nichtEinschlaegig := by decide

/-- Greift Satz 3, bleibt die offene Wesentlichkeit ohne Bedeutung; sonst bleibt sie offen. -/
theorem anhang_ek_erleichterung_schlaegt_offen :
    eigenkapitalUndErgebnis true .offen false 100 = .entbehrlich ∧ eigenkapitalUndErgebnis true .offen true 100 = .offen := by decide

/-! ## § 265 Abs 3 und 4: Schutzklausel und Aufstellung des Anteilsbesitzes -/

/-- § 265 Abs 3 Satz 1: Die in Abs 2 verlangten Angaben können unterlassen werden, soweit sie nach vernünftiger unternehmerischer Beurteilung geeignet sind, dem Mutterunternehmen, einem Tochterunternehmen oder einem anderen
    in Abs 2 bezeichneten Unternehmen einen erheblichen Nachteil zuzufügen. Die Voraussetzung ist notwendig (Befugnis, erheblicher Nachteil als Wertung); die Angaben nach Abs 1 sind nicht erfasst.
    @key 10001702/p265/abs3/satz1 -/
def schutzklausel (angabeAusAbs2 : Bool) (erheblicherNachteil : Wertung) : Befugnis :=
  befugnis (Wertung.und (Wertung.ofBool angabeAusAbs2) erheblicherNachteil)

theorem anhang_schutz_monoton (b : Bool) : Monoton (schutzklausel b) := by
  intro w w' h
  exact befugnis_monoton _ _ (Wertung.und_mono (Wertung.verfeinert_refl _) h)

theorem anhang_schutz_beidseitig :
    schutzklausel true .ja = .besteht ∧ schutzklausel true .nein = .ausgeschlossen ∧ schutzklausel false .ja = .ausgeschlossen ∧
    schutzklausel true .offen = .offen ∧ schutzklausel false .offen = .ausgeschlossen := by decide

/-- § 265 Abs 3 Satz 2: Die Anwendung der Ausnahmeregelung ist im Konzernanhang anzugeben: genau dann, wenn Angaben unterlassen wurden.
    @key 10001702/p265/abs3/satz2 -/
def schutzklauselHinweisPflicht (unterlassen : Bool) : Bool := unterlassen

theorem anhang_schutz_hinweis : schutzklauselHinweisPflicht true = true ∧ schutzklauselHinweisPflicht false = false := by decide

/-- Der Ort der Angaben nach Abs 2. -/
inductive Ort where
  /-- Im Konzernanhang selbst. -/
  | imAnhang
  /-- In einer besonderen Aufstellung des Anteilsbesitzes (Abs 4 Satz 1: „dürfen … auch“). -/
  | besondereAufstellung
  deriving DecidableEq, Repr

/-- § 265 Abs 4 Satz 1: Die Angaben nach Abs 2 dürfen statt im Anhang auch in einer Aufstellung des Anteilsbesitzes gesondert gemacht werden: beide Orte sind zulässig.
    @key 10001702/p265/abs4/satz1 -/
def ortZulaessig : Ort → Bool
  | .imAnhang => true
  | .besondereAufstellung => true

/-- § 265 Abs 4 Satz 2: Die Aufstellung ist Bestandteil des Anhangs.
    @key 10001702/p265/abs4/satz2 -/
def istBestandteilDesAnhangs : Ort → Bool
  | _ => true

/-- § 265 Abs 4 Satz 3: Auf die besondere Aufstellung und den Ort ihrer Hinterlegung ist im Anhang hinzuweisen: nur bei der besonderen Aufstellung.
    @key 10001702/p265/abs4/satz3 -/
def hinweisImAnhangPflicht : Ort → Bool
  | .imAnhang => false
  | .besondereAufstellung => true

theorem anhang_ort :
    ortZulaessig .imAnhang = true ∧ ortZulaessig .besondereAufstellung = true ∧ istBestandteilDesAnhangs .besondereAufstellung = true ∧
    hinweisImAnhangPflicht .besondereAufstellung = true ∧ hinweisImAnhangPflicht .imAnhang = false := by decide

/-! ## § 266: Besonderheiten bei den weiteren Angaben -/

/-- Auf wen sich eine Angabe im Konzernanhang bezieht (§ 266). -/
inductive Bezug where
  /-- Z 1: das Ergebnis des Mutterunternehmens (Angabe nach § 238 Abs 1 Z 9). -/
  | mutterunternehmen
  /-- Z 2: die Beträge, die das Mutterunternehmen und seine Tochterunternehmen den Mitgliedern des Vorstands, des Aufsichtsrats oder ähnlicher Einrichtungen des Mutterunternehmens gewährt haben. -/
  | organeDesMutterunternehmens
  /-- Z 3, 4, 5: die in den Konzernabschluss einbezogenen Unternehmen. -/
  | einbezogeneUnternehmen
  deriving DecidableEq, Repr

/-- § 266 Satz 1 Z 1 bis 5: Die Besonderheit je Angabe nach den §§ 237 bis 240 (Paragraph, Ziffer). Z 1: § 238 Abs 1 Z 9 bezieht sich auf das Ergebnis des Mutterunternehmens. Z 2: § 237 Abs 1 Z 3 und § 239 Abs 1 Z 4 nur
    Beträge, die Mutter- und Tochterunternehmen den Organen des Mutterunternehmens gewährt haben. Z 3: § 237 Abs 1 Z 5 (dingliche Sicherheiten der einbezogenen Unternehmen). Z 4: § 237 Abs 1 Z 6 und § 239 Abs 1 Z 1 und 3
    (Beschäftigte der einbezogenen Unternehmen). Z 5: § 238 Abs 1 Z 12 (Geschäfte der einbezogenen Unternehmen mit nahe stehenden Unternehmen und Personen). Für andere Angaben nennt § 266 keine Besonderheit (`none`).
    @key 10001702/p266/t1/satz1, 10001702/p266/z1, 10001702/p266/z2/satz1, 10001702/p266/z4 -/
def bezug (paragraph ziffer : Nat) : Option Bezug :=
  match paragraph, ziffer with
  | 238, 9 => some .mutterunternehmen
  | 237, 3 => some .organeDesMutterunternehmens
  | 239, 4 => some .organeDesMutterunternehmens
  | 237, 5 => some .einbezogeneUnternehmen
  | 237, 6 => some .einbezogeneUnternehmen
  | 239, 1 => some .einbezogeneUnternehmen
  | 239, 3 => some .einbezogeneUnternehmen
  | 238, 12 => some .einbezogeneUnternehmen
  | _, _ => none

theorem anhang_bezug_beispiele :
    bezug 238 9 = some .mutterunternehmen ∧ bezug 237 3 = some .organeDesMutterunternehmens ∧ bezug 239 4 = some .organeDesMutterunternehmens ∧
    bezug 237 5 = some .einbezogeneUnternehmen ∧ bezug 237 6 = some .einbezogeneUnternehmen ∧ bezug 239 1 = some .einbezogeneUnternehmen ∧
    bezug 239 3 = some .einbezogeneUnternehmen ∧ bezug 238 12 = some .einbezogeneUnternehmen ∧
    bezug 237 4 = none ∧ bezug 239 2 = none ∧ bezug 238 10 = none := by decide

/-- Ein Bezug, den ein Organmitglied des Mutterunternehmens erhalten hat. -/
structure Bezugsposten where
  betragCent : Nat
  /-- Gewährt vom Mutterunternehmen oder von einem Tochterunternehmen. -/
  vonMutterOderTochter : Bool
  /-- Empfänger ist Mitglied des Vorstands, des Aufsichtsrats oder einer ähnlichen Einrichtung des Mutterunternehmens. -/
  empfaengerOrganDesMutterunternehmens : Bool
  /-- Es ist ein Bezug für das Geschäftsjahr. -/
  fuerGeschaeftsjahr : Bool
  /-- Gewährt im Geschäftsjahr (auch für frühere Jahre). -/
  imGeschaeftsjahrGewaehrt : Bool
  /-- In einem Konzernabschluss schon angegeben. -/
  bisherAngegeben : Bool
  deriving DecidableEq, Repr

/-- § 266 Z 2 Satz 1 und 4: Anzugeben sind die vom Mutterunternehmen und seinen Tochterunternehmen den Organen des Mutterunternehmens gewährten Bezüge für das Geschäftsjahr, außerdem die weiteren Bezüge,
    die im Geschäftsjahr gewährt, bisher aber in keinem Konzernabschluss angegeben worden sind. Fehlt die Gewährung durch Mutter oder Tochter oder die Organstellung, ist der Bezug nicht erfasst (`nein`).
    @key 10001702/p266/z2/satz4 -/
def bezugAngabepflichtig (b : Bezugsposten) : Bool :=
  b.vonMutterOderTochter && b.empfaengerOrganDesMutterunternehmens &&
    (b.fuerGeschaeftsjahr || (b.imGeschaeftsjahrGewaehrt && !b.bisherAngegeben))

/-- Hilfsdefinition für die Beispiele: ein Bezug mit den fünf Merkmalen. -/
def bezugsposten (vonMT organ fuerGJ imGJ bisher : Bool) : Bezugsposten :=
  { betragCent := 100, vonMutterOderTochter := vonMT, empfaengerOrganDesMutterunternehmens := organ, fuerGeschaeftsjahr := fuerGJ,
    imGeschaeftsjahrGewaehrt := imGJ, bisherAngegeben := bisher }

theorem anhang_bezug_angabe :
    bezugAngabepflichtig (bezugsposten true true true true false) = true ∧
    bezugAngabepflichtig (bezugsposten true true false true false) = true ∧
    bezugAngabepflichtig (bezugsposten true true false true true) = false ∧
    bezugAngabepflichtig (bezugsposten true true false false false) = false ∧
    bezugAngabepflichtig (bezugsposten false true true true false) = false ∧
    bezugAngabepflichtig (bezugsposten true false true true false) = false := by decide

/-- § 266 Z 3: Bei der Angabe nach § 237 Abs 1 Z 5 ist auf Verbindlichkeiten Bedacht zu nehmen, für die von den einbezogenen Unternehmen dingliche Sicherheiten bestellt sind: Genau dann erfasst. Sonst richtet sich
    die Angabe nach § 237 Abs 1 Z 5 selbst (nicht modelliert): `none`.
    @key 10001702/p266/z3 -/
def sicherheitErfasst (dinglich bestelltVonEinbezogenem : Bool) : Option Bool :=
  if dinglich && bestelltVonEinbezogenem then some true else none

/-- § 266 Z 4: Die durchschnittliche Zahl der Arbeitnehmer von gemäß § 262 nur anteilig einbezogenen Unternehmen ist gesondert anzugeben: nur bei anteilmäßiger Einbeziehung (sonst `none`: § 266 sagt nichts).
    @key 10001702/p266/z4 -/
def arbeitnehmerGesondert (nurAnteiligEinbezogen : Bool) : Option Bool :=
  if nurAnteiligEinbezogen then some true else none

/-- § 266 Z 5: Bei der Angabe der Geschäfte mit nahe stehenden Unternehmen und Personen (§ 238 Abs 1 Z 12) werden Geschäfte, die bei der Konsolidierung weggelassen werden, nicht berücksichtigt (`some false`);
    für alle anderen Geschäfte entscheidet § 238 Abs 1 Z 12 (nicht modelliert: `none`). § 238 Abs 3 ist nicht anzuwenden.
    @key 10001702/p266/z5 -/
def geschaeftBerücksichtigt (beiKonsolidierungWeggelassen : Bool) : Option Bool :=
  if beiKonsolidierungWeggelassen then some false else none

theorem anhang_z3_z4_z5 :
    sicherheitErfasst true true = some true ∧ sicherheitErfasst true false = none ∧ sicherheitErfasst false true = none ∧
    arbeitnehmerGesondert true = some true ∧ arbeitnehmerGesondert false = none ∧
    geschaeftBerücksichtigt true = some false ∧ geschaeftBerücksichtigt false = none := by decide

/-- § 266 Z 6: Die Angaben nach § 238 Abs 1 Z 15 bis 17 und 19 bis 21, § 239 Abs 1 Z 2 und Z 5 und § 241 Z 2, 4, 5 und 6 können unterbleiben (Paragraph, Ziffer): Z 18 des § 238 und Z 3 des § 241 gehören nicht dazu.
    @key 10001702/p266/z6 -/
def kannUnterbleiben (paragraph ziffer : Nat) : Bool :=
  match paragraph with
  | 238 => (15 ≤ ziffer && ziffer ≤ 17) || (19 ≤ ziffer && ziffer ≤ 21)
  | 239 => ziffer == 2 || ziffer == 5
  | 241 => ziffer == 2 || ziffer == 4 || ziffer == 5 || ziffer == 6
  | _ => false

theorem anhang_unterbleiben_grenzen :
    kannUnterbleiben 238 14 = false ∧ kannUnterbleiben 238 15 = true ∧ kannUnterbleiben 238 17 = true ∧ kannUnterbleiben 238 18 = false ∧
    kannUnterbleiben 238 19 = true ∧ kannUnterbleiben 238 21 = true ∧ kannUnterbleiben 238 22 = false ∧
    kannUnterbleiben 239 1 = false ∧ kannUnterbleiben 239 2 = true ∧ kannUnterbleiben 239 3 = false ∧ kannUnterbleiben 239 5 = true ∧
    kannUnterbleiben 241 1 = false ∧ kannUnterbleiben 241 2 = true ∧ kannUnterbleiben 241 3 = false ∧ kannUnterbleiben 241 4 = true ∧
    kannUnterbleiben 241 6 = true ∧ kannUnterbleiben 241 7 = false ∧ kannUnterbleiben 237 5 = false := by decide


/-- Ergänzende Beispiele aus dem Mutationstest: Ausgangswerte, Anteilsbesitz, Ziffern des § 241. -/
theorem anhang_mutationstest :
    schlichterKonzern.befreiungAngewandt = false ∧ schlichterKonzern.fremdwaehrungsposten = false ∧ schlichterKonzern.anteilmaessigVorhanden = false ∧
    (bezugsposten true true true true false).betragCent = 100 ∧
    uebrigerAnteilsbesitz false .ja = .nichtEinschlaegig ∧ uebrigerAnteilsbesitz false .nein = .nichtEinschlaegig ∧
    uebrigerAnteilsbesitz true .nein = .entbehrlich ∧ uebrigerAnteilsbesitz true .offen = .offen ∧
    kannUnterbleiben 241 5 = true ∧ kannUnterbleiben 241 4 = true ∧ kannUnterbleiben 241 6 = true := by decide

end AustrianLawLean.UGB.KonzernanhangAngaben
