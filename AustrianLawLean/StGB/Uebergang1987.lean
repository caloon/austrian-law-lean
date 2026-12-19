import AustrianLawLean.StGB.UebergangUrteilsregel
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Übergangsbestimmungen aus BGBl. Nr. 605/1987 (Art. 20 StGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, StGB (Gesetzesnummer `10002296`): Art. 20 (`NOR12160231`). Der Artikel ist ein Anmerkungsartikel der Gesamtfassung des StGB (Übergangsbestimmungen eines Bundesgesetzes von 1987; Abs 2, 3 und 7 nennen den 1. März 1988 als frühesten Wirksamkeitstag). Die Urteilsregel der Abs 1 liegt im Baustein `StGB.UebergangUrteilsregel`; **vier** Aufhebungsgründe (ohne Erneuerung des Strafverfahrens).

Zitate:
* **Art. 20 StGB (BGBl. Nr. 605/1987):**
  * Art 20 Abs 1 Satz 1: „Die durch dieses Bundesgesetz geänderten Strafbestimmungen sind in Strafsachen nicht anzuwenden, in denen vor ihrem Inkrafttreten das Urteil in erster Instanz gefällt worden ist.“
  * Art 20 Abs 1 Satz 2: „Nach Aufhebung eines Urteils infolge Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder infolge eines Einspruches ist jedoch im Sinne der §§ 1, 61 StGB vorzugehen.“
  * Art 20 Abs 2 Satz 1: „Entfallen bei Personen, deren Unterbringung in einer Anstalt für gefährliche Rückfallstäter angeordnet worden ist, die Voraussetzungen dieser Unterbringung auf Grund des § 23 StGB in der Fassung des Art. I Z 4 dieses Bundesgesetzes, so hat dies während der Unterbringung das Vollzugsgericht (§§ 16, 162 … ), sonst das erkennende Gericht von Amts wegen oder auf Antrag des öffentlichen Anklägers oder des Verurteilten festzustellen.“
  * Art 20 Abs 2 Satz 2: „Das Vollzugsgericht hat diese Feststellung so rechtzeitig zu treffen, daß sie mit 1. März 1988 wirksam werden kann, das erkennende Gericht spätestens anläßlich der im § 24 Abs. 2 zweiter Satz StGB vorgesehenen Prüfung.“
  * Art 20 Abs 2 Satz 3: „§ 17 Abs. 3 bis 5 StVG ist anzuwenden.“
  * Art 20 Abs 3: „Entscheidungen über die bedingte Entlassung nach § 46 StGB in der Fassung des Art. I Z 9 dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an getroffen werden, dürfen aber frühestens mit 1. März 1988 wirksam werden.“
  * Art 20 Abs 4 Satz 1: „Änderungen der sachlichen Zuständigkeit der Gerichte durch Bestimmungen dieses Bundesgesetzes haben auf anhängige Strafverfahren keinen Einfluß.“
  * Art 20 Abs 4 Satz 2: „Ist jedoch im Zeitpunkt des Inkrafttretens dieser Bestimmungen eine Anklageschrift oder ein Strafantrag noch nicht eingebracht worden, so sind diese beim nunmehr zuständigen Gericht einzubringen.“
  * Art 20 Abs 4 Satz 3: „Dieses Gericht ist auch zuständig, wenn nach Inkrafttreten der erwähnten Bestimmungen ein Urteil infolge einer Nichtigkeitsbeschwerde, Berufung oder Wiederaufnahme des Strafverfahrens oder infolge eines Einspruches aufgehoben wird.“
  * Art 20 Abs 5: „Artikel III des Strafvollzugsanpassungsgesetzes, BGBl. Nr. 424/1974, zuletzt geändert durch das Bundesgesetz BGBl. Nr. 554/1986, ist bis zum Inkrafttreten dieses Bundesgesetzes mit der Maßgabe anzuwenden, daß im Abs. 1 an die Stelle des Ausdruckes „31. Dezember 1987“ der Ausdruck „29. Feber 1988“ tritt.“
  * Art 20 Abs 6: „Eine nach früherem Recht bereits eingetretene Beschränkung der Auskunft aus dem Strafregister kann nur durch eine neue Verurteilung aufgehoben werden, die entweder selbst nicht der Beschränkung der Auskunft unterliegt oder im Zusammenhalt mit den früheren Verurteilungen Zahl und Ausmaß der Verurteilungen insgesamt so vermehrt, daß eine Beschränkung der Auskunft nicht mehr zulässig ist.“
  * Art 20 Abs 7 Satz 1: „Verordnungen auf Grund dieses Bundesgesetzes können bereits von dem seiner Kundmachung folgenden Tag an erlassen werden.“
  * Art 20 Abs 7 Satz 2: „Diese Verordnungen dürfen frühestens mit 1. März 1988, soweit sie sich aber auf die im Art. XIX Abs. 2 und 3 bezogenen Bestimmungen gründen, frühestens mit 1. Jänner 1989 und, soweit sie sich auf die im Art. XIX Abs. 4 bezogenen Bestimmungen gründen, frühestens mit 1. Jänner 1990 in Kraft treten.“
  * Art 20 Abs 8 Satz 1: „Verweisungen in diesem Bundesgesetz auf andere Rechtsvorschriften des Bundes sind als Verweisungen auf die jeweils geltende Fassung zu verstehen.“
  * Art 20 Abs 8 Satz 2: „Wird in anderen Bundesgesetzen auf Bestimmungen verwiesen, an deren Stelle mit dem Inkrafttreten dieses Bundesgesetzes neue Bestimmungen wirksam werden, so sind diese Verweisungen auf die entsprechenden neuen Bestimmungen zu beziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 15. Dezember 2026: Suche mit den Suchworten ‚BGBl. Nr. 605/1987‘ (Volltext): 0 Treffer. Das ist kein Beleg dafür, dass es keine Rechtsprechung gibt, denn das RIS führt Rechtssätze unter den angewandten Normen, nicht unter dem Änderungsgesetz. Zum Günstigkeitsvergleich, auf den Abs 1 Satz 2 verweist, wurden zehn von 121 Treffern zu „StGB § 61“ gelesen (mehr als zehn Treffer: nur die ersten zehn); übernommen sind RS0112939 und RS0088953, beide in `StGB.Uebergang2001` wörtlich zitiert und eingeordnet (sie behandeln den Artikel selbst nicht). Zu Art. 20 selbst wurde kein Rechtssatz gelesen. Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil keine Rechtsprechung zum Artikel gelesen wurde.

**Wortlautfragen** (nicht als Spannung geführt):
* Abs 1 Satz 2 nennt die Erneuerung des Strafverfahrens nicht (anders als die gleich lautende Regel in Art. 12). Eine Aufhebung aus diesem Grund fällt nach dem Wortlaut nicht unter den zweiten Satz; das Modell lässt dann den ersten Satz stehen, eine Lesart, die der Text nahelegt, aber nicht ausdrücklich sagt.
* Abs 5 sagt „bis zum Inkrafttreten“: Das Modell liest das als Tage vor dem Tag des Inkrafttretens; am Tag des Inkrafttretens sagt es nichts.
* Abs 6 sagt „kann nur durch eine neue Verurteilung aufgehoben werden, die entweder … oder …“ und nennt damit eine notwendige Bedingung. Das Modell liest die beiden Bedingungen zugleich als hinreichend (ist eine erfüllt, ist die Beschränkung aufgehoben); der Text sagt es nicht ausdrücklich.
* Der Artikel nennt den Tag des Inkrafttretens nicht; Abs 2, 3 und 7 setzen den 1. März 1988 als frühesten Wirksamkeitstag. Das Modell nimmt das Inkrafttreten in Abs 1, 4 und 5 als Parameter und setzt es nicht gleich dem 1. März 1988.
* Abs 4 Satz 3 sagt „Dieses Gericht“; nächstliegend ist das nach Satz 2 „nunmehr zuständige“ Gericht. Das Modell folgt dem.
* Abs 7 Satz 2 nennt „Art. XIX Abs. 2 und 3“ und „Art. XIX Abs. 4“ des Änderungsgesetzes; was dort steht, ist im Dokument nicht enthalten. Das Modell führt die Grundlagen als Aufzählung.
* Abs 2 Satz 1 sagt „von Amts wegen oder auf Antrag des öffentlichen Anklägers oder des Verurteilten“; wer wann den Antrag stellen darf und in welcher Reihenfolge, sagt der Text nicht. Das Modell führt nur die Zuständigkeit, nicht die Einleitung.

## Befunde

* **Urteilsregel (`urteilsregel`):** Wie in Art. 12, aber mit vier Gründen (`gruendeOhneErneuerung`); die Erneuerung führt nicht zum Günstigkeitsvergleich (`erneuerung_nicht_genannt`).
* **Zuständigkeit des Feststellungsgerichts (`feststellungsgericht`):** Wer untergebracht ist, dessen Voraussetzungen vom Vollzugsgericht festzustellen; sonst vom erkennenden Gericht. Stehen die Voraussetzungen nicht fest, ist das Ergebnis offen; steht ihr Fortbestehen fest, ist Satz 1 nicht einschlägig (`none`).
* **Fristen (`vollzugsgerichtRechtzeitig`, `erkennendesGerichtRechtzeitig`):** Das Vollzugsgericht muss die Feststellung so treffen, dass sie spätestens am 1. März 1988 wirksam wird; der Wirksamkeitstag am 1. März 1988 genügt, der 2. März nicht.
* **Entlassungsentscheidung (`entlassungsentscheidungZulaessig`):** Frühestens am Tag nach der Kundmachung zu treffen, frühestens mit 1. März 1988 wirksam; beide Grenzen einzeln (`entlassung_grenzen`).
* **Zuständigkeit bei anhängigen Verfahren (`zustaendigesGericht`):** Bisheriges Gericht bleibt, wenn die Anklage eingebracht ist; sonst und nach Aufhebung aus den vier Gründen das nunmehr zuständige Gericht.
* **Verordnungen (`fruehesterBeginn`, `verordnungInKraftZulaessig`):** Drei Grenzen: 1. März 1988, 1. Jänner 1989 (Art. XIX Abs. 2 und 3), 1. Jänner 1990 (Art. XIX Abs. 4); in der Reihenfolge nicht fallend (`beginn_geordnet`).
* **Strafregister (`beschraenkungAufgehoben`):** Eine eingetretene Beschränkung hebt nur eine neue Verurteilung auf (ohne neue Verurteilung: bleibt); mit neuer Verurteilung genügt eine der beiden Bedingungen; die Wertung ist in beiden monoton (`aufhebung_monoton`).
* **Verweisungen (`neueBestimmung`):** Eine Bestimmung ohne Ersatz ergibt `none`, nicht „entfallen“ (Abs 8 Satz 2). Abs 8 Satz 1 (dynamische Verweisung) ist nicht modelliert.

**Annahmen:** (1) Das Inkrafttreten (Abs 1, 4, 5) ist Parameter. (2) „Vor dem Inkrafttreten“ heißt vor dem Tag des Inkrafttretens. (3) Die Tatsache, ob jemand untergebracht ist, ist eine Eingabe; ob die Voraussetzungen „entfallen“ sind, eine Wertung. (4) Die „Beschränkung der Auskunft“ und ihre Zulässigkeit nach neuem Recht sind Wertungen (der Artikel enthält die Regeln der Beschränkung nicht).

## Nicht modelliert

* Der Inhalt der geänderten Bestimmungen (§§ 23, 24, 46 StGB und die Anstalt für gefährliche Rückfallstäter), die Änderungsanweisungen des Änderungsgesetzes und seine Art. XIX.
* Abs 2 Satz 1: wer das Verfahren einleitet (von Amts wegen, auf Antrag des öffentlichen Anklägers oder des Verurteilten) und die Einzelheiten der Verweise auf das StVG; Verfahrensrecht.
* @nicht-modelliert art20/abs8/satz1: Auslegungsregel für Verweisungen (maßgeblich ist die jeweils geltende Fassung); sie ist Verweisungstechnik und kein Rechenschritt, ein Modell wäre die Identität und würde nichts über den Text beweisen.
* @nicht-modelliert art20/abs2/satz3: Verweis auf § 17 Abs 3 bis 5 StVG, ein anderes Gesetz; dessen Wortlaut ist nicht Gegenstand dieses Pakets.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 20 StGB (BGBl. Nr. 605/1987: Urteil vor Inkrafttreten mit vier Gründen, Feststellung bei Unterbringung, Entlassung, Zuständigkeit, Strafregister, Verordnungen, Verweisungen) | `erneuerung_nicht_genannt`, `zustaendigkeit_faelle`, `beginn_grenzen`, `aufhebung_monoton`

namespace AustrianLawLean.StGB.Uebergang1987

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)
open AustrianLawLean.StGB.UebergangUrteilsregel

