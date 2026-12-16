import AustrianLawLean.Grundlagen.Wertung

/-!
# Bausparkassengesetz: Zinsänderungsklausel und Werbung mit dem Zinssatz (§ 7 Abs 3, § 4 Abs 2 und 3 BSpG)

Fassung: RIS, geltende Fassung am 16. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993). § 7 BSpG
(`NOR40020804`, in Kraft seit 1. April 2002), § 4 BSpG (`NOR40239137`, in Kraft seit 11. Dezember 2021).

Zitate:
* **§ 7 Abs 3 BSpG:** „Eine Vertragsbestimmung in einem Bausparvertrag, nach der die Bausparkasse den bei der
  Vertragsschließung bestimmten Einlagenzinssatz ändern kann, ist für einen Verbraucher (§ 1 Abs. 1 Z 2 KSchG,
  BGBl. Nr. 140/1979) nicht verbindlich, es sei denn, dass 1. dieses Recht an eine entsprechende Änderung eines im
  Vertrag angeführten Maßstabes gebunden wird, der sachlich gerechtfertigt ist und dessen Änderungen vom Willen der
  Bausparkasse unabhängig sind, und 2. bei einer entsprechenden Änderung des Maßstabes gemäß Z 1 nicht nur eine
  Herabsetzung, sondern auch eine Erhöhung des Einlagenzinssatzes verpflichtend vorgesehen ist. § 6 Abs. 2 Z 3 KSchG
  ist nicht anzuwenden.“
* **§ 4 Abs 2 BSpG:** „Die Bausparkasse hat auf Verlangen dem Interessenten am Abschluß eines Bausparvertrages ihre
  aktuellen Tarifangebote in übersichtlicher Form und die Allgemeinen Bedingungen für das Bauspargeschäft
  auszuhändigen. Die aktuellen Tarifangebote haben auch die jeweils gültige Effektivverzinsung für Bauspareinlagen,
  allenfalls angegeben an Hand eines repräsentativen Beispiels, zu enthalten. In die Berechnung der
  Effektivverzinsung sind Entgelte, die allenfalls für Dienstleistungen im Zusammenhang mit Bauspareinlagen
  verlangt werden, einzubeziehen.“
* **§ 4 Abs 3 BSpG:** „Jede Werbung über die Bereitschaft zum Abschluß eines Bausparvertrages hat - sofern sie
  Zahlenangaben über den Zinssatz für Bauspareinlagen enthält - die jeweils gültige Effektivverzinsung gemäß Abs. 2,
  allenfalls an Hand eines repräsentativen Beispiels, anzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung und Materialien

Abgefragt am 16. 12. 2026: `ris.py judikatur "BSpG §7"` (Justiz): 0 Treffer. Suchworte `BSpG` (nur RS0119033 zu § 1 Abs 2, siehe `BSpG.Begriffe`),
`Bausparkassengesetz` (Justiz, VwGH, VfGH je 0; BVwG 9, keine Fundstelle zu § 7), `Bausparkasse Einlagenzinssatz`, `Bausparvertrag Zinsänderung` (je 0),
`Bausparvertrag Zinsanpassungsklausel` (nur ein allgemeiner Rechtssatz). Keine gefundene Entscheidung legt § 7 Abs 3 Z 2 BSpG aus.
* **OGH RS0131384** (`ECLI:AT:OGH0002:2017:RS0131384`; 10 Ob 13/17k, 8 Ob 101/16k, 3 Ob 45/25a u. a.): »§ 6 Abs 1 Z 5 KSchG erfasst schon von seinem
  Wortlaut her nur Entgelt, das der Verbraucher dem Unternehmer zu zahlen hat, nicht jedoch erfasst diese Bestimmung Zahlungen des Unternehmers an den
  Verbraucher.« Den Einlagenzins zahlt die Bausparkasse dem Verbraucher; § 6 Abs 1 Z 5 KSchG ist darauf also nicht anwendbar.
* **OGH 3 Ob 45/25a** (23. 7. 2025, Rz 29; Spareinlagen einer Bank, kein Bausparvertrag): Die analoge Anwendung auf »Habenzinsen hat das Berufungsgericht
  mangels planwidriger Lücke zutreffend abgelehnt«. Das Argument aus § 7 Abs 3 BSpG wies der OGH zurück, weil dort »gerade kein einseitiges Zinsänderungsrecht
  der Beklagten vorgesehen ist«; § 7 Abs 3 Z 2 BSpG legte er nicht aus.
