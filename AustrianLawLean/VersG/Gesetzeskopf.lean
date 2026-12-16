import AustrianLawLean.Grundlagen.Datum

/-!
# Kopf des Versammlungsgesetzes 1953 und aufgehobener § 3 (§§ 0, 3 VersG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Versammlungsgesetz 1953 (VersG, BGBl. Nr. 98/1953,
Gesetzesnummer `10000249`): § 0 (`NOR11000250`), Kopfdokument des Gesetzes, mit Inkrafttreten 8. 8. 1953 angezeigt, und
§ 3 (`NOR12006447`), nur die Anmerkung zur Aufhebung durch den Verfassungsgerichtshof, im RIS mit Inkrafttretensdatum
14. 4. 1965.

Zitate:
* **§ 0 VersG (Kopfdokument), Titel und Stammfassung:** „Versammlungsgesetz 1953. StF: BGBl. Nr. 98/1953 (WV)“.
* **§ 0 VersG, Fundstellen der Änderungen (alle neun, in der Reihenfolge des Kopfes):** „BGBl. Nr. 69/1965 (VfGH)“, „BGBl. Nr. 392/1968“, „BGBl. Nr. 201/1996“, „BGBl. I Nr. 191/1999 (BG) (1. BRBG)“, „BGBl. I Nr. 98/2001“, „BGBl. I Nr. 127/2002“, „BGBl. I Nr. 50/2012“, „BGBl. I Nr. 161/2013“, „BGBl. I Nr. 63/2017“.
* **§ 0 VersG, Erfassungsstichtag:** „Erfassungsstichtag: 1.1.1987“.
* **§ 3 VersG:** „(Anm.: aufgehoben durch den Verfassungsgerichtshof, BGBl. Nr. 69/1965)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, `ris.py judikatur "VersG §3" --text --anzahl 10`: 0 Treffer. 0 Treffer heißt nur,
dass unter dieser Norm im RIS (Justiz) nichts verzeichnet ist. Zum Kopfdokument (§ 0) wurde keine Rechtsprechung abgefragt (es
enthält keine Rechtsfolge). Nicht abgefragt: VwGH und VfGH; insbesondere ist das aufhebende Erkenntnis des Verfassungsgerichtshofes
(Kundmachung BGBl. Nr. 69/1965) nicht gelesen. Welche Fassung von § 3 aufgehoben wurde und mit welcher Begründung, steht im RIS-Text nicht.

## Spannungen

Keine. Das Kopfdokument enthält nur Titel, Fundstellen und Vermerke; § 3 ist bis auf die Anmerkung leer.

## Befunde

* **Die Fundstellen des Kopfes sind nach Jahren geordnet (`aenderungen_aufsteigend`)** und beginnen mit der Aufhebung des § 3 durch den
  Verfassungsgerichtshof (`aufhebung_erste_aenderung`), noch vor der ersten Novelle des Gesetzgebers (BGBl. Nr. 392/1968). Der Kopf nennt
  sie als „(VfGH)“; in § 21 (siehe `Inkrafttreten`) kommt sie deshalb nicht vor.
* **Aufhebung nach Kundmachung des Gesetzes (`aufhebung_nach_stammfassung`):** Das Jahr der Aufhebung (1965) liegt nach dem der Stammfassung
  (1953) und vor dem der nächsten Änderung (1968); das Inkrafttretensdatum des RIS-Dokuments (14. 4. 1965) liegt im Jahr der Aufhebung.
* **Der Kopf nennt den Beginn der Stammfassung (8. 8. 1953) und den Erfassungsstichtag (1. 1. 1987) (`erfassungsstichtag_nach_beginn`).**
* **Nicht-Leerheit:** `kopf_beispiel` rechnet Nummern, Jahre, Beginn und die neun genannten Fundstellen nach.

**Annahmen:** (1) Das Datum des Inkrafttretens der Stammfassung ist aus dem im RIS angezeigten Kopf gelesen („08.08.1953“ beim Kopfdokument);
der Tag der Kundmachung der Stammfassung steht in dem von uns gelesenen Text nicht und ist nicht abgefragt. (2) Was das RIS-Datum „14.04.1965“
beim Dokument des § 3 bedeutet (Tag der Aufhebung, Kundmachung oder Ablauf einer Frist), sagt der RIS-Text nicht; das Modell führt es
nur als Datum, nicht als Außerkrafttreten.

