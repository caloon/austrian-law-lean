import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.Grundlagen.Hoechstdauer

/-!
# Burgenländisches Jagdgesetz 2017: Jagdkarte, Jagdgastkarte und Verweigerung (§§ 61, 62, 64, 65)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 15. Dezember 2026. Burgenländisches Jagdgesetz 2017
(Gesetzesnummer 20001124, StF LGBl. Nr. 24/2017; die Suchliste nennt Fassungen vom 1. 2. 2023 und 4. 7. 2024). Dokumentnummern
der Einzelbestimmungen (RIS, Liste vom 15. 12. 2026, mit Beginn der geltenden Fassung): § 61 `LBG40026685` (04.07.2024), § 62
`LBG40023392` (01.01.2022), § 64 `LBG40023481` (12.03.2021), § 65 `LBG40018953` (01.05.2017).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 61 Abs 3:** „Voraussetzung für das Erlangen der Jagdkarte ist 1. das Nichtvorliegen eines Verweigerungsgrundes (§ 64),
  2. die jagdliche Eignung der Bewerberin oder des Bewerbers, 3. eine nach den waffenrechtlichen Vorschriften erforderliche
  Ausnahmebewilligung zum Besitz von Jagdwaffen und Jagdmunition.“
* **§ 61 Abs 4 (Satz 1):** „Bei erstmaliger Bewerbung um eine Jagdkarte hat die Bewerberin oder der Bewerber den Nachweis der
  jagdlichen Eignung durch die erfolgreiche Ablegung einer Prüfung vor einer bei der Bezirksverwaltungsbehörde einzurichtenden
  Prüfungskommission zu erbringen (Jagdprüfung).“
* **§ 61 Abs 5 (Satz 1):** „Der Nachweis der jagdlichen Eignung gilt auch als erbracht, wenn die Bewerberin oder der
  Bewerber im Besitze einer gültigen Jagdkarte für ein anderes Bundesland ist.“ (Satz 2 über Universitätsprüfungen nicht
  modelliert.)
* **§ 61 Abs 7:** „Die Bezirksverwaltungsbehörde hat eine Jagdkarte auszustellen, wenn die Voraussetzungen des Abs. 3 vorliegen
  und die Jagdkartenwerberin oder der Jagdkartenwerber die Entrichtung der Jagdkartenabgabe und den Bestand einer
  Jagdhaftpflichtversicherung nachweist.“
* **§ 62 Abs 1 Z 1 (Gastkarten):** „an Jagdgäste, die eine Jagdkarte eines anderen Bundeslandes besitzen, wenn das Bestehen
  einer Jagdhaftpflichtversicherung nachgewiesen wird,“
* **§ 62 Abs 3 (Gültigkeitsdauer):** „Die Jagdgastkarte hat eine Gültigkeitsdauer von 24 Stunden ab dem Zeitpunkt der Ausstellung
  durch die Jagdausübungsberechtigte oder den Jagdausübungsberechtigten oder von einem Monat, gerechnet vom Tag der Ausfolgung
  an den Jagdgast, und gilt für das gesamte Land Burgenland.“
* **§ 64 Abs 1 Z 2 bis 4:** „denen der Besitz von Waffen nach den waffenrechtlichen Vorschriften verboten wurde;“ „die das
  16. Lebensjahr noch nicht vollendet haben;“ „die nach Vollendung des 16. und vor Vollendung des 18. Lebensjahres die
  Zustimmung der gesetzlichen Vertretung nicht nachweisen;“
* **§ 64 Abs 1 Z 5 bis 7 (Auszug):** „die durch eine körperliche Behinderung unfähig sind, mit Jagdwaffen sachgemäß umzugehen;“
  „die dem Missbrauch eines berauschenden Mittels oder Suchtmittels ergeben sind;“ „die an einer psychischen Krankheit oder an
  einer geistigen Behinderung leiden;“
* **§ 64 Abs 1 Z 8:** „die wegen eines Verbrechens oder Vergehens gegen Leib und Leben, begangen durch unvorsichtigen Umgang mit
  Waffen, Munition und Sprengstoffen, gegen die Sittlichkeit oder wegen eines Verbrechens oder Vergehens mit
  Bereicherungsvorsatz gegen fremdes Vermögen im Zusammenhang mit der Jagdausübung rechtskräftig verurteilt worden sind, für
  längstens drei Jahre, gerechnet von dem Tag, an dem die Tilgungsfrist beginnt;“
* **§ 64 Abs 1 Z 9:** „die gemäß § 162 Abs. 1 bestraft wurden, auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten
  Bestrafung.“
* **§ 64 Abs 1 Z 10 (Auszug, „[…]“ für die Fundstellen der Gesetze):** „die wegen Tierquälerei gemäß § 222 Strafgesetzbuch […] oder
  wegen Übertretung einer Bestimmung des Burgenländischen Naturschutz- und Landschaftspflegegesetzes […] oder des
  Tierschutzgesetzes […] bestraft wurden, wenn die Übertretung in verabscheuungswürdiger Weise (zB Abschuss oder Fangen von nach
  naturschutzrechtlichen Bestimmungen geschützten Tieren) begangen wurde, oder die wiederholt wegen Übertretung einer Bestimmung des
  Burgenländischen Naturschutz- und Landschaftspflegegesetzes […] oder des Tierschutzgesetzes […] bestraft wurden, die mit der
  Jagdausübung im Zusammenhang steht, auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten Bestrafung;“
