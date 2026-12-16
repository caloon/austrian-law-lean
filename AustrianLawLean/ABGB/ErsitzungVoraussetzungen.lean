import AustrianLawLean.Grundlagen.Wertung

/-!
# Ersitzung: Gegenstand, Titel, Redlichkeit und lange Ersitzung (§§ 1458, 1460 bis 1463, 1477 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1458 (`NOR40112788`), § 1460 (`NOR12019206`, Überschrift „Erfordernisse zur Ersitzung: 1) Besitz“), § 1461 (`NOR12019207`, „a) ein rechtmäßiger“), § 1462 (`NOR40173065`), § 1463 (`NOR12019209`, „b) redlicher“), § 1477 (`NOR12019223`). Die Fristen und die Zusammenrechnung der Besitzzeiten (§§ 1465, 1466, 1471, 1475, 1476, 1493) stehen im Modul `ABGB.ErsitzungZeit`, die Wirkung der vollendeten Ersitzung (§§ 1498 bis 1500) in `ABGB.ErsitzungWirkung`, die dreißigjährige Ersitzung unbeweglicher Sachen (§§ 1468, 1470, 1472) in `ABGB.ErsitzungDreissigJahre`.

Zitate:
* **§ 1458 ABGB:** „Die Rechte eines Ehegatten, eines eingetragenen Partners, der Eltern, eines Kindes und andere Personenrechte sind kein Gegenstand der Ersitzung. Doch kommt denjenigen, welche dergleichen Rechte redlicher Weise ausüben, die schuldlose Unwissenheit zur einstweiligen Behauptung und Ausübung ihrer vermeinten Rechte zustatten.“
* **§ 1460 ABGB:** „Zur Ersitzung wird nebst der Fähigkeit der Person und des Gegenstandes erfordert: daß jemand die Sache oder das Recht, die auf diese Art erworben werden sollen, wirklich besitze; daß sein Besitz rechtmäßig, redlich und echt sey, und durch die ganze von dem Gesetze bestimmte Zeit fortgesetzt werde.“
* **§ 1461 ABGB:** „Jeder Besitz, der sich auf einen solchen Titel gründet, welcher zur Uebernahme des Eigenthumes, wenn solches dem Uebergeber gebührt hätte, hinlänglich gewesen wäre, ist rechtmäßig und zur Ersitzung hinreichend. Dergleichen sind, z. B. das Vermächtniß, die Schenkung, das Darleihen, der Kauf und Verkauf, der Tausch, die Zahlung, u.s.w.“
* **§ 1462 ABGB:** „Verpfändete, geliehene, in Verwahrung, oder zur Fruchtnießung gegebene Sachen können von Gläubigern, Entlehnern und Verwahrern oder Fruchtnießern, aus Mangel eines rechtmäßigen Titels, niemahls ersessen werden. Ihre Erben stellen die Verstorbenen vor, und haben nicht mehr Titel als dieselben. Nur dem dritten rechtmäßigen Besitzer kann die Ersitzungszeit zu Statten kommen.“
* **§ 1463 ABGB:** „Der Besitz muß redlich seyn. Die Unredlichkeit des vorigen Besitzers hindert aber einen redlichen Nachfolger oder Erben nicht, die Ersitzung von dem Tage seines Besitzes anzufangen (§. 1493).“
* **§ 1477 ABGB:** „Wer die Ersitzung auf einen Zeitraum von dreyßig oder vierzig Jahren stützt, bedarf keiner Angabe des rechtmäßigen Titels. Die gegen ihn erwiesene Unredlichkeit des Besitzes schließt aber auch in diesem längeren Zeitraume die Ersitzung aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1458 keiner, § 1460 neunzig (die ersten zehn gelesen, weitere nicht abgefragt), § 1461 einer, § 1462 neun (alle gelesen), § 1463 neunzehn (die ersten zehn gelesen), § 1477 neunundzwanzig (die ersten zehn gelesen). Gelesen, hier verwendet:
* **OGH RS0034138** (`ECLI:AT:OGH0002:1981:RS0034138`, zu §§ 1460, 1477): »Voraussetzungen für die Ersitzung sind neben dem Zeitablauf echter und redlicher Besitz eines Rechtes, das seinem Inhalt nach dem zu erwerbenden Recht entsprochen hat, sowie Besitzwille. Echtheit des Besitzes ist auch für die uneigentliche Ersitzung des § 1477 ABGB erforderlich, den Nachweis, dass der Besitz fehlerhaft sei, hat aber der Ersitzungsgegner anzutreten.«
* **OGH RS0034209** (`ECLI:AT:OGH0002:1984:RS0034209`, zu §§ 1460 bis 1462, 1477): »Die Benützung eines Grundstückes zu Gehzwecken und Fahrzwecken, die rechtsgeschäftlich als Dienstbarkeit eingeräumt wurde, kann niemals zur Ersitzung des Eigentums an diesem Grundstück führen.«
* **OGH RS0034079** (`ECLI:AT:OGH0002:1984:RS0034079`, zu § 1462 Satz 1): »Die Aufzählung des § 1462 Satz 1 ABGB ist keineswegs vollständig, sondern führt nur beispielsweise an, welche Innehabungstitel eine Ersitzung jedenfalls ausschließen.« **OGH RS0034083** (`ECLI:AT:OGH0002:1964:RS0034083`): »Der Bestandnehmer kann die Bestandsache nicht ersitzen (vgl MietSlg 8697).« **OGH RS0011663** (`ECLI:AT:OGH0002:1986:RS0011663`, zu §§ 1462, 1466): Als Ersitzungstitel für die eigentliche Ersitzung von Dienstbarkeiten »scheidet die Leihe ( ebenso wie der Bestandvertrag ) aus«.
* **OGH RS0130024** (`ECLI:AT:OGH0002:2015:RS0130024`, zu § 1462 Satz 2, § 1477): »Das Erbrecht und die Einantwortung stellen nach § 1462 Satz 2 ABGB keinen Ersitzungstitel dar, wenn der Erblasser selbst nicht Eigentümer war. Die Erben eines unrechtmäßigen Besitzers können nur unter den Voraussetzungen des § 1477 ABGB ersitzen.«
* **OGH RS0034087** (`ECLI:AT:OGH0002:1986:RS0034087`, zu §§ 1462, 1466, 1477): »Die Verweisung auf den Ersitzungstitel beschränkt die Geltung dieser Vorschrift auf die eigentliche Ersitzung, wogegen die uneigentliche Ersitzung die Rechtsmäßigkeit des Besitzes gar nicht voraussetzt.« Dagegen **OGH RS0034095** (`ECLI:AT:OGH0002:1971:RS0034095`, zu §§ 1462, 1477): »Alle Sachen, an denen dem Berechtigten die Gewahrsame rechtsgeschäftlich überlassen wurde, können nicht ersessen werden.« und **OGH RS0034106** (`ECLI:AT:OGH0002:1983:RS0034106`, zu §§ 1460, 1463, 1477): »Pfandgläubiger, Entlehner, Verwahrer, Fruchtnießer, Mieter, Bittleiher usw können die von ihnen übernommene Sache niemals ersitzen, auch wenn sie in der Zwischenzeit Besitzwillen gefasst haben; der Gegner hat aber zu beweisen, dass ein die Ersitzung nach § 1477 ABGB ausschließendes Verhältnis bestand.«
* **OGH RS0034105** (`ECLI:AT:OGH0002:1955:RS0034105`, zu § 1463): »Es muß der gute Glaube dessen, der sich auf die Ersitzung beruft, nicht nur beim Besitzerwerb, sondern während der ganzen Ersitzungszeit vorhanden gewesen sein.« **OGH RS0034103** (`ECLI:AT:OGH0002:1974:RS0034103`): »Die Ersitzung wird nicht nur durch Klage sondern ua auch durch nachträgliche Schlechtgläubigkeit unterbrochen (Klang 2. Auflage VI 660).« **OGH RS0010184** (`ECLI:AT:OGH0002:1974:RS0010184`): »Der für die Ersitzung erforderliche gute Glauben fällt weg, wenn der Besitzer entweder positiv Kenntnis erlangt, dass sein Besitz nicht rechtmäßig ist, oder wenn er zumindest solche Umstände erfährt, die zu Zweifeln an der Rechtmäßigkeit eines Besitzes Anlass geben (SZ 27/284, EvBl 1962/265).«
* **OGH RS0010185** (`ECLI:AT:OGH0002:1964:RS0010185`, zu §§ 1460, 1477): »Die Redlichkeit des Besitzes, die auch bei langer Ersitzung erforderlich ist, hat nicht der Besitzer zu beweisen, sondern der Gegner muss die Unredlichkeit nachweisen.« Anders akzentuiert **OGH RS0034237** (`ECLI:AT:OGH0002:1993:RS0034237`, zu § 1460): »Die Behauptungslast und Beweislast für das Vorliegen der Ersitzungsvoraussetzungen trifft den Ersitzungsbesitzer.« und **OGH RS0034251** (`ECLI:AT:OGH0002:1975:RS0034251`): Der Ersitzungsbesitzer habe außer einer Besitzausübung, die dem Recht entspricht, nur noch die Vollendung der Ersitzungszeit zu beweisen; der Gegner müsse beweisen, »dass der Besitz nicht redlich und (oder) echt gewesen sei«.
* **OGH RS0134394** (`ECLI:AT:OGH0002:2023:RS0134394`, zu § 1463 Satz 2): »§ 1463 Satz 2 ABGB hat erkennbar nur den Fall vor Augen, dass das gesamte Eigentum an der herrschenden Liegenschaft auf einen Dritten ("Nachfolger oder Erben") übergegangen ist.« (Wird hier nicht modelliert.)
Zu § 1458 fand die Abfrage keinen Treffer; zu § 1461 nur RS0034209.