* **OGH RS0117365** (5 Ob 266/02g u. a., zu § 6 Abs 1 Z 5 KSchG): »Nach dem Normzweck hat bei Zinsgleitklauseln eine Entgeltsenkung im gleichen Ausmaß und in
  der gleichen zeitlichen Umsetzung wie eine Entgeltsteigerung zu erfolgen, um den Verbraucherschutz zu gewährleisten.« Das betrifft Entgelt des Verbrauchers
  und schützt ihn vor einer fehlenden Senkung; beim Einlagenzins ist die Senkung für ihn nachteilig. Für die strenge Lesart der Z 2 gibt der Rechtssatz
  deshalb nichts her.
* **OGH RS0124365** (1 Ob 188/08s, KSchG § 28): Zinserhöhungsklausel für Bauspardarlehen, nicht Einlagenzinssatz; nicht übernommen.
* **ErläutRV 641 BlgNR XXI. GP**, zu Art VII, § 7 Abs 3 (eingefügt durch BGBl. I Nr. 97/2001): Die Bestimmung stellt »insbesondere im Hinblick auf § 6 KSchG
  die Voraussetzungen dafür klar«, unter denen variable Zinssätze auch für den Ansparbereich vorgesehen werden können. Zur Frage, ob die Herabsetzung
  verpflichtend sein muss, steht dort nichts.

## Spannungen

### Gleiches Ausmaß und gleiche Zeit der Zinsanpassung gelten nach § 6 KSchG nicht für den Einlagenzinssatz
**Art:** Einschränkung

**Wortlaut:** § 7 Abs 3 Z 2 BSpG (`NOR40020804`): „bei einer entsprechenden Änderung des Maßstabes gemäß Z 1 nicht nur eine Herabsetzung, sondern auch eine Erhöhung des
Einlagenzinssatzes verpflichtend vorgesehen ist.“ Ob „entsprechenden“ auch gleiches Ausmaß und gleiche Zeit verlangt, sagt er nicht; das ist eine offene Wortlautfrage.

**Rechtsprechung:** Für Zinsgleitklauseln nach § 6 Abs 1 Z 5 KSchG verlangt OGH RS0117365 eine »Entgeltsenkung im gleichen Ausmaß und in der gleichen zeitlichen Umsetzung
wie eine Entgeltsteigerung«. OGH RS0131384 begrenzt diese Vorschrift aber auf »Entgelt, das der Verbraucher dem Unternehmer zu zahlen hat«; Zahlungen des Unternehmers
an den Verbraucher erfasst sie nicht.

**Modell:** Keine eigene Prüfung von Ausmaß und Zeit. Ein Ergebnis `ja` sagt nichts darüber, ob Erhöhung und Herabsetzung gleich stark und gleich schnell wirken.

## Offene Auslegungsfrage