* **§ 64 Abs 1 Z 11:** „denen die Jagdkarte entzogen wurde, für die Dauer der Entziehung.“
* **§ 64 Abs 2:** „Die Verweigerung ist auf mindestens ein Jahr auszusprechen.“
* **§ 65 (Entziehung):** „Wenn Umstände, derentwegen die Ausstellung einer Jagdkarte zu verweigern ist, erst nach Ausstellung der
  Karte eintreten oder der Behörde bekannt werden, hat die Ausstellungsbehörde die Karte zu entziehen. Für die Dauer des Entzuges
  ist § 64 sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte Burgenland“, Vwgh (15. 12. 2026); die jüngsten Rechtssätze gelesen.
* **VwGH Ro 2026/03/0016** (Entscheidung 6. 7. 2026, Rechtssatz): Die Entziehung nach § 65 in Verbindung mit § 64 Abs 1 Z 2
  (ECLI:AT:VWGH:2026:RO2026030016.J02) setzt »lediglich voraus, dass über den Inhaber der Jagdkarte ein vollziehbares Waffenverbot […] verhängt wurde, ohne dass dieses bereits formell rechtskräftig sein müsste«.
  Das geht über den Wortlaut („verboten wurde“) hinaus und ist deshalb Rechtsprechungssatz: Maßgeblich ist die Vollziehbarkeit, nicht die Rechtskraft.
* **VwGH Ro 2026/03/0016** (Rechtssatz, ECLI:AT:VWGH:2026:RO2026030016.J01): Z 2 stelle »im Gegensatz zu den Tatbeständen der Ziffern 8 bis 10 gerade nicht auf die Rechtskraft einer Waffenverbotsentscheidung ab«. Das bestätigt den Wortlaut (Z 8 bis 10 knüpfen an rechtskräftige
  Verurteilungen und Bestrafungen); zur Dauer der Verweigerung nach Z 8 bis 10 und zur Reichweite der Dauerklausel in Z 10 sagt er nichts. Nur Quelle, kein Rechtsprechungssatz im Sinn von AGENTS.md.
* Ein weiterer Treffer (VwGH 2011/03/0080, ECLI:AT:VWGH:2013:2011030080.X01) betrifft das Vorgängergesetz (JagdG Bgld 1988) und ist nicht ausgewertet.

## Befunde

* **Ein vollziehbares Waffenverbot verweigert, auch ohne Rechtskraft (`waffenverbot_vollziehbar_nein`):** Die Grenze liegt bei der
  Vollziehbarkeit (VwGH Ro 2026/03/0016); das Modell nimmt das Waffenverbot als vollziehbar, sobald es der Aufrufer so angibt.
* **Unter 16 nie, 16 bis 18 nur mit Zustimmung (`unter_sechzehn_nein`, `grenzen_altersgruende`, `achtzehn_ohne_zustimmung`):** Die Altersgrenzen
  stehen im Gesetz, die Grenzen 15/16 und 17/18 werden je an einem Beispiel gezeigt.
* **„Längstens drei Jahre“ ist eine Obergrenze, keine Dauer (`z8_ohne_festsetzung_offen`, `z8_festgesetzt`, `z9_nach_drei_jahren_ja`):**
  Z 8, Z 9 und Z 10 sagen „für längstens drei Jahre“, Abs 2 verlangt „mindestens ein Jahr“. Wie lange die Verweigerung dauert, legt
  zwischen einem und drei Jahren die Behörde fest. Das Modell nimmt die festgesetzte Dauer als Eingabe (`Lauf`): Im ersten Jahr
  verweigert die Karte immer (`z9_im_ersten_jahr_nein`), ab dem Ende des dritten Jahres nie mehr (`z9_nach_drei_jahren_ja`), und
  dazwischen entscheidet die festgesetzte Dauer; ist keine bekannt, ist die Antwort `offen` (`z8_ohne_festsetzung_offen`). Die
  Spanne steht in `spanneVerweigerung`; die Sätze `z8_hoechstens_drei_jahre` und `z8_mindestens_ein_jahr` sagen es für alle Läufe.
* **Z 10, erster Fall: Gilt die Dreijahresgrenze auch hier? Zwei Lesarten (`z10_erst_lesarten_offen`, `z10_erst_in_der_frist_nein`):**
  Die Dauerklausel „auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten Bestrafung“ steht am Ende der ganzen Ziffer, nach
  dem zweiten Fall. Nach dem Satzbau kann sie nur den zweiten Fall betreffen („wiederholt […] bestraft wurden“ passt zu „der letzten
  Bestrafung“), sie kann aber auch die ganze Ziffer meinen; ein Gesetz, das Z 8 und Z 9 befristet, wird eine verabscheuungswürdige
  Tat kaum ohne Ende sperren, und Abs 2 spricht nur von der Mindestdauer. Das Modell entscheidet das nicht: Die Lesart, dass die Grenze für beide Fälle gilt, ist
  `z10ErsterFallMitDauer`, die Lesart, dass sie nur für den zweiten Fall gilt und der erste Fall ohne Ende ist, ist `z10ErsterFallUnbefristet`; `z10ErsterFall`
  fasst beide mit `zusammen` (`ja`, wenn beide `ja`, `nein`, wenn beide `nein`, sonst `offen`). Solange die festgesetzte Dauer, spätestens die
  drei Jahre, nicht vorbei sind, ist die Antwort beider Lesarten gleich; danach gehen sie auseinander: `offen`, nie ein stilles „für immer“ (auch eine kürzere festgesetzte Dauer, etwa 24 von 30 Monaten, lässt sie schon vor Ablauf von drei Jahren auseinandergehen). Die Rechtssätze zu § 64 (Ro 2026/03/0016) äußern sich dazu nicht.