## Spannungen

### Der Wortlaut des § 1477 verlangt für die lange Ersitzung keinen Titel, nach der Rechtsprechung schließt ein Innehabungstitel sie dennoch aus
**Art:** Einschränkung

**Wortlaut:** § 1477 Satz 1 „Wer die Ersitzung auf einen Zeitraum von dreyßig oder vierzig Jahren stützt, bedarf keiner Angabe des rechtmäßigen Titels.“ (`NOR12019223`). § 1462 Satz 1 nennt als Grund des Ausschlusses den „Mangel eines rechtmäßigen Titels“ (`NOR40173065`).

**Rechtsprechung:** OGH RS0034095 (`ECLI:AT:OGH0002:1971:RS0034095`): »Alle Sachen, an denen dem Berechtigten die Gewahrsame rechtsgeschäftlich überlassen wurde, können nicht ersessen werden.« OGH RS0034106 (`ECLI:AT:OGH0002:1983:RS0034106`): Pfandgläubiger, Entlehner, Verwahrer, Fruchtnießer und Mieter könnten die übernommene Sache »niemals ersitzen«, dem Gegner obliege der Beweis eines die Ersitzung nach § 1477 ausschließenden Verhältnisses. Anders OGH RS0034087 (`ECLI:AT:OGH0002:1986:RS0034087`): Die uneigentliche Ersitzung setze die Rechtmäßigkeit des Besitzes gar nicht voraus.

