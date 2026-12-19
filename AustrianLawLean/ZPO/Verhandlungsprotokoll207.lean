import AustrianLawLean.ZPO.Vergleich204

/-!
# Verhandlungsprotokoll: Pflicht, Inhalt, Protokollierung, Unterschriften (§§ 207 bis 209 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 207 (`NOR40243649`), § 208 (`NOR40243650`), § 209 (`NOR40243651`).

Widerspruch, Berichtigung, Beweiskraft und die Beachtung des Protokollinhalts (§§ 210 bis 213) stehen in `AustrianLawLean.ZPO.ProtokollWiderspruch210`; der Vergleich in der Verhandlung (§ 204) in `AustrianLawLean.ZPO.Vergleich204`.

Zitate:
* **§ 207 ZPO:**
  * § 207 Abs 1 Satz 1: „Über jede mündliche Verhandlung vor Gericht ist ein Protokoll (Verhandlungsprotokoll) aufzunehmen.“
  * § 207 Abs 1 Satz 2: „Kann eine Verhandlung nicht an einem Tag zu Ende geführt werden, so ist für jede einzelne Tagsatzung ein Protokoll aufzunehmen.“
  * § 207 Abs 1 Satz 3: „Eine Ausfertigung des Protokolls ist den Parteien, ausgenommen im Fall des § 209 Abs. 5, von Amts wegen zuzustellen.“
  * § 207 Abs 2 Satz 1: „Bei Streitverhandlungen, bei denen ein durch Urteilsvermerk (§ 418 Abs. 1) beurkundetes Versäumungsurteil gefällt wird, wird das Verhandlungsprotokoll durch den Urteilsvermerk ersetzt.“
  * § 207 Abs 2 Satz 2: „Der Kläger kann gegen die Angaben des Urteilsvermerks Widerspruch im Sinne des § 210 einlegen.“
* **§ 208 ZPO:**
  * § 208 Abs 1 Satz 1: „Das Protokoll hat außer den durch das Gesetz im einzelnen angeordneten Aufzeichnungen und Angaben jedenfalls zu enthalten:“
  * § 208 Abs 1 Z 1: „die Benennung des Gerichts, die Namen der Richter und, wenn ein Schriftführer oder ein Dolmetscher zugezogen wird, deren Namen; die Angabe von Zeit, Ort und Dauer der Verhandlung, und bei einer Verhandlung vor dem erkennenden Gericht die Angabe, ob die Verhandlung öffentlich durchgeführt wurde oder die Öffentlichkeit ausgeschlossen war;“
  * § 208 Abs 1 Z 2: „die Namen der Parteien und ihrer Vertreter sowie die kurze Bezeichnung des Streitgegenstandes;“
  * § 208 Abs 1 Z 3: „die Benennung und die Namen der Personen, welche als Parteien oder als deren Vertreter oder Bevollmächtigte zur Verhandlung erschienen sind, sowie die Angabe, ob und welche dieser Personen unter Verwendung technischer Kommunikationsmittel zur Wort- und Bildübertragung teilgenommen haben.“
  * § 208 Abs 2 Satz 1: „Im Verhandlungsprotokoll sind der Verlauf und der Inhalt der Verhandlung in gedrängt zusammenfassender Form darzustellen.“
  * § 208 Abs 2 Satz 2: „Insbesondere sind die während der Verhandlung von den Parteien abgegebenen wesentlichen Erklärungen und die gestellten Anträge, soweit sie für den Gang oder die Entscheidung des Verfahrens erheblich sind, der zusammengefasste Inhalt des sich auf den Sachverhalt beziehenden beiderseitigen Vorbringens und die angebotenen Beweismittel, der wesentliche Inhalt der Erörterung des Sach- und Rechtsvorbringens samt dem wesentlichen Inhalt des Prozessprogramms, eine zusammenfassende Wiedergabe der Inhalte der Beweisaufnahmen sowie die bei der Verhandlung gefällten und verkündeten gerichtlichen Entscheidungen aufzunehmen.“
  * § 208 Abs 3: „Bei Angabe des Inhaltes des tatsächlichen Vorbringens und der Beweisanbote ist nach Tunlichkeit auf die vorbereitenden Schriftsätze Bezug zu nehmen; soweit vorbereitende Schriftsätze vorliegen, genügt es, wenn alle erheblichen Abweichungen des mündlichen Vorbringens protokolliert werden.“
  * § 208 Abs 4: „Das Gericht kann auf Antrag oder von Amts wegen anordnen, dass einzelne Teile des tatsächlichen Vorbringens oder der Beweisanbietungen oder der Inhalte der Beweisaufnahmen ausführlicher in das Protokoll aufgenommen werden.“
  * § 208 Abs 5 Satz 1: „In der Verhandlung abgegebene Erklärungen und gestellte Anträge der Parteien sowie verkündete gerichtliche Entscheidungen können auch in besonderen Schriftstücken dem Protokoll als Anlagen beigefügt werden.“
  * § 208 Abs 5 Satz 2: „In diesem Fall ist nur die Tatsache zu protokollieren, dass die Erklärung abgegeben, der Antrag gestellt oder die Entscheidung verkündet und dem Protokoll angefügt wurde.“