* **Z 10, erster Fall: Bestrafung ist Tatsache, „verabscheuungswürdig“ ist Wertung (`z10_erst_nicht_verabscheuungswuerdig_ja`):** Ohne
  Bestrafung gibt es keinen Grund, was auch immer die Wertung sagt (`z10_ohne_bestrafung_ja`).
* **Feststehender Grund schlägt offene Wertung (`verurteilung_schlaegt_offen`):** Eine rechtskräftige Verurteilung nach Z 8 in der
  festgesetzten Verweigerungsdauer verweigert, auch wenn die Sucht (Z 6) offen ist (`verweigerung_vorbei_ja`: danach nicht mehr).
* **Gastkarte nach Z 1 (Jagdkarte eines anderen Bundeslandes; Z 2 und 3 nicht modelliert, `false` heißt nicht „keine Gastkarte“) (`gast_ohne_jagdkarte_nein`, `gast_mit_karte_ja`):** Die Gastkarte gilt
  24 Stunden ab Ausstellung oder einen Monat ab Ausfolgung (§ 62 Abs 3; `gastkarteGiltNoch`, `gast_24_stunden`, `gast_ein_monat`).

**Annahmen:** Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. Die Wertungen Z 5 bis 7 und Z 10 (verabscheuungswürdig)
gibt der Aufrufer ein. Die Fristen nach Z 8, Z 9 und Z 10 sind Läufe (`Lauf`): Die vollendeten Monate seit Fristbeginn und, wenn bekannt, die
von der Behörde festgesetzte Dauer gibt der Aufrufer ein (Z 8: ab dem Tag, an dem die Tilgungsfrist beginnt; Z 9 und Z 10: ab Rechtskraft der
letzten Bestrafung); das Modell rechnet kein Datum. Eine festgesetzte Dauer außerhalb von einem bis drei Jahren zählt als Untergrenze
oder Obergrenze (die Behörde darf die Spanne nicht verlassen). Lesart: „Die Verweigerung ist auf mindestens ein Jahr auszusprechen“ (§ 64 Abs 2)
gilt für die Verweigerung nach Z 8 bis 10 (die Mindestdauer wirkt zwingend: im ersten Jahr verweigert die Karte immer); für Z 11
(Dauer der Entziehung) und die Altersgründe gilt sie nicht als Dauer. Z 9: Bestrafungen nach dem Jagdgesetz eines anderen Bundeslandes zählen als
Bestrafungen nach diesem Gesetz, wenn die Tatbestände im Wesentlichen gleich sind (Satz 2); ob das zutrifft, entscheidet der Aufrufer
mit der Eingabe `bestraftZ9`. Die Entziehung nach § 65 (`entziehen`) umfasst auch Z 1, das Fehlen einer Voraussetzung nach § 61
(`entziehen_ohne_waffenausnahme`).

## Nicht modelliert

* § 64 Abs 3 und 4 (Verfahren); § 64 Abs 1 Z 10 nur im Wortlaut der beiden Fälle, nicht die Aufzählung der Gesetze.
* § 64 Abs 1 Z 8 im Einzelnen: welche Straftaten gemeint sind und wann die Tilgungsfrist beginnt (Tilgungsgesetz); der Aufrufer gibt die
  Zeit seit diesem Tag ein. Z 9 Satz 2 (Bestrafungen nach dem Jagdgesetz eines anderen Bundeslandes), siehe Annahmen.
* § 61 Abs 1 und 2 (Ausstellung, Kosten), Abs 5 Satz 2 (Hochschulprüfungen als Eignungsnachweis) und Abs 6 (Ausländer).
* § 62 Abs 1 Z 2 und 3 (Gastkarten an Staatsangehörige des EWR und Ausland), Abs 2 (Ausfolgung durch die Bezirksverwaltungsbehörde
  auf Antrag der oder des Jagdausübungsberechtigten), Abs 3 letzter Teil („gilt für das gesamte Land Burgenland“), Abs 4 und 6 und die Verordnung über Vordrucke;
  von Abs 3 ist nur die Dauer modelliert (`gastkarteGiltNoch`).