**Modell:** `LesartLange` führt beide: `wortlaut` fragt für die lange Ersitzung nach keinem Titel, `mitInnehabung` schließt auch die lange Ersitzung aus, wenn der Besitz auf einem Innehabungstitel (Pfand, Leihe, Verwahrung, Fruchtgenuss, Bestand) beruht. Die Lesarten weichen nur bei einem Innehabungstitel ab (`lange_lesarten_beispiel`, `lange_lesarten_gleich_ohne_innehabung`). Das Modell entscheidet nicht; ob die Rechtsprechung zu § 1477 den Titel oder das Fehlen von Besitzwillen und Echtheit meint, steht in den gelesenen Rechtssätzen nicht ausdrücklich.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1460 verlangt, dass der Besitz „durch die ganze von dem Gesetze bestimmte Zeit fortgesetzt werde“; ob die Redlichkeit nur beim Erwerb oder während der ganzen Zeit vorliegen muss, sagt der Wortlaut nicht. Das Modell führt beide Lesarten (`LesartRedlichkeit`); die gelesenen Rechtssätze RS0034105 und RS0034103 verlangen den guten Glauben während der ganzen Zeit (`spaetere_unredlichkeit_trennt_lesarten`).
* Wer die Redlichkeit beweisen muss, regeln die Rechtssätze nicht einheitlich akzentuiert (RS0010185, RS0034251: der Gegner beweist die Unredlichkeit; RS0034237: der Ersitzungsbesitzer trägt Behauptungs- und Beweislast für die Voraussetzungen). Das Modell nimmt Unredlichkeit nur als feststehende Tatsache auf (`unredlichBeiBeginn`, `unredlichGeworden`); die Beweislastverteilung ist Verfahrensrecht und nicht modelliert.
* § 1461 zählt Titel „z. B.“ auf; der Satz „Jeder Besitz, der sich auf einen solchen Titel gründet“ legt offen, ob jeder andere Titel genügt, der zur Übernahme des Eigentums hinlänglich gewesen wäre. Das Modell gibt für einen nicht genannten Titel `offen` (`sonstiger`).
* § 1462 Satz 3 („Nur dem dritten rechtmäßigen Besitzer kann die Ersitzungszeit zu Statten kommen.“) nennt eine notwendige, keine hinreichende Bedingung; das Modell gibt für den dritten rechtmäßigen Besitzer `offen`.

