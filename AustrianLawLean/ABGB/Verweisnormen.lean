import AustrianLawLean.Grundlagen.Wertung

/-!
# Verweisnormen: Verträge mit Gemeinden und Bedingungen bei Verträgen (§§ 867, 897 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 867 (`NOR12018590`), § 897 (`NOR12018621`). Beide Vorschriften verweisen auf anderes Recht (die Gemeindeordnungen, die Vorschriften über Bedingungen bei letztwilligen Erklärungen); das Modell bildet nur ab, was die Rechtsprechung dazu in einem Satz festhält.

Zitate:
* **§ 867 ABGB:** „Was zur Gültigkeit eines Vertrages mit einer unter der besondern Vorsorge der öffentlichen Verwaltung stehenden Gemeinde, (§. 27) oder ihren einzelnen Gliedern und Stellvertretern erfordert werde, ist aus der Verfassung derselben und den politischen Gesetzen zu entnehmen (§ 290).“
* **§ 897 ABGB:** „In Ansehung der Bedingungen bey Verträgen gelten überhaupt die nähmlichen Vorschriften, welche über die den Erklärungen des letzten Willens beygesetzten Bedingungen aufgestellt worden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §867"` (71 Treffer, die ersten zehn mit Text gelesen), `"ABGB §897"` (130 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 867, OGH RS0014699** (`ECLI:AT:OGH0002:1958:RS0014699`, 69 Entscheidungen, zuletzt 2025): »Im Sinn des § 867 ABGB kommt es bei der Frage der Gültigkeit eines von einer Gemeinde abgeschlossenen Vertrages entscheidend auf die Bestimmungen der Gemeindeordnung an. Auch einer Gemeinde gegenüber kann man sich auf das Prinzip des Vertrauens auf den äußeren Tatbestand berufen, sofern man sich auf ihn bei Anwendung gehöriger Aufmerksamkeit verlassen durfte.« Siehe Spannungen.
* **§ 867, OGH RS0014709** (`ECLI:AT:OGH0002:1984:RS0014709`, 27 Entscheidungen, zuletzt 2024): »Hatte der Bürgermeister ohne Vertretungsmacht gehandelt, war das Rechtsgeschäft schwebend unwirksam. Nach der auch für Gemeinden geltenden Regel des § 1016 ABGB kann das Rechtsgeschäft auch nachträglich genehmigt und geheilt werden.«
* **§ 867, OGH RS0014664** (`ECLI:AT:OGH0002:1981:RS0014664`, 40 Entscheidungen, zuletzt 2025): Gemeindeordnungen, die bestimmte Rechtsgeschäfte dem Gemeinderat vorbehalten, enthielten »eine Beschränkung der allgemeinen Vertretungsbefugnis des Bürgermeisters«. **RS0014667**: Die in einer Gemeindeordnung vorgeschriebene Schriftform habe vollmachtsbegrenzende Wirkung. Der Inhalt der Gemeindeordnungen ist nicht modelliert.
* **§ 867, OGH RS0014717, RS0114477, RS0038475, RS0031560, RS0029314, RS0014110** (je gelesen): Handlungsbeschränkungen juristischer Personen öffentlichen Rechts (RS0014717), Kenntnis des Organs (RS0114477), hoheitliches und privatrechtliches Handeln (RS0038475), Prozessvollmacht der Gemeinde (RS0031560), Sondervertrag (RS0029314), schlüssiges Verhalten (RS0014110). Nicht modelliert.
* **§ 897, OGH RS0012728** (`ECLI:AT:OGH0002:1914:RS0012728`, 69 Entscheidungen, zuletzt 2025): »Wird der Eintritt einer Bedingung von der Partei, zu deren Nachteil er gereichen würde, wider Treu und Glauben verhindert, so gilt die Bedingung als eingetreten.« **RS0017391** (`ECLI:AT:OGH0002:1984:RS0017391`, 19 Entscheidungen, zuletzt 2025): Bei einem bedingten Vertrag sei jede Beeinflussung des Ablaufs der Ereignisse wider Treu und Glauben unzulässig. **RS0017406** (`ECLI:AT:OGH0002:1961:RS0017406`, 58 Entscheidungen, zuletzt 2026): »Auch ein unter einer aufschiebenden Bedingung geschlossener Vertrag bindet bereits die Vertragspartner.«
* **§ 897, OGH RS0038627, RS0038693, RS0038684, RS0017507, RS0101995, RS0012689, RS0017359** (je gelesen): Genehmigung durch die Grundverkehrskommission als Suspensivbedingung (RS0038627, RS0038693, RS0038684), Konkurs (RS0017507), Umgehungsgeschäft (RS0101995), dingliche Rechte (RS0012689), Rückgriff (RS0017359). Nicht modelliert.

## Spannungen

