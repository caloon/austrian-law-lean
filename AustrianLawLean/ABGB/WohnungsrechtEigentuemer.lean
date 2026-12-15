import AustrianLawLean.Grundlagen.Wertung

/-!
# Wohnungsrecht: Verfügung und Aufsicht des Eigentümers (§ 522 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 522 (`NOR12018249`). Die Dienstbarkeit der Wohnung selbst (§ 521) und die Klagen (§ 523) stehen in `ABGB.Dienstbarkeiten`, die Fruchtnießung in `ABGB.FruchtniessungErtragLasten`.

Zitat:
* **§ 522 ABGB:** „In jedem Falle behält der Eigenthümer das Recht, über alle Theile des Hauses, die nicht zur eigentlichen Wohnung gehören, zu verfügen; auch darf ihm die nöthige Aufsicht über sein Haus nicht erschweret werden.“

Quelle des Zitats: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 15. 12. 2026, Justiz, `ris.py judikatur "ABGB §522" --text --anzahl 10`: 3 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **§ 522, OGH RS0109358** (`ECLI:AT:OGH0002:1998:RS0109358`, 8 Ob 55/97i, zuletzt 2 Ob 114/24i, 25. 7. 2024): »Der Eigentümer darf die mit einem Wohnungsrecht belastete Liegenschaft nicht beliebig betreten (hier einmal monatlich werktags zwischen acht und zwölf Uhr), sondern es muß jeweils im Einzelfall nach entsprechender Interessenabwägung geprüft werden, ob eine Duldungspflicht des Wohnungsberechtigten besteht.« Siehe Spannungen.
* **§ 522, OGH RS0044143** (`ECLI:AT:OGH0002:1995:RS0044143`, 1 Ob 533/95, zuletzt 1 Ob 357/98a, 19. 1. 1999): »Das in § 522 ABGB normierte Aufsichtsrecht des Eigentümers steht bei geteiltem Eigentum jedem der Miteigentümer zu, soweit von diesem - beurteilt nach den jeweiligen Umständen des Einzelfalles - nur im Rahmen des notwendigen Ausmaßes Gebrauch gemacht wird. Zur Ausübung dieses Aufsichtsrechtes bedarf es aber nicht der Ausfolgung eines Schlüssels an einen Miteigentümer, um diesem die Möglichkeit des jederzeitigen Zutrittes zu einer mit einer Wohnungsdienstbarkeit belasteten Liegenschaft zu gewähren.« Das Modell führt das Aufsichtsrecht jedes Miteigentümers (`aufsichtsrechtMiteigentuemer`).
* **§ 522, OGH RS0129058** (`ECLI:AT:OGH0002:2013:RS0129058`, 8 Ob 79/13w, 29. 8. 2013): zu unmittelbaren Immissionen, Eigentumsfreiheitsklage und Natureinwirkungen, mit § 364 und § 522 unter den Normen. Gelesen, nicht modelliert (Nachbarrecht, `ABGB.Nachbarrecht`).

## Spannungen

### § 522: Notwendige Aufsicht und Duldungspflicht
**Art:** Einschränkung

**Wortlaut:** § 522 „auch darf ihm die nöthige Aufsicht über sein Haus nicht erschweret werden.“ (`NOR12018249`)

**Rechtsprechung:** OGH RS0109358 (8 Ob 55/97i, zuletzt 2 Ob 114/24i, 25. 7. 2024): »Der Eigentümer darf die mit einem Wohnungsrecht belastete Liegenschaft nicht beliebig betreten […], sondern es muß jeweils im Einzelfall nach entsprechender Interessenabwägung geprüft werden, ob eine Duldungspflicht des Wohnungsberechtigten besteht.«