* § 63 (Jagdprüfung im Einzelnen), § 65 Satz 2 bis 4 (Dauer der Entziehung und Rückerstattung der Jagdkartenabgabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61, 62, 64, 65 Burgenländisches Jagdgesetz 2017: Jagdkarte, Verweigerung nach Z 2 bis 11 (Dauer: mindestens ein, längstens drei Jahre, von der Behörde festgesetzt; Z 10 erster Fall in zwei Lesarten), Gastkarte (24 Stunden oder ein Monat); VwGH Ro 2026/03/0016 | `waffenverbot_vollziehbar_nein`, `unter_sechzehn_nein`, `verurteilung_schlaegt_offen`, `z8_ohne_festsetzung_offen`, `z10_erst_lesarten_offen`

namespace AustrianLawLean.BgldJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Hoechstdauer
open AustrianLawLean.Grundlagen.Lesarten (zusammen)

/-- § 64 Abs 1 Z 3: Altersgrenze, unter der die Karte nie ausgestellt wird (vollendetes 16. Lebensjahr). -/
def altersgrenzeNie : Nat := 16

/-- § 64 Abs 1 Z 4: Altersgrenze der Zustimmungsregel (vollendetes 18. Lebensjahr). -/
def altersgrenzeZustimmung : Nat := 18

/-- § 64 Abs 1 Z 8, Z 9 und Z 10 mit Abs 2: Spanne der Verweigerungsdauer. Mindestens ein Jahr (Abs 2), längstens drei Jahre (Z 8, Z 9,
    Z 10); die Dauer dazwischen setzt die Behörde fest. -/
def spanneVerweigerung : Spanne := Spanne.jahre 1 3

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 64 Abs 1 Z 4: gesetzliche Vertretung hat die Zustimmung nachgewiesen. -/
  zustimmungVertretung : Bool
  /-- § 61 Abs 3 Z 2: jagdliche Eignung nachgewiesen (Jagdprüfung oder anderes Land, § 61 Abs 4 und 5). -/
  jagdlicheEignung : Bool
  /-- § 61 Abs 7: Jagdkartenabgabe entrichtet. -/
  abgabeEntrichtet : Bool
  /-- § 61 Abs 3 Z 3: waffenrechtliche Ausnahmebewilligung erforderlich und vorliegend, oder nicht erforderlich. -/
  waffenAusnahmeOk : Bool
  /-- § 64 Abs 1 Z 2: vollziehbares Waffenverbot (VwGH Ro 2026/03/0016: formelle Rechtskraft nicht nötig). -/
  waffenverbotVollziehbar : Bool
  /-- § 64 Abs 1 Z 5: körperliche Behinderung, die den sachgemäßen Umgang mit Jagdwaffen unmöglich macht (Wertung). -/
  koerperlichUnfaehig : Wertung
  /-- § 64 Abs 1 Z 6: Missbrauch eines berauschenden Mittels oder Suchtmittels (Wertung). -/
  suchtmissbrauch : Wertung
  /-- § 64 Abs 1 Z 7: psychische Krankheit oder geistige Behinderung (Wertung). -/
  psychischKrank : Wertung
  /-- § 64 Abs 1 Z 8: `none`, wenn keine rechtskräftige Verurteilung nach der dort genannten Art vorliegt; sonst der Lauf der
      Verweigerung („für längstens drei Jahre“, Abs 2: mindestens ein Jahr): vollendete Monate seit dem Tag, an dem die Tilgungsfrist
      beginnt, und die von der Behörde festgesetzte Dauer, falls bekannt. -/
  verurteilungZ8 : Option Lauf
  /-- § 64 Abs 1 Z 9: `none`, wenn keine Bestrafung nach § 162 Abs 1 vorliegt (auch nach dem Jagdgesetz eines anderen Bundeslandes,
      wenn die Tatbestände im Wesentlichen gleich sind, Satz 2); sonst der Lauf ab Rechtskraft der letzten Bestrafung. -/
  bestraftZ9 : Option Lauf
  /-- § 64 Abs 1 Z 10, erster Fall: `none`, wenn keine Bestrafung wegen Tierquälerei (§ 222 StGB) oder nach dem Naturschutz- oder
      Tierschutzrecht vorliegt; sonst der Lauf ab Rechtskraft der letzten Bestrafung (Tatsache; ob die Dreijahresgrenze hier gilt,
      ist streitig: `z10ErsterFall`). -/
  tierschutzBestraftErst : Option Lauf
  /-- § 64 Abs 1 Z 10, erster Fall: Die Übertretung wurde in verabscheuungswürdiger Weise begangen (Wertung, nur bedeutsam bei
      einer Bestrafung). -/
  tierschutzVerabscheuungswuerdig : Wertung
  /-- § 64 Abs 1 Z 10, zweiter Fall: `none`, wenn nicht wiederholt (mit der Jagdausübung im Zusammenhang) bestraft; sonst der Lauf ab
      Rechtskraft der letzten Bestrafung. -/
  tierschutzWiederholt : Option Lauf
  /-- § 64 Abs 1 Z 11: die Jagdkarte wurde entzogen, für die Dauer der Entziehung. -/
  entzogen : Bool
  /-- § 62 Z 1: Jagdkarte eines anderen Bundeslandes (für die Gastkarte). -/
  jagdkarteAnderesLand : Bool
  /-- § 62 Z 1: Haftpflichtversicherung nachgewiesen. -/
  haftpflichtNachgewiesen : Bool
  deriving Repr

/-- § 64 Abs 1 Z 3 und Z 4: Altersgründe. Unter 16 nie; 16 bis 18 ohne Zustimmung. -/
def altersgrund (b : Bewerber) : Bool :=
  b.lebensjahre < altersgrenzeNie
    || (altersgrenzeNie ≤ b.lebensjahre && b.lebensjahre < altersgrenzeZustimmung && !b.zustimmungVertretung)

/-- § 64 Abs 1 Z 2 und Z 11: die feststehenden Gründe ohne Frist (vollziehbares Waffenverbot, frühere Entziehung). -/
def festerGrund (b : Bewerber) : Bool := b.waffenverbotVollziehbar || b.entzogen

/-- § 64 Abs 1 Z 10, erster Fall, erste Lesart: Die Dauerklausel („auf die Dauer von längstens drei Jahren ab Rechtskraft der letzten
    Bestrafung“) gilt für die ganze Ziffer, also auch für den ersten Fall. -/
def z10ErsterFallMitDauer (t : Option Lauf) : Wertung := spanneVerweigerung.wirktBei t

/-- § 64 Abs 1 Z 10, erster Fall, zweite Lesart: Die Dauerklausel gilt nur für den zweiten Fall (wiederholte Bestrafung); der erste
    Fall ist ohne zeitliche Grenze (`ja` bei jeder Bestrafung). -/
def z10ErsterFallUnbefristet (t : Option Lauf) : Wertung := ofBool t.isSome

/-- § 64 Abs 1 Z 10, erster Fall: Die Bestrafung ist verabscheuungswürdig begangen. Die Frage, ob die Dreijahresgrenze auch hier gilt, ist
    streitig; beide Lesarten sind verbunden (`zusammen`): Gehen sie gleich aus, ist das das Ergebnis, sonst `offen`. -/
def z10ErsterFall (b : Bewerber) : Wertung :=
  und (zusammen (z10ErsterFallMitDauer b.tierschutzBestraftErst) (z10ErsterFallUnbefristet b.tierschutzBestraftErst))
    b.tierschutzVerabscheuungswuerdig

/-- § 64 Abs 1 Z 8, Z 9 und Z 10: die zeitlich begrenzten Gründe (Verweigerungsdauer mindestens ein, längstens drei Jahre). -/
def zeitgruende (b : Bewerber) : Wertung :=
  oder (spanneVerweigerung.wirktBei b.verurteilungZ8)
    (oder (spanneVerweigerung.wirktBei b.bestraftZ9)
      (oder (z10ErsterFall b) (spanneVerweigerung.wirktBei b.tierschutzWiederholt)))

/-- § 64 Abs 1: Die Verweigerung (`ja`), keine Verweigerung (`nein`) oder offen. Feststehende Gründe gehen vor. -/
def verweigert (b : Bewerber) : Wertung :=
  oder (ofBool (altersgrund b || festerGrund b))
    (oder (zeitgruende b) (oder b.koerperlichUnfaehig (oder b.suchtmissbrauch b.psychischKrank)))

/-- § 61 Abs 3 Z 2 und 3, Abs 7: die Voraussetzungen nach § 61 außer dem Fehlen eines Verweigerungsgrundes (Eignung,
    Waffen-Ausnahme, Haftpflicht, Abgabe). Fehlt eine, ist das ein Verweigerungsgrund nach § 64 Abs 1 Z 1 (Lesart: auch die
    Nachweise nach Abs 7 zählen zu den „im § 61 geforderten Voraussetzungen“; für Abgabe und Haftpflicht regelt Abs 1 zusätzlich
    die Gültigkeit der Karte im Jagdjahr). -/
def voraussetzungen61 (b : Bewerber) : Bool :=
  b.jagdlicheEignung && b.waffenAusnahmeOk && b.haftpflichtNachgewiesen && b.abgabeEntrichtet

/-- § 61 Abs 3 und 7: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. -/
def ausstellbar (b : Bewerber) : Wertung :=
  und (ofBool (voraussetzungen61 b)) (nicht (verweigert b))

/-- § 65 Satz 1: Tritt nach der Ausstellung ein Umstand ein, derentwegen die Ausstellung zu verweigern ist (§ 64 Abs 1 Z 1:
    fehlende Voraussetzung nach § 61, oder Z 2 bis 11), ist die Karte zu entziehen (`ja`, wenn ein Umstand feststeht). -/
def entziehen (b : Bewerber) : Wertung := oder (ofBool (!voraussetzungen61 b)) (verweigert b)

/-- § 62 Abs 1 Z 1: Die Gastkarte steht nach Z 1 fest (Jagdgast mit Jagdkarte eines anderen Bundeslandes und Haftpflicht). `false`
    heißt nur: Z 1 ist nicht erfüllt; Z 2 und Z 3 (Jagdgäste mit Wohnsitz ausschließlich im Ausland) sind nicht modelliert. -/
def gastkarteFestgestellt (b : Bewerber) : Bool := b.jagdkarteAnderesLand && b.haftpflichtNachgewiesen

/-- § 62 Abs 3: Die beiden Gültigkeitsdauern der Jagdgastkarte. -/
inductive Gastgeltung where
  /-- 24 Stunden ab dem Zeitpunkt der Ausstellung durch die Jagdausübungsberechtigte oder den Jagdausübungsberechtigten
      (in `gastkarteGiltNoch` zählt die Eingabe vollendete Stunden). -/
  | stunden24
  /-- Ein Monat, gerechnet vom Tag der Ausfolgung an den Jagdgast (in `gastkarteGiltNoch` zählt die Eingabe vollendete Monate; zur Zählung
      am Jahrestag und am Monatsende siehe `Grundlagen.Hoechstdauer`). -/
  | einMonat
  deriving DecidableEq, Repr

/-- § 62 Abs 3: Gilt die Jagdgastkarte noch? Eingabe `vergangen`: bei `stunden24` die vollendeten Stunden seit der Ausstellung, bei
    `einMonat` die vollendeten Monate seit dem Tag der Ausfolgung (die Einheit hängt von der Art ab, siehe `Gastgeltung`). Das Land Burgenland als Geltungsgebiet
    ist nicht modelliert. -/
def gastkarteGiltNoch : Gastgeltung → Nat → Bool
  | .stunden24, vergangeneStunden => vergangeneStunden < 24
  | .einMonat, vergangeneMonate => vergangeneMonate < 1

/-- Musterperson: 30 Jahre, geeignet, Wertungen auf `nein` (kein Grund), keine Verurteilung und keine Bestrafung. -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  zustimmungVertretung := false
  jagdlicheEignung := true
  abgabeEntrichtet := true
  waffenAusnahmeOk := true
  waffenverbotVollziehbar := false
  koerperlichUnfaehig := nein
  suchtmissbrauch := nein
  psychischKrank := nein
  verurteilungZ8 := none
  bestraftZ9 := none
  tierschutzBestraftErst := none
  tierschutzVerabscheuungswuerdig := nein
  tierschutzWiederholt := none
  entzogen := false
  jagdkarteAnderesLand := true
  haftpflichtNachgewiesen := true

/-- § 64 Abs 1 Z 2: Ein vollziehbares Waffenverbot verweigert, auch bei offener Sucht (Z 6). -/
theorem waffenverbot_vollziehbar_nein :
    ausstellbar { beispiel 30 with waffenverbotVollziehbar := true, suchtmissbrauch := offen } = nein := by
  decide

/-- § 64 Abs 1 Z 3: Unter 16 wird die Karte nie ausgestellt, auch mit Zustimmung. -/
theorem unter_sechzehn_nein (b : Bewerber) (h : b.lebensjahre < 16) : ausstellbar b = nein := by
  have ha : altersgrund b = true := by
    unfold altersgrund altersgrenzeNie
    simp [h]
  have hv : verweigert b = ja := by
    unfold verweigert
    simp [ha, ofBool, oder]
  unfold ausstellbar
  rw [hv]
  cases (voraussetzungen61 b) <;> rfl

/-- § 64 Abs 1 Z 3 und Z 4 an der Grenze: 15 Jahre nein, 16 Jahre ohne Zustimmung nein, mit Zustimmung ja. -/
theorem grenzen_altersgruende :
    ausstellbar (beispiel 15) = nein ∧
    ausstellbar { beispiel 16 with zustimmungVertretung := false } = nein ∧
    ausstellbar { beispiel 16 with zustimmungVertretung := true } = ja := by
  decide

/-- § 64 Abs 1 Z 4: Die Altersgrenze 18 beendet die Zustimmungsregel (17 ohne Zustimmung nein, 18 ja). -/
theorem achtzehn_ohne_zustimmung :
    ausstellbar { beispiel 17 with zustimmungVertretung := false } = nein ∧
    ausstellbar (beispiel 18) = ja := by
  decide

/-- § 64 Abs 1 Z 8: Eine Verurteilung innerhalb der festgesetzten Verweigerungsdauer (18 von 24 Monaten) verweigert, auch wenn die
    Sucht offen ist. -/
theorem verurteilung_schlaegt_offen :
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 18 24), suchtmissbrauch := offen } = nein := by
  decide