* **§ 209 ZPO:**
  * § 209 Abs 1: „Die Protokollierung kann durch Diktat des die Verhandlung leitenden Richters unter Verwendung eines Tonträgers, Beiziehung eines Schriftführers oder durch eigenständige Aufzeichnung (Mitschrift) durch den die Verhandlung leitenden Richter oder einen Schriftführer erfolgen.“
  * § 209 Abs 2: „Wird für die Abfassung des Verhandlungsprotokolls ein Tonträger verwendet oder das Protokoll in Kurzschrift verfasst, so sind die Angaben des § 208 Abs. 1 in Vollschrift zu protokollieren.“
  * § 209 Abs 3 Satz 1: „Das in Vollschrift aufgenommene Protokoll bzw. der in Vollschrift aufgenommene Teil des Protokolls ist von dem die Verhandlung leitenden Richter zu unterschreiben.“
  * § 209 Abs 3 Satz 2: „Wurde ein Vergleich geschlossen, so ist auch die Unterschrift der Parteien oder ihrer Vertreter erforderlich, und, wenn Dritte dem Vergleich beitreten, auch die Unterschrift dieser.“
  * § 209 Abs 3 Satz 3: „Kann eine Partei gar nicht oder nur mittels eines Handzeichens unterfertigen, so ist deren Name durch den die Verhandlung leitenden Richter beizusetzen.“
  * § 209 Abs 4: „Von dem nicht in Vollschrift aufgenommenen Teil des Protokolls ist eine Übertragung in Vollschrift anzufertigen, die von dem die Verhandlung leitenden Richter zu unterschreiben ist.“
  * § 209 Abs 5 Satz 1: „Die Übertragung in Vollschrift entfällt, wenn die Rechtssache durch Vergleich, Zurücknahme der Klage oder Anerkenntnis- oder Verzichtsurteil bei dieser Tagsatzung erledigt wird und die Parteien keine Ausfertigung des gesamten Protokolls beantragen.“
  * § 209 Abs 5 Satz 2: „In einem solchen Fall sind entweder der Vergleich, die Erklärung der Zurücknahme der Klage, das Anerkenntnis oder der Verzicht in Vollschrift zu protokollieren oder diese Teile des Protokolls in Vollschrift zu übertragen und das Teilprotokoll den Parteien zuzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph: § 207 (8 Treffer, alle gelesen), § 208 (23 Treffer, 10 gelesen), § 209 (1 Treffer). Nicht abgefragt: die übrigen 13 Treffer zu § 208, VwGH und VfGH. Rechtssätze im Wortlaut:
* § 209, OLG Innsbruck **RI0100143** (`ECLI:AT:OLG0819:2023:RI0100143`, 10R36/23d; 2023-06-16): »Die für das Vergleichsprotokoll in § 209 Abs 3 ZPO normierte Notwendigkeit (auch) der Parteienunterschrift ist Voraussetzung für den Eintritt der prozessualen Wirksamkeit eines Prozessvergleichs. Erfolgt die Protokollierung auf Tonträger, so kommt einem (Teil-)Vergleich seit der ZVN 2022 daher nur dann prozessbeendende Wirkung zu, wenn entweder das „Protokolldeckblatt“ (§ 209 Abs 2 ZPO) oder ein im Zuge der Verhandlung verfasster Vergleichstext sowohl von dem die Verhandlung leitenden Entscheidungsorgan als auch von den Parteien bzw. deren Vertretern unterfertigt wird.« Einordnung: Die Parteienunterschrift unter dem Vergleichsprotokoll ist Voraussetzung der prozessualen Wirksamkeit des Prozessvergleichs, bei Tonträgerprotokoll muss das Deckblatt oder der Vergleichstext vom Richter und von den Parteien unterfertigt sein; modelliert in `vergleichProzessualWirksam`.
* § 207, OGH **RS0037255** (`ECLI:AT:OGH0002:1981:RS0037255`, 3Ob579/81; 6Ob519/88; 1988-02-11): »Nach der österreichischen Zivilprozessordnung ist die Aufnahme des Verhandlungsprotokolles immer auch eine Tätigkeit des Richters. Der Richter hat nicht einfach nur mitzuhören und das Gehörte festzuhalten, sondern er muss das Gehörte einprägsam in sich aufnehmen und verarbeiten und hat dann die Erklärungen der Parteien nicht in ihren wörtlichen Formulierungen, sondern in ihrem wirklichen Gehalt zu protokollieren.« Einordnung: Der Richter hat die Erklärungen in ihrem wirklichen Gehalt, nicht wörtlich, zu protokollieren; das stützt § 208 Abs 2 Satz 1, ist aber ohne Zahl oder Voraussetzung und nicht eigens modelliert.
* § 207, OGH **RS0037257** (`ECLI:AT:OGH0002:1956:RS0037257`, 1Ob187/56; 6Ob241/58; 1958-10-01): »Auch ein Urteilsvermerk (Versäumungsurteil) kann über Antrag berichtigt werden, selbst wenn nicht sofort gegen dessen Inhalt Widerspruch erhoben wurde.« Einordnung: Auch ein Urteilsvermerk kann über Antrag berichtigt werden, selbst wenn nicht sofort Widerspruch erhoben wurde; modelliert in `urteilsvermerkBerichtigbar`.
* § 207, gelesen, nicht verwertet: RS0115000 (Verhandlungsprotokoll und selbständige Sachanträge im Außerstreitverfahren), RS0035640 (Stellung des Prozessvertreters bei einem Rekurs), RS0037243 (Berichtigung der Ziffer des Klagebegehrens im Urteil, § 419), RS0005773 (sinngemäße Anwendung im Abhandlungsverfahren), RS0037250 und RS0037259 (Protokoll der Widerspruchsverhandlung; abgesonderte Anfechtung der Protokollberichtigung, siehe `AustrianLawLean.ZPO.ProtokollWiderspruch210`).
* § 208, gelesen, nicht verwertet: RS0034513 und RS0034965 (Klagserweiterung und Verjährung bzw. Wirksamkeit durch Vortrag), RS0049127 (Rechtsmittelverzicht für Minderjährige), RS0013474 (Anerkenntnis im Außerstreitverfahren), RS0037269 und RS0037426 (prozessuales Anerkenntnis: unwiderruflich, bindet das Gericht), RS0037317, RS0037278 und RS0037329 (Rechtsmittelverzicht: Form, Anfechtbarkeit); sie betreffen den Inhalt der Erklärungen, nicht den Inhalt des Protokolls nach § 208.