/-- Der Stichtag, der in Abs 2, 3 und 7 als frühester Wirksamkeitstag genannt ist: 1. März 1988. -/
def stichtag : Datum := ⟨1988, 3, 1⟩

/-- Art 20 Abs 1 Satz 1 und 2: Urteil erster Instanz vor dem Inkrafttreten (`inkraft`, im Artikel nicht genannt); nach Aufhebung aus
    einem der vier Gründe (Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme, Einspruch) gilt „§§ 1, 61 StGB“.
    @key art20/abs1/satz1, art20/abs1/satz2 -/
def urteilsregel (inkraft : Datum) (urteil : Option Datum) (schicksal : Option Schicksal) : Option Vorgehen :=
  uebergang gruendeOhneErneuerung inkraft urteil schicksal

/-- Das Gericht, das nach Abs 2 Satz 1 die Feststellung trifft. -/
inductive Feststellungsgericht where
  /-- Während der Unterbringung das Vollzugsgericht. -/
  | vollzugsgericht
  /-- Sonst das erkennende Gericht. -/
  | erkennendesGericht
  deriving DecidableEq, Repr

/-- Art 20 Abs 2 Satz 1: Entfallen die Unterbringungsvoraussetzungen nach § 23 StGB in der neuen Fassung (`entfallen`, eine Wertung), stellt das
    während der Unterbringung (`untergebracht`) das Vollzugsgericht fest, sonst das erkennende Gericht. Steht das Entfallen nicht fest,
    ist das Ergebnis `none`; entfallen die Voraussetzungen nicht, ist die Bestimmung nicht einschlägig (`none`).
    @key art20/abs2/satz1 -/