/-- § 64 Abs 1 Z 8: Ist die festgesetzte Dauer vorbei (24 von 24 Monaten), verweigert die Verurteilung nicht mehr. -/
theorem verweigerung_vorbei_ja :
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 24 24) } = ja := by
  decide

/-- § 64 Abs 1 Z 8: „Längstens drei Jahre“ ist eine Obergrenze. Ohne festgesetzte Dauer ist die Antwort zwischen dem ersten und
    dem dritten Jahr `offen`, nicht `nein`; im ersten Jahr (Abs 2: mindestens ein Jahr) verweigert die Karte, ab drei Jahren nicht mehr. -/
theorem z8_ohne_festsetzung_offen :
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.ohne 18) } = offen ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.ohne 6) } = nein ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.ohne 36) } = ja := by
  decide

/-- § 64 Abs 1 Z 8 mit Abs 2: Eine festgesetzte Dauer entscheidet zwischen einem und drei Jahren, auch eine kürzere als ein Jahr
    (6 Monate) zählt als ein Jahr, und eine längere als drei Jahre (60 Monate) als drei Jahre. -/
theorem z8_festgesetzt :
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 20 30) } = nein ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 30 30) } = ja ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 11 6) } = nein ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 12 6) } = ja ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 35 60) } = nein ∧
    ausstellbar { beispiel 30 with verurteilungZ8 := some (Lauf.mit 36 60) } = ja := by
  decide