## Spannungen

### Parteienunterschrift: kein Gültigkeitserfordernis des Protokolls, aber Voraussetzung des Prozessvergleichs
**Art:** Höchstgericht

**Wortlaut:** § 209 Abs 3 Satz 2 ZPO „Wurde ein Vergleich geschlossen, so ist auch die Unterschrift der Parteien oder ihrer Vertreter erforderlich, und, wenn Dritte dem Vergleich beitreten, auch die Unterschrift dieser.“ (`NOR40243651`).

**Rechtsprechung:** OLG Innsbruck RI0100143: Die Parteienunterschrift ist Voraussetzung der prozessualen Wirksamkeit des Prozessvergleichs. OGH RS0037390 (2009, zu § 213 mit § 209 gelesen): Die Unterschrift der Parteien auf dem Verhandlungsprotokoll ist erwünscht, aber kein Gültigkeitserfordernis.

**Modell:** `unterschriftErforderlich` verlangt die Parteiunterschrift nur beim Vergleich (`besteht`), sonst regelt § 209 Abs 3 sie nicht (`Prozessfaehigkeit.Ausgang.nichtGeregelt`); `vergleichProzessualWirksam` hält fest, dass ohne Parteiunterschrift die Wirksamkeit ausgeschlossen ist. Die beiden Aussagen betreffen verschiedene Gegenstände (Vergleich gegen Protokoll insgesamt); der Rechtssatz RS0037390 ist deshalb nur als Spannung zur Kenntnis genommen (`parteiunterschrift_vergleich_und_protokoll`).

**Wortlautfragen:**

* **Der Fall mit Urteilsvermerk (§ 207 Abs 2):** Der Wortlaut sagt „bei Streitverhandlungen, bei denen ein durch Urteilsvermerk … beurkundetes Versäumungsurteil gefällt wird“; ob auch ein Versäumungsurteil ohne Urteilsvermerk dasselbe bewirkt, sagt er nicht. Das Modell ersetzt das Protokoll nur im genannten Fall (`urteilsvermerkErsetztProtokoll`).
* **„Verhandlung nicht an einem Tag zu Ende“ (§ 207 Abs 1 Satz 2):** Das Modell liest die Tagsatzungen als Zahl der Verhandlungstage (`anzahlProtokolle`); eine Tagsatzung über Mitternacht hinaus zählt der Wortlaut nicht.
* **Verhältnis der Rechtssätze zu § 212a:** Mehrere gelesene Rechtssätze nennen § 212a ZPO (Tonbandprotokoll), der in der geltenden Fassung nicht mehr vorkommt; das Modell wertet sie nicht als Aussage zu § 209.

## Befunde

* **Pflicht und Zahl (`pflicht_beispiele`, `anzahl_protokolle_beispiele`):** Jede mündliche Verhandlung hat ein Protokoll, bei mehreren Tagsatzungen eines je Tagsatzung; beim Urteilsvermerk-Versäumungsurteil ersetzt dieser das Protokoll, und der Kläger kann Widerspruch einlegen.
* **Zustellung (`ausfertigung_beispiele`):** Die Ausfertigung ist den Parteien von Amts wegen zuzustellen, ausgenommen bei Entfall der Übertragung nach § 209 Abs 5.
* **Mindestinhalt (`mindestinhalt_beispiele`, `mindestinhalt_gdw`, `schriftfuehrer_nur_wenn_zugezogen`, `oeffentlichkeit_nur_vor_erkennendem_gericht`):** Fehlende Angaben werden einzeln ausgewiesen; die Namen von Schriftführer und Dolmetscher nur, wenn sie zugezogen werden, die Angabe der Öffentlichkeit nur bei Verhandlung vor dem erkennenden Gericht.
* **Darstellung (`aufzunehmen_beispiele`, `abweichung_beispiele`, `anlage_beispiele`):** Erklärungen und Anträge nur, soweit sie erheblich sind (Wertung); Vorbringen, Erörterung, Beweisaufnahmen und verkündete Entscheidungen jedenfalls; bei vorliegenden Schriftsätzen die erheblichen Abweichungen; bei Anlagen nur die Tatsache.
* **Protokollierung und Unterschrift (`unterschrift_beispiele`, `uebertragung_beispiele`, `uebertragung_entfaellt_nur_bei_erledigung`, `vergleich_unterschrift_beispiele`):** Der leitende Richter unterschreibt immer, die Parteien und beitretenden Dritten beim Vergleich; die Übertragung in Vollschrift entfällt nur bei Erledigung bei dieser Tagsatzung ohne Antrag auf Ausfertigung des gesamten Protokolls.

**Annahmen:**