* **Muss auch die Herabsetzung verpflichtend sein?** (Issue #997) Z 2 verlangt, dass „nicht nur eine Herabsetzung, sondern auch eine Erhöhung des
  Einlagenzinssatzes verpflichtend vorgesehen ist“. „Verpflichtend“ kann sich auf beides beziehen (`Lesart.beideVerpflichtend`), oder der Satz verlangt nur, dass
  zur Herabsetzung eine verpflichtende Erhöhung hinzukommt (`Lesart.erhoehungGenuegt`). Das Modell entscheidet das nicht: `abs3` rechnet die strenge Lesart,
  `abs3Lesarten` beide und ist dazwischen `offen`. Wann sie auseinandergehen, sagt `lesarten_unterscheiden_gdw`.

## Befunde

* **Erhöhung verpflichtend, Herabsetzung nur möglich:** nach der strengen Lesart `nein` (`abs3`), nach der anderen erfüllt, zusammen `offen`
  (`nur_moegliche_herabsetzung_offen`).
* **Ob die Klausel die Herabsetzung verpflichtend vorsieht, kann selbst offen sein** (`herabsetzungVerpflichtend` ist eine `Wertung`). Für ausdrücklich
  angegebene Werte rechnet `abs3` wie vorher mit `Bool` (`abs3_wie_bisher`).
* **Eine nur nach unten wirkende Zinsklausel genügt nie** (`ohne_erhoehung_nein`, Beispiel mit nur verpflichtender Herabsetzung): Ist die
  Erhöhung des Einlagenzinssatzes bei steigendem Maßstab nicht verpflichtend vorgesehen, ist § 7 Abs 3 Z 2 feststehend
  nicht erfüllt, gleichgültig wie die Wertungen zum Maßstab ausfallen.
* **Alle fünf Bedingungen des Modells sind nötig und genügen** (`abs3_ja_gdw`): Die Klausel besteht die Prüfung nach § 7 Abs 3
  genau dann, wenn der Maßstab im Vertrag angeführt ist, sachlich gerechtfertigt und vom Willen der Bausparkasse
  unabhängig ist und Erhöhung und Herabsetzung verpflichtend vorgesehen sind (unter der Lesart, dass auch die
  Herabsetzung verpflichtend vorgesehen sein muss).
* **Offen, wo die Wertung offen ist** (`abs3_offen_wenn`): Sind alle Tatsachen günstig, keine Wertung verneint und eine
  nicht entschieden, bleibt das Ergebnis offen; es wird nie als „verbindlich“ gelesen. Verneint eine Wertung, ist das
  Ergebnis `nein`, auch wenn die andere offen ist (`abs3_nein_bei_verneinung`).
* **Monotonie** (`abs3_monoton`, `abs3_monoton_unabhaengig`, `abs3_monoton_herabsetzung`, `abs3Lesarten_monoton`): Entscheidet man eine
  der drei Wertungen, verfeinert sich das Ergebnis.
* **Werbung** (`werbung_ok_ohne_zahl`, `werbung_ok_mit_effektiv`, `werbung_verstoss`): Wer mit einem Zinssatz wirbt, muss die
  Effektivverzinsung nennen; Werbung ohne Zinszahl löst die Pflicht nicht aus.

## Nicht modelliert

* Die Wirkung für Unternehmer: § 7 Abs 3 BSpG nennt nur Verbraucher. Das Modell trifft für Unternehmer keine Aussage
  (`abs3` ist nur für Verbraucherverträge gemeint; „nicht geregelt“ heißt nicht „zulässig“).
* Alle anderen Gründe der Unwirksamkeit (§ 879 ABGB, § 6 KSchG im Übrigen, Transparenzgebot § 6 Abs 3 KSchG). § 7 Abs 3
  letzter Satz schließt § 6 Abs 2 Z 3 KSchG aus; das Modell wertet das nicht aus.
* Wer Verbraucher ist (§ 1 Abs 1 Z 2 KSchG) und was ein „sachlich gerechtfertigter“ Maßstab ist: beides ist Eingabe
  (`sachlichGerechtfertigt` ist eine `Wertung`; der Verbraucherbegriff steht vor der Prüfung).
* § 4 Abs 1 (Inhalt der Allgemeinen Bedingungen) und § 4 Abs 2 Satz 1 (Aushändigung der Tarifangebote auf Verlangen);
  § 4 Abs 2 dient nur als Bezug für die „Effektivverzinsung gemäß Abs. 2“ in Abs 3.
* Die Berechnung der Effektivverzinsung und die Form des „repräsentativen Beispiels“; Rechtsfolge eines Verstoßes gegen
  § 4 Abs 2 und 3 (Sanktion, Wettbewerbsrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 3, § 4 Abs 2 und 3 BSpG | `abs3_ja_gdw`, `ohne_erhoehung_nein`, `lesarten_unterscheiden_gdw`

namespace AustrianLawLean.BSpG.Zinsen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Zinsänderungsklausel in einem Bausparvertrag mit einem Verbraucher (§ 7 Abs 3 BSpG). Die Tatsachen sind Pflichtfelder;
    die drei Wertungen haben die Voreinstellung `offen`. -/
structure Klausel where
  /-- Z 1: Das Änderungsrecht ist an die Änderung eines im Vertrag angeführten Maßstabes gebunden. -/
  massstabImVertrag : Bool
  /-- Z 1: Der Maßstab ist sachlich gerechtfertigt (unbestimmter Rechtsbegriff). -/
  sachlichGerechtfertigt : Wertung := .offen
  /-- Z 1: Änderungen des Maßstabes sind vom Willen der Bausparkasse unabhängig (Wertung, etwa bei einem
      Maßstab, den die Bausparkasse mitbestimmt). -/
  unabhaengigVomWillen : Wertung := .offen
  /-- Z 2: Bei entsprechender Änderung des Maßstabes ist eine Erhöhung des Einlagenzinssatzes verpflichtend vorgesehen. -/
  erhoehungVerpflichtend : Bool
  /-- Z 2 (Lesart, siehe `abs3`): Auch die Herabsetzung ist verpflichtend vorgesehen (`ja`), nur möglich (`nein`), oder die Klausel
      lässt das nicht eindeutig erkennen (`offen`). -/
  herabsetzungVerpflichtend : Wertung := .offen

/-- **§ 7 Abs 3 BSpG (nur Verbraucherverträge):** Ergebnis der Prüfung der Ausnahme „es sei denn …“. `ja`: die Klausel
    erfüllt die Voraussetzungen Z 1 und Z 2 und ist insoweit nicht nach Abs 3 unverbindlich; `nein`: sie ist nach Abs 3
    für den Verbraucher nicht verbindlich; `offen`: eine Wertung ist nicht entschieden.

    **Lesart:** Z 2 „nicht nur eine Herabsetzung, sondern auch eine Erhöhung … verpflichtend vorgesehen ist“ wird so
    gelesen, dass die Herabsetzung ebenso verpflichtend sein muss wie die Erhöhung. Der Wortlaut sagt es nicht ausdrücklich;
    die andere Lesart rechnet `abs3Lesart .erhoehungGenuegt`, beide zusammen `abs3Lesarten`. -/
def abs3 (k : Klausel) : Wertung :=
  Wertung.und (Wertung.ofBool k.massstabImVertrag)
    (Wertung.und k.sachlichGerechtfertigt
      (Wertung.und k.unabhaengigVomWillen
        (Wertung.und (Wertung.ofBool k.erhoehungVerpflichtend) k.herabsetzungVerpflichtend)))

/-- **Unverändert für angegebene Werte:** Steht fest, ob die Herabsetzung verpflichtend ist, rechnet `abs3` wie die frühere Fassung mit einem
    `Bool`-Feld (rechte Seite: deren Formel). -/
theorem abs3_wie_bisher (m : Bool) (s u : Wertung) (e h : Bool) :
    abs3 ⟨m, s, u, e, Wertung.ofBool h⟩ =
      Wertung.und (Wertung.ofBool m) (Wertung.und s (Wertung.und u (Wertung.ofBool (e && h)))) := by
  cases m <;> cases s <;> cases u <;> cases e <;> cases h <;> rfl

/-- **Monotonie in der zweiten Wertung:** Entscheidet man `unabhaengigVomWillen`, verfeinert sich das Ergebnis. -/
theorem abs3_monoton_unabhaengig (m : Bool) (s u u' : Wertung) (e : Bool) (h : Wertung) (hu : Wertung.Verfeinert u u') :
    Wertung.Verfeinert (abs3 ⟨m, s, u, e, h⟩) (abs3 ⟨m, s, u', e, h⟩) := by
  unfold Wertung.Verfeinert at hu
  cases s <;> cases u <;> cases u' <;> cases m <;> cases e <;> cases h <;>
    simp_all [abs3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-- Kurzform für Beispiele: eine Klausel aus den fünf Feldern in der Reihenfolge der Struktur (Maßstab im Vertrag, sachlich
    gerechtfertigt, vom Willen unabhängig, Erhöhung verpflichtend, Herabsetzung verpflichtend); ohne Voreinstellungen. -/
def muster (m : Bool) (s u : Wertung) (e : Bool) (h : Wertung) : Klausel := ⟨m, s, u, e, h⟩

/-- **Feststehend schlägt offen:** Ist die Erhöhung nicht verpflichtend vorgesehen (Z 2), ist die Klausel nach Abs 3
    unverbindlich, gleichgültig wie die Wertungen zu Z 1 ausfallen. -/
theorem ohne_erhoehung_nein (k : Klausel) (h : k.erhoehungVerpflichtend = false) : abs3 k = .nein := by
  obtain ⟨a, b, c, d, e⟩ := k
  cases a <;> cases b <;> cases c <;> cases e <;> simp_all [abs3, Wertung.und, Wertung.ofBool]

/-- Fehlt der Maßstab im Vertrag (Z 1), ist die Klausel ebenfalls feststehend nicht verbindlich. -/
theorem ohne_massstab_nein (k : Klausel) (h : k.massstabImVertrag = false) : abs3 k = .nein := by
  obtain ⟨a, b, c, d, e⟩ := k
  cases b <;> cases c <;> cases d <;> cases e <;> simp_all [abs3, Wertung.und, Wertung.ofBool]

/-- **Satz:** Die Voraussetzungen von § 7 Abs 3 sind erfüllt (`ja`) genau dann, wenn alle fünf Bedingungen des Modells erfüllt sind (Z 1: Maßstab im Vertrag, sachlich gerechtfertigt, vom Willen unabhängig; Z 2: Erhöhung und, nach der Lesart, Herabsetzung verpflichtend). -/
theorem abs3_ja_gdw (k : Klausel) :
    abs3 k = .ja ↔ (k.massstabImVertrag = true ∧ k.sachlichGerechtfertigt = .ja ∧ k.unabhaengigVomWillen = .ja ∧
      k.erhoehungVerpflichtend = true ∧ k.herabsetzungVerpflichtend = .ja) := by
  obtain ⟨a, b, c, d, e⟩ := k
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [abs3, Wertung.und, Wertung.ofBool]

/-- Sind alle Tatsachen günstig, verneint keine Wertung und ist mindestens eine nicht entschieden, bleibt das Ergebnis offen und
    wird nie wie „verbindlich“ gelesen. -/
theorem abs3_offen_wenn (s u : Wertung) (hs : s ≠ .nein) (hu : u ≠ .nein) (ho : s = .offen ∨ u = .offen) :
    abs3 (muster true s u true .ja) = .offen := by
  cases s <;> cases u <;> simp_all [abs3, muster, Wertung.und, Wertung.ofBool]

/-- Beispiel zu `abs3_offen_wenn`: Der Maßstab ist sachlich gerechtfertigt, seine Unabhängigkeit ist offen. -/
example : abs3 (muster true .ja .offen true .ja) = .offen := by decide

/-- Verneint eine Wertung, ist das Ergebnis `nein`, auch wenn die andere offen ist (feststehend schlägt offen). -/
theorem abs3_nein_bei_verneinung (m e : Bool) (h s u : Wertung) (hn : s = .nein ∨ u = .nein) :
    abs3 (muster m s u e h) = .nein := by
  cases m <;> cases e <;> cases h <;> cases s <;> cases u <;> simp_all [abs3, muster, Wertung.und, Wertung.ofBool]

/-- Beispiel zu `abs3_nein_bei_verneinung`: Der Maßstab ist nicht sachlich gerechtfertigt, seine Unabhängigkeit ist offen. -/
example : abs3 (muster true .nein .offen true .ja) = .nein := by decide

/-- **Monotonie in der ersten Wertung:** Entscheidet man `sachlichGerechtfertigt`, verfeinert sich das Ergebnis. -/
theorem abs3_monoton (m : Bool) (s s' u : Wertung) (e : Bool) (h : Wertung) (hs : Wertung.Verfeinert s s') :
    Wertung.Verfeinert (abs3 ⟨m, s, u, e, h⟩) (abs3 ⟨m, s', u, e, h⟩) := by
  unfold Wertung.Verfeinert at hs
  cases s <;> cases s' <;> cases m <;> cases u <;> cases e <;> cases h <;>
    simp_all [abs3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-- Nicht-Leerheit, Ausgang `ja`: Eine Klausel mit vertraglichem Maßstab, der sachlich gerechtfertigt und vom Willen der
    Bausparkasse unabhängig ist, und mit Erhöhung und Herabsetzung. -/
example : abs3 (muster true .ja .ja true .ja) = .ja := by decide

/-- Nicht-Leerheit, Ausgang `nein`: Nur Herabsetzung. -/
example : abs3 (muster true .ja .ja false .ja) = .nein := by decide

/-- Lesart, siehe `abs3`: Ist die Erhöhung verpflichtend, die Herabsetzung aber nur möglich, ergibt das Modell `nein`. Das beruht auf der
    strengen Lesart der Z 2; der Wortlaut sagt es nicht ausdrücklich. -/
example : abs3 (muster true .ja .ja true .nein) = .nein := by decide

/-- Nicht-Leerheit, Ausgang `nein` bei einer Wertung: Der Maßstab ist von der Bausparkasse abhängig. -/
example : abs3 (muster true .ja .nein true .ja) = .nein := by decide

/-- Eine Klausel, die gar nichts angibt (alle Wertungen unentschieden, keine Tatsache günstig), ist `nein`, nicht `offen`. -/
example : abs3 (muster false .offen .offen false .nein) = .nein := by decide

/-- Ist nur offen, ob die Herabsetzung verpflichtend ist, bleibt das Ergebnis offen; das ist auch die Voreinstellung des Feldes. -/
example : abs3 (muster true .ja .ja true .offen) = .offen ∧
    abs3 { massstabImVertrag := true, sachlichGerechtfertigt := .ja, unabhaengigVomWillen := .ja, erhoehungVerpflichtend := true } = .offen := by
  decide

/-- **Monotonie in der dritten Wertung:** Entscheidet man `herabsetzungVerpflichtend`, verfeinert sich das Ergebnis. -/
theorem abs3_monoton_herabsetzung (m : Bool) (s u : Wertung) (e : Bool) (h h' : Wertung) (hh : Wertung.Verfeinert h h') :
    Wertung.Verfeinert (abs3 ⟨m, s, u, e, h⟩) (abs3 ⟨m, s, u, e, h'⟩) := by
  unfold Wertung.Verfeinert at hh
  cases h <;> cases h' <;> cases m <;> cases s <;> cases u <;> cases e <;>
    simp_all [abs3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-! ### Zwei Lesarten der Z 2 (Issue #997) -/

/-- Was § 7 Abs 3 Z 2 BSpG verlangt. Keine Lesart ist durch eine gefundene Quelle belegt. -/
inductive Lesart where
  /-- Erhöhung und Herabsetzung müssen verpflichtend vorgesehen sein (so `abs3`). -/
  | beideVerpflichtend
  /-- Es genügt, dass die Erhöhung verpflichtend vorgesehen ist; die Herabsetzung darf bloß möglich sein. -/
  | erhoehungGenuegt
  deriving DecidableEq, Repr

/-- § 7 Abs 3 BSpG unter einer gewählten Lesart der Z 2. -/
def abs3Lesart : Lesart → Klausel → Wertung
  | .beideVerpflichtend, k => abs3 k
  | .erhoehungGenuegt, k => abs3 { k with herabsetzungVerpflichtend := .ja }

/-- **§ 7 Abs 3 BSpG, ohne sich auf eine Lesart der Z 2 festzulegen:** das gemeinsame Ergebnis beider Lesarten, sonst `offen`. -/
def abs3Lesarten (k : Klausel) : Wertung :=
  if abs3Lesart .beideVerpflichtend k = abs3Lesart .erhoehungGenuegt k then abs3Lesart .beideVerpflichtend k else .offen

/-- **Wann die Lesarten auseinandergehen:** genau dann, wenn Maßstab und verpflichtende Erhöhung im Vertrag stehen, keine Wertung zu Z 1 verneint
    ist und die Herabsetzung entweder nur möglich ist oder als einziges Merkmal offen bleibt. -/
theorem lesarten_unterscheiden_gdw (k : Klausel) :
    abs3Lesart .beideVerpflichtend k ≠ abs3Lesart .erhoehungGenuegt k ↔
      (k.massstabImVertrag = true ∧ k.erhoehungVerpflichtend = true ∧
        k.sachlichGerechtfertigt ≠ .nein ∧ k.unabhaengigVomWillen ≠ .nein ∧
        (k.herabsetzungVerpflichtend = .nein ∨
          (k.herabsetzungVerpflichtend = .offen ∧ k.sachlichGerechtfertigt = .ja ∧ k.unabhaengigVomWillen = .ja))) := by
  obtain ⟨a, b, c, d, e⟩ := k
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

/-- **Die Frage aus Issue #997:** Ist die Erhöhung verpflichtend, die Herabsetzung nur möglich und nichts zu Z 1 verneint, ist das Ergebnis offen. -/
theorem nur_moegliche_herabsetzung_offen (s u : Wertung) (hs : s ≠ .nein) (hu : u ≠ .nein) :
    abs3Lesarten (muster true s u true .nein) = .offen := by
  cases s <;> cases u <;> simp_all <;> decide

/-- Beispiel: Beide Lesarten einzeln und zusammen, bei nur möglicher Herabsetzung. -/
example : abs3Lesart .beideVerpflichtend (muster true .ja .ja true .nein) = .nein ∧
    abs3Lesart .erhoehungGenuegt (muster true .ja .ja true .nein) = .ja ∧
    abs3Lesarten (muster true .ja .ja true .nein) = .offen := by decide

/-- Sind beide Richtungen verpflichtend, ist die Lesart ohne Bedeutung: `abs3Lesarten` gibt das Ergebnis von `abs3`. -/
theorem abs3Lesarten_beide_verpflichtend (m : Bool) (s u : Wertung) (e : Bool) :
    abs3Lesarten (muster m s u e .ja) = abs3 (muster m s u e .ja) := by
  cases m <;> cases s <;> cases u <;> cases e <;> decide

/-- **Feststehend schlägt offen, auch über beide Lesarten:** ohne verpflichtende Erhöhung stets `nein`. -/
theorem abs3Lesarten_ohne_erhoehung (m : Bool) (s u h : Wertung) : abs3Lesarten (muster m s u false h) = .nein := by
  cases m <;> cases s <;> cases u <;> cases h <;> decide

/-- **Monotonie über beide Lesarten:** Entscheidet man Wertungen, verfeinert sich das Ergebnis. -/
theorem abs3Lesarten_monoton (m e : Bool) (s s' u u' h h' : Wertung) (hs : Wertung.Verfeinert s s') (hu : Wertung.Verfeinert u u')
    (hh : Wertung.Verfeinert h h') :
    Wertung.Verfeinert (abs3Lesarten (muster m s u e h)) (abs3Lesarten (muster m s' u' e h')) := by
  cases m <;> cases e <;> cases s <;> cases s' <;> first
    | (exfalso; revert hs; unfold Wertung.Verfeinert; decide)
    | (cases u <;> cases u' <;> first
        | (exfalso; revert hu; unfold Wertung.Verfeinert; decide)
        | (cases h <;> cases h' <;> first
            | (exfalso; revert hh; unfold Wertung.Verfeinert; decide)
            | (unfold Wertung.Verfeinert; decide)))

/-! ## § 4 Abs 3: Werbung mit dem Zinssatz -/

/-- **§ 4 Abs 3 BSpG:** Hat die Werbung für einen Bausparvertrag Zahlenangaben über den Zinssatz für Bauspareinlagen
    (`nenntZinssatz`), muss sie die Effektivverzinsung angeben (`nenntEffektivverzinsung`). Ohne Zinszahl besteht keine
    Pflicht. `true`: die Pflicht ist erfüllt oder nicht ausgelöst. -/
def werbungErfuelltPflicht (nenntZinssatz nenntEffektivverzinsung : Bool) : Bool :=
  !nenntZinssatz || nenntEffektivverzinsung

/-- Werbung ohne Zahlenangabe zum Zinssatz löst die Pflicht nicht aus (Auswertung der Definition `werbungErfuelltPflicht`). -/
theorem werbung_ok_ohne_zahl (e : Bool) : werbungErfuelltPflicht false e = true := rfl

/-- Mit Zinszahl und Effektivverzinsung ist die Pflicht erfüllt (Auswertung der Definition). -/
theorem werbung_ok_mit_effektiv : werbungErfuelltPflicht true true = true := rfl

/-- Mit Zinszahl, aber ohne Effektivverzinsung liegt ein Verstoß gegen § 4 Abs 3 vor (Auswertung der Definition). -/
theorem werbung_verstoss : werbungErfuelltPflicht true false = false := rfl

end AustrianLawLean.BSpG.Zinsen