**Modell:** Der Wortlaut knüpft nur an die „nöthige“ Aufsicht: Ist sie nötig, darf sie nicht erschwert werden (`Lesart522.wortlaut`). Der Rechtssatz verlangt zusätzlich eine Interessenabwägung im Einzelfall (`Lesart522.rechtsprechung`). Beide gehen genau auseinander, wenn die Aufsicht feststehend nötig ist und die Abwägung nicht zugunsten des Eigentümers ausgeht (`lesarten_522_weichen_ab`). Der Rechtssatz sagt nicht, ob die Abwägung auch bei nötiger Aufsicht zulasten des Eigentümers ausgehen kann; das Modell führt es als Möglichkeit, weil der Rechtssatz von „nicht beliebig“ spricht.

**Wortlautfragen, die das Modell offenlässt (keine Spannung zwischen Wortlaut und Rechtsprechung):**
* § 522 sagt „alle Theile des Hauses, die nicht zur eigentlichen Wohnung gehören“; was zur „eigentlichen Wohnung“ gehört (Nebenräume, Keller, Garten), regelt der Wortlaut nicht. Das Modell nimmt die Zugehörigkeit als Eingabe (`ZugehoerigkeitZurWohnung`), mit `offen` für den Zweifel.
* § 522 sagt „In jedem Falle“; ob damit auch die Fruchtnießung des Wohngebäudes (§ 521 Satz 3) gemeint ist, sagt der Wortlaut nicht; das Modell führt es nicht.
* § 522 sagt „nöthige Aufsicht“; die Notwendigkeit ist im Modell eine Wertung (Parameter aufsichtNoetig).

## Befunde

* **Der Eigentümer behält das Verfügungsrecht über die Teile, die nicht zur eigentlichen Wohnung gehören; über die Wohnung trifft § 522 keine Aussage (`verfuegung_ausserhalb_wohnung`, `verfuegung_wohnung_keine_aussage`).**
* **Die Aufsicht darf nicht erschwert werden, wenn sie nötig ist (Wortlaut); die Rechtsprechung verlangt zusätzlich eine Abwägung (`wortlaut_folgt_notwendigkeit`, `lesarten_522_weichen_ab`, `ohne_notwendigkeit_keine_pflicht`).**
* **Das Aufsichtsrecht steht bei geteiltem Eigentum jedem Miteigentümer zu, im Rahmen des Notwendigen (`aufsichtsrecht_miteigentuemer`).**
* **Nicht-Leerheit:** `beispiele_522` erreicht jeden Ausgang.

**Annahmen:** (1) Alle Tatsachen und Wertungen sind Eingaben ohne Voreinstellung. (2) Die Lesart der Rechtsprechung nimmt die Abwägung als Wertung.

## Nicht modelliert

* Die Einzelheiten der Interessenabwägung (Häufigkeit, Zeiten), die Zugangsmittel (Schlüssel, RS0044143), Rechtsbehelfe des Eigentümers und des Wohnungsberechtigten.
* Die Immissionen und Natureinwirkungen (RS0129058).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.WohnungsrechtEigentuemer

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Satz 1: Verfügung über die Teile außerhalb der Wohnung -/

/-- Gehört ein Teil des Hauses zur „eigentlichen Wohnung“? `zweifel` steht für Teile, deren Zugehörigkeit unklar ist (Wortlautfrage). -/
inductive ZugehoerigkeitZurWohnung where
  /-- Der Teil gehört zur eigentlichen Wohnung. -/
  | gehoert
  /-- Der Teil gehört nicht zur eigentlichen Wohnung. -/
  | gehoertNicht
  /-- Es ist unklar (Wortlautfrage). -/
  | zweifel
  deriving DecidableEq, Repr

/-- § 522 Satz 1: Behält der Eigentümer das Recht, über den Teil zu verfügen? `ja` für Teile außerhalb der eigentlichen Wohnung; für die Wohnung selbst trifft § 522 keine Aussage (`offen`), im Zweifel ebenso. -/
def eigentuemerVerfuegt : ZugehoerigkeitZurWohnung → Wertung
  | .gehoertNicht => ja
  | .gehoert => offen
  | .zweifel => offen

/-- **Befund (§ 522 Satz 1):** Über Teile des Hauses außerhalb der eigentlichen Wohnung behält der Eigentümer das Verfügungsrecht. -/
theorem verfuegung_ausserhalb_wohnung : eigentuemerVerfuegt .gehoertNicht = ja := rfl

