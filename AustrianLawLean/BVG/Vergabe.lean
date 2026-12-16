import AustrianLawLean.BVG.Kompetenz
import AustrianLawLean.Grundlagen.Bundesland

/-!
# Öffentliches Auftragswesen: Kompetenz (Art 14b B-VG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, B-VG (Gesetzesnummer `10000138`): Art. 14b (`NOR40140117`).

Das Modul ordnet die Vergabe und ihre Nachprüfung dem Bund oder den Ländern zu: Die Gesetzgebung über das öffentliche Auftragswesen ist
Bundessache (Abs 1), die Vollziehung richtet sich nach dem Auftraggeber (Abs 2: Bund, Länder, Stiftungen, Unternehmungen, Selbstverwaltung,
sonstige Rechtsträger mit Finanzierungsanteil, Aufsicht und Mitgliedern der Organe, gemeinsame Vergaben), die Nachprüfung bei Landesauftraggebern
ist Landessache (Abs 3). Dazu kommen die Zustimmung der Länder zur Kundmachung (Abs 4) und die Durchführungsverordnungen (Abs 5). Das
Vergabeverfahren selbst steht in den Modulen unter `BVergG` (zum Beispiel `BVergG.Schwellenwerte`).

Zitate:
* **Art. 14b B-VG:**
  * Art 14b Abs 1: „Bundessache ist die Gesetzgebung in den Angelegenheiten des öffentlichen Auftragswesens, soweit diese nicht unter Abs. 3 fallen.“
  * Art 14b Abs 2 Satz 1: „Die Vollziehung in den Angelegenheiten des Abs. 1 ist“
  * Art 14b Abs 2 Z 1 Satz 1: „Bundessache hinsichtlich“
  * Art 14b Abs 2 Z 1 lit a: „der Vergabe von Aufträgen durch den Bund;“
  * Art 14b Abs 2 Z 1 lit b: „der Vergabe von Aufträgen durch Stiftungen, Fonds und Anstalten im Sinne des Art. 126b Abs. 1;“
  * Art 14b Abs 2 Z 1 lit c: „der Vergabe von Aufträgen durch Unternehmungen im Sinne des Art. 126b Abs. 2, wenn die finanzielle Beteiligung oder der durch andere finanzielle oder sonstige wirtschaftliche oder organisatorische Maßnahmen vermittelte Einfluss des Bundes mindestens gleich groß ist wie die finanzielle Beteiligung oder der Einfluss der Länder;“
  * Art 14b Abs 2 Z 1 lit d: „der Vergabe von Aufträgen durch bundesgesetzlich eingerichtete Selbstverwaltungskörperschaften;“
  * Art 14b Abs 2 Z 1 lit e Satz 1: „der Vergabe von Aufträgen durch in lit. a bis d und Z 2 lit. a bis d nicht genannte Rechtsträger,“
  * Art 14b Abs 2 Z 1 lit e lit aa: „die vom Bund finanziert werden, wenn der Finanzierungsanteil des Bundes mindestens gleich groß ist wie der der Länder;“
  * Art 14b Abs 2 Z 1 lit e lit bb: „die hinsichtlich ihrer Leitung der Aufsicht des Bundes unterliegen, soweit die Vergabe nicht unter sublit. aa oder Z 2 lit. e sublit. aa fällt;“
  * Art 14b Abs 2 Z 1 lit e lit cc: „deren Verwaltungs-, Leitungs- oder Aufsichtsorgane aus Mitgliedern bestehen, die vom Bund ernannt worden sind, wenn der Bund mindestens gleich viele Mitglieder ernannt hat wie die Länder, soweit die Vergabe nicht unter sublit. aa oder bb oder Z 2 lit. e sublit. aa oder bb fällt;“
  * Art 14b Abs 2 Z 1 lit f: „der gemeinsamen Vergabe von Aufträgen durch den Bund und die Länder, wenn der Anteil des Bundes am geschätzten Gesamtauftragswert mindestens gleich groß ist wie die Summe der Anteile der Länder;“
  * Art 14b Abs 2 Z 1 lit g: „der Vergabe von Aufträgen durch in lit. a bis f und Z 2 nicht genannte Rechtsträger;“
  * Art 14b Abs 2 Z 2 Satz 1: „Landessache hinsichtlich“
  * Art 14b Abs 2 Z 2 lit a: „der Vergabe von Aufträgen durch das Land, die Gemeinden und die Gemeindeverbände;“
  * Art 14b Abs 2 Z 2 lit b: „der Vergabe von Aufträgen durch Stiftungen, Fonds und Anstalten im Sinne des Art. 127 Abs. 1 und des Art. 127a Abs. 1 und 8;“
  * Art 14b Abs 2 Z 2 lit c: „der Vergabe von Aufträgen durch Unternehmungen im Sinne des Art. 126b Abs. 2, soweit sie nicht unter Z 1 lit. c fällt, sowie der Vergabe von Aufträgen durch Unternehmungen im Sinne des Art. 127 Abs. 3 und des Art. 127a Abs. 3 und 8;“
  * Art 14b Abs 2 Z 2 lit d: „der Vergabe von Aufträgen durch landesgesetzlich eingerichtete Selbstverwaltungskörperschaften;“
  * Art 14b Abs 2 Z 2 lit e Satz 1: „der Vergabe von Aufträgen durch in Z 1 lit. a bis d und lit. a bis d nicht genannte Rechtsträger,“
  * Art 14b Abs 2 Z 2 lit e lit aa: „die vom Land allein oder gemeinsam mit dem Bund oder anderen Ländern finanziert werden, soweit die Vergabe nicht unter Z 1 lit. e sublit. aa fällt;“
  * Art 14b Abs 2 Z 2 lit e lit bb: „die hinsichtlich ihrer Leitung der Aufsicht des Landes unterliegen, soweit die Vergabe nicht unter Z 1 lit. e sublit. aa oder bb oder sublit. aa fällt;“
  * Art 14b Abs 2 Z 2 lit e lit cc: „deren Verwaltungs-, Leitungs- oder Aufsichtsorgane aus Mitgliedern bestehen, die vom Land ernannt worden sind, soweit die Vergabe nicht unter Z 1 lit. e sublit. aa bis cc oder sublit. aa oder bb fällt;“
  * Art 14b Abs 2 Z 2 lit f: „der gemeinsamen Vergabe von Aufträgen durch den Bund und die Länder, soweit diese nicht unter Z 1 lit. f fällt, sowie der gemeinsamen Vergabe von Aufträgen durch mehrere Länder.“
  * Art 14b Abs 2 Schlussteil Satz 1: „Gemeinden gelten unabhängig von der Zahl ihrer Einwohner als Rechtsträger, die im Sinne der Z 1 lit. b und c und der Z 2 lit. b und c der Zuständigkeit des Rechnungshofes unterliegen.“
  * Art 14b Abs 2 Schlussteil Satz 2: „Im Rahmen der Z 1 lit. b, c, e und f werden Auftraggeber im Sinne der Z 1 dem Bund und Auftraggeber im Sinne der Z 2 dem jeweiligen Land zugerechnet.“
  * Art 14b Abs 2 Schlussteil Satz 3: „Sind nach Z 2 lit. c, e oder f mehrere Länder beteiligt, so richtet sich die Zuständigkeit zur Vollziehung nach dem Überwiegen des Merkmals, das nach der entsprechenden Litera (Sublitera) der Z 1 für die Abgrenzung der Vollziehungszuständigkeit des Bundes von jener der Länder maßgebend ist oder wäre, dann nach dem Sitz des Auftraggebers, dann nach dem Schwerpunkt der Unternehmenstätigkeit des Auftraggebers, dann nach dem Sitz (Hauptwohnsitz) der vergebenden Stelle, kann jedoch auch danach die Zuständigkeit nicht bestimmt werden, so ist dasjenige beteiligte Land zuständig, das im Zeitpunkt der Einleitung des Vergabeverfahrens zum Vorsitz im Bundesrat berufen ist oder zuletzt war.“
  * Art 14b Abs 3: „Landessache ist die Gesetzgebung und die Vollziehung in den Angelegenheiten der Nachprüfung im Rahmen der Vergabe von Aufträgen durch Auftraggeber im Sinne des Abs. 2 Z 2.“
  * Art 14b Abs 4 Satz 1: „Der Bund hat den Ländern Gelegenheit zu geben, an der Vorbereitung von Gesetzesvorhaben in Angelegenheiten des Abs. 1 mitzuwirken.“
  * Art 14b Abs 4 Satz 2: „Nach Abs. 1 ergehende Bundesgesetze, die Angelegenheiten regeln, die in Vollziehung Landessache sind, dürfen nur mit Zustimmung der Länder kundgemacht werden.“
  * Art 14b Abs 5 Satz 1: „Die Durchführungsverordnungen zu den nach Abs. 1 ergehenden Bundesgesetzen sind, soweit in diesen Gesetzen nicht anderes bestimmt ist, vom Bund zu erlassen. Abs. 4 und Art. 42a sind auf solche Verordnungen sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: Art. 14b (0 Treffer unter „B-VG Art14b“; das heißt nur: unter dieser Norm ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Z 1 lit e sublit aa verlangt, dass der Rechtsträger „vom Bund finanziert“ wird und der Anteil des Bundes „mindestens gleich groß“ ist wie der der Länder; das Modell liest das als Bundesanteil über null und mindestens so groß wie der Länderanteil (bei Null auf beiden Seiten trifft die Gruppe nicht zu). Dasselbe gilt für Z 1 lit c und f und für die Mitglieder nach lit e sublit cc.
* Die Querverweise der Z 2 lit e („in Z 1 lit. a bis d und lit. a bis d nicht genannte Rechtsträger“) sind im Text erkennbar unvollständig; das Modell liest sie als Z 1 lit a bis d und Z 2 lit a bis d.
* Z 2 lit e sublit bb und cc verweisen auf „sublit. aa oder bb“ der Z 1 und der Z 2; das Modell prüft die Gruppen in der Reihenfolge Finanzierung, Aufsicht, Mitglieder und innerhalb jeder Gruppe zuerst den Bund (Z 1), dann das Land (Z 2).
* Der Schlussteil Satz 3 sagt nicht, ob die vier Merkmale (Überwiegen, Sitz des Auftraggebers, Schwerpunkt, Sitz der vergebenden Stelle) ein einziges Land bestimmen müssen; das Modell nimmt das an, wenn genau ein Land auf das Merkmal weist.

## Befunde

* **Vollziehung nach dem Auftraggeber (`vollziehung`, `gruppen_a_bis_d`, `gemeinde_einwohner_egal`):** Bund, seine Stiftungen und Selbstverwaltungskörper: Bund; Land, Gemeinden und ihre Einrichtungen: Land, unabhängig von der Einwohnerzahl.
* **Unternehmungen und gemeinsame Vergaben (`unternehmen_grenzen`, `gemeinsam_grenzen`):** Der Bund vollzieht bei mindestens gleichem Anteil; die Grenze ist beidseitig geprüft, auch bei Null.
* **Sonstige Rechtsträger (`sonstiger_finanzierung`, `sonstiger_aufsicht_und_mitglieder`, `sonstiger_ohne_merkmal_bund`):** Finanzierung vor Aufsicht vor Mitgliedern; ohne jedes Merkmal bleibt der Bund (Auffangtatbestand der Z 1 lit g).
* **Nachprüfung (`zustaendigkeitVergabe`, `zustaendigkeitNachpruefung`, `nachpruefung_landessache`, `gesetzgebung_vergabe_bund`):** Die Gesetzgebung über die Vergabe liegt immer beim Bund; die Nachprüfung bei Landesauftraggebern ist Landessache in beidem.
* **Mehrere Länder (`zustaendigesLand`, `stufen_der_reihe_nach`):** Das erste Merkmal, das genau ein Land bestimmt, entscheidet; sonst der Vorsitz im Bundesrat.
* **Kundmachung und Verordnung (`kundmachungGesperrt`, `kundmachung_faelle`, `durchfuehrungsverordnung`, `verordnung_bund_oder_anders`):** Ein Bundesgesetz, das Landesvollziehung regelt, darf ohne Zustimmung der Länder nicht kundgemacht werden (notwendige Bedingung, nicht hinreichend); Durchführungsverordnungen erlässt der Bund, soweit nichts anderes bestimmt ist.

**Annahmen:** (1) Die Zuordnung eines Rechtsträgers zu einer Gruppe (Stiftung im Sinn des Art 126b Abs 1, Unternehmung im Sinn des Art 126b Abs 2, Einflussgröße) ist Eingabe; Art 126b, 127 und 127a liegen außerhalb dieses Pakets. (2) Anteile und Mitgliederzahlen sind Zahlen; wie der „Einfluss“ gemessen wird, ist nicht modelliert. (3) Die sinngemäße Anwendung des Abs 4 und des Art 42a auf Verordnungen (Abs 5 Satz 1 zweiter Satz) ist nicht modelliert.

**Mutationstest:** Die Sätze `gruppen_a_bis_d`, `gemeinde_einwohner_egal`, `nachpruefung_landessache`, `gesetzgebung_vergabe_bund` und `verordnung_bund_oder_anders` prüfen Konstanten und konstante Zweige (Enum-Ergebnisse), die die Mutationsoperatoren nicht ändern; `zustaendigkeitVergabe`, `zustaendigkeitNachpruefung` und `durchfuehrungsverordnung` haben keinen gültigen Mutanten. Ein Mutant überlebt und ist äquivalent: `0 < eb` zu `0 ≤ eb` bei den ernannten Mitgliedern des sonstigen Rechtsträgers; bei `eb = 0` erzwingt `el ≤ eb` auch `el = 0`, und dann führt der Auffangtatbestand ohnehin zum Bund.

## Nicht modelliert

* @nicht-modelliert art14b/abs4/satz1: Pflicht des Bundes, den Ländern Gelegenheit zur Mitwirkung an der Vorbereitung zu geben; der Text knüpft keine Rechtsfolge an das Unterlassen, sodass sich keine prüfbare Voraussetzung ergibt.
* @nicht-modelliert art14b/abs5/satz2: Anmerkung zur Aufhebung des Abs 6 durch BGBl. I Nr. 51/2012; keine geltende Regel.
* Das Vergabeverfahren und der Rechtsschutz im Einzelnen (siehe `BVergG.Schwellenwerte`, `BVergG.Direktvergabe` und `BVergG.Zuschlag`), Art 42a und die Rechnungshofzuständigkeit (Art 126b, 127, 127a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 14b B-VG: Vergabe von Aufträgen, Zuständigkeit für Gesetzgebung und Vollziehung nach Auftraggeber, Nachprüfung, zuständiges Land bei mehreren Merkmalen, Kundmachung | `vollziehung`, `zustaendigkeitVergabe`, `zustaendigesLand`, `kundmachungGesperrt`

namespace AustrianLawLean.BVG.Vergabe

open AustrianLawLean.BVG.Kompetenz (Gebietskoerperschaft)
open AustrianLawLean.Grundlagen (Bundesland)

/-- Gesetzgebung und Vollziehung einer Angelegenheit. -/
structure Zustaendigkeit where
  /-- Wer die Gesetzgebung hat. -/
  gesetzgebung : Gebietskoerperschaft
  /-- Wer vollzieht. -/
  vollziehung : Gebietskoerperschaft
  deriving DecidableEq, Repr

/-- Der Auftraggeber einer Vergabe, nach den Gruppen des Art 14b Abs 2. -/
inductive Auftraggeber where
  /-- Der Bund selbst (Z 1 lit a). -/
  | bund
  /-- Stiftungen, Fonds und Anstalten im Sinn des Art 126b Abs 1 (Z 1 lit b). -/
  | stiftungDesBundes
  /-- Unternehmungen im Sinn des Art 126b Abs 2, mit der finanziellen Beteiligung oder dem Einfluss des Bundes und der Länder (Z 1 lit c und
      Z 2 lit c). -/
  | unternehmen (anteilBund anteilLaender : Nat)
  /-- Bundesgesetzlich eingerichtete Selbstverwaltungskörperschaften (Z 1 lit d). -/
  | selbstverwaltungDesBundes
  /-- Das Land, die Gemeinden und die Gemeindeverbände (Z 2 lit a). -/
  | landGemeindeGemeindeverband
  /-- Stiftungen, Fonds und Anstalten im Sinn des Art 127 Abs 1 und des Art 127a Abs 1 und 8 (Z 2 lit b). -/
  | stiftungDesLandes
  /-- Eine Stiftung, ein Fonds oder eine Anstalt einer Gemeinde, gleich wie viele Einwohner die Gemeinde hat (Z 2 lit b und Schlussteil Satz 1). -/
  | stiftungEinerGemeinde (einwohner : Nat)
  /-- Unternehmungen im Sinn des Art 127 Abs 3 und des Art 127a Abs 3 und 8 (Z 2 lit c). -/
  | unternehmenDesLandes
  /-- Eine Unternehmung einer Gemeinde, gleich wie viele Einwohner die Gemeinde hat (Z 2 lit c und Schlussteil Satz 1). -/
  | unternehmenEinerGemeinde (einwohner : Nat)
  /-- Landesgesetzlich eingerichtete Selbstverwaltungskörperschaften (Z 2 lit d). -/
  | selbstverwaltungDesLandes
  /-- Ein sonstiger Rechtsträger (Z 1 lit e und g, Z 2 lit e): Finanzierungsanteile des Bundes und der Länder, Aufsicht des Bundes oder des
      Landes hinsichtlich der Leitung, Zahl der vom Bund und von den Ländern ernannten Mitglieder der Organe. -/
  | sonstiger (finanzBund finanzLaender : Nat) (aufsichtBund aufsichtLand : Bool) (ernanntBund ernanntLaender : Nat)
  /-- Gemeinsame Vergabe durch den Bund und die Länder oder durch mehrere Länder, mit den Anteilen am geschätzten Gesamtauftragswert
      (Z 1 lit f und Z 2 lit f). `anteilLaender` ist die Summe der Anteile der Länder (so der Text der Z 1 lit f). -/
  | gemeinsam (anteilBund anteilLaender : Nat)
  deriving DecidableEq, Repr

/-- Art 14b Abs 2: Wer die Vergabe vollzieht. Die Gruppen sind in der Reihenfolge des Textes geprüft: Beim sonstigen Rechtsträger geht die
    Finanzierung (Bund mit mindestens gleichem Anteil: Bund; sonst Land) vor der Aufsicht (Bund vor Land) und diese vor den Mitgliedern
    der Organe (Bund bei mindestens gleich vielen); wo nichts davon zutrifft, ist die Vergabe Bundessache (Z 1 lit g). Eine Beteiligung
    des Bundes bei Unternehmungen und gemeinsamen Vergaben verlangt einen Anteil über null und mindestens gleich viel wie die Länder
    (Z 1 lit c und f). Die Zurechnung (Schlussteil Satz 2): Auftraggeber im Sinn der Z 1 gelten als Bund, im Sinn der Z 2 als das jeweilige Land.
    @key art14b/abs2/satz1, art14b/abs2/z1, art14b/abs2/z2, art14b/abs2/s1/satz1, art14b/abs2/s1/satz2 -/
def vollziehung : Auftraggeber → Gebietskoerperschaft
  | .bund => .bund
  | .stiftungDesBundes => .bund
  | .unternehmen b l => if 0 < b ∧ l ≤ b then .bund else .land
  | .selbstverwaltungDesBundes => .bund
  | .landGemeindeGemeindeverband => .land
  | .stiftungDesLandes => .land
  | .stiftungEinerGemeinde _ => .land
  | .unternehmenDesLandes => .land
  | .unternehmenEinerGemeinde _ => .land
  | .selbstverwaltungDesLandes => .land
  | .sonstiger fb fl ab al eb el =>
      if 0 < fb ∧ fl ≤ fb then .bund
      else if 0 < fl then .land
      else if ab = true then .bund
      else if al = true then .land
      else if 0 < eb ∧ el ≤ eb then .bund
      else if 0 < el then .land
      else .bund
  | .gemeinsam b l => if 0 < b ∧ l ≤ b then .bund else .land

/-- Der Bund selbst und seine Stiftungen sowie Selbstverwaltungskörper vergeben im Bund, das Land, die Gemeinden und ihre Einrichtungen im
    Land. -/
theorem gruppen_a_bis_d :
    vollziehung .bund = .bund ∧ vollziehung .stiftungDesBundes = .bund ∧ vollziehung .selbstverwaltungDesBundes = .bund ∧
    vollziehung .landGemeindeGemeindeverband = .land ∧ vollziehung .stiftungDesLandes = .land ∧
    vollziehung .selbstverwaltungDesLandes = .land ∧ vollziehung .unternehmenDesLandes = .land := by decide

/-- Die Zahl der Einwohner einer Gemeinde ist für die Zuständigkeit gleichgültig (Schlussteil Satz 1). -/
theorem gemeinde_einwohner_egal (e e' : Nat) :
    vollziehung (.stiftungEinerGemeinde e) = vollziehung (.stiftungEinerGemeinde e') ∧
    vollziehung (.unternehmenEinerGemeinde e) = vollziehung (.unternehmenEinerGemeinde e') ∧
    vollziehung (.stiftungEinerGemeinde e) = .land ∧ vollziehung (.unternehmenEinerGemeinde e) = .land := ⟨rfl, rfl, rfl, rfl⟩

/-- Unternehmung (Z 1 lit c): Der Bund vollzieht, wenn sein Anteil mindestens so groß ist wie der der Länder (und über null); beide Seiten der
    Grenze, auch bei Null. -/
theorem unternehmen_grenzen :
    vollziehung (.unternehmen 50 50) = .bund ∧ vollziehung (.unternehmen 49 50) = .land ∧
    vollziehung (.unternehmen 51 50) = .bund ∧ vollziehung (.unternehmen 0 0) = .land ∧
    vollziehung (.unternehmen 0 10) = .land ∧ vollziehung (.unternehmen 10 0) = .bund := by decide

/-- Gemeinsame Vergabe (Z 1 lit f): Bundesanteil mindestens gleich groß wie die Summe der Länderanteile; mehrere Länder allein: Land. -/
theorem gemeinsam_grenzen :
    vollziehung (.gemeinsam 50 50) = .bund ∧ vollziehung (.gemeinsam 49 51) = .land ∧
    vollziehung (.gemeinsam 0 100) = .land ∧ vollziehung (.gemeinsam 0 0) = .land := by decide

/-- Sonstiger Rechtsträger, Finanzierung: Der Bund mit mindestens gleichem Anteil vollzieht, mit kleinerem Anteil das Land (auch gegen eine
    Aufsicht des Bundes und eine Mehrheit der vom Bund ernannten Mitglieder). -/
theorem sonstiger_finanzierung :
    vollziehung (.sonstiger 10 10 false true 0 5) = .bund ∧
    vollziehung (.sonstiger 9 10 true false 5 0) = .land ∧
    vollziehung (.sonstiger 0 10 true false 5 0) = .land ∧
    vollziehung (.sonstiger 10 0 false true 0 5) = .bund := by decide

/-- Sonstiger Rechtsträger ohne Finanzierung: Aufsicht (Bund geht vor Land), dann die ernannten Mitglieder (Bund bei mindestens gleich vielen). -/
theorem sonstiger_aufsicht_und_mitglieder :
    vollziehung (.sonstiger 0 0 true true 0 5) = .bund ∧
    vollziehung (.sonstiger 0 0 false true 5 0) = .land ∧
    vollziehung (.sonstiger 0 0 false false 3 3) = .bund ∧
    vollziehung (.sonstiger 0 0 false false 2 3) = .land ∧
    vollziehung (.sonstiger 0 0 false false 0 3) = .land := by decide

/-- Wo keines der Merkmale zutrifft, ist die Vergabe Bundessache (Z 1 lit g, Auffangtatbestand). -/
theorem sonstiger_ohne_merkmal_bund : vollziehung (.sonstiger 0 0 false false 0 0) = .bund := by decide

/-- Art 14b Abs 1 und 3: Gesetzgebung in den Angelegenheiten des öffentlichen Auftragswesens ist Bundessache, soweit nicht die Nachprüfung
    bei Landesauftraggebern betroffen ist (Abs 3). Die Vollziehung der Vergabe richtet sich nach dem Auftraggeber (Abs 2).
    @key art14b/abs1 -/
def zustaendigkeitVergabe (a : Auftraggeber) : Zustaendigkeit := ⟨.bund, vollziehung a⟩

/-- Art 14b Abs 3: Die Nachprüfung im Rahmen der Vergabe durch Auftraggeber im Sinn des Abs 2 Z 2 ist Landessache in Gesetzgebung und
    Vollziehung; bei Auftraggebern der Z 1 bleibt es bei Abs 1 und 2 (Bund in beidem).
    @key art14b/abs3 -/
def zustaendigkeitNachpruefung (a : Auftraggeber) : Zustaendigkeit :=
  match vollziehung a with
  | .land => ⟨.land, .land⟩
  | .bund => ⟨.bund, .bund⟩

/-- Bei Landesauftraggebern hat das Land die Gesetzgebung über die Nachprüfung, der Bund die über die Vergabe (Beispiel). -/
theorem nachpruefung_landessache :
    zustaendigkeitNachpruefung .landGemeindeGemeindeverband = ⟨.land, .land⟩ ∧
    zustaendigkeitVergabe .landGemeindeGemeindeverband = ⟨.bund, .land⟩ ∧
    zustaendigkeitNachpruefung .bund = ⟨.bund, .bund⟩ ∧ zustaendigkeitVergabe .bund = ⟨.bund, .bund⟩ := by decide

/-- Die Gesetzgebung über die Vergabe liegt immer beim Bund, die Nachprüfung folgt der Vollziehung. -/
theorem gesetzgebung_vergabe_bund (a : Auftraggeber) :
    (zustaendigkeitVergabe a).gesetzgebung = .bund ∧
    (zustaendigkeitNachpruefung a).gesetzgebung = (zustaendigkeitNachpruefung a).vollziehung := by
  unfold zustaendigkeitVergabe zustaendigkeitNachpruefung
  refine ⟨rfl, ?_⟩
  cases vollziehung a <;> rfl

/-- Die Länder, auf die die vier Merkmale des Schlussteils Satz 3 jeweils weisen (leer oder mehrere: das Merkmal bestimmt kein Land). -/
structure Merkmale where
  /-- Das Land des Überwiegens des Merkmals, das nach der entsprechenden Litera der Z 1 für die Abgrenzung maßgebend ist oder wäre. -/
  ueberwiegen : List Bundesland
  /-- Das Land des Sitzes des Auftraggebers. -/
  sitzDesAuftraggebers : List Bundesland
  /-- Das Land des Schwerpunktes der Unternehmenstätigkeit des Auftraggebers. -/
  schwerpunkt : List Bundesland
  /-- Das Land des Sitzes (Hauptwohnsitzes) der vergebenden Stelle. -/
  sitzDerVergebendenStelle : List Bundesland
  deriving DecidableEq, Repr

/-- Das erste Merkmal, das genau ein Land bestimmt. -/
def ersteEindeutige : List (List Bundesland) → Option Bundesland
  | [] => none
  | [l] :: _ => some l
  | _ :: rest => ersteEindeutige rest

/-- Art 14b Abs 2 Schlussteil Satz 3: Sind mehrere Länder beteiligt, entscheidet das Überwiegen des Merkmals, dann der Sitz des Auftraggebers, dann
    der Schwerpunkt der Unternehmenstätigkeit, dann der Sitz der vergebenden Stelle; bestimmt auch das kein Land, das Land, das bei Einleitung des
    Vergabeverfahrens zum Vorsitz im Bundesrat berufen ist oder zuletzt war.
    @key art14b/abs2/s1/satz3 -/
def zustaendigesLand (m : Merkmale) (vorsitzImBundesrat : Bundesland) : Bundesland :=
  (ersteEindeutige [m.ueberwiegen, m.sitzDesAuftraggebers, m.schwerpunkt, m.sitzDerVergebendenStelle]).getD vorsitzImBundesrat

/-- Die Stufen gehen in der Reihenfolge des Textes: Das Überwiegen schlägt den Sitz, der Sitz den Schwerpunkt, der Schwerpunkt die
    vergebende Stelle, und erst ohne alles entscheidet der Vorsitz im Bundesrat. -/
theorem stufen_der_reihe_nach :
    zustaendigesLand ⟨[.wien], [.tirol], [.salzburg], [.kaernten]⟩ .burgenland = .wien ∧
    zustaendigesLand ⟨[.wien, .tirol], [.tirol], [.salzburg], [.kaernten]⟩ .burgenland = .tirol ∧
    zustaendigesLand ⟨[], [.tirol, .wien], [.salzburg], [.kaernten]⟩ .burgenland = .salzburg ∧
    zustaendigesLand ⟨[], [], [.salzburg, .wien], [.kaernten]⟩ .burgenland = .kaernten ∧
    zustaendigesLand ⟨[], [.wien, .tirol], [], [.kaernten, .wien]⟩ .burgenland = .burgenland := by decide

/-- Art 14b Abs 4 Satz 2: Bundesgesetze nach Abs 1, die Angelegenheiten regeln, die in Vollziehung Landessache sind, dürfen nur mit Zustimmung
    der Länder kundgemacht werden. `betroffen` sind die Auftraggeber, auf die das Gesetz wirkt. Der Satz nennt eine notwendige Bedingung: `true`:
    die Kundmachung ist gesperrt (Landesvollziehung betroffen, Zustimmung fehlt); `false`: der Satz sperrt nicht, sagt aber nicht, dass die
    Kundmachung sonst zulässig ist.
    @key art14b/abs4/satz2 -/
def kundmachungGesperrt (betroffen : List Auftraggeber) (zustimmungDerLaender : Bool) : Bool :=
  (betroffen.any (fun a => decide (vollziehung a = .land))) && !zustimmungDerLaender

/-- Ein Gesetz nur über Bundesauftraggeber braucht keine Zustimmung; sobald es einen Landesauftraggeber erfasst, sperrt der Satz ohne Zustimmung
    (beide Seiten). -/
theorem kundmachung_faelle :
    kundmachungGesperrt [.bund, .stiftungDesBundes] false = false ∧
    kundmachungGesperrt [.bund, .landGemeindeGemeindeverband] false = true ∧
    kundmachungGesperrt [.bund, .landGemeindeGemeindeverband] true = false ∧
    kundmachungGesperrt [] false = false := by decide

/-- Art 14b Abs 5 Satz 1: Die Durchführungsverordnungen zu den Bundesgesetzen nach Abs 1 erlässt der Bund, soweit in diesen Gesetzen nicht anderes
    bestimmt ist (`anders`).
    @key art14b/abs5/satz1 -/
def durchfuehrungsverordnung (anders : Option Gebietskoerperschaft) : Gebietskoerperschaft := anders.getD .bund

/-- Ohne andere Bestimmung erlässt der Bund; eine andere Bestimmung des Gesetzes geht vor. -/
theorem verordnung_bund_oder_anders :
    durchfuehrungsverordnung none = .bund ∧ durchfuehrungsverordnung (some .land) = .land := ⟨rfl, rfl⟩

/-- Grenzen bei der kleinsten Beteiligung (eins): Ein Anteil von eins genügt für die Beteiligung des Bundes, bei der Unternehmung, der gemeinsamen
    Vergabe und beim sonstigen Rechtsträger (Finanzierung und ernannte Mitglieder). -/
theorem kleinste_beteiligung :
    vollziehung (.unternehmen 1 1) = .bund ∧ vollziehung (.unternehmen 1 2) = .land ∧
    vollziehung (.gemeinsam 1 1) = .bund ∧ vollziehung (.gemeinsam 1 2) = .land ∧
    vollziehung (.sonstiger 1 1 false true 0 0) = .bund ∧ vollziehung (.sonstiger 0 1 true false 0 0) = .land ∧
    vollziehung (.sonstiger 0 0 false true 1 1) = .land ∧ vollziehung (.sonstiger 0 0 false false 1 1) = .bund ∧
    vollziehung (.sonstiger 0 0 false false 0 1) = .land := by decide

end AustrianLawLean.BVG.Vergabe