/-- § 64 Abs 1 Z 8: Die Verweigerung wirkt höchstens drei Jahre, wie auch die Behörde die Dauer festsetzt (jeder Lauf). -/
theorem z8_hoechstens_drei_jahre (l : Lauf) (h : spanneVerweigerung.wirkt l = ja) : l.vergangen < 36 := by
  have := ja_nur_vor_obergrenze spanneVerweigerung l h
  simpa [spanneVerweigerung, Spanne.jahre] using this

/-- § 64 Abs 2: Im ersten Jahr wirkt die Verweigerung nach Z 8 bis 10 immer, wie auch die Behörde die Dauer festsetzt (jeder Lauf). -/
theorem z8_mindestens_ein_jahr (l : Lauf) (h : l.vergangen < 12) : spanneVerweigerung.wirkt l = ja :=
  vor_untergrenze_ja spanneVerweigerung l (by simpa [spanneVerweigerung, Spanne.jahre] using h)
    (by simp [spanneVerweigerung, Spanne.jahre]; omega)

/-- § 64 Abs 1 Z 9 mit Abs 2: Bei Bestrafung nach § 162 Abs 1 verweigert die Karte im ersten Jahr nach der Rechtskraft, gleich was die Behörde festsetzt. -/
theorem z9_im_ersten_jahr_nein (l : Lauf) (h : l.vergangen < 12) :
    ausstellbar { beispiel 30 with bestraftZ9 := some l } = nein := by
  have hw := z8_mindestens_ein_jahr l h
  unfold ausstellbar verweigert zeitgruende
  simp [beispiel, festerGrund, altersgrund, altersgrenzeNie, altersgrenzeZustimmung, voraussetzungen61, Spanne.wirktBei, hw,
    z10ErsterFall, z10ErsterFallMitDauer, z10ErsterFallUnbefristet, zusammen, und, oder, nicht, ofBool]