/-- **Befund (§ 522 Satz 1, Gegenprobe):** Über die eigentliche Wohnung sagt § 522 nichts, ein „nein“ wird nicht behauptet. -/
theorem verfuegung_wohnung_keine_aussage (z : ZugehoerigkeitZurWohnung) (h : z ≠ .gehoertNicht) :
    eigentuemerVerfuegt z = offen := by
  cases z <;> simp_all [eigentuemerVerfuegt]

/-! ## Satz 2: Aufsicht -/

/-- Lesarten zur nötigen Aufsicht (siehe Spannungen). -/
inductive Lesart522 where
  /-- Wortlaut: Die nötige Aufsicht darf nicht erschwert werden. -/
  | wortlaut
  /-- OGH RS0109358: Zusätzlich Interessenabwägung im Einzelfall. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 522 Satz 2: Muss der Wohnungsberechtigte das Betreten durch den Eigentümer dulden? Wortlaut: genau, wenn die Aufsicht nötig ist. Rechtsprechung: wenn sie nötig ist und die Interessenabwägung zugunsten des Eigentümers ausgeht. -/
def duldungspflicht (l : Lesart522) (aufsichtNoetig abwaegungFuerEigentuemer : Wertung) : Wertung :=
  match l with
  | .wortlaut => aufsichtNoetig
  | .rechtsprechung => und aufsichtNoetig abwaegungFuerEigentuemer

/-- **Befund (§ 522 Satz 2):** Nach dem Wortlaut hängt die Duldungspflicht allein von der Notwendigkeit der Aufsicht ab. -/
theorem wortlaut_folgt_notwendigkeit (n a : Wertung) : duldungspflicht .wortlaut n a = n := rfl

/-- **Befund (§ 522 Satz 2, Grenze):** Ist die Aufsicht feststehend nicht nötig, besteht in keiner Lesart eine Duldungspflicht. -/
theorem ohne_notwendigkeit_keine_pflicht (l : Lesart522) (a : Wertung) : duldungspflicht l nein a = nein := by
  cases l <;> cases a <;> rfl

/-- **Befund (Spannung Einschränkung):** Die Lesarten gehen bei feststehend nötiger Aufsicht genau dann auseinander, wenn die Abwägung nicht feststehend zugunsten des Eigentümers ausgeht. -/
theorem lesarten_522_weichen_ab (a : Wertung) :
    duldungspflicht .wortlaut ja a ≠ duldungspflicht .rechtsprechung ja a ↔ a ≠ ja := by
  cases a <;> decide

/-- RS0044143: Das Aufsichtsrecht steht bei geteiltem Eigentum jedem Miteigentümer zu, soweit er es nur im Rahmen des notwendigen Ausmaßes ausübt. -/
def aufsichtsrechtMiteigentuemer (ausmassNotwendig : Bool) : Wertung := ofBool ausmassNotwendig

/-- **Befund (RS0044143):** Jeder Miteigentümer hat das Aufsichtsrecht genau im notwendigen Ausmaß. -/
theorem aufsichtsrecht_miteigentuemer :
    aufsichtsrechtMiteigentuemer true = ja ∧ aufsichtsrechtMiteigentuemer false = nein := by
  decide

/-- **Beispiele (§ 522, jeder Ausgang):** Notwendig und Abwägung zugunsten des Eigentümers `ja`; notwendig ohne Abwägung zugunsten `nein` (Rechtsprechung) gegen `ja` (Wortlaut); Abwägung offen `offen`. -/
theorem beispiele_522 :
    duldungspflicht .rechtsprechung ja ja = ja ∧ duldungspflicht .rechtsprechung ja nein = nein ∧
    duldungspflicht .wortlaut ja nein = ja ∧ duldungspflicht .rechtsprechung ja offen = offen ∧
    duldungspflicht .rechtsprechung nein ja = nein := by
  decide

end AustrianLawLean.ABGB.WohnungsrechtEigentuemer