## Nicht modelliert

* § 0: Der Kopf enthält keine Rechtsfolge, die zu rechnen wäre. Modelliert sind nur die im Kopf genannten Fundstellen (Nummer, Jahr, Teil I
  oder nicht), der Beginn der Stammfassung und der Erfassungsstichtag; die Fundstellen im Nationalrat und Bundesrat (Gesetzgebungsperiode,
  Regierungsvorlage, Ausschussbericht), die Vermerke „(WV)“, „(BG)“ und „(1. BRBG)“ und die am Ende des Kopfes genannten Hinweise auf
  Anpassungsgesetze (Euro-Umstellung, Sicherheitsbehörden-Neustrukturierung, Verwaltungsgerichtsbarkeits-Anpassung) sind nur zitiert.
* @nicht-modelliert p3/t1: aufgehobener Paragraph (RIS-Anmerkung, kein Normtext); modelliert ist nur die Aufhebung durch den Verfassungsgerichtshof mit ihrer Fundstelle (`paragraph3Aufhebung`)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0, 3 VersG (Kopf des Gesetzes, Stammfassung BGBl. Nr. 98/1953; § 3 aufgehoben durch VfGH, BGBl. Nr. 69/1965) | `aenderungen_aufsteigend`, `jahreAufsteigend_grenzen`, `aenderungen_wie_im_kopf`, `aufhebung_erste_aenderung`, `aufhebung_nach_stammfassung`, `erfassungsstichtag_nach_beginn`, `kopf_beispiel`

namespace AustrianLawLean.VersG.Gesetzeskopf

open AustrianLawLean.Grundlagen

/-- Eine Fundstelle im Bundesgesetzblatt: Nummer, Jahr und ob „BGBl. I“ (Teil I) gemeint ist. -/
structure Fundstelle where
  /-- Nummer des Bundesgesetzblattes. -/
  nummer : Nat
  /-- Jahr der Kundmachung. -/
  jahr : Nat
  /-- Teil I („BGBl. I Nr. …“). -/
  teilI : Bool
  deriving DecidableEq, Repr

/-- Kundmachung der Stammfassung (§ 0, „StF: BGBl. Nr. 98/1953“): Nummer 98 des Jahres 1953. -/
def stammfassung : Fundstelle := ⟨98, 1953, false⟩

/-- Die im Kopf genannten Änderungen in der Reihenfolge des Kopfes (ohne die Stammfassung); die Angaben zu Nationalrat und Bundesrat
    (Gesetzgebungsperiode, Vorlage, Ausschussbericht, Seiten) sind nur zitiert.
    @key p0/t1 -/
def aenderungen : List Fundstelle :=
  [⟨69, 1965, false⟩, ⟨392, 1968, false⟩, ⟨201, 1996, false⟩, ⟨191, 1999, true⟩, ⟨98, 2001, true⟩,
   ⟨127, 2002, true⟩, ⟨50, 2012, true⟩, ⟨161, 2013, true⟩, ⟨63, 2017, true⟩]

/-- Inkrafttreten der Stammfassung laut Kopfdokument („08.08.1953“). -/
def inkrafttretenStammfassung : Datum := ⟨1953, 8, 8⟩

/-- Erfassungsstichtag laut Kopf („Erfassungsstichtag: 1.1.1987“). -/
def erfassungsstichtag : Datum := ⟨1987, 1, 1⟩

/-- Ob die Jahre der Fundstellen nicht abnehmen. -/
def jahreAufsteigend : List Fundstelle → Bool
  | a :: b :: rest => decide (a.jahr ≤ b.jahr) && jahreAufsteigend (b :: rest)
  | _ => true

/-- § 3 (Anmerkung): aufgehoben durch den Verfassungsgerichtshof, kundgemacht in BGBl. Nr. 69/1965. -/
def paragraph3Aufhebung : Fundstelle := ⟨69, 1965, false⟩