## Befunde

* **Personenrechte sind nie ersitzbar (`personenrecht_nie_ersitzbar`):** In beiden Arten der Ersitzung ergibt sich `nein`, auch bei schuldloser Unwissenheit (`personenrecht_einstweilen_geschuetzt`); die Unwissenheit schützt nur die einstweilige Ausübung, nicht den Erwerb.
* **Die eigentliche Ersitzung braucht einen Titel (`eigentliche_braucht_titel`), die lange nach dem Wortlaut nicht (`lange_ohne_titel_moeglich`):** Beide scheitern an erwiesener Unredlichkeit (`unredlichkeit_schliesst_aus`).
* **Titel (`paragraph_1461_titel_tauglich`, `innehabungstitel_nie_titel`):** Die in § 1461 genannten Titel sind taugliche Titel; die in § 1462 genannten und der Bestand sind es nie.
* **Redlichkeit (`spaetere_unredlichkeit_trennt_lesarten`, `waehrend_der_zeit_enger`):** Die beiden Lesarten weichen nur bei späterer Unredlichkeit ab, und `waehrendDerZeit` ist die engere.
* **Nicht-Leerheit:** `kauf_ersitzung_ja` und `lange_ohne_titel_moeglich` erreichen den Ausgang `ja`, `eigentliche_braucht_titel` und `personenrecht_nie_ersitzbar` den Ausgang `nein`, die Beispiele zu `sonstiger` und zum dritten Besitzer den Ausgang `offen`.

**Annahmen:** (1) Die Fähigkeit des Gegenstandes (§ 1460) ist ein Eingabewert (`Gegenstand`): ersitzbar, Personenrecht oder ungeklärt. (2) Besitz, Echtheit und Fortsetzung des Besitzes sind Tatsachen; „unecht“ und „unredlich“ stehen nur als feststehende Tatsachen im Modell (Beweislast nicht modelliert). (3) Die Fähigkeit der Person (§ 1460) ist nicht modelliert. (4) Ausgang ist `Wertung`: `ja` heißt, dass die Voraussetzungen nach dem Modell vorliegen; die Fristen und die Vollendung der Ersitzungszeit stehen im Modul `ABGB.ErsitzungZeit`.

## Nicht modelliert

* § 1458: Welche Rechte „andere Personenrechte“ sind, ist eine Wertung des Aufrufers (`Gegenstand`).
* § 1460: Fähigkeit der Person; Besitzwille und die Art des Rechtsbesitzes (RS0108666, RS0010135 gelesen, Wortlaut hier nicht verwendet); die Unterbrechung der Ersitzung durch Klage (§ 1497, Modul `ABGB.VerjaehrungHemmung`).
* § 1461: die Prüfung, ob ein nicht genannter Titel zur Übernahme des Eigentums hinlänglich gewesen wäre.
* § 1462: Die Behandlung der Erben (Satz 2) ist nur über `titelTauglich` des Erblassers angedeutet; RS0130024 (Erbrecht und Einantwortung sind kein Ersitzungstitel, wenn der Erblasser nicht Eigentümer war) ist nur zitiert.
* § 1463 Satz 2: Der Neubeginn der Ersitzung des redlichen Nachfolgers steht im Modul `ABGB.ErsitzungZeit` (`beginn`); RS0134394 (Nachfolge im ganzen Eigentum der herrschenden Liegenschaft) ist nur zitiert.
* § 1477: die Zeit von dreißig oder vierzig Jahren (§§ 1468 bis 1472, Modul `ABGB.ErsitzungDreissigJahre`); das Verhältnis zum Vermessungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1458, 1460–1463, 1477 ABGB, OGH RS0034095, RS0034106, RS0034083 | `personenrecht_nie_ersitzbar`, `eigentliche_braucht_titel`, `unredlichkeit_schliesst_aus`, `innehabungstitel_nie_titel`, `lange_lesarten_weichen_bei_innehabung_ab`, `spaetere_unredlichkeit_trennt_lesarten`, `waehrend_der_zeit_enger`