/-- § 64 Abs 1 Z 9: Nach drei Jahren ab Rechtskraft der letzten Bestrafung verweigert die Karte nicht mehr, wie auch die Behörde
    die Dauer festsetzt (jeder Lauf). -/
theorem z9_nach_drei_jahren_ja (l : Lauf) (h : 36 ≤ l.vergangen) :
    ausstellbar { beispiel 30 with bestraftZ9 := some l } = ja := by
  have hw : spanneVerweigerung.wirkt l = nein :=
    nach_obergrenze_nein spanneVerweigerung l (by simpa [spanneVerweigerung, Spanne.jahre] using h)
  unfold ausstellbar verweigert zeitgruende
  simp [beispiel, festerGrund, altersgrund, altersgrenzeNie, altersgrenzeZustimmung, voraussetzungen61, Spanne.wirktBei, hw,
    z10ErsterFall, z10ErsterFallMitDauer, z10ErsterFallUnbefristet, zusammen, und, oder, nicht, ofBool]

/-- § 64 Abs 1 Z 9: Eine festgesetzte Dauer von zwei Jahren (24 Monate) entscheidet: nach 23 Monaten verweigert die Karte, nach 24 nicht. -/
theorem z9_festgesetzt :
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.mit 23 24) } = nein ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.mit 24 24) } = ja ∧
    ausstellbar { beispiel 30 with bestraftZ9 := some (Lauf.ohne 24) } = offen := by
  decide

/-- § 64 Abs 1 Z 10, erster Fall, innerhalb von drei Jahren: Bei einer verabscheuungswürdigen Bestrafung verweigert die Karte nach
    beiden Lesarten (im ersten Jahr wie danach bis zur festgesetzten Dauer). -/
theorem z10_erst_in_der_frist_nein :
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.mit 6 24), tierschutzVerabscheuungswuerdig := ja } = nein ∧
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.mit 20 30), tierschutzVerabscheuungswuerdig := ja } = nein := by
  decide

/-- § 64 Abs 1 Z 10, erster Fall, nach Ablauf der festgesetzten Dauer, spätestens nach drei Jahren: Die beiden Lesarten gehen verschieden aus (mit
    Dauerklausel: keine Verweigerung, ohne: Verweigerung ohne Ende), die Antwort ist `offen`, nicht „für immer“. Auch vorher, wenn keine Dauer
    festgesetzt ist, ist die Antwort `offen`; ebenso bei einer kürzer festgesetzten Dauer, die vorbei ist (30 von 24 Monaten). -/
theorem z10_erst_lesarten_offen :
    z10ErsterFallMitDauer (some (Lauf.ohne 40)) = nein ∧
    z10ErsterFallUnbefristet (some (Lauf.ohne 40)) = ja ∧
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.ohne 40), tierschutzVerabscheuungswuerdig := ja } = offen ∧
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.ohne 18), tierschutzVerabscheuungswuerdig := ja } = offen ∧
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.mit 30 24), tierschutzVerabscheuungswuerdig := ja } = offen := by
  decide

/-- § 64 Abs 1 Z 10, erster Fall: Ist die Übertretung nicht verabscheuungswürdig, gibt es keinen Grund (auch bei einer Bestrafung);
    ist die Wertung offen, bleibt die Karte offen. -/
theorem z10_erst_nicht_verabscheuungswuerdig_ja :
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.mit 6 24), tierschutzVerabscheuungswuerdig := nein } = ja ∧
    ausstellbar { beispiel 30 with tierschutzBestraftErst := some (Lauf.mit 6 24), tierschutzVerabscheuungswuerdig := offen } = offen := by
  decide