def feststellungsgericht (entfallen : Wertung) (untergebracht : Bool) : Option Feststellungsgericht :=
  match entfallen with
  | .ja => if untergebracht then some .vollzugsgericht else some .erkennendesGericht
  | _ => none

/-- Art 20 Abs 2 Satz 2, erster Teil: Das Vollzugsgericht trifft die Feststellung so rechtzeitig, dass sie mit dem 1. März 1988 wirksam
    werden kann; `wirksamAb` ist der Tag, an dem die Feststellung frühestens wirksam würde.
    @key art20/abs2/satz2 -/
def vollzugsgerichtRechtzeitig (wirksamAb : Datum) : Bool := Datum.le wirksamAb stichtag

/-- Art 20 Abs 2 Satz 2, zweiter Teil: Das erkennende Gericht trifft die Feststellung spätestens anlässlich der Prüfung nach § 24 Abs 2
    zweiter Satz StGB (deren Termin ist `pruefung`; das Modell kennt den Inhalt dieser Prüfung nicht). Der Tag der Prüfung zählt mit
    („spätestens anläßlich“).
    @key art20/abs2/satz2 -/
def erkennendesGerichtRechtzeitig (feststellung pruefung : Datum) : Bool := Datum.le feststellung pruefung

/-- Art 20 Abs 3: Eine Entscheidung über die bedingte Entlassung nach § 46 StGB neuer Fassung kann ab dem Tag nach der Kundmachung
    getroffen werden (`kundmachung`), wird aber frühestens mit 1. März 1988 wirksam.
    @key art20/abs3 -/