* § 867 sagt, was zur Gültigkeit erforderlich sei, sei „aus der Verfassung derselben und den politischen Gesetzen zu entnehmen“; dass ein Fehlen schwebende Unwirksamkeit begründet und nachträglich geheilt werden kann (RS0014709), steht nicht im Wortlaut. Das Modell nennt diese Folgen als Ausgang der Rechtsprechung und trennt sie vom Wortlaut.
* § 867 verlangt die Beachtung der Gemeindeordnung; RS0014699 lässt den Vertrauensschutz auf den äußeren Tatbestand daneben zu. Das Modell führt ihn als Wertung `vertrauensschutz` (`ja`, `nein`, `offen`), ob und wie weit er bei Verstößen gegen die Gemeindeordnung greift, wurde nicht untersucht (die Rechtssätze verlangen „gehörige Aufmerksamkeit“, aber auch, die Beschränkungen »auch dann gegen sich gelten lassen, wenn er sie nicht gekannt haben sollte«).
* § 897 sagt nur, es gälten „die nähmlichen Vorschriften“ wie bei letztwilligen Bedingungen; diese Vorschriften wurden nicht gelesen und sind nicht modelliert. RS0012728 gilt unabhängig davon.

## Befunde

* **§ 867: Eine nachträgliche Genehmigung heilt, gleich wie die übrigen Angaben stehen (`genehmigung_heilt`); ohne erfüllte Erfordernisse und ohne Genehmigung ist der Vertrag schwebend unwirksam, mit Vertrauensschutz steht § 867 ihm nicht entgegen, bei offener Wertung bleibt es offen (`ohne_erfordernisse`); sind die Erfordernisse erfüllt, ist der Vertrauensschutz bedeutungslos (`erfuellt_vertrauensschutz_unbedeutend`); ist der Partner keine Gemeinde, trifft § 867 keine Aussage (`keine_gemeinde_nicht_erfasst`).**
* **§ 897 (RS0012728): Die Vereitelung wider Treu und Glauben lässt die Bedingung als eingetreten gelten, auch wenn sie sonst ausgefallen oder schwebend wäre (`vereitelung_gilt_als_eingetreten`); ohne Vereitelung bleibt es beim tatsächlichen Stand (`ohne_vereitelung_tatsaechlicher_stand`).**

**Annahmen:** (1) Ob der Vertragspartner eine Gemeinde ist, ob die Erfordernisse der Gemeindeordnung erfüllt sind, ob nachträglich genehmigt wurde und ob eine Bedingung eingetreten, ausgefallen oder wider Treu und Glauben vereitelt wurde, sind Tatsachen und Eingaben. (2) Der Vertrauensschutz ist eine Wertung (`ja`, `nein`, `offen`). (3) `keinHindernisAusGemeindeordnung` heißt nicht „gültig“: Weitere Gültigkeitsvoraussetzungen bleiben zu prüfen. (4) Der Ausgang `schwebendUnwirksam` folgt der Rechtsprechung (RS0014709), nicht dem Wortlaut.

## Nicht modelliert

* § 867: der Inhalt der Gemeindeordnungen und die Schriftform in ihnen (RS0014664, RS0014667, RS0031560), andere juristische Personen öffentlichen Rechts (RS0014717), schlüssiges Verhalten (RS0014110), hoheitliches Handeln (RS0038475).
* § 897: die Vorschriften über Bedingungen bei letztwilligen Erklärungen, auf die verwiesen wird (nicht gelesen), Rechtsfolgen der Bedingung im Einzelnen (RS0017406, RS0038627), Umgehungsgeschäft (RS0101995).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 867, 897 ABGB, OGH RS0014699, RS0014709, RS0012728 | `genehmigung_heilt`, `ohne_erfordernisse`, `vereitelung_gilt_als_eingetreten`

namespace AustrianLawLean.ABGB.Verweisnormen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Verträge mit einer Gemeinde (§ 867 ABGB) -/

/-- Wirksamkeit eines Vertrages mit einer Gemeinde nach § 867 und der Rechtsprechung dazu. -/
inductive Wirksamkeit where
  /-- Die Erfordernisse der Gemeindeordnung sind erfüllt (oder nachträglich genehmigt): Aus § 867 folgt kein Hindernis; weitere
      Gültigkeitsvoraussetzungen des Vertragsrechts bleiben zu prüfen. -/
  | keinHindernisAusGemeindeordnung
  /-- Die Erfordernisse sind nicht erfüllt und nicht genehmigt, ein Vertrauensschutz greift nicht: nach der Rechtsprechung schwebend unwirksam. -/
  | schwebendUnwirksam
  /-- Die Erfordernisse sind nicht erfüllt und nicht genehmigt, aber der Vertragspartner durfte bei gehöriger Aufmerksamkeit auf den äußeren
      Tatbestand vertrauen (RS0014699): § 867 steht dem Vertrag dann nicht entgegen. -/
  | vertrauensschutzGreift
  /-- § 867 ist nicht anwendbar (kein Vertrag mit einer Gemeinde). -/
  | nichtErfasst
  /-- Es hängt an der offenen Wertung des Vertrauensschutzes. -/
  | offen
  deriving DecidableEq, Repr

