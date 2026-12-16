import AustrianLawLean.Grundlagen.Wertung

/-!
# Auslegung von Verträgen und Zweifelsregel (§§ 914, 915 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 914 (`NOR12018638`), § 915 (`NOR12018639`). Die allgemeine Auslegung und Lückenfüllung nach §§ 6, 7 ABGB steht in `ABGB.Auslegung`, die Auslegung von Willenserklärungen und die Unklarheitenregel für Klauseln im Zusammenhang mit § 869 in `ABGB.Willenserklaerung`; dieses Modul bildet nur die beiden Vorschriften ab.

Zitate:
* **§ 914 ABGB** (Überschrift „Auslegungsregeln bey Verträgen“): „Bei Auslegung von Verträgen ist nicht an dem buchstäblichen Sinne des Ausdrucks zu haften, sondern die Absicht der Parteien zu erforschen und der Vertrag so zu verstehen, wie es der Übung des redlichen Verkehrs entspricht.“
* **§ 915 ABGB:** „Bey einseitig verbindlichen Verträgen wird im Zweifel angenommen, daß sich der Verpflichtete eher die geringere als die schwerere Last auflegen wollte; bey zweyseitig verbindlichen wird eine undeutliche Aeußerung zum Nachtheile desjenigen erkläret, der sich derselben bedienet hat (§. 869).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz: `ris.py judikatur "ABGB §914"` (715 Treffer, die ersten zehn mit Text gelesen), `"ABGB §915"` (85 Treffer, die ersten zehn gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 914, OGH RS0014005** (`ECLI:AT:OGH0002:1979:RS0014005`, 41 Entscheidungen, zuletzt 2026): »Der objektive Erklärungswert verliert seine Bedeutung, wenn sich die Parteien in der Sache einig sind. Es gilt dann ihr übereinstimmender Wille, gleichgültig, ob die Ausdrucksmittel diesen Willen nach objektiven Kriterien zutreffend wiedergeben.« **RS0017741** (`ECLI:AT:OGH0002:1980:RS0017741`, 33 Entscheidungen, zuletzt 2026): Ist ein übereinstimmender Parteiwille über Vertragsgegenstand und Vertragsinhalt feststellbar, komme es nicht darauf an, ob die Willensübereinstimmung einen hinreichend deutlichen Niederschlag in der Vertragsurkunde gefunden hat (»natürlicher Konsens«). **RS0017954** (`ECLI:AT:OGH0002:1983:RS0017954`, 32 Entscheidungen, zuletzt 2026): »Der übereinstimmend erklärte Parteiwille entscheidet, was die Streitteile als Gegenstand der Streitbereinigung angenommen haben.«
* **§ 914, OGH RS0017781** (`ECLI:AT:OGH0002:1972:RS0017781`, 62 Entscheidungen, zuletzt 2026): »Der Vertrag ist so zu verstehen, wie es der Übung des redlichen Verkehrs entspricht. Von der Absicht, nicht vom Willen der Parteien spricht § 914 ABGB. Es kommt daher bei Verkehrsgeschäften nicht auf den inneren Willen, sondern auf die Erklärung an, und zwar in dem Sinn, den sie nach der Sachlage notwendigerweise für den Partner haben musste.« **RS0014205** (`ECLI:AT:OGH0002:1961:RS0014205`, 156 Entscheidungen, zuletzt 2026): Die aus einer Erklärung abzuleitenden Rechtsfolgen seien nicht danach zu beurteilen, was der Erklärende sagen wollte oder was der Erklärungsempfänger darunter verstanden hat, »sondern danach, wie die Erklärung bei objektiver Beurteilung der Sachlage zu verstehen war.« Siehe Spannungen.
* **§ 914, OGH RS0017915** (`ECLI:AT:OGH0002:1983:RS0017915`, 158 Entscheidungen, zuletzt 2026): Bei der Auslegung nach den §§ 914 ff sei zunächst vom Wortsinn in seiner gewöhnlichen Bedeutung auszugehen, dabei aber nicht stehen zu bleiben, sondern »der Wille der Parteien, das ist die dem Erklärungsempfänger erkennbare Absicht des Erklärenden zu erforschen. Letztlich ist die Willenserklärung so zu verstehen, wie es der Übung des redlichen Verkehrs entspricht«. **RS0017902** (`ECLI:AT:OGH0002:1974:RS0017902`, 45 Entscheidungen, zuletzt 2026): Bei der Beurteilung der Übung des redlichen Verkehrs komme es »entscheidend auf den Geschäftszweck des Vertrages« an. Das Modell führt die Rangfolge nicht als Schrittfolge, sondern über `massgeblich914`.
* **§ 914, OGH RS0017943** (zuletzt 2026): Die Auslegungsregel des § 914 gelte auch für gerichtliche Vergleiche. **RS0038622**, **RS0013941** (je gelesen): ÖNormen nur bei Vereinbarung, gemischte Verträge. Nicht modelliert.
* **§ 915, OGH RS0109295** (`ECLI:AT:OGH0002:1998:RS0109295`, 35 Entscheidungen, zuletzt 2026): »Die Auslegungsregel des § 915 ABGB ist erst dann für die Auslegung heranzuziehen, wenn die Ermittlung der erklärten Absicht der Parteien (auch unter Einschluss der ergänzenden Verkehrsübung) ohne eindeutiges Ergebnis geblieben ist; man kann (arg: ‚im Zweifel‘) § 915 ABGB insofern als subsidiär bezeichnen.« (innere Anführungszeichen angepasst) Siehe Spannungen.
* **§ 915, OGH RS0008901** (`ECLI:AT:OGH0002:1982:RS0008901`, 280 Entscheidungen, zuletzt 2026): Allgemeine Vertragsbedingungen seien so auszulegen, wie sie sich einem durchschnittlichen Angehörigen aus dem angesprochenen Adressatenkreis erschließen; ihre Klauseln seien, wenn sie nicht auch Gegenstand und Ergebnis von Vertragsverhandlungen waren, »objektiv unter Beschränkung auf den Wortlaut auszulegen«. **RS0017960** (`ECLI:AT:OGH0002:1989:RS0017960`, 117 Entscheidungen, zuletzt 2026): Bei als unklar aufzufassenden allgemeinen Versicherungsbedingungen gingen »Unklarheiten zu Lasten des Versicherers«. **RS0050063**, **RS0123773**, **RS0112106**, **RS0130398**, **RS0008828** (je gelesen): Auslegungsmaßstab bei Versicherungsbedingungen, Rechtsbegriffe, Revisibilität, Kollektivverträge. Nicht modelliert.
* **§ 915, OGH RS0016590** (`ECLI:AT:OGH0002:1994:RS0016590`, 152 Entscheidungen, zuletzt 2026): »Im Rahmen der Verbandsklage hat die Auslegung von Klauseln im ‚kundenfeindlichsten‘ Sinn zu erfolgen und danach ist zu prüfen, ob ein Verstoß gegen ein gesetzliches Verbot oder gegen die guten Sitten vorliegt.« (innere Anführungszeichen angepasst) Siehe Spannungen.

## Spannungen

* § 914 sagt „nicht an dem buchstäblichen Sinne des Ausdrucks zu haften“; RS0017915 beginnt dennoch mit dem Wortsinn in seiner gewöhnlichen Bedeutung und verlangt, dabei nicht stehen zu bleiben. Das Modell führt keine Schrittfolge.
* § 915 zweiter Teil („eine undeutliche Aeußerung“) nennt keinen Zweifel, der erste Teil „im Zweifel“. Siehe den Eintrag unten.
* § 915 nennt den Nachteil dessen, der sich der undeutlichen Äußerung bedient hat; im Verbandsverfahren ist nach RS0016590 im „kundenfeindlichsten“ Sinn auszulegen, also gegen den Kunden, nicht zu seinen Gunsten. Beides betrifft die Auslegung von Klauseln in verschiedenen Verfahren; die gelesenen Rechtssätze verbinden beides nicht. Das Modell trifft dazu keine Aussage.

### § 914: Wirklicher Wille bei Einigkeit, sonst objektiver Erklärungswert
**Art:** Einschränkung

**Wortlaut:** § 914 „Bei Auslegung von Verträgen ist nicht an dem buchstäblichen Sinne des Ausdrucks zu haften, sondern die Absicht der Parteien zu erforschen und der Vertrag so zu verstehen, wie es der Übung des redlichen Verkehrs entspricht.“ (`NOR12018638`)

**Rechtsprechung:** OGH RS0014205: Die Rechtsfolgen einer Erklärung seien nicht danach zu beurteilen, was der Erklärende sagen wollte oder was der Erklärungsempfänger darunter verstanden hat, »sondern danach, wie die Erklärung bei objektiver Beurteilung der Sachlage zu verstehen war.« RS0014005: »Der objektive Erklärungswert verliert seine Bedeutung, wenn sich die Parteien in der Sache einig sind.«

**Modell:** Der Wortlaut spricht von der „Absicht der Parteien“ und vom „redlichen Verkehr“, ohne zu sagen, was bei verschiedenem Verständnis gilt. Das Modell folgt der Rechtsprechung: Einigkeit der Parteien in der Sache: der übereinstimmende Wille; sonst der objektive Erklärungswert (`massgeblich914`). Eine eigene Wortlautlesart führt es nicht, weil der Wortlaut dazu nichts sagt; `wortlautNennt` hält fest, welche Maßstäbe der Wortlaut ausdrücklich nennt (`wortlaut_nennt_massstaebe`); die Rechtsprechung ergänzt, was bei verschiedenem Verständnis gilt.

### § 915: Zweifelsregel auch bei zweiseitig verbindlichen Verträgen nur nachrangig
**Art:** Einschränkung

**Wortlaut:** § 915 „bey zweyseitig verbindlichen wird eine undeutliche Aeußerung zum Nachtheile desjenigen erkläret, der sich derselben bedienet hat“ (`NOR12018639`)

**Rechtsprechung:** OGH RS0109295: »Die Auslegungsregel des § 915 ABGB ist erst dann für die Auslegung heranzuziehen, wenn die Ermittlung der erklärten Absicht der Parteien (auch unter Einschluss der ergänzenden Verkehrsübung) ohne eindeutiges Ergebnis geblieben ist; man kann (arg: ‚im Zweifel‘) § 915 ABGB insofern als subsidiär bezeichnen.« (innere Anführungszeichen angepasst)

**Modell:** Nach dem Wortlaut steht „im Zweifel“ nur beim ersten Teil (einseitig verbindliche Verträge); der zweite Teil nennt keinen Zweifel. Nach der Rechtsprechung ist § 915 insgesamt nachrangig. Beide Lesarten sind als `LesartZweifel` geführt; sie weichen nur bei zweiseitig verbindlichen Verträgen ab, wenn die Auslegung eindeutig ist oder offen ist, ob sie es ist (`lesarten_zweifel_weichen_nur_ab`, `zweifel_beispiele`).

## Befunde

* **§ 914 (Rechtsprechung): Einigkeit der Parteien in der Sache: Es gilt der übereinstimmende Wille (`einigkeit_gilt_wille`); fehlt sie: der objektive Erklärungswert (`ohne_einigkeit_objektiv`); ob Einigkeit besteht, kann offen sein und dann auch das Ergebnis (`einigkeit_offen`); der Wortlaut des § 914 sagt dazu nichts (`wortlaut_nennt_massstaebe`).**
* **§ 915: Bei einseitig verbindlichen Verträgen gilt im Zweifel die geringere Last; bei zweiseitig verbindlichen wird die undeutliche Äußerung zum Nachteil des Verwenders erklärt; in der Lesart der Rechtsprechung nur, wenn die Auslegung nach § 914 ohne eindeutiges Ergebnis bleibt (`einseitig_geringere_last`, `zweiseitig_verwender`, `zweiseitig_nachrangig`); die Lesarten weichen nur bei zweiseitig verbindlichen Verträgen ab (`lesarten_zweifel_weichen_nur_ab`).**

**Annahmen:** (1) Ob die Parteien sich in der Sache einig sind, und ob die Auslegung nach § 914 ohne eindeutiges Ergebnis geblieben ist, sind Wertungen (`ja`, `nein`, `offen`). (2) Die Art des Vertrages (einseitig oder zweiseitig verbindlich) ist Eingabe. (3) Wer ‚sich der Äußerung bedient hat‘, ist nicht modelliert; das Ergebnis lautet `zuLastenDesVerwenders`. (4) `nichtAnwendbar` heißt nur: Die Zweifelsregel greift nicht ein, nicht: Die Auslegung ist entschieden.

## Nicht modelliert

* § 914: Die Ermittlung der Absicht und der Übung des redlichen Verkehrs im Einzelnen (RS0017915, RS0017902), die Auslegung gerichtlicher Vergleiche (RS0017943), ÖNormen (RS0038622), gemischte Verträge (RS0013941); die Auslegung anderer Erklärungen als Verträge (siehe `ABGB.Willenserklaerung`).
* § 915: Der Maßstab bei Allgemeinen Geschäftsbedingungen und Versicherungsbedingungen (RS0008901, RS0017960, RS0050063), der kundenfeindlichste Maßstab im Verbandsverfahren (RS0016590, siehe `KSchG.Klauseln`), die Verweisung auf § 869, Revisibilität (RS0112106).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 914, 915 ABGB, OGH RS0014005, RS0017741, RS0017781 | `einigkeit_gilt_wille`, `ohne_einigkeit_objektiv`, `zweiseitig_nachrangig`, `lesarten_zweifel_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Vertragsauslegung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Maßstab der Auslegung (§ 914 ABGB) -/

/-- Was für die Auslegung eines Vertrages maßgebend ist (nach der Rechtsprechung zu § 914). -/
inductive Massgeblich where
  /-- Der übereinstimmende Wille der Parteien (RS0014005, RS0017741). -/
  | uebereinstimmenderWille
  /-- Der objektive Erklärungswert: der Sinn, den die Erklärung nach der Sachlage für den Partner haben musste (RS0017781, RS0014205). -/
  | objektiverErklaerungswert
  /-- Es hängt an der offenen Wertung, ob die Parteien sich einig sind. -/
  | offen
  deriving DecidableEq, Repr

/-- Was § 914 im Wortlaut nennt. -/
inductive Quelle where
  | buchstaeblicherSinn
  | absichtDerParteien
  | uebungDesRedlichenVerkehrs
  deriving DecidableEq, Repr

/-- Der Wortlaut des § 914 nennt die Absicht der Parteien und die Übung des redlichen Verkehrs als Maßstab, nicht den buchstäblichen Sinn. -/
def wortlautNennt (q : Quelle) : Bool :=
  match q with
  | .buchstaeblicherSinn => false
  | .absichtDerParteien => true
  | .uebungDesRedlichenVerkehrs => true

/-- Rechtsprechungssatz (RS0014005, RS0017741, RS0017781, RS0014205): Sind die Parteien in der Sache einig, gilt ihr übereinstimmender Wille, sonst der objektive Erklärungswert.
    `einig`: Die Parteien sind sich in der Sache einig (Wertung). -/
def massgeblich914 (einig : Wertung) : Massgeblich :=
  match einig with
  | .ja => .uebereinstimmenderWille
  | .nein => .objektiverErklaerungswert
  | .offen => .offen

/-- **Rechtsprechungssatz (RS0014005):** Einigkeit der Parteien: Es gilt ihr übereinstimmender Wille. -/
theorem einigkeit_gilt_wille : massgeblich914 .ja = .uebereinstimmenderWille := by
  decide

/-- **Rechtsprechungssatz (RS0017781, RS0014205):** Ohne Einigkeit gilt der objektive Erklärungswert. -/
theorem ohne_einigkeit_objektiv : massgeblich914 .nein = .objektiverErklaerungswert := by
  decide

/-- **Befund (§ 914):** Ist offen, ob die Parteien sich einig sind, ist auch das Ergebnis offen (es wird weder der Wille noch der Erklärungswert unterstellt). -/
theorem einigkeit_offen : massgeblich914 .offen = .offen := by
  decide

/-- **Befund (§ 914):** Der Wortlaut nennt Absicht und redlichen Verkehr, nicht den buchstäblichen Sinn; was bei verschiedenem Verständnis gilt, sagt er nicht und steht allein
    in `massgeblich914`. -/
theorem wortlaut_nennt_massstaebe :
    wortlautNennt .buchstaeblicherSinn = false ∧ wortlautNennt .absichtDerParteien = true ∧ wortlautNennt .uebungDesRedlichenVerkehrs = true := by
  decide

/-! ## Zweifelsregel (§ 915 ABGB) -/

/-- Art des Vertrages nach der Verbindlichkeit. -/
inductive Verbindlichkeit where
  | einseitig
  | zweiseitig
  deriving DecidableEq, Repr

/-- Ergebnis der Zweifelsregel. -/
inductive Zweifelsfolge where
  /-- Im Zweifel hat sich der Verpflichtete eher die geringere als die schwerere Last auflegen wollen. -/
  | geringereLast
  /-- Die undeutliche Äußerung wird zum Nachteil dessen erklärt, der sich ihrer bedient hat. -/
  | zuLastenDesVerwenders
  /-- Die Zweifelsregel greift nicht ein. -/
  | nichtAnwendbar
  /-- Es hängt an der offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Lesart zu § 915. -/
inductive LesartZweifel where
  /-- Nur der Wortlaut: „im Zweifel“ steht nur beim einseitig verbindlichen Vertrag; bei zweiseitig verbindlichen gilt die Regel für jede undeutliche Äußerung. -/
  | wortlaut
  /-- Mit RS0109295: § 915 ist insgesamt nachrangig zu § 914. -/
  | nachrangig
  deriving DecidableEq, Repr

/-- § 915 in der Lesart `l`. `ohneEindeutigesErgebnis`: Die Ermittlung der erklärten Absicht (auch unter Einschluss der ergänzenden Verkehrsübung) ist ohne eindeutiges Ergebnis
    geblieben (Wertung). Beim einseitig verbindlichen Vertrag setzt auch der Wortlaut den Zweifel voraus. -/
def zweifel915 (l : LesartZweifel) (v : Verbindlichkeit) (ohneEindeutigesErgebnis : Wertung) : Zweifelsfolge :=
  let nachrangig : Zweifelsfolge → Zweifelsfolge := fun f =>
    match ohneEindeutigesErgebnis with
    | .ja => f
    | .nein => .nichtAnwendbar
    | .offen => .offen
  match v with
  | .einseitig => nachrangig .geringereLast
  | .zweiseitig =>
    match l with
    | .wortlaut => .zuLastenDesVerwenders
    | .nachrangig => nachrangig .zuLastenDesVerwenders

/-- **Befund (§ 915 erster Teil):** Bei einseitig verbindlichen Verträgen gilt im Zweifel die geringere Last, in beiden Lesarten. -/
theorem einseitig_geringere_last (l : LesartZweifel) : zweifel915 l .einseitig .ja = .geringereLast := by
  cases l <;> decide

/-- **Befund (§ 915 zweiter Teil):** Bei zweiseitig verbindlichen Verträgen wird die undeutliche Äußerung zum Nachteil des Verwenders erklärt, wenn die Auslegung ohne
    eindeutiges Ergebnis bleibt, in beiden Lesarten. -/
theorem zweiseitig_verwender (l : LesartZweifel) : zweifel915 l .zweiseitig .ja = .zuLastenDesVerwenders := by
  cases l <;> decide

/-- **Rechtsprechungssatz (RS0109295):** In der Lesart der Rechtsprechung greift die Regel bei zweiseitig verbindlichen Verträgen nicht ein, wenn die Auslegung eindeutig ist. -/
theorem zweiseitig_nachrangig : zweifel915 .nachrangig .zweiseitig .nein = .nichtAnwendbar := by
  decide

/-- **Befund (Lesarten zu § 915):** Die Lesarten weichen nur bei zweiseitig verbindlichen Verträgen ab, und nur wenn die Auslegung eindeutig ist oder das offen ist. -/
theorem lesarten_zweifel_weichen_nur_ab (v : Verbindlichkeit) (w : Wertung)
    (h : zweifel915 .wortlaut v w ≠ zweifel915 .nachrangig v w) : v = .zweiseitig ∧ w ≠ .ja := by
  cases v <;> cases w <;> simp_all [zweifel915]

/-- Beispiele (Grenzen beidseitig, alle Ausgänge): Bei zweiseitig verbindlichen Verträgen: Wortlaut immer zu Lasten des Verwenders, mit der Rechtsprechung nur bei Zweifel. -/
theorem zweifel_beispiele :
    zweifel915 .wortlaut .zweiseitig .nein = .zuLastenDesVerwenders ∧ zweifel915 .nachrangig .zweiseitig .nein = .nichtAnwendbar ∧
    zweifel915 .nachrangig .zweiseitig .offen = .offen ∧ zweifel915 .nachrangig .zweiseitig .ja = .zuLastenDesVerwenders ∧
    zweifel915 .wortlaut .einseitig .nein = .nichtAnwendbar ∧ zweifel915 .wortlaut .einseitig .offen = .offen := by
  decide

end AustrianLawLean.ABGB.Vertragsauslegung