/-- § 64 Abs 1 Z 10, erster Fall: Ohne Bestrafung gibt es keinen Grund, auch wenn „verabscheuungswürdig“ bejaht wird. -/
theorem z10_ohne_bestrafung_ja :
    ausstellbar { beispiel 30 with tierschutzVerabscheuungswuerdig := ja } = ja := by
  decide

/-- § 64 Abs 1 Z 10, zweiter Fall: Wiederholte Bestrafung innerhalb der festgesetzten Dauer verweigert; danach nicht mehr; ohne
    festgesetzte Dauer (zwischen einem und drei Jahren) ist die Antwort offen. -/
theorem tierschutz_wiederholt_nein :
    ausstellbar { beispiel 30 with tierschutzWiederholt := some (Lauf.mit 6 24) } = nein ∧
    ausstellbar { beispiel 30 with tierschutzWiederholt := some (Lauf.mit 24 24) } = ja ∧
    ausstellbar { beispiel 30 with tierschutzWiederholt := some (Lauf.ohne 24) } = offen := by
  decide

/-- § 64 Abs 1 Z 5 und Z 7: Eine bejahte körperliche Behinderung oder psychische Krankheit verweigert; ist die Wertung offen, bleibt die
    Karte offen. -/
theorem z5_z7_wertungen :
    ausstellbar { beispiel 30 with psychischKrank := ja } = nein ∧
    ausstellbar { beispiel 30 with psychischKrank := offen } = offen ∧
    ausstellbar { beispiel 30 with koerperlichUnfaehig := ja } = nein ∧
    ausstellbar { beispiel 30 with koerperlichUnfaehig := offen } = offen := by
  decide

/-- § 64 Abs 1 Z 6: Eine offene Sucht lässt die Karte offen (keine feststehende Tatsache). -/
theorem sucht_offen : ausstellbar { beispiel 30 with suchtmissbrauch := offen } = offen := by
  decide

/-- § 61 Abs 3 Z 2: Ohne jagdliche Eignung scheidet die Karte aus. -/
theorem ohne_eignung_nein : ausstellbar { beispiel 30 with jagdlicheEignung := false } = nein := by
  decide

/-- § 64 Abs 1 Z 11: Eine frühere Entziehung verweigert die neue Karte. -/
theorem entzogen_verweigert : ausstellbar { beispiel 30 with entzogen := true } = nein := by
  decide

/-- § 65: Liegen die Voraussetzungen nach § 61 vor, folgt die Entziehung denselben Gründen wie die Verweigerung nach § 64 Abs 1
    Z 2 bis 11. -/
theorem entziehen_wie_verweigern (b : Bewerber) (h : voraussetzungen61 b = true) : entziehen b = verweigert b := by
  unfold entziehen
  rw [h]
  cases verweigert b <;> rfl

/-- § 65 mit § 64 Abs 1 Z 1 und § 61 Abs 3 Z 3: Fällt nach der Ausstellung die erforderliche waffenrechtliche
    Ausnahmebewilligung weg, ist die Karte zu entziehen, auch ohne Grund nach Z 2 bis 11. -/
theorem entziehen_ohne_waffenausnahme : entziehen { beispiel 30 with waffenAusnahmeOk := false } = ja := by
  decide

/-- § 61 Abs 7: Ohne nachgewiesene Haftpflicht verweigert die Behörde die Karte, auch bei voller Eignung. -/
theorem ohne_haftpflicht_nein : ausstellbar { beispiel 30 with haftpflichtNachgewiesen := false } = nein := by
  decide

/-- § 62 Abs 1 Z 1: Ohne Jagdkarte eines anderen Bundeslandes ist Z 1 nicht erfüllt (ob Z 2 oder Z 3 greift, ist nicht modelliert). -/
theorem gast_ohne_jagdkarte_nein : gastkarteFestgestellt { beispiel 30 with jagdkarteAnderesLand := false } = false := by
  decide

/-- § 62 Abs 1 Z 1: Mit Jagdkarte eines anderen Bundeslandes und Haftpflicht ist Z 1 erfüllt. -/
theorem gast_mit_karte_ja : gastkarteFestgestellt (beispiel 30) = true := by
  decide

/-- § 62 Abs 1 Z 1: Ohne nachgewiesene Haftpflicht ist Z 1 nicht erfüllt. -/
theorem gast_ohne_haftpflicht_nein : gastkarteFestgestellt { beispiel 30 with haftpflichtNachgewiesen := false } = false := by
  decide

/-- § 62 Abs 3: Die Gastkarte gilt 24 Stunden ab Ausstellung (nach 23 Stunden noch, nach 24 nicht mehr). -/
theorem gast_24_stunden :
    gastkarteGiltNoch .stunden24 23 = true ∧ gastkarteGiltNoch .stunden24 24 = false := by
  decide

/-- § 62 Abs 3: Die Gastkarte gilt einen Monat ab dem Tag der Ausfolgung (im laufenden Monat noch, nach einem vollendeten Monat nicht mehr). -/
theorem gast_ein_monat :
    gastkarteGiltNoch .einMonat 0 = true ∧ gastkarteGiltNoch .einMonat 1 = false := by
  decide

end AustrianLawLean.BgldJagdG.Jagdkarte