namespace AustrianLawLean.ABGB.ErsitzungVoraussetzungen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Gegenstand (§ 1458) -/

/-- Gegenstand der Ersitzung (§ 1460 „Fähigkeit … des Gegenstandes“, § 1458). Der Aufrufer ordnet ein. -/
inductive Gegenstand where
  /-- Rechte eines Ehegatten, eines eingetragenen Partners, der Eltern, eines Kindes und andere Personenrechte (§ 1458 Satz 1). -/
  | personenrecht
  /-- Sache oder Recht, das nach der Einschätzung des Aufrufers ersitzungsfähig ist (Annahme). -/
  | ersitzungsfaehig
  /-- Die Ersitzungsfähigkeit ist ungeklärt. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- § 1458 Satz 1 und § 1460: Ist der Gegenstand ersitzungsfähig? Personenrechte nie (`nein`). -/
def gegenstandFaehig : Gegenstand → Wertung
  | .personenrecht => nein
  | .ersitzungsfaehig => ja
  | .ungeklaert => offen

/-- § 1458 Satz 2: Wer ein Personenrecht redlicherweise ausübt, dem kommt die schuldlose Unwissenheit zur einstweiligen Behauptung
    und Ausübung zustatten (nicht zum Erwerb). -/
def einstweiligeAusuebungGeschuetzt (redlichAusgeuebt schuldlosUnwissend : Bool) : Bool := redlichAusgeuebt && schuldlosUnwissend

/-! ## Der Titel (§§ 1461, 1462) -/

/-- Titel, auf den sich ein Besitz gründet. Die ersten sechs nennt § 1461 Satz 2, die nächsten vier § 1462 Satz 1. -/
inductive Titel where
  | vermaechtnis | schenkung | darlehen | kauf | tausch | zahlung
  | pfand | leihe | verwahrung | fruchtgenuss
  /-- Bestandvertrag (Rechtsprechung RS0034083, RS0011663; nicht im Wortlaut des § 1462). -/
  | bestand
  /-- Ein nicht genannter Titel; ob er zur Übernahme des Eigentums hinlänglich gewesen wäre, prüft der Aufrufer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 1461 Satz 2 und § 1462 Satz 1: Taugt der Titel zur eigentlichen Ersitzung? -/
def titelTauglich : Titel → Wertung
  | .vermaechtnis | .schenkung | .darlehen | .kauf | .tausch | .zahlung => ja
  | .pfand | .leihe | .verwahrung | .fruchtgenuss | .bestand => nein
  | .sonstiger => offen

/-- Innehabungstitel: der Besitzer hat nur Gewahrsame, nicht Besitz (§ 1462 Satz 1; RS0034079, RS0034083). -/
def innehabungstitel : Titel → Bool
  | .pfand | .leihe | .verwahrung | .fruchtgenuss | .bestand => true
  | _ => false

/-- Wer kann sich die Ersitzungszeit anrechnen lassen? -/
inductive Erwerber where
  /-- Gläubiger, Entlehner, Verwahrer oder Fruchtnießer (§ 1462 Satz 1). -/
  | innehaber
  /-- Erbe eines solchen Innehabers (§ 1462 Satz 2). -/
  | erbeDesInnehabers
  /-- Dritter rechtmäßiger Besitzer (§ 1462 Satz 3). -/
  | dritterRechtmaessigerBesitzer
  deriving DecidableEq, Repr

/-- § 1462 Satz 1 bis 3: Kommt die Ersitzungszeit dem Erwerber zustatten? Der Innehaber und sein Erbe: nein (der Erbe hat „nicht
    mehr Titel“). Der dritte rechtmäßige Besitzer: `offen`, denn „nur dem dritten rechtmäßigen Besitzer kann“ sie zustatten kommen
    ist nur eine notwendige Bedingung. -/
def ersitzungszeitZustatten : Erwerber → Wertung
  | .innehaber => nein
  | .erbeDesInnehabers => nein
  | .dritterRechtmaessigerBesitzer => offen

/-! ## Die Lage des Besitzers -/