* Kodierung „Norm schweigt“ wie in `VerhandlungsSchluss193`: `Ausgang.nichtGeregelt`; Wertungen sind Eingaben mit `offen` als Zustand der Ungewissheit.
* „Erheblich“ in § 208 Abs 2 und 3 ist eine Wertung (Eingabe `erheblich`, `abweichungErheblich`).
* Der Entfall der Übertragung (§ 209 Abs 5) ist hier die Tatsache `entfallen`, berechnet aus Erledigung und Antrag (`uebertragungErforderlich`).

## Mutationstest

`tools/mutiere.py`: 51 Mutanten, 51 gültig, 51 getötet, 0 überlebt, 0 ungültig. Sätze ohne brechenden Mutanten (8 von 20): `anzahl_protokolle_beispiele`, `protokoll_je_tagsatzung`, `mindestinhalt_gdw`, `aufzunehmen_beispiele`, `aufzunehmen_monoton`, `ausfuehrlicher_antrag_unerheblich`, `ausfuehrlicher_beispiele`, `richter_unterschreibt_immer`. `aufzunehmen_monoton` ist ein allgemeiner Monotoniesatz, `ausfuehrlicher_antrag_unerheblich` und `protokoll_je_tagsatzung` sind Dokumentationssätze (`rfl`); die übrigen brechen Handmutanten. Definitionen ohne Killer: keine. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert und von Sätzen des Moduls gebrochen: `anzahlProtokolle` (`anzahl_protokolle_beispiele`), `mindestinhalt` (`mindestinhalt_beispiele`, `mindestinhalt_gdw`), `aufzunehmen` (`aufzunehmen_beispiele`), `ausfuehrlicherAufnehmen` (`ausfuehrlicher_beispiele`; der Handmutant `.besteht` zu `.ausgeschlossen` überlebte zunächst, der Satz wurde ergänzt), `protokollierungsartZulaessig` (`unterschrift_beispiele`); ferner `unterschriftErforderlich` (`richter_unterschreibt_immer`).

## Nicht modelliert

* @nicht-modelliert p208/abs1/satz1: Die Angabe „außer den durch das Gesetz im einzelnen angeordneten Aufzeichnungen und Angaben“ verweist auf andere Bestimmungen dieses Gesetzes; modelliert ist nur der Mindestinhalt der Z 1 bis 3 (`mindestinhalt`).
* @nicht-modelliert p209/abs1: Die Wahl zwischen Diktat mit Tonträger, Schriftführer und Mitschrift steht im Ermessen des Richters ohne prüfbare Voraussetzung; modelliert ist nur, dass diese Arten zulässig sind (`protokollierungsartZulaessig`), was Abs 2 dann nach Tonträger oder Kurzschrift verlangt, steht in `vollschriftAngaben`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 207, 208, 209 ZPO, OLG Innsbruck RI0100143 | `mindestinhalt_gdw`, `uebertragung_entfaellt_nur_bei_erledigung`, `vergleich_unterschrift_beispiele`

namespace AustrianLawLean.ZPO.Verhandlungsprotokoll207

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Pflicht und Ausfertigung (§ 207) -/

/-- Ist über die Verhandlung ein Protokoll aufzunehmen? Ja (`besteht`) über jede mündliche Verhandlung vor Gericht; sonst regelt Abs 1 Satz 1 nichts (`nichtGeregelt`).
    * @key p207/abs1/satz1 -/
def protokollPflicht (muendlicheVerhandlungVorGericht : Bool) : Ausgang :=
  if muendlicheVerhandlungVorGericht then .besteht else .nichtGeregelt

/-- Wie viele Protokolle sind aufzunehmen? Für jede einzelne Tagsatzung eines, wenn die Verhandlung nicht an einem Tag zu Ende geführt werden kann (Satz 2); an einem Tag eines.
    * @key p207/abs1/satz2 -/
def anzahlProtokolle (tagsatzungen : Nat) : Nat := tagsatzungen

/-- Ist den Parteien eine Ausfertigung des Protokolls von Amts wegen zuzustellen? Ja (`besteht`), ausgenommen im Fall des § 209 Abs 5, in dem die Übertragung in Vollschrift entfällt (`ausgeschlossen`; dort wird das Teilprotokoll zugestellt).
    * @key p207/abs1/satz3 -/
def ausfertigungVonAmtswegen (uebertragungEntfaellt : Bool) : Ausgang :=
  if uebertragungEntfaellt then .ausgeschlossen else .besteht

/-- Wird das Verhandlungsprotokoll durch den Urteilsvermerk ersetzt? Ja (`besteht`) bei Streitverhandlungen, bei denen ein durch Urteilsvermerk (§ 418 Abs 1) beurkundetes Versäumungsurteil gefällt wird; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p207/abs2/satz1 -/
def urteilsvermerkErsetztProtokoll (streitverhandlung versaeumungsurteilMitUrteilsvermerk : Bool) : Ausgang :=
  if streitverhandlung && versaeumungsurteilMitUrteilsvermerk then .besteht else .nichtGeregelt

/-- Kann gegen die Angaben des Urteilsvermerks Widerspruch im Sinne des § 210 eingelegt werden? Ja (`besteht`) durch den Kläger; für andere regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p207/abs2/satz2 -/
def widerspruchGegenUrteilsvermerk (istKlaeger : Bool) : Ausgang :=
  if istKlaeger then .besteht else .nichtGeregelt