/-- § 867: Was zur Gültigkeit eines Vertrages mit einer Gemeinde erfordert wird, ist aus ihrer Verfassung (Gemeindeordnung) und den politischen
    Gesetzen zu entnehmen. Das Modell prüft nur, ob diese Erfordernisse erfüllt sind (Eingabe); den Inhalt der Gemeindeordnungen enthält es
    nicht. Nach der Rechtsprechung heilt eine nachträgliche Genehmigung des Vertretungsorgans (RS0014709); auch einer Gemeinde gegenüber kann man
    sich auf das Vertrauen auf den äußeren Tatbestand berufen, wenn man sich bei gehöriger Aufmerksamkeit darauf verlassen durfte (RS0014699,
    Wertung `vertrauensschutz`). -/
def wirksamkeit (gemeindevertrag erfordernisseErfuellt nachtraeglichGenehmigt : Bool) (vertrauensschutz : Wertung) : Wirksamkeit :=
  if !gemeindevertrag then .nichtErfasst
  else if erfordernisseErfuellt || nachtraeglichGenehmigt then .keinHindernisAusGemeindeordnung
  else match vertrauensschutz with
    | .ja => .vertrauensschutzGreift
    | .nein => .schwebendUnwirksam
    | .offen => .offen

/-- **Befund (§ 867):** Eine nachträgliche Genehmigung heilt; „kein Hindernis“ ist nicht „gültig“, es heißt nur, dass die Gemeindeordnung nicht entgegensteht. -/
theorem genehmigung_heilt (e : Bool) (v : Wertung) : wirksamkeit true e true v = .keinHindernisAusGemeindeordnung := by
  simp [wirksamkeit]

/-- **Befund (§ 867):** Ohne erfüllte Erfordernisse, ohne Genehmigung und ohne Vertrauensschutz ist der Vertrag mit einer Gemeinde schwebend
    unwirksam; mit Vertrauensschutz steht § 867 ihm nicht entgegen; bei offener Wertung bleibt es offen. -/
theorem ohne_erfordernisse :
    wirksamkeit true false false .nein = .schwebendUnwirksam ∧ wirksamkeit true false false .ja = .vertrauensschutzGreift ∧
    wirksamkeit true false false .offen = .offen := by decide

/-- **Befund (§ 867):** Ist der Vertragspartner keine Gemeinde, trifft § 867 keine Aussage, auch wenn ‚Erfordernisse nicht erfüllt‘ angegeben ist. -/
theorem keine_gemeinde_nicht_erfasst (e g : Bool) (v : Wertung) : wirksamkeit false e g v = .nichtErfasst := by
  simp [wirksamkeit]

/-- **Befund (§ 867):** Sind die Erfordernisse erfüllt, ist der Vertrauensschutz ohne Bedeutung (feststehend schlägt offen). -/
theorem erfuellt_vertrauensschutz_unbedeutend (g : Bool) (v : Wertung) : wirksamkeit true true g v = .keinHindernisAusGemeindeordnung := by
  simp [wirksamkeit]

/-! ## Bedingungen bei Verträgen (§ 897 ABGB) -/

/-- Stand einer Bedingung. -/
inductive Stand where
  /-- Weder eingetreten noch ausgefallen. -/
  | schwebend
  /-- Eingetreten (tatsächlich oder nach Treu und Glauben als eingetreten geltend). -/
  | eingetreten
  /-- Ausgefallen. -/
  | ausgefallen
  deriving DecidableEq, Repr

/-- § 897 verweist für Bedingungen bei Verträgen auf die Vorschriften über die Bedingungen bei letztwilligen Erklärungen; sie sind hier nicht
    nachgebildet. Modelliert ist nur der von der Rechtsprechung (RS0012728) angegebene Satz: Wird der Eintritt einer Bedingung von der Partei, zu
    deren Nachteil er gereichen würde, wider Treu und Glauben verhindert, gilt sie als eingetreten. -/
def stand (eingetreten ausgefallen verhindertWiderTreuUndGlauben : Bool) : Stand :=
  if eingetreten then .eingetreten
  else if ausgefallen then (if verhindertWiderTreuUndGlauben then .eingetreten else .ausgefallen)
  else if verhindertWiderTreuUndGlauben then .eingetreten
  else .schwebend

/-- **Befund (RS0012728):** Die Vereitelung wider Treu und Glauben lässt die Bedingung als eingetreten gelten, auch wenn sie sonst ausgefallen oder
    schwebend wäre. -/
theorem vereitelung_gilt_als_eingetreten (e a : Bool) (h : e = false) : stand e a true = .eingetreten := by
  cases a <;> simp [stand, h]

/-- **Befund (RS0012728, Grenze):** Ohne Vereitelung bleibt es beim tatsächlichen Stand. -/
theorem ohne_vereitelung_tatsaechlicher_stand :
    stand true false false = .eingetreten ∧ stand false true false = .ausgefallen ∧ stand false false false = .schwebend := by decide

end AustrianLawLean.ABGB.Verweisnormen