def entlassungsentscheidungZulaessig (kundmachung entscheidung wirksam : Datum) : Bool :=
  Datum.le (Datum.folgetag kundmachung) entscheidung && Datum.le stichtag wirksam

/-- Das Gericht, bei dem ein anhängiges Verfahren nach Abs 4 liegt. -/
inductive Gericht where
  /-- Das bisher zuständige Gericht. -/
  | bisheriges
  /-- Das nach dem Änderungsgesetz nunmehr zuständige Gericht. -/
  | nunmehriges
  deriving DecidableEq, Repr

/-- Art 20 Abs 4: Änderungen der sachlichen Zuständigkeit haben auf anhängige Verfahren keinen Einfluss (Satz 1: das bisherige Gericht
    bleibt); war zum Inkrafttreten noch keine Anklageschrift oder kein Strafantrag eingebracht (`anklageEingebracht = some false`),
    ist das nunmehr zuständige Gericht zuständig (Satz 2); dieses Gericht ist auch zuständig, wenn nach dem Inkrafttreten ein Urteil
    aus einem der vier Gründe aufgehoben wird (Satz 3; Lesart: „dieses Gericht“ ist das nunmehr zuständige). Fehlt die Eingabe, ist
    das Ergebnis `none`, außer nach einer Aufhebung aus einem der vier Gründe: dann ist das nunmehr zuständige Gericht zuständig, ob
    die Anklage eingebracht war (Satz 3) oder nicht (Satz 2). Eine Aufhebung aus einem ungenannten Grund (Erneuerung) ändert Satz 1 nicht.
    @key art20/abs4/satz1, art20/abs4/satz2, art20/abs4/satz3 -/