/-- Kann der Urteilsvermerk über Antrag berichtigt werden, auch wenn nicht sofort Widerspruch erhoben wurde? Ja (`besteht`) bei Antrag (OGH RS0037257); ohne Antrag regelt der Rechtssatz nichts (`nichtGeregelt`).
    * @key p207/abs2/satz2 -/
def urteilsvermerkBerichtigbar (antragGestellt : Bool) : Ausgang :=
  if antragGestellt then .besteht else .nichtGeregelt

/-! ## Mindestinhalt (§ 208 Abs 1) -/

/-- Die Angaben, die ein Verhandlungsprotokoll jedenfalls enthalten muss (§ 208 Abs 1 Z 1 bis 3). -/
inductive Angabe where
  | gericht
  | richterNamen
  | schriftfuehrerOderDolmetscherNamen
  | zeitOrtDauer
  | oeffentlichkeit
  | parteienUndVertreterNamen
  | streitgegenstand
  | erschieneneNamen
  | technischeTeilnahme
  deriving DecidableEq, Repr

/-- Die Angaben, die ein vorliegendes Protokoll tatsächlich enthält, samt den Umständen, die die Pflicht bestimmen. -/
structure Protokollinhalt where
  gericht : Bool
  richterNamen : Bool
  /-- Ein Schriftführer oder Dolmetscher wird zugezogen. -/
  schriftfuehrerOderDolmetscherZugezogen : Bool
  schriftfuehrerOderDolmetscherNamen : Bool
  zeitOrtDauer : Bool
  /-- Die Verhandlung findet vor dem erkennenden Gericht statt. -/
  vorErkennendemGericht : Bool
  oeffentlichkeitAngegeben : Bool
  parteienUndVertreterNamen : Bool
  streitgegenstand : Bool
  erschieneneNamen : Bool
  technischeTeilnahmeAngegeben : Bool

/-- Die fehlenden Mindestangaben. Die Namen von Schriftführer und Dolmetscher sind nur anzugeben, wenn sie zugezogen werden; die Angabe zur Öffentlichkeit nur bei einer Verhandlung vor dem erkennenden Gericht (Z 1).
    * @key p208/abs1/z1
    * @key p208/abs1/z2
    * @key p208/abs1/z3 -/
def fehlend (p : Protokollinhalt) : List Angabe :=
  (if p.gericht then [] else [.gericht]) ++
  (if p.richterNamen then [] else [.richterNamen]) ++
  (if p.schriftfuehrerOderDolmetscherZugezogen && !p.schriftfuehrerOderDolmetscherNamen then [.schriftfuehrerOderDolmetscherNamen] else []) ++
  (if p.zeitOrtDauer then [] else [.zeitOrtDauer]) ++
  (if p.vorErkennendemGericht && !p.oeffentlichkeitAngegeben then [.oeffentlichkeit] else []) ++
  (if p.parteienUndVertreterNamen then [] else [.parteienUndVertreterNamen]) ++
  (if p.streitgegenstand then [] else [.streitgegenstand]) ++
  (if p.erschieneneNamen then [] else [.erschieneneNamen]) ++
  (if p.technischeTeilnahmeAngegeben then [] else [.technischeTeilnahme])

/-- Enthält das Protokoll den Mindestinhalt? Genau dann, wenn keine Angabe fehlt. -/
def mindestinhalt (p : Protokollinhalt) : Bool := (fehlend p).isEmpty

/-! ## Darstellung des Verlaufs (§ 208 Abs 2 bis 5) -/

/-- Die Gegenstände, die das Protokoll nach Abs 2 Satz 2 aufzunehmen hat. -/
inductive Gegenstand where
  | erklaerungenUndAntraege
  | vorbringenUndBeweismittel
  | eroerterungMitProzessprogramm
  | beweisaufnahmen
  | verkuendeteEntscheidungen
  deriving DecidableEq, Repr

/-- Ist der Gegenstand in das Protokoll aufzunehmen? Erklärungen und Anträge nur, soweit sie für den Gang oder die Entscheidung des Verfahrens erheblich sind (Wertung `erheblich`; ist die Erheblichkeit feststehend nicht gegeben, regelt Satz 2 nichts: `nichtGeregelt`); der zusammengefasste Inhalt des Vorbringens und die angebotenen Beweismittel,
    der wesentliche Inhalt der Erörterung samt Prozessprogramm, die zusammenfassende Wiedergabe der Beweisaufnahmen und die verkündeten Entscheidungen jedenfalls (`besteht`).
    * @key p208/abs2/satz1
    * @key p208/abs2/satz2 -/
def aufzunehmen (g : Gegenstand) (erheblich : Wertung) : Ausgang :=
  match g with
  | .erklaerungenUndAntraege => Ausgang.ausWertung erheblich
  | _ => .besteht

/-- Ist eine Abweichung des mündlichen Vorbringens von den vorbereitenden Schriftsätzen zu protokollieren? Liegen Schriftsätze vor, genügt es, die erheblichen Abweichungen zu protokollieren: eine erhebliche Abweichung ist es (`besteht`), eine nicht erhebliche nicht (`nichtGeregelt`: § 208 Abs 3 verlangt sie dann nicht, verbietet sie aber nicht);
    liegen keine Schriftsätze vor, regelt Abs 3 die Abweichung nicht (`nichtGeregelt`; es bleibt bei Abs 2).
    * @key p208/abs3 -/
def abweichungZuProtokollieren (schriftsaetzeLiegenVor : Bool) (abweichungErheblich : Wertung) : Ausgang :=
  if schriftsaetzeLiegenVor then Ausgang.ausWertung abweichungErheblich else .nichtGeregelt