/-- Tatsachen des Besitzes. Keine Voreinstellungen. -/
structure Besitzlage where
  /-- Gegenstand der Ersitzung (§§ 1458, 1460). -/
  gegenstand : Gegenstand
  /-- Der Besitzer besitzt Sache oder Recht „wirklich“ (§ 1460). -/
  besitz : Bool
  /-- Der besessene Besitz entspricht seinem Inhalt nach dem zu erwerbenden Recht (RS0034138; RS0034209: Eine Dienstbarkeit führt
      nie zur Ersitzung des Eigentums). -/
  inhaltEntspricht : Bool
  /-- Titel, auf den sich der Besitz gründet (`none`: keiner). -/
  titel : Option Titel
  /-- Es steht fest, dass der Besitz bei Beginn unredlich war (§ 1463 Satz 1; § 1477 Satz 2 „erwiesene Unredlichkeit“). -/
  unredlichBeiBeginn : Bool
  /-- Es steht fest, dass der Besitzer später unredlich wurde (RS0034103, RS0010184). -/
  unredlichGeworden : Bool
  /-- Es steht fest, dass der Besitz nicht echt ist (§ 1460; RS0034138). -/
  unecht : Bool
  /-- Der Besitz wurde durch die ganze Zeit fortgesetzt (§ 1460). -/
  fortgesetzt : Bool
  deriving DecidableEq, Repr

/-- Lesarten zur Redlichkeit (§§ 1460, 1463): nur beim Erwerb oder während der ganzen Zeit. -/
inductive LesartRedlichkeit where
  | nurBeiBeginn
  | waehrendDerZeit
  deriving DecidableEq, Repr

/-- Lesarten zur langen Ersitzung (§ 1477, Spannung im Dateikopf). -/
inductive LesartLange where
  /-- Kein Titel, auch kein Innehabungstitel ist ein Hindernis. -/
  | wortlaut
  /-- Auch die lange Ersitzung scheitert an einem Innehabungstitel (RS0034095, RS0034106). -/
  | mitInnehabung
  deriving DecidableEq, Repr

/-- Redlichkeit nach der Lesart (§ 1463 Satz 1, § 1460). -/
def redlich (l : LesartRedlichkeit) (b : Besitzlage) : Bool :=
  !b.unredlichBeiBeginn && (match l with
    | .nurBeiBeginn => true
    | .waehrendDerZeit => !b.unredlichGeworden)

/-- Der Titel des Besitzers als Wertung: kein Titel ist `nein` (§ 1460 „rechtmäßig“, § 1461). -/
def titelWertung (b : Besitzlage) : Wertung :=
  match b.titel with
  | none => nein
  | some t => titelTauglich t

/-- Die gemeinsamen Voraussetzungen beider Arten der Ersitzung (§ 1460): Gegenstand, Besitz, Inhaltsgleichheit, Redlichkeit,
    Echtheit, Fortsetzung. -/
def gemeinsam (l : LesartRedlichkeit) (b : Besitzlage) : Wertung :=
  und (gegenstandFaehig b.gegenstand)
    (und (ofBool b.besitz)
      (und (ofBool b.inhaltEntspricht)
        (und (ofBool (redlich l b)) (und (ofBool !b.unecht) (ofBool b.fortgesetzt)))))

/-- § 1460 bis § 1463: Die Voraussetzungen der eigentlichen Ersitzung (mit Titel). -/
def eigentlicheErsitzung (l : LesartRedlichkeit) (b : Besitzlage) : Wertung :=
  und (gemeinsam l b) (titelWertung b)

/-- Der Teil der langen Ersitzung, der den Titel betrifft: nach dem Wortlaut kein Erfordernis, mit `mitInnehabung` scheitert sie an
    einem Innehabungstitel. -/
def titelDerLangen (r : LesartLange) (b : Besitzlage) : Wertung :=
  match r, b.titel with
  | .mitInnehabung, some t => if innehabungstitel t then nein else ja
  | _, _ => ja

/-- § 1477: Die Voraussetzungen der langen (uneigentlichen) Ersitzung von dreißig oder vierzig Jahren: kein rechtmäßiger Titel nötig. -/
def langeErsitzung (r : LesartLange) (l : LesartRedlichkeit) (b : Besitzlage) : Wertung :=
  und (gemeinsam l b) (titelDerLangen r b)

/-! ## Sätze -/