def zustaendigesGericht (anklageEingebracht : Option Bool) (nachInkraft : Option Schicksal) : Option Gericht :=
  match anklageEingebracht, nachInkraft with
  | some false, _ => some .nunmehriges
  | none, some (.aufgehoben g) =>
    if decide (g ∈ gruendeOhneErneuerung) then some .nunmehriges else none
  | some true, some (.aufgehoben g) =>
    if decide (g ∈ gruendeOhneErneuerung) then some .nunmehriges else some .bisheriges
  | some true, some .bestehend => some .bisheriges
  | _, _ => none

/-- Art 20 Abs 5: Art. III des Strafvollzugsanpassungsgesetzes ist bis zum Inkrafttreten mit der Maßgabe anzuwenden, dass im Abs. 1
    „31. Dezember 1987“ durch „29. Feber 1988“ ersetzt wird. `heute` ist der Tag der Anwendung, `inkraft` das Inkrafttreten; ab dem
    Inkrafttreten sagt Abs 5 nichts (`none`).
    Der Name ist neutral: Das Strafvollzugsanpassungsgesetz wurde nicht gelesen, ob „31. Dezember 1987“ dort das Fristende ist, ist nicht geprüft.
    @key art20/abs5 -/
def ersetzungsausdruck (heute inkraft : Datum) : Option Datum :=
  if Datum.lt heute inkraft then some ⟨1988, 2, 29⟩ else none

/-- Art 20 Abs 6: Eine nach früherem Recht eingetretene Beschränkung der Auskunft aus dem Strafregister kann nur durch eine neue Verurteilung
    aufgehoben werden, die selbst nicht der Beschränkung unterliegt (`selbstUnbeschraenkt`) oder im Zusammenhalt mit den früheren
    Verurteilungen die Zahl und das Ausmaß so vermehrt, dass eine Beschränkung nicht mehr zulässig ist (`gesamtUnzulaessig`).
    Ohne neue Verurteilung bleibt die Beschränkung (`nein`: nicht aufgehoben); sonst gilt „oder“ der beiden Wertungen.
    @key art20/abs6 -/
def beschraenkungAufgehoben (neueVerurteilung : Bool) (selbstUnbeschraenkt gesamtUnzulaessig : Wertung) : Wertung :=
  if neueVerurteilung then Wertung.oder selbstUnbeschraenkt gesamtUnzulaessig else .nein