/-- Kann das Gericht anordnen, dass einzelne Teile ausführlicher in das Protokoll aufgenommen werden? Ja (`besteht`), auf Antrag oder von Amts wegen; der Antrag ist unerheblich (`ausfuehrlicher_antrag_unerheblich`, `ausfuehrlicher_beispiele`).
    * @key p208/abs4 -/
def ausfuehrlicherAufnehmen (_aufAntrag : Bool) : Ausgang := .besteht

/-- Der Umfang der Protokollierung einer Erklärung, eines Antrags oder einer verkündeten Entscheidung. -/
inductive Umfang where
  /-- Wie in Abs 2 verlangt. -/
  | nachAbs2
  /-- Nur die Tatsache, dass die Erklärung abgegeben, der Antrag gestellt oder die Entscheidung verkündet und dem Protokoll angefügt wurde. -/
  | nurTatsache
  deriving DecidableEq, Repr

/-- Welchen Umfang hat die Protokollierung, wenn das Schriftstück als Anlage beigefügt wurde? Nur die Tatsache (`nurTatsache`), sonst wie nach Abs 2 (`nachAbs2`).
    * @key p208/abs5/satz2 -/
def umfangBeiAnlage (alsAnlageBeigefuegt : Bool) : Umfang :=
  if alsAnlageBeigefuegt then .nurTatsache else .nachAbs2

/-- Können Erklärungen, Anträge und verkündete Entscheidungen als Anlagen in besonderen Schriftstücken beigefügt werden? Ja (`besteht`) für in der Verhandlung abgegebene Erklärungen und gestellte Anträge der Parteien und verkündete Entscheidungen; sonst regelt Satz 1 nichts (`nichtGeregelt`).
    * @key p208/abs5/satz1 -/
def anlageZulaessig (inDerVerhandlungAbgegeben : Bool) : Ausgang :=
  if inDerVerhandlungAbgegeben then .besteht else .nichtGeregelt

/-! ## Protokollierung, Vollschrift, Unterschriften (§ 209) -/

/-- Die Arten der Protokollierung nach Abs 1. -/
inductive Protokollierungsart where
  | diktatMitTontraeger
  | schriftfuehrer
  | mitschrift
  | andere
  deriving DecidableEq, Repr

/-- Ist die Art der Protokollierung zulässig? Diktat mit Tonträger, Beiziehung eines Schriftführers und Mitschrift ja (`besteht`); andere Arten regelt Abs 1 nicht (`nichtGeregelt`).
    * @key p209/abs1 -/
def protokollierungsartZulaessig : Protokollierungsart → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- Sind die Angaben des § 208 Abs 1 in Vollschrift zu protokollieren? Ja (`besteht`), wenn ein Tonträger verwendet oder das Protokoll in Kurzschrift verfasst wird; sonst regelt Abs 2 nichts (`nichtGeregelt`).
    * @key p209/abs2 -/
def vollschriftAngaben (tontraegerOderKurzschrift : Bool) : Ausgang :=
  if tontraegerOderKurzschrift then .besteht else .nichtGeregelt

/-- Wer das Protokoll unterschreiben muss. -/
inductive Unterzeichner where
  | leitenderRichter
  | parteiOderVertreter
  | beitretenderDritter
  deriving DecidableEq, Repr

/-- Ist die Unterschrift dieser Person am in Vollschrift aufgenommenen Protokoll erforderlich? Die des die Verhandlung leitenden Richters immer (`besteht`, Satz 1); die der Parteien oder ihrer Vertreter nur, wenn ein Vergleich geschlossen wurde (Satz 2), die der Dritten nur, wenn sie dem Vergleich beitreten;
    sonst regelt § 209 Abs 3 sie nicht (`nichtGeregelt`).
    * @key p209/abs3/satz1
    * @key p209/abs3/satz2 -/
def unterschriftErforderlich (u : Unterzeichner) (vergleichGeschlossen dritteTretenBei : Bool) : Ausgang :=
  match u with
  | .leitenderRichter => .besteht
  | .parteiOderVertreter => if vergleichGeschlossen then .besteht else .nichtGeregelt
  | .beitretenderDritter => if vergleichGeschlossen && dritteTretenBei then .besteht else .nichtGeregelt

/-- Ist der Name der Partei durch den leitenden Richter beizusetzen? Ja (`besteht`), wenn sie gar nicht oder nur mittels eines Handzeichens unterfertigen kann; sonst regelt Satz 3 nichts (`nichtGeregelt`).
    * @key p209/abs3/satz3 -/
def namenBeisetzen (kannNichtOderNurHandzeichen : Bool) : Ausgang :=
  if kannNichtOderNurHandzeichen then .besteht else .nichtGeregelt

/-- Ist der Prozessvergleich prozessual wirksam? Ohne die Unterschrift der Parteien (oder ihrer Vertreter) nein (`ausgeschlossen`; OLG Innsbruck RI0100143); mit ihr regelt der Rechtssatz die weiteren Voraussetzungen nicht (`nichtGeregelt`).
    Bei Protokollierung auf Tonträger muss das Protokolldeckblatt oder ein im Zuge der Verhandlung verfasster Vergleichstext vom Richter und von den Parteien unterfertigt sein (Eingabe `richterUndParteienUnterfertigt`).
    * @key p209/abs3/satz2 -/