/-- Datum, das das RIS beim Dokument des § 3 als Inkrafttretensdatum zeigt („14.04.1965“); keine Aussage über
    das Außerkrafttreten (Annahme 2). -/
def paragraph3RisDatum : Datum := ⟨1965, 4, 14⟩

/-- Befund (§ 0): Die Fundstellen des Kopfes sind nach Jahren geordnet; vertauscht (umgekehrt) sind sie es nicht. -/
theorem aenderungen_aufsteigend :
    jahreAufsteigend aenderungen = true ∧ jahreAufsteigend aenderungen.reverse = false := by decide

/-- Grenzfälle der Prüfung: Gleiche Jahre nehmen nicht ab (zwei Änderungen im selben Jahr sind möglich), ein früheres Jahr danach schon. -/
theorem jahreAufsteigend_grenzen :
    jahreAufsteigend [⟨1, 2000, false⟩, ⟨2, 2000, false⟩] = true ∧
      jahreAufsteigend [⟨1, 2001, false⟩, ⟨2, 2000, false⟩] = false := by decide

/-- Gegenprobe zum Wortlaut des Kopfes: Nummern, Jahre und Teil der neun genannten Fundstellen
    („BGBl. Nr. 69/1965“, „392/1968“, „201/1996“, „BGBl. I Nr. 191/1999“, „98/2001“, „127/2002“, „50/2012“, „161/2013“, „63/2017“). -/
theorem aenderungen_wie_im_kopf :
    aenderungen.map (·.nummer) = [69, 392, 201, 191, 98, 127, 50, 161, 63] ∧
      aenderungen.map (·.jahr) = [1965, 1968, 1996, 1999, 2001, 2002, 2012, 2013, 2017] ∧
      aenderungen.map (·.teilI) = [false, false, false, true, true, true, true, true, true] := by decide

/-- Befund (§§ 0, 3): Die erste Änderung des Kopfes ist die Aufhebung des § 3 durch den Verfassungsgerichtshof. -/
theorem aufhebung_erste_aenderung : aenderungen.head? = some paragraph3Aufhebung := by decide

/-- Befund (§§ 0, 3): Die Aufhebung liegt (dem Jahr nach) nach der Stammfassung und vor der nächsten Änderung des Kopfes;
    das RIS-Datum des § 3 liegt im Jahr der Aufhebung. -/
theorem aufhebung_nach_stammfassung :
    stammfassung.jahr < paragraph3Aufhebung.jahr ∧
      (aenderungen.drop 1).all (fun f => decide (paragraph3Aufhebung.jahr ≤ f.jahr)) = true ∧
      paragraph3RisDatum.jahr = paragraph3Aufhebung.jahr ∧ Datum.gueltig paragraph3RisDatum = true := by decide

/-- Befund (§ 0): Der Erfassungsstichtag liegt nach dem Beginn der Stammfassung, nicht davor. -/
theorem erfassungsstichtag_nach_beginn :
    Datum.lt inkrafttretenStammfassung erfassungsstichtag = true ∧
      Datum.lt erfassungsstichtag inkrafttretenStammfassung = false ∧ erfassungsstichtag = ⟨1987, 1, 1⟩ := by decide

/-- Nicht-Leerheit: Das Kopfdokument nennt Nummer 98 und Jahr 1953, neun Änderungen von BGBl. Nr. 69/1965 bis BGBl. I Nr. 63/2017,
    den Beginn am 8. 8. 1953 (ein gültiger Kalendertag), den Erfassungsstichtag 1. 1. 1987 und für § 3 das RIS-Datum 14. 4. 1965. -/
theorem kopf_beispiel :
    stammfassung = ⟨98, 1953, false⟩ ∧ aenderungen.length = 9 ∧ aenderungen.getLast? = some ⟨63, 2017, true⟩ ∧
      inkrafttretenStammfassung = ⟨1953, 8, 8⟩ ∧ Datum.gueltig inkrafttretenStammfassung = true ∧
      Datum.gueltig erfassungsstichtag = true ∧ paragraph3RisDatum = ⟨1965, 4, 14⟩ := by decide

end AustrianLawLean.VersG.Gesetzeskopf