/-- Art 20 Abs 7 Satz 1: Verordnungen auf Grund des Änderungsgesetzes können ab dem Tag nach der Kundmachung erlassen werden.
    @key art20/abs7/satz1 -/
def verordnungErlassbar (kundmachung erlassen : Datum) : Bool := Datum.le (Datum.folgetag kundmachung) erlassen

/-- Die Bestimmungen, auf die sich eine Verordnung nach Abs 7 Satz 2 gründet. -/
inductive Grundlage where
  /-- Eine Verordnung auf Grund der übrigen Bestimmungen. -/
  | sonstige
  /-- Eine Verordnung auf Grund der im Art. XIX Abs. 2 und 3 bezogenen Bestimmungen. -/
  | artXIXAbs2und3
  /-- Eine Verordnung auf Grund der im Art. XIX Abs. 4 bezogenen Bestimmungen. -/
  | artXIXAbs4
  deriving DecidableEq, Repr

/-- Art 20 Abs 7 Satz 2: Der früheste Tag des Inkrafttretens einer Verordnung: 1. März 1988, bei Grundlagen aus Art. XIX Abs. 2 und 3
    1. Jänner 1989, aus Art. XIX Abs. 4 1. Jänner 1990.
    @key art20/abs7/satz2 -/
def fruehesterBeginn : Grundlage → Datum
  | .sonstige => stichtag
  | .artXIXAbs2und3 => ⟨1989, 1, 1⟩
  | .artXIXAbs4 => ⟨1990, 1, 1⟩

/-- Art 20 Abs 7 Satz 2: Eine Verordnung darf mit dem Tag `inKraft` frühestens am frühesten Tag ihrer Grundlage in Kraft treten. -/
def verordnungInKraftZulaessig (g : Grundlage) (inKraft : Datum) : Bool := Datum.le (fruehesterBeginn g) inKraft

/-- Art 20 Abs 8 Satz 2: Wird in anderen Bundesgesetzen auf eine Bestimmung (`alt`, Nummer) verwiesen, an deren Stelle neue treten, ist die
    Verweisung auf die entsprechende neue Bestimmung zu beziehen. `ersetzung` ist die Zuordnung alt zu neu; ohne Eintrag sagt Abs 8
    nichts (`none`).
    @key art20/abs8/satz2 -/
def neueBestimmung (ersetzung : List (Nat × Nat)) (alt : Nat) : Option Nat := ersetzung.lookup alt

/-- **Satz (Erneuerung nicht genannt):** Der Artikel nennt vier Gründe; eine Aufhebung durch Erneuerung des Strafverfahrens führt nicht zum
    Günstigkeitsvergleich, sondern lässt den ersten Satz stehen; Nichtigkeitsbeschwerde, Berufung, Wiederaufnahme und Einspruch führen
    dorthin. -/
theorem erneuerung_nicht_genannt :
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some (.aufgehoben .erneuerung)) = some .nichtAnzuwenden ∧
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some (.aufgehoben .nichtigkeitsbeschwerde)) = some .nachParagraphen1Und61 ∧
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some (.aufgehoben .berufung)) = some .nachParagraphen1Und61 ∧
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some (.aufgehoben .wiederaufnahme)) = some .nachParagraphen1Und61 ∧
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some (.aufgehoben .einspruch)) = some .nachParagraphen1Und61 ∧
    urteilsregel stichtag (some ⟨1988, 2, 29⟩) (some .bestehend) = some .nichtAnzuwenden ∧
    urteilsregel stichtag (some ⟨1988, 3, 1⟩) (some .bestehend) = none := by
  decide

/-- **Satz (Feststellungsgericht):** Entfallen die Voraussetzungen: Vollzugsgericht bei Untergebrachten, sonst das erkennende Gericht; offen
    bei offenem Entfallen, nicht einschlägig bei bejahtem Fortbestand. -/