def vergleichProzessualWirksam (richterUndParteienUnterfertigt : Bool) : Ausgang :=
  if richterUndParteienUnterfertigt then .nichtGeregelt else .ausgeschlossen

/-- Ist von dem nicht in Vollschrift aufgenommenen Teil eine Übertragung in Vollschrift anzufertigen und vom leitenden Richter zu unterschreiben? Ja (`besteht`), wenn ein Teil nicht in Vollschrift aufgenommen wurde, außer die Übertragung entfällt: Das ist der Fall, wenn die Rechtssache durch Vergleich, Zurücknahme der Klage oder Anerkenntnis- oder Verzichtsurteil
    bei dieser Tagsatzung erledigt wird und die Parteien keine Ausfertigung des gesamten Protokolls beantragen (`ausgeschlossen`); ohne nicht in Vollschrift aufgenommenen Teil regelt Abs 4 nichts (`nichtGeregelt`).
    * @key p209/abs4
    * @key p209/abs5/satz1 -/
def uebertragungErforderlich (teilNichtInVollschrift erledigtBeiDieserTagsatzung gesamtausfertigungBeantragt : Bool) : Ausgang :=
  if !teilNichtInVollschrift then .nichtGeregelt
  else if erledigtBeiDieserTagsatzung && !gesamtausfertigungBeantragt then .ausgeschlossen
  else .besteht

/-- Ist beim Entfall der Übertragung der erledigende Teil in Vollschrift zu protokollieren oder zu übertragen und als Teilprotokoll zuzustellen? Ja (`besteht`) bei Entfall der Übertragung; sonst regelt Satz 2 nichts (`nichtGeregelt`).
    * @key p209/abs5/satz2 -/
def teilprotokollPflicht (uebertragungEntfaellt : Bool) : Ausgang :=
  if uebertragungEntfaellt then .besteht else .nichtGeregelt

/-! ## Sätze -/

theorem pflicht_beispiele :
    protokollPflicht true = .besteht ∧ protokollPflicht false = .nichtGeregelt ∧
    urteilsvermerkErsetztProtokoll true true = .besteht ∧ urteilsvermerkErsetztProtokoll true false = .nichtGeregelt ∧
    urteilsvermerkErsetztProtokoll false true = .nichtGeregelt ∧
    widerspruchGegenUrteilsvermerk true = .besteht ∧ widerspruchGegenUrteilsvermerk false = .nichtGeregelt ∧
    urteilsvermerkBerichtigbar true = .besteht ∧ urteilsvermerkBerichtigbar false = .nichtGeregelt := by
  decide

theorem anzahl_protokolle_beispiele :
    anzahlProtokolle 0 = 0 ∧ anzahlProtokolle 1 = 1 ∧ anzahlProtokolle 3 = 3 := by
  decide

/-- Je Tagsatzung ein Protokoll: Die Zahl der Protokolle steigt mit jeder weiteren Tagsatzung um eins. -/
theorem protokoll_je_tagsatzung (n : Nat) : anzahlProtokolle (n + 1) = anzahlProtokolle n + 1 := rfl

theorem ausfertigung_beispiele :
    ausfertigungVonAmtswegen false = .besteht ∧ ausfertigungVonAmtswegen true = .ausgeschlossen := by
  decide

/-- Ein Protokoll mit allen Angaben (Beispieleingabe, keine Voreinstellung). -/
def beispielVollstaendig : Protokollinhalt :=
  { gericht := true, richterNamen := true, schriftfuehrerOderDolmetscherZugezogen := true, schriftfuehrerOderDolmetscherNamen := true,
    zeitOrtDauer := true, vorErkennendemGericht := true, oeffentlichkeitAngegeben := true, parteienUndVertreterNamen := true,
    streitgegenstand := true, erschieneneNamen := true, technischeTeilnahmeAngegeben := true }

theorem mindestinhalt_beispiele :
    mindestinhalt beispielVollstaendig = true ∧
    fehlend { beispielVollstaendig with gericht := false } = [.gericht] ∧
    fehlend { beispielVollstaendig with richterNamen := false } = [.richterNamen] ∧
    fehlend { beispielVollstaendig with schriftfuehrerOderDolmetscherNamen := false } = [.schriftfuehrerOderDolmetscherNamen] ∧
    fehlend { beispielVollstaendig with zeitOrtDauer := false } = [.zeitOrtDauer] ∧
    fehlend { beispielVollstaendig with oeffentlichkeitAngegeben := false } = [.oeffentlichkeit] ∧
    fehlend { beispielVollstaendig with parteienUndVertreterNamen := false } = [.parteienUndVertreterNamen] ∧
    fehlend { beispielVollstaendig with streitgegenstand := false } = [.streitgegenstand] ∧
    fehlend { beispielVollstaendig with erschieneneNamen := false } = [.erschieneneNamen] ∧
    fehlend { beispielVollstaendig with technischeTeilnahmeAngegeben := false } = [.technischeTeilnahme] ∧
    mindestinhalt { beispielVollstaendig with gericht := false } = false := by
  decide

/-- Namen von Schriftführer und Dolmetscher sind nur anzugeben, wenn sie zugezogen werden. -/
theorem schriftfuehrer_nur_wenn_zugezogen :
    mindestinhalt { beispielVollstaendig with schriftfuehrerOderDolmetscherZugezogen := false, schriftfuehrerOderDolmetscherNamen := false } = true := by
  decide