theorem und_ja_iff (a b : Wertung) : und a b = ja ↔ a = ja ∧ b = ja := by
  cases a <;> cases b <;> simp [und]

theorem und_nein_links (b : Wertung) : und nein b = nein := by cases b <;> rfl

theorem und_nein_rechts (a : Wertung) : und a nein = nein := by cases a <;> rfl

theorem ofBool_ja_iff (x : Bool) : ofBool x = ja ↔ x = true := by cases x <;> simp [ofBool]

/-- Alle gemeinsamen Voraussetzungen sind genau dann `ja`, wenn jede einzelne erfüllt ist. -/
theorem gemeinsam_ja_iff (l : LesartRedlichkeit) (b : Besitzlage) :
    gemeinsam l b = ja ↔ (gegenstandFaehig b.gegenstand = ja ∧ b.besitz = true ∧ b.inhaltEntspricht = true ∧
      redlich l b = true ∧ b.unecht = false ∧ b.fortgesetzt = true) := by
  simp only [gemeinsam, und_ja_iff, ofBool_ja_iff, Bool.not_eq_true']

/-- **Befund (§ 1458):** Ein Personenrecht ist in beiden Arten der Ersitzung und in jeder Lesart nie ersitzbar. -/
theorem personenrecht_nie_ersitzbar (l : LesartRedlichkeit) (r : LesartLange) (b : Besitzlage)
    (h : b.gegenstand = .personenrecht) :
    eigentlicheErsitzung l b = nein ∧ langeErsitzung r l b = nein := by
  simp [eigentlicheErsitzung, langeErsitzung, gemeinsam, gegenstandFaehig, h, und]

/-- **Befund (§ 1458 Satz 2):** Die schuldlose Unwissenheit schützt die einstweilige Ausübung, nicht den Erwerb: Das Personenrecht
    wird trotzdem nicht ersessen. -/
theorem personenrecht_einstweilen_geschuetzt :
    einstweiligeAusuebungGeschuetzt true true = true ∧ einstweiligeAusuebungGeschuetzt true false = false ∧
    einstweiligeAusuebungGeschuetzt false true = false := by decide

/-- **Befund (§ 1460, § 1461):** Ohne Titel gibt es keine eigentliche Ersitzung. -/
theorem eigentliche_braucht_titel (l : LesartRedlichkeit) (b : Besitzlage) (h : b.titel = none) :
    eigentlicheErsitzung l b = nein := by
  simp [eigentlicheErsitzung, titelWertung, h, und_nein_rechts]

/-- **Befund (§ 1463 Satz 1, § 1477 Satz 2):** Erwiesene Unredlichkeit bei Beginn schließt beide Arten der Ersitzung aus. -/
theorem unredlichkeit_schliesst_aus (l : LesartRedlichkeit) (r : LesartLange) (b : Besitzlage)
    (h : b.unredlichBeiBeginn = true) :
    eigentlicheErsitzung l b = nein ∧ langeErsitzung r l b = nein := by
  have hr : redlich l b = false := by cases l <;> simp [redlich, h]
  have hg : gemeinsam l b = nein := by
    simp [gemeinsam, hr, ofBool, und_nein_links, und_nein_rechts]
  simp [eigentlicheErsitzung, langeErsitzung, hg, und_nein_links]

/-- **Befund (§ 1461 Satz 2):** Vermächtnis, Schenkung, Darlehen, Kauf, Tausch und Zahlung sind taugliche Titel. -/
theorem paragraph_1461_titel_tauglich :
    [Titel.vermaechtnis, .schenkung, .darlehen, .kauf, .tausch, .zahlung].all (fun t => titelTauglich t == ja) = true := by
  decide

/-- **Befund (§ 1462 Satz 1, RS0034079, RS0034083):** Kein Innehabungstitel ist ein tauglicher Titel; ein sonstiger Titel ist offen. -/
theorem innehabungstitel_nie_titel (t : Titel) (h : innehabungstitel t = true) : titelTauglich t = nein := by
  cases t <;> simp_all [innehabungstitel, titelTauglich]

/-- Ein Besitz, der alle Voraussetzungen bis auf den Titel erfüllt (Muster, keine Voreinstellung). -/
def beispielOhneTitel : Besitzlage :=
  { gegenstand := .ersitzungsfaehig, besitz := true, inhaltEntspricht := true, titel := none,
    unredlichBeiBeginn := false, unredlichGeworden := false, unecht := false, fortgesetzt := true }

/-- **Befund (§ 1477 Satz 1):** Die lange Ersitzung ist ohne Titel möglich; die eigentliche scheitert am fehlenden Titel. -/
theorem lange_ohne_titel_moeglich (r : LesartLange) (l : LesartRedlichkeit) :
    langeErsitzung r l beispielOhneTitel = ja ∧ eigentlicheErsitzung l beispielOhneTitel = nein := by
  cases r <;> cases l <;> decide

/-- Ein Kaufvertrag als Titel, redlicher, echter, fortgesetzter Besitz. -/
def beispielKauf : Besitzlage := { beispielOhneTitel with titel := some .kauf }

/-- **Nicht-Leerheit:** Mit Kauf als Titel ist die eigentliche Ersitzung in beiden Lesarten der Redlichkeit `ja`. -/
theorem kauf_ersitzung_ja (l : LesartRedlichkeit) : eigentlicheErsitzung l beispielKauf = ja := by
  cases l <;> decide

/-- **Befund (§ 1462):** Der Innehaber und sein Erbe: nein; der dritte rechtmäßige Besitzer: offen. -/
theorem ersitzungszeit_zustatten_faelle :
    ersitzungszeitZustatten .innehaber = nein ∧ ersitzungszeitZustatten .erbeDesInnehabers = nein ∧
    ersitzungszeitZustatten .dritterRechtmaessigerBesitzer = offen := by decide

/-- **Befund (Spannung zu § 1477):** Bei Leihe als Titel ist die lange Ersitzung nach dem Wortlaut `ja`, mit der Rechtsprechung `nein`. -/
theorem lange_lesarten_beispiel :
    langeErsitzung .wortlaut .nurBeiBeginn { beispielOhneTitel with titel := some .leihe } = ja ∧
    langeErsitzung .mitInnehabung .nurBeiBeginn { beispielOhneTitel with titel := some .leihe } = nein := by decide

/-- **Befund (Spannung zu § 1477):** Hat der Besitzer keinen Innehabungstitel, weichen die Lesarten nicht ab. -/
theorem lange_lesarten_gleich_ohne_innehabung (l : LesartRedlichkeit) (b : Besitzlage)
    (h : ∀ t, b.titel = some t → innehabungstitel t = false) :
    langeErsitzung .wortlaut l b = langeErsitzung .mitInnehabung l b := by
  unfold langeErsitzung titelDerLangen
  cases ht : b.titel with
  | none => rfl
  | some t => simp [h t ht]

/-- **Befund (Spannung zu § 1477):** Bei Leihe und sonst vollständigen Voraussetzungen weichen die Lesarten ab. -/
theorem lange_lesarten_weichen_bei_innehabung_ab (l : LesartRedlichkeit) :
    langeErsitzung .wortlaut l { beispielOhneTitel with titel := some .verwahrung } ≠
      langeErsitzung .mitInnehabung l { beispielOhneTitel with titel := some .verwahrung } := by
  cases l <;> decide

/-- **Befund (Redlichkeit):** Spätere Unredlichkeit trennt die Lesarten: Nur beim Erwerb redlich genügt `nurBeiBeginn`, nicht `waehrendDerZeit`. -/
theorem spaetere_unredlichkeit_trennt_lesarten :
    eigentlicheErsitzung .nurBeiBeginn { beispielKauf with unredlichGeworden := true } = ja ∧
    eigentlicheErsitzung .waehrendDerZeit { beispielKauf with unredlichGeworden := true } = nein := by decide

/-- **Befund (Redlichkeit):** `waehrendDerZeit` ist die engere Lesart: Wo sie `ja` ergibt, ergibt es auch `nurBeiBeginn`. -/
theorem waehrend_der_zeit_enger (b : Besitzlage)
    (h : eigentlicheErsitzung .waehrendDerZeit b = ja) : eigentlicheErsitzung .nurBeiBeginn b = ja := by
  simp only [eigentlicheErsitzung, und_ja_iff, gemeinsam_ja_iff] at h ⊢
  obtain ⟨⟨h1, h2, h3, h4, h5, h6⟩, ht⟩ := h
  refine ⟨⟨h1, h2, h3, ?_, h5, h6⟩, ht⟩
  revert h4
  simp [redlich]
  intro h4 _
  exact h4

end AustrianLawLean.ABGB.ErsitzungVoraussetzungen