theorem feststellungsgericht_faelle :
    feststellungsgericht .ja true = some .vollzugsgericht ∧ feststellungsgericht .ja false = some .erkennendesGericht ∧
    feststellungsgericht .offen true = none ∧ feststellungsgericht .offen false = none ∧
    feststellungsgericht .nein true = none ∧ feststellungsgericht .nein false = none := by
  decide

/-- **Satz (Fristen Abs 2 Satz 2):** Wirksamkeit am 1. März 1988: rechtzeitig; am 2. März 1988: nicht; erkennendes Gericht am Tag der
    Prüfung: rechtzeitig, einen Tag später nicht. -/
theorem fristen_grenzen :
    vollzugsgerichtRechtzeitig ⟨1988, 3, 1⟩ = true ∧ vollzugsgerichtRechtzeitig ⟨1988, 2, 29⟩ = true ∧
    vollzugsgerichtRechtzeitig ⟨1988, 3, 2⟩ = false ∧
    erkennendesGerichtRechtzeitig ⟨1990, 5, 1⟩ ⟨1990, 5, 1⟩ = true ∧
    erkennendesGerichtRechtzeitig ⟨1990, 5, 2⟩ ⟨1990, 5, 1⟩ = false := by
  decide

/-- **Satz (Grenzen Abs 3):** Kundmachung am 31. Dezember 1987: Entscheidung am Folgetag (1. Jänner 1988) zulässig, am Kundmachungstag nicht;
    Wirksamkeit am 1. März 1988 zulässig, am 29. Februar nicht. -/
theorem entlassung_grenzen :
    entlassungsentscheidungZulaessig ⟨1987, 12, 31⟩ ⟨1988, 1, 1⟩ ⟨1988, 3, 1⟩ = true ∧
    entlassungsentscheidungZulaessig ⟨1987, 12, 31⟩ ⟨1987, 12, 31⟩ ⟨1988, 3, 1⟩ = false ∧
    entlassungsentscheidungZulaessig ⟨1987, 12, 31⟩ ⟨1988, 1, 1⟩ ⟨1988, 2, 29⟩ = false := by
  decide

/-- **Satz (Zuständigkeit Abs 4):** Anklage eingebracht: das bisherige Gericht bleibt, es sei denn, das Urteil wird nach dem Inkrafttreten
    aus einem der vier Gründe aufgehoben; nicht eingebracht: das nunmehr zuständige; Erneuerung ändert nichts; ohne Angabe offen. -/
theorem zustaendigkeit_faelle :
    zustaendigesGericht (some true) (some .bestehend) = some .bisheriges ∧
    zustaendigesGericht (some true) (some (.aufgehoben .berufung)) = some .nunmehriges ∧
    zustaendigesGericht (some true) (some (.aufgehoben .einspruch)) = some .nunmehriges ∧
    zustaendigesGericht (some true) (some (.aufgehoben .erneuerung)) = some .bisheriges ∧
    zustaendigesGericht (some false) none = some .nunmehriges ∧
    zustaendigesGericht (some false) (some .bestehend) = some .nunmehriges ∧
    zustaendigesGericht none (some .bestehend) = none ∧
    zustaendigesGericht none (some (.aufgehoben .berufung)) = some .nunmehriges ∧
    zustaendigesGericht none (some (.aufgehoben .erneuerung)) = none ∧ zustaendigesGericht (some true) none = none := by
  decide

/-- **Satz (Artikel III, Abs 5):** Vor dem Inkrafttreten gilt der 29. Februar 1988 als Fristende (1988 ist ein Schaltjahr, der Tag existiert);
    am Tag des Inkrafttretens sagt Abs 5 nichts. -/
theorem artIII_grenzen :
    ersetzungsausdruck ⟨1988, 2, 29⟩ ⟨1988, 3, 1⟩ = some ⟨1988, 2, 29⟩ ∧
    ersetzungsausdruck ⟨1988, 3, 1⟩ ⟨1988, 3, 1⟩ = none ∧
    (Datum.gueltig ⟨1988, 2, 29⟩) = true := by
  decide

/-- **Satz (Strafregister, Abs 6):** Ohne neue Verurteilung bleibt die Beschränkung; mit neuer Verurteilung genügt eine der beiden
    Bedingungen; sind beide verneint, bleibt sie; fehlt eine Angabe, ist es offen. -/