/-- Die Angabe zur Öffentlichkeit ist nur bei einer Verhandlung vor dem erkennenden Gericht verlangt. -/
theorem oeffentlichkeit_nur_vor_erkennendem_gericht :
    mindestinhalt { beispielVollstaendig with vorErkennendemGericht := false, oeffentlichkeitAngegeben := false } = true := by
  decide

/-- Das Protokoll hat den Mindestinhalt genau dann, wenn keine Angabe fehlt. -/
theorem mindestinhalt_gdw (p : Protokollinhalt) : mindestinhalt p = true ↔ fehlend p = [] := by
  simp [mindestinhalt, List.isEmpty_iff]

theorem aufzunehmen_beispiele :
    aufzunehmen .erklaerungenUndAntraege .ja = .besteht ∧ aufzunehmen .erklaerungenUndAntraege .nein = .nichtGeregelt ∧
    aufzunehmen .erklaerungenUndAntraege .offen = .offen ∧
    aufzunehmen .vorbringenUndBeweismittel .nein = .besteht ∧ aufzunehmen .eroerterungMitProzessprogramm .nein = .besteht ∧
    aufzunehmen .beweisaufnahmen .nein = .besteht ∧ aufzunehmen .verkuendeteEntscheidungen .nein = .besteht := by
  decide

theorem aufzunehmen_monoton (g : Gegenstand) : Monoton (aufzunehmen g) := by
  intro x y h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h <;> subst h <;> cases g <;> (try cases y) <;> simp [aufzunehmen, Ausgang.ausWertung]

theorem abweichung_beispiele :
    abweichungZuProtokollieren true .ja = .besteht ∧ abweichungZuProtokollieren true .nein = .nichtGeregelt ∧
    abweichungZuProtokollieren true .offen = .offen ∧ abweichungZuProtokollieren false .ja = .nichtGeregelt := by
  decide

/-- Der Antrag ist für die Anordnung der ausführlicheren Aufnahme unerheblich („auf Antrag oder von Amts wegen“). -/
theorem ausfuehrlicher_antrag_unerheblich : ausfuehrlicherAufnehmen true = ausfuehrlicherAufnehmen false := rfl

theorem ausfuehrlicher_beispiele :
    ausfuehrlicherAufnehmen true = .besteht ∧ ausfuehrlicherAufnehmen false = .besteht := by
  decide

theorem anlage_beispiele :
    umfangBeiAnlage true = .nurTatsache ∧ umfangBeiAnlage false = .nachAbs2 ∧
    anlageZulaessig true = .besteht ∧ anlageZulaessig false = .nichtGeregelt := by
  decide

theorem unterschrift_beispiele :
    protokollierungsartZulaessig .diktatMitTontraeger = .besteht ∧ protokollierungsartZulaessig .schriftfuehrer = .besteht ∧
    protokollierungsartZulaessig .mitschrift = .besteht ∧ protokollierungsartZulaessig .andere = .nichtGeregelt ∧
    vollschriftAngaben true = .besteht ∧ vollschriftAngaben false = .nichtGeregelt ∧
    namenBeisetzen true = .besteht ∧ namenBeisetzen false = .nichtGeregelt := by
  decide

theorem vergleich_unterschrift_beispiele :
    unterschriftErforderlich .leitenderRichter false false = .besteht ∧
    unterschriftErforderlich .parteiOderVertreter false false = .nichtGeregelt ∧ unterschriftErforderlich .parteiOderVertreter true false = .besteht ∧
    unterschriftErforderlich .beitretenderDritter true false = .nichtGeregelt ∧ unterschriftErforderlich .beitretenderDritter true true = .besteht ∧
    unterschriftErforderlich .beitretenderDritter false true = .nichtGeregelt ∧
    vergleichProzessualWirksam false = .ausgeschlossen ∧ vergleichProzessualWirksam true = .nichtGeregelt := by
  decide

/-- Der leitende Richter unterschreibt in jedem Fall, ob ein Vergleich geschlossen wurde oder nicht. -/
theorem richter_unterschreibt_immer (v d : Bool) : unterschriftErforderlich .leitenderRichter v d = .besteht := rfl

/-- Parteiunterschrift beim Vergleich, kein Gültigkeitserfordernis des übrigen Protokolls (OGH RS0037390): Das Modell verlangt sie nur beim Vergleich. -/
theorem parteiunterschrift_vergleich_und_protokoll (d : Bool) :
    unterschriftErforderlich .parteiOderVertreter true d = .besteht ∧ unterschriftErforderlich .parteiOderVertreter false d = .nichtGeregelt := by
  cases d <;> decide

theorem uebertragung_beispiele :
    uebertragungErforderlich true false false = .besteht ∧ uebertragungErforderlich true false true = .besteht ∧
    uebertragungErforderlich true true true = .besteht ∧ uebertragungErforderlich true true false = .ausgeschlossen ∧
    uebertragungErforderlich false true false = .nichtGeregelt ∧
    teilprotokollPflicht true = .besteht ∧ teilprotokollPflicht false = .nichtGeregelt := by
  decide

/-- Die Übertragung in Vollschrift entfällt nur bei Erledigung bei dieser Tagsatzung ohne Antrag auf Ausfertigung des gesamten Protokolls. -/
theorem uebertragung_entfaellt_nur_bei_erledigung (e g : Bool) :
    uebertragungErforderlich true e g = .ausgeschlossen ↔ (e = true ∧ g = false) := by
  cases e <;> cases g <;> decide

end AustrianLawLean.ZPO.Verhandlungsprotokoll207
