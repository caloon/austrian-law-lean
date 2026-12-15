/-!
# Probe für `tools/stellen.py`: Stellen-Tags zu ABGB §§ 460a, 466a bis 466c (Paket 21)

Testdatei, wird nicht gebaut. Nachbildung der Zuordnung in `ABGB.PfandVerwertungAussergerichtlich` mit Stellen-Tags;
`verify/test_stellen.py` lässt einzelne Tags weg und prüft, dass das Werkzeug die Lücken meldet, die das Review von
Paket 21 gefunden hat (§ 466b Abs 1 Satz 1 und 2, Abs 4, § 466c Abs 1 Satz 1).

Fassung: RIS, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 460a (`NOR40070096`), § 466a (`NOR40070098`), § 466b (`NOR40070099`), § 466c (`NOR40070100`).

## Nicht modelliert

* @nicht-modelliert p460a/abs1/satz2: Sollvorschrift ohne Rechtsfolge (anderweitige Sicherheit)
* @nicht-modelliert p460a/abs2: Erlös an Stelle des Pfandes, Hinterlegung auf Verlangen
* @nicht-modelliert p466a/abs2: Bedachtnahme auf die Interessen des Pfandgebers (Wertung ohne Rechtsfolge)
* @nicht-modelliert p466a/abs3/satz2: Verweis auf besondere Vorschriften
* @nicht-modelliert p466b/abs1/satz1: Androhung erst nach Fälligkeit (nur der Zeitpunkt; die Pflicht steht in satz3)
* @nicht-modelliert p466b/abs1/satz2: Angabe der Höhe der Forderung (Formvorschrift)
* @nicht-modelliert p466b/abs1/satz4-5: Androhung an andere Pfandgläubiger, Einlösung nach § 462
* @nicht-modelliert p466b/abs3: öffentliche Bekanntmachung und Benachrichtigung
* @nicht-modelliert p466b/abs4/satz1: Preisbindung des Freihandverkaufs („zu diesem Preis“)
* @nicht-modelliert p466c/abs1/satz1: Bestimmung der sofortigen Entrichtung des Kaufpreises
* @nicht-modelliert p466c/abs1/satz2, p466c/abs2: Übergabe vor Entrichtung, Verständigung

Keine Rechtsauskunft. Siehe README.
-/

/-- @key p460a/abs1/satz1
§ 460a Abs 1 Satz 1: vorzeitige Verwertung. -/
def vorzeitigVerwertbar : Bool := true

/-- @key p466a/abs1/satz1, p466a/abs3/satz1 -/
def befriedigungDurchVerkauf : Bool := true

/-- @key p466b/abs1/satz3 -/
def verkaufZulaessig : Bool := true

/-- @key p466b/abs2, p466b/abs4/satz1, p466b/abs4/satz2 -/
def verkaufsartZulaessig : Bool := true

/-- @key p466c/abs3/satz1-2 -/
def erlischtMitVerkauf : Bool := true

/-- @key p466c/abs4 -/
def anPfandglaeubiger : Bool := true

/-- @key p466c/abs5 -/
def vereinbarungWirksam : Option Bool := none