theorem beschraenkung_faelle :
    beschraenkungAufgehoben false .ja .ja = .nein ∧
    beschraenkungAufgehoben true .ja .nein = .ja ∧ beschraenkungAufgehoben true .nein .ja = .ja ∧
    beschraenkungAufgehoben true .nein .nein = .nein ∧
    beschraenkungAufgehoben true .nein .offen = .offen ∧ beschraenkungAufgehoben true .offen .ja = .ja := by
  decide

/-- **Satz (Gleichwertigkeit der Bedingungen, Abs 6):** Die beiden Bedingungen sind gleichberechtigt („entweder … oder“ nennt zwei
    Wege): Vertauscht man die Wertungen, ändert sich das Ergebnis nicht. -/
theorem beschraenkung_symmetrisch (n : Bool) (a b : Wertung) :
    beschraenkungAufgehoben n a b = beschraenkungAufgehoben n b a := by
  cases n <;> cases a <;> cases b <;> rfl

/-- **Satz (Monotonie, Abs 6):** Wer die beiden Wertungen entscheidet, ändert kein entschiedenes Ergebnis. -/
theorem aufhebung_monoton (n : Bool) :
    Monoton (fun w : Wertung × Wertung => beschraenkungAufgehoben n w.1 w.2) := by
  intro ⟨a1, a2⟩ ⟨b1, b2⟩ h
  obtain ⟨h1, h2⟩ := h
  change a1 = .offen ∨ a1 = b1 at h1
  change a2 = .offen ∨ a2 = b2 at h2
  show _ = Wertung.offen ∨ _ = _
  revert h1 h2
  cases n <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

/-- **Satz (Verordnungen, Abs 7):** Erlass am Folgetag der Kundmachung zulässig, am Kundmachungstag nicht. -/
theorem erlass_grenzen :
    verordnungErlassbar ⟨1987, 12, 31⟩ ⟨1988, 1, 1⟩ = true ∧ verordnungErlassbar ⟨1987, 12, 31⟩ ⟨1987, 12, 31⟩ = false := by
  decide

/-- **Satz (Beginn der Verordnungen):** Je Grundlage der früheste Tag, beidseitig: ein Tag davor unzulässig, am Tag zulässig. -/
theorem beginn_grenzen :
    verordnungInKraftZulaessig .sonstige ⟨1988, 3, 1⟩ = true ∧ verordnungInKraftZulaessig .sonstige ⟨1988, 2, 29⟩ = false ∧
    verordnungInKraftZulaessig .artXIXAbs2und3 ⟨1989, 1, 1⟩ = true ∧ verordnungInKraftZulaessig .artXIXAbs2und3 ⟨1988, 12, 31⟩ = false ∧
    verordnungInKraftZulaessig .artXIXAbs4 ⟨1990, 1, 1⟩ = true ∧ verordnungInKraftZulaessig .artXIXAbs4 ⟨1989, 12, 31⟩ = false := by
  decide

/-- **Satz (Reihenfolge der Beginne):** Der frühste Beginn wächst von den sonstigen Grundlagen über Art. XIX Abs. 2 und 3 zu Art. XIX Abs. 4. -/
theorem beginn_geordnet :
    Datum.lt (fruehesterBeginn .sonstige) (fruehesterBeginn .artXIXAbs2und3) = true ∧
    Datum.lt (fruehesterBeginn .artXIXAbs2und3) (fruehesterBeginn .artXIXAbs4) = true := by
  decide

/-- **Satz (Verweisung auf neue Bestimmung):** Eine ersetzte Bestimmung führt zur neuen; ohne Ersetzung sagt Abs 8 nichts (nicht „entfallen“). -/
theorem neueBestimmung_faelle :
    neueBestimmung [(46, 46), (23, 21)] 23 = some 21 ∧ neueBestimmung [(46, 46), (23, 21)] 24 = none ∧
    neueBestimmung [] 23 = none := by
  decide

end AustrianLawLean.StGB.Uebergang1987
