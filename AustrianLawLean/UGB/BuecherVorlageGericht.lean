import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorlage der Bücher im Rechtsstreit (§§ 213, 214, 215, 216 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 213 (`NOR40069938`), § 214 (`NOR40069939`), § 215 (`NOR40069940`), § 216 (`NOR40167604`).

Zitate:
* **§ 213 UGB:**
  * § 213 Abs 1: „Im Laufe eines Rechtsstreits kann das Gericht auf Antrag oder von Amts wegen die Vorlage der Bücher einer Partei anordnen.“
  * § 213 Abs 2: „Die Vorschriften der Zivilprozeßordnung über die Verpflichtung des Prozeßgegners zur Vorlage von Urkunden bleiben unberührt.“
* **§ 214 UGB:**
  * § 214 Satz 1: „Werden in einem Rechtsstreit Bücher vorgelegt, so ist in sie, soweit sie den Streitpunkt betreffen, unter Zuziehung der Parteien Einsicht zu nehmen und geeignetenfalls ein Auszug davon anzufertigen.“
  * § 214 Satz 2: „Der übrige Inhalt der Bücher ist dem Gericht insoweit offenzulegen, als es zur Prüfung ihrer ordnungsmäßigen Führung notwendig ist.“
* **§ 215 UGB:**
  * § 215: „Bei Vermögensauseinandersetzungen, insbesondere in Erbschafts-, Gütergemeinschafts- und Gesellschaftsteilungssachen, darf das Gericht die Vorlage der Bücher zur Kenntnisnahme von ihrem ganzen Inhalt anordnen.“
* **§ 216 UGB:**
  * § 216: „Wer Eintragungen oder Aufbewahrungen in der Form des § 190 Abs. 5 vorgenommen hat muß, soweit er zur Einsichtgewährung verpflichtet ist, auf seine Kosten innerhalb angemessener Frist diejenigen Hilfsmittel zur Verfügung stellen, die notwendig sind, um die Unterlagen lesbar zu machen, und, soweit erforderlich, die benötigte Anzahl ohne Hilfsmittel lesbarer, dauerhafter Wiedergaben beibringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: §§ 213, 214, 215, 216 (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur: Unter der Norm ist im RIS (Justiz) nichts verzeichnet;
**keine Rechtsprechung gefunden** (nicht: es gibt keine).

## Spannungen

* **Wortlautfrage zu § 213 Abs 1:** „kann das Gericht … anordnen“ ist Ermessen; das Modell sagt nur, ob die Befugnis besteht (`ja`), nicht ob sie ausgeübt wird.
* **Wortlautfrage zu § 213 Abs 2:** „bleiben unberührt“ sagt nicht, wie die Vorlagepflicht nach der ZPO und die Anordnung nach Abs 1 zusammenwirken; das Modell lässt jede der beiden genügen.
* **Wortlautfrage zu § 214 Satz 1:** „geeignetenfalls ein Auszug“ ist keine Pflicht; ob ein Auszug geeignet ist, ist eine Wertung.
* **Wortlautfrage zu § 215:** „insbesondere“ nennt Beispiele; weitere Vermögensauseinandersetzungen sind eine Wertung.
* **Wortlautfrage zu § 216:** „soweit er zur Einsichtgewährung verpflichtet ist“ verweist auf eine Pflicht, die dieses Gesetz nicht begründet; sie ist eine Eingabe.

## Befunde

* **Befugnis des Gerichts (`vorlage_befugnis`, `vorlage_geboten`):** § 213.
* **Einsicht und Offenlegung (`einsicht_umfang`):** § 214: das den Streitpunkt Betreffende unter Zuziehung der Parteien, das Übrige nur soweit zur Prüfung der ordnungsmäßigen Führung notwendig.
* **Ganzer Inhalt (`ganzer_inhalt`):** § 215.
* **Hilfsmittel (`hilfsmittel_pflicht`):** § 216: auf Kosten des zur Einsicht Verpflichteten.

**Annahmen:** Die Wertungen (Streitpunkt betroffen, Notwendigkeit, Geeignetheit, Vermögensauseinandersetzung, Erforderlichkeit) sind Eingaben ohne Voreinstellung.

## Nicht modelliert

* Das Verfahren der ZPO über die Vorlage von Urkunden (Abs 2 verweist darauf), und die Dauer der angemessenen Frist.

@nicht-modelliert 10001702/p216/t1: Nur die Pflicht zu Hilfsmitteln und Wiedergaben und die Kosten sind modelliert; die „angemessene Frist“ ist nicht bestimmt (Rest von Satz 1).

## Mutationstest

`auszugAnfertigen` ist die Identität auf der Wertung (kein gültiger Mutant); der Satz `einsicht_umfang` legt alle drei Wertungen fest. Der Parameter `_anlass` von `anordnungsBefugnis` ist ohne Wirkung (Dokumentationssatz `vorlage_befugnis`). Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 213 bis 216 UGB (Vorlage der Bücher im Rechtsstreit, Einsicht, Hilfsmittel) | `vorlage_befugnis`, `vorlage_geboten`, `einsicht_umfang`, `ganzer_inhalt`, `hilfsmittel_pflicht`

namespace AustrianLawLean.UGB.BuecherVorlageGericht

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 213: Vorlage im Rechtsstreit -/

/-- Der Anlass der Anordnung. -/
inductive Anlass where
  | antrag
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- Abs 1: Ob das Gericht die Vorlage der Bücher einer Partei anordnen kann: im Laufe eines Rechtsstreits (`some true`), auf Antrag oder von Amts wegen; außerhalb eines Rechtsstreits regelt § 213 nichts (`none`).
    @key 10001702/p213/abs1 -/
def anordnungsBefugnis (_anlass : Anlass) (imRechtsstreit : Bool) : Option Bool := if imRechtsstreit then some true else none

/-- Abs 2: Die Vorlage ist geboten, wenn die ZPO sie verlangt oder das Gericht sie anordnet; die ZPO-Pflicht bleibt unberührt.
    @key 10001702/p213/abs2 -/
def vorlageGeboten (zpoPflicht angeordnet : Bool) : Bool := zpoPflicht || angeordnet

/-! ## § 214: Einsicht und Auszug -/

/-- Satz 1: Ob Einsicht zu nehmen ist: der Teil betrifft den Streitpunkt (Wertung) und die Parteien werden zugezogen.
    @key 10001702/p214/t1/satz1 -/
def einsichtZulaessig (betrifftStreitpunkt : Wertung) (parteienZugezogen : Bool) : Wertung :=
  Wertung.und betrifftStreitpunkt (Wertung.ofBool parteienZugezogen)

/-- Satz 1: Ob ein Auszug anzufertigen ist: nur wenn geeignet (Wertung), sonst nicht.
    @key 10001702/p214/t1/satz1 -/
def auszugAnfertigen (geeignet : Wertung) : Wertung := geeignet

/-- Satz 2: Ob der übrige Inhalt (der den Streitpunkt nicht betrifft) dem Gericht offenzulegen ist: soweit zur Prüfung der ordnungsmäßigen Führung notwendig.
    @key 10001702/p214/t1/satz2 -/
def uebrigerInhaltOffenzulegen (betrifftStreitpunkt notwendig : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht betrifftStreitpunkt) notwendig

/-! ## § 215: Vermögensauseinandersetzungen -/

/-- Die Sache des Verfahrens. -/
inductive Sache where
  | erbschaft
  | guetergemeinschaft
  | gesellschaftsteilung
  /-- Eine andere Sache; ob sie eine Vermögensauseinandersetzung ist, ist eine Wertung. -/
  | andere (vermoegensauseinandersetzung : Wertung)
  deriving DecidableEq, Repr

/-- Ob das Gericht die Vorlage zur Kenntnisnahme vom ganzen Inhalt anordnen darf: bei Vermögensauseinandersetzungen, insbesondere den genannten Sachen.
    @key 10001702/p215/t1 -/
def ganzerInhaltAnordenbar : Sache → Wertung
  | .erbschaft => .ja
  | .guetergemeinschaft => .ja
  | .gesellschaftsteilung => .ja
  | .andere w => w

/-! ## § 216: Unterlagen auf Datenträgern -/

/-- Wer die Kosten trägt. -/
inductive Partei where
  | pflichtiger
  | einsehender
  deriving DecidableEq, Repr

/-- Satz 1: Ob die Hilfsmittel zur Verfügung zu stellen sind: Eintragung oder Aufbewahrung in der Form des § 190 Abs 5 und Pflicht zur Einsichtgewährung. Die Kosten trägt der Pflichtige.
    @key 10001702/p216/t1 -/
def hilfsmittelPflicht (eintragungNachParagraph190Abs5 zurEinsichtVerpflichtet : Bool) : Bool := eintragungNachParagraph190Abs5 && zurEinsichtVerpflichtet

/-- Satz 1: Der Kostenträger der Hilfsmittel, wenn die Pflicht besteht; sonst nicht geregelt (`none`). -/
def kostentraeger (pflicht : Bool) : Option Partei := if pflicht then some .pflichtiger else none

/-- Satz 1: Ob lesbare, dauerhafte Wiedergaben beizubringen sind: bei bestehender Pflicht, soweit erforderlich (Wertung). -/
def wiedergabenPflicht (pflicht : Bool) (erforderlich : Wertung) : Wertung := Wertung.und (Wertung.ofBool pflicht) erforderlich

/-! ## Sätze -/

/-- § 213 Abs 1: Die Befugnis besteht im Rechtsstreit bei beiden Anlässen, sonst ist nichts geregelt; der Anlass ändert nichts (Dokumentationssatz zum unbenutzten Parameter). -/
theorem vorlage_befugnis :
    anordnungsBefugnis .antrag true = some true ∧ anordnungsBefugnis .vonAmtsWegen true = some true ∧ anordnungsBefugnis .antrag false = none ∧ anordnungsBefugnis .vonAmtsWegen false = none := by decide

/-- § 213 Abs 2: Jede der beiden Grundlagen genügt. -/
theorem vorlage_geboten :
    vorlageGeboten true false = true ∧ vorlageGeboten false true = true ∧ vorlageGeboten false false = false ∧ vorlageGeboten true true = true := by decide

/-- § 214: Einsicht nur im Streitpunkt und mit den Parteien; der übrige Inhalt nur, soweit notwendig. -/
theorem einsicht_umfang :
    einsichtZulaessig .ja true = .ja ∧ einsichtZulaessig .ja false = .nein ∧ einsichtZulaessig .nein true = .nein ∧ einsichtZulaessig .offen true = .offen ∧
    auszugAnfertigen .ja = .ja ∧ auszugAnfertigen .nein = .nein ∧ auszugAnfertigen .offen = .offen ∧
    uebrigerInhaltOffenzulegen .nein .ja = .ja ∧ uebrigerInhaltOffenzulegen .ja .ja = .nein ∧ uebrigerInhaltOffenzulegen .nein .nein = .nein ∧
    uebrigerInhaltOffenzulegen .nein .offen = .offen := by decide

/-- § 215: Die genannten Sachen immer, andere nach Wertung. -/
theorem ganzer_inhalt :
    ganzerInhaltAnordenbar .erbschaft = .ja ∧ ganzerInhaltAnordenbar .guetergemeinschaft = .ja ∧ ganzerInhaltAnordenbar .gesellschaftsteilung = .ja ∧
    ganzerInhaltAnordenbar (.andere .ja) = .ja ∧ ganzerInhaltAnordenbar (.andere .nein) = .nein ∧ ganzerInhaltAnordenbar (.andere .offen) = .offen := by decide

/-- § 216: Beide Voraussetzungen nötig; die Kosten trägt der Pflichtige; ohne Pflicht ist die Kostentragung nicht geregelt; Wiedergaben nur soweit erforderlich. -/
theorem hilfsmittel_pflicht :
    hilfsmittelPflicht true true = true ∧ hilfsmittelPflicht false true = false ∧ hilfsmittelPflicht true false = false ∧
    kostentraeger true = some .pflichtiger ∧ kostentraeger false = none ∧
    wiedergabenPflicht true .ja = .ja ∧ wiedergabenPflicht true .nein = .nein ∧ wiedergabenPflicht false .ja = .nein ∧ wiedergabenPflicht true .offen = .offen := by decide

end AustrianLawLean.UGB.BuecherVorlageGericht
