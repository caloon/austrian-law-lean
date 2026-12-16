import AustrianLawLean.Grundlagen.Wertung

/-!
# Folgen der Erwerbung und Verlust des Eigentums: Besitz, Lasten, Löschung (§§ 441, 443, 444 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 441 (`NOR12018168`), § 443 (`NOR12018170`), § 444 (`NOR12018171`). Dass niemand einem Anderen mehr Recht abtreten kann, als er selbst hat (§ 442), steht in `ABGB.Eigentum`. Der Erwerb der Liegenschaft durch Einverleibung (§§ 431 bis 433) steht in `ABGB.Kauf` und im Modul `EinverleibungUrkunde` desselben Pakets, die Vormerkung im Modul `Vormerkung` (nur im Text erwähnt, kein `import`). Die Arten der Eintragung im Grundbuch stehen in `GBG.Eintragung`.

Zitate:
* **§ 441 ABGB:** „So bald die Urkunde über das Eigenthumsrecht in das öffentliche Buch eingetragen ist, tritt der neue Eigenthümer in den rechtmäßigen Besitz.“
* **§ 443 ABGB:** „Mit dem Eigenthume unbeweglicher Sachen werden auch die darauf haftenden in den öffentlichen Büchern angemerkten Lasten übernommen. Wer diese Bücher nicht einsieht, leidet in allen Fällen für seine Nachlässigkeit. Andere Forderungen und Ansprüche, die jemand an den vorigen Eigenthümer hat, gehen nicht auf den neuen Erwerber über.“
* **§ 444 ABGB:** „Das Eigenthum überhaupt kann durch den Willen des Eigenthümers; durch das Gesetz; und durch richterlichen Ausspruch verloren gehen. Das Eigenthum der unbeweglichen Sachen aber wird nur durch die Löschung aus den öffentlichen Büchern aufgehoben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 441 (2 Treffer, beide gelesen), § 443 (20 Treffer, die ersten zehn gelesen, **die übrigen 10 nicht gelesen**), § 444 (6 Treffer, alle gelesen). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* **§ 441, OGH RS0016618** (`ECLI:AT:OGH0002:1994:RS0016618`, 1 Ob 603/93 u. a.; zuletzt 22. 1. 2019): »Grundbücherlicher Eigentümer einer Liegenschaft ist das mit einem Namen oder Firma bezeichnete Rechtssubjekt. Ändern sich Name oder Firma, bleibt aber die Identität gewahrt, tritt keine Änderung in den Eigentumsverhältnissen ein.« Der zweite gelesene Rechtssatz (RS0087273) betrifft die Benützungsregelung nach dem Grundbuchsstand und ist nicht modelliert.
* **§ 443, OGH RS0011273** (`ECLI:AT:OGH0002:1991:RS0011273`, 4 Ob 506/91; 26. 2. 1991): »Der in § 443 Satz 2 aufgestellte Grundsatz gilt allgemein, mag sich die angeführte Bestimmung auch auf die Übernahme von Lasten beziehen; es bedeutet, daß eine grundbücherliche Eintragung den guten Glauben auch dann ausschließt, wenn der Betroffene sie nicht kennt ( SZ 60/237 ).« **RS0011266** (`ECLI:AT:OGH0002:1990:RS0011266`, 1 Ob 515/90; 2. 5. 1990): »Geschützt wird nur der Gutgläubige, schon Fahrlässigkeit schließt den guten Glauben aus. Verweist das Hauptbuch auf die Urkundensammlung, ist auch in diese Einsicht zu nehmen.« **RS0017131** (`ECLI:AT:OGH0002:1994:RS0017131`, 5 Ob 543/94 u. a.; 11. 9. 2003): »Aus § 443 ABGB ergibt sich, daß die vom Liegenschaftserwerber übernommenen Lasten so zu tragen sind, wie sie sich aus dem Grundbuch ergeben.« **RS0014294** (`ECLI:AT:OGH0002:1994:RS0014294`, 5 Ob 34/94 u. a.; zuletzt 2. 4. 2024): Wechselt eine mit einem verbücherten Vorkaufsrecht belastete Liegenschaft den Eigentümer, ohne den Vorkaufsfall auszulösen, bleibe das Vorkaufsrecht bestehen: »Es geht als Belastung auf den Erwerber über (§ 443 ABGB) und kann ausgeübt werden, wenn dieser nun die Sache verkauft.« **RS0011269** (`ECLI:AT:OGH0002:1987:RS0011269`, 1 Ob 5/87 u. a.; zuletzt 14. 3. 2013): Die Inanspruchnahme fremden Grundes für eine Wasserbenutzungsanlage habe nur dann dingliche Wirkung, wenn ein Zwangsrecht begründet, eine gütliche Übereinkunft in den wasserrechtsbehördlichen Bewilligungsbescheid aufgenommen oder eine vertraglich vereinbarte Dienstbarkeit ins Grundbuch eingetragen wurde »oder zumindest offenkundig ist«. Nicht modelliert: Dissens über die Haftung für bücherliche Lasten im Grundbuchsverfahren (RS0122305), Reallasten des öffentlichen Rechts (RS0015079), das Wasserbuch (RS0111774), das verbücherte Verkaufsrecht (RS0032921) und die gelöschten Eintragungen im automationsunterstützten Grundbuch (RS0011267).
* **§ 444, OGH RS0110726** (`ECLI:AT:OGH0002:1998:RS0110726`, 5 Ob 126/98k u. a.; zuletzt 29. 4. 2025): »Bei verbücherten Liegenschaften muss die Preisgabe des Eigentums im öffentlichen Buch eingetragen werden. Einzutragen ist aber nicht die Löschung des Eigentums für den letzten Inhaber, sondern die Herrenlosigkeit des Grundstücks. Die Grundbuchseinlage ist nicht zu löschen, sondern bleibt bestehen.« **RS0011364** (`ECLI:AT:OGH0002:1983:RS0011364`, 3 Ob 596/83; 16. 11. 1983): »War nur der Titel auflösend bedingt, nicht aber die Erwerbungsart, so entsteht nach Eintritt der auflösenden Bedingung nur eine obligatorische Verpflichtung auf Rückübertragung des Eigentumsrechtes.« **RS0015140** (`ECLI:AT:OGH0002:1938:RS0015140`, 2 Ob 1153/37; 28. 1. 1938): »Wird die grundbücherliche Einverleibung des Eigentums durch Arglist bewirkt, so kann auf Rückübertragung des Eigentums, nicht aber auf Feststellung der Wirkungslosigkeit der Einverleibung geklagt werden.« Die übrigen gelesenen Rechtssätze betreffen den Pflichtteilsverzicht (RS0013794), Rechtshandlungen Blinder (RS0010429) und nicht abgeholte Spielgewinne (RS0011897) und sind nicht modelliert.

## Spannungen

### § 444: Bei der Preisgabe einer verbücherten Liegenschaft wird die Herrenlosigkeit eingetragen, nicht das Eigentum gelöscht, obwohl § 444 die „Löschung aus den öffentlichen Büchern“ nennt
**Art:** Einschränkung

**Wortlaut:** § 444 Satz 2 „Das Eigenthum der unbeweglichen Sachen aber wird nur durch die Löschung aus den öffentlichen Büchern aufgehoben.“ (`NOR12018171`).

**Rechtsprechung:** OGH RS0110726: »Bei verbücherten Liegenschaften muss die Preisgabe des Eigentums im öffentlichen Buch eingetragen werden. Einzutragen ist aber nicht die Löschung des Eigentums für den letzten Inhaber, sondern die Herrenlosigkeit des Grundstücks. Die Grundbuchseinlage ist nicht zu löschen, sondern bleibt bestehen.«

**Modell:** `eigentumVerloren` hat zwei Lesarten (`Lesart`): `wortlaut` (die Löschung ist die Eintragung, die das Eigentum aufhebt) und `rechtsprechung` (bei Preisgabe, dem Verlust durch den Willen des Eigentümers, ist es die Eintragung der Herrenlosigkeit; für die anderen Gründe nennt der Rechtssatz nichts, das Modell bleibt dort beim Wortlaut). Beispiel: `beispiel_preisgabe`, `lesarten_444_weichen_ab_gdw`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 441 sagt „rechtmäßigen Besitz“. Ein Rechtssatz des Landesgerichts für Zivilrechtssachen Wien (RWZ0000236 zu § 428, kein Höchstgericht) sagt: »Der Käufer einer Liegenschaft erwirbt durch die (bloße) Verbücherung zwar Eigentum, nicht aber Besitz.« Wie beides zusammenpasst, sagt der Wortlaut von § 441 nicht; das Modell folgt § 441 und gibt nur den rechtmäßigen Besitz als Folge der Eintragung an, nichts über die tatsächliche Innehabung.
* § 441 sagt nicht, was vor der Eintragung gilt; das Modell nennt dort keine Aussage (`Besitzfolge.keineAussage`), nicht „kein Besitz“.
* § 443 Satz 1 nennt nur die „in den öffentlichen Büchern angemerkten Lasten“. RS0011269 lässt für die Inanspruchnahme fremden Grundes für eine Wasserbenutzungsanlage genügen, dass die Dienstbarkeit eingetragen oder »zumindest offenkundig ist«. Ob das über diesen Fall hinaus gilt, sagt der Rechtssatz nicht; das Modell folgt dem Wortlaut (nur angemerkte Lasten gehen über) und führt die Offenkundigkeit nicht.
* § 443 Satz 2 „leidet in allen Fällen für seine Nachlässigkeit“ ist nach RS0011273 so zu verstehen, dass die Eintragung den guten Glauben auch ausschließt, wenn sie der Betroffene nicht kennt; das Modell macht die Kenntnis des Erwerbers ohne Einfluss (`kenntnis_ohne_einfluss`).
* § 443 Satz 3 sagt „Andere Forderungen und Ansprüche, die jemand an den vorigen Eigenthümer hat“; das Modell führt sie als Ansprüche gegen den Veräußerer (`Anspruch.persoenlichGegenVorigen`), die nicht übergehen. Ansprüche aus dem Grundbuch (Lasten) sind damit nicht gemeint.
* § 444 Satz 1 nennt als Gründe des Verlusts den Willen des Eigentümers, das Gesetz und den richterlichen Ausspruch; der Verlust durch Übertragung auf einen Anderen steht in §§ 423 ff (Modul `UebergabeArten`). Ob § 444 auch den Untergang der Sache oder den Zufall meint, sagt der Wortlaut nicht; das Modell führt nur die drei genannten Gründe.
* § 444 Satz 2 sagt „unbeweglichen Sachen“ ohne Einschränkung auf Grundbuchsliegenschaften; für nicht eingetragene unbewegliche Sachen kann es keine Löschung geben (siehe `EinverleibungUrkunde`, § 434). Das Modell trifft für sie keine Aussage (`unbeweglichImBuch := false` heißt: bewegliche Sache oder Liegenschaft ohne Buch, § 444 Satz 2 nicht angewandt).

## Befunde

* **Besitz nach Eintragung (`eintragung_gibt_besitz`, `ohne_eintragung_keine_aussage`):** Mit der Eintragung der Urkunde über das Eigentumsrecht tritt der neue Eigentümer in den rechtmäßigen Besitz; vorher sagt § 441 nichts.
* **Lasten (`angemerkte_last_geht_ueber`, `nicht_angemerkte_last_keine_aussage`, `kenntnis_ohne_einfluss`, `persoenlicher_anspruch_geht_nie_ueber`):** Im Buch angemerkte Lasten gehen mit dem Eigentum über, unabhängig davon, ob der Erwerber das Buch eingesehen hat; persönliche Ansprüche gegen den Veräußerer gehen nie über.
* **Verlust (`bewegliche_verlust_ohne_loeschung`, `buch_braucht_eintragung`, `ohne_grund_kein_verlust`, `lesarten_444_weichen_ab_gdw`, `beispiel_preisgabe`):** Bei Liegenschaften im Grundbuch hebt nur die Eintragung das Eigentum auf; welche Eintragung, hängt bei Preisgabe von der Lesart ab.

**Annahmen:** Tatsachen (Eintragung, Grund des Verlusts, Anmerkung der Last, Kenntnis) sind Pflichtfelder ohne Voreinstellung. Ob der Gegenstand eine unbewegliche Sache im Grundbuch ist, ist eine Tatsache der Eingabe.

## Nicht modelliert

Der tatsächliche Besitz nach der Verbücherung (RWZ0000236) und der Besitzerwerb (§§ 309 ff, `ABGB.BesitzTitel`), die Wirkung einer Namensänderung im Grundbuch (RS0016618), die einzelnen Lasten und ihre Haftung im Innenverhältnis, die Offenkundigkeit nicht eingetragener Dienstbarkeiten (RS0011269), die Rückübertragung bei auflösender Bedingung und Arglist (RS0011364, RS0015140), die Aneignung herrenloser Liegenschaften und alle Fälle des Verlusts außerhalb der Aufzählung des § 444.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 441, 443, 444 ABGB, OGH RS0110726, RS0016618, RS0011273 | `angemerkte_last_geht_ueber`, `nicht_angemerkte_last_keine_aussage`, `persoenlicher_anspruch_geht_nie_ueber`, `lesarten_444_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.EigentumFolgen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 441: Besitz nach der Eintragung -/

/-- Was § 441 über den Besitz sagt. -/
inductive Besitzfolge where
  /-- Der neue Eigentümer tritt in den rechtmäßigen Besitz. -/
  | rechtmaessigerBesitz
  /-- § 441 sagt nichts (die Urkunde ist noch nicht eingetragen). -/
  | keineAussage
  deriving DecidableEq, Repr

/-- § 441: Ist die Urkunde über das Eigentumsrecht in das öffentliche Buch eingetragen, tritt der neue Eigentümer in den rechtmäßigen Besitz. -/
def besitzfolge441 (eingetragen : Bool) : Besitzfolge :=
  if eingetragen then .rechtmaessigerBesitz else .keineAussage

/-- **Befund (§ 441):** Mit der Eintragung folgt der rechtmäßige Besitz. -/
theorem eintragung_gibt_besitz : besitzfolge441 true = .rechtmaessigerBesitz := rfl

/-- **Befund (§ 441, Annahme):** Vor der Eintragung trifft § 441 keine Aussage (nicht „kein Besitz“). -/
theorem ohne_eintragung_keine_aussage : besitzfolge441 false = .keineAussage := rfl

/-! ## § 443: Lasten und Ansprüche gegen den Veräußerer -/

/-- Ein Anspruch im Zusammenhang mit der Liegenschaft. -/
inductive Anspruch where
  /-- Eine auf der Liegenschaft haftende Last; `angemerkt`: im öffentlichen Buch angemerkt. -/
  | last (angemerkt : Bool)
  /-- Eine andere Forderung oder ein anderer Anspruch gegen den vorigen Eigentümer. -/
  | persoenlichGegenVorigen
  deriving DecidableEq, Repr

/-- § 443: Geht der Anspruch auf den Erwerber über? Angemerkte Lasten werden übernommen, andere Forderungen und Ansprüche an den vorigen Eigentümer gehen nicht über. `none`: Über eine nicht angemerkte Last sagt der Text nichts (kein Umkehrschluss; vgl. RS0011269 zu offenkundigen Dienstbarkeiten). `erwerberHatBuchEingesehen`: ohne Einfluss (Satz 2, RS0011273). -/
def gehtAufErwerberUeber (a : Anspruch) (erwerberHatBuchEingesehen : Bool) : Option Bool :=
  let _ := erwerberHatBuchEingesehen
  match a with
  | .last true => some true
  | .last false => none
  | .persoenlichGegenVorigen => some false

/-- **Befund (§ 443 Satz 1):** Eine im Buch angemerkte Last geht mit dem Eigentum über. -/
theorem angemerkte_last_geht_ueber (k : Bool) : gehtAufErwerberUeber (.last true) k = some true := rfl

/-- **Befund (§ 443 Satz 1, Annahme):** Über eine nicht angemerkte Last trifft der Wortlaut keine Aussage. -/
theorem nicht_angemerkte_last_keine_aussage (k : Bool) : gehtAufErwerberUeber (.last false) k = none := rfl

/-- **Befund (§ 443 Satz 2, RS0011273):** Ob der Erwerber das Buch eingesehen hat, ändert nichts. -/
theorem kenntnis_ohne_einfluss (a : Anspruch) : gehtAufErwerberUeber a true = gehtAufErwerberUeber a false := by
  cases a <;> rfl

/-- **Befund (§ 443 Satz 3):** Persönliche Ansprüche gegen den vorigen Eigentümer gehen nie über. -/
theorem persoenlicher_anspruch_geht_nie_ueber (k : Bool) : gehtAufErwerberUeber .persoenlichGegenVorigen k = some false := rfl

/-- Nicht-Leerheit: Die angemerkte Hypothek geht über, über die nicht angemerkte gibt es keine Aussage, die Forderung gegen den Veräußerer geht nicht über. -/
theorem beispiel_lasten :
    gehtAufErwerberUeber (.last true) false = some true ∧ gehtAufErwerberUeber (.last false) true = none ∧
    gehtAufErwerberUeber .persoenlichGegenVorigen true = some false := ⟨rfl, rfl, rfl⟩

/-! ## § 444: Verlust des Eigentums -/

/-- Die Lesarten zu § 444 (siehe Spannung im Dateikopf). -/
inductive Lesart where
  /-- Wortlaut: Bei unbeweglichen Sachen im Buch hebt die Löschung das Eigentum auf. -/
  | wortlaut
  /-- RS0110726: Bei Preisgabe wird die Herrenlosigkeit eingetragen, nicht gelöscht. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Gründe des Verlusts (§ 444 Satz 1). -/
inductive Verlustgrund where
  | willeDesEigentuemers
  | gesetz
  | richterlicherAusspruch
  deriving DecidableEq, Repr

/-- Die Eintragung im öffentlichen Buch. -/
inductive Eintragung where
  /-- Keine Eintragung. -/
  | keine
  /-- Löschung des Eigentums aus dem Buch. -/
  | loeschung
  /-- Eintragung der Herrenlosigkeit (RS0110726). -/
  | herrenlosigkeit
  deriving DecidableEq, Repr

/-- § 444: Ist das Eigentum verloren? `unbeweglichImBuch`: unbewegliche Sache, die im öffentlichen Buch eingetragen ist (sonst gilt Satz 2 nicht); `grund`: der Grund des Verlusts (`none`: keiner); `eintragung`: Die Eintragung im Buch. Für Sachen im Buch zählt nur die Eintragung: im Wortlaut die Löschung, nach der Rechtsprechung bei Preisgabe (Wille des Eigentümers) die Herrenlosigkeit. -/
def eigentumVerloren (l : Lesart) (unbeweglichImBuch : Bool) (grund : Option Verlustgrund) (eintragung : Eintragung) : Bool :=
  grund.isSome &&
    (if unbeweglichImBuch then
      (match l, grund with
       | .rechtsprechung, some .willeDesEigentuemers => eintragung == .herrenlosigkeit
       | _, _ => eintragung == .loeschung)
     else true)

/-- **Befund (§ 444 Satz 1):** Ohne Grund geht das Eigentum nie verloren, auch nicht durch Eintragung. -/
theorem ohne_grund_kein_verlust (l : Lesart) (b : Bool) (e : Eintragung) : eigentumVerloren l b none e = false := by
  simp [eigentumVerloren]

/-- **Befund (§ 444 Satz 1):** Bei beweglichen Sachen (und Liegenschaften ohne Buch) genügt ein Grund, eine Löschung braucht es nicht. -/
theorem bewegliche_verlust_ohne_loeschung (l : Lesart) (g : Verlustgrund) (e : Eintragung) :
    eigentumVerloren l false (some g) e = true := by
  simp [eigentumVerloren]

/-- **Befund (§ 444 Satz 2):** Bei einer Sache im Buch bewirkt der Grund allein nichts: Ohne Eintragung geht das Eigentum in keiner Lesart verloren. -/
theorem buch_braucht_eintragung (l : Lesart) (g : Verlustgrund) : eigentumVerloren l true (some g) .keine = false := by
  cases l <;> cases g <;> simp [eigentumVerloren]

/-- **Befund (Spannung zu § 444, RS0110726):** Die Lesarten weichen genau dann ab, wenn eine Liegenschaft im Buch preisgegeben wird und entweder Löschung oder Herrenlosigkeit eingetragen ist. -/
theorem lesarten_444_weichen_ab_gdw (b : Bool) (g : Option Verlustgrund) (e : Eintragung) :
    eigentumVerloren .wortlaut b g e ≠ eigentumVerloren .rechtsprechung b g e ↔
      (b = true ∧ g = some .willeDesEigentuemers ∧ (e = .loeschung ∨ e = .herrenlosigkeit)) := by
  cases b
  · cases g <;> simp [eigentumVerloren]
  · cases g with
    | none => simp [eigentumVerloren]
    | some g => cases g <;> cases e <;> simp [eigentumVerloren] <;> try decide

/-- Nicht-Leerheit: Preisgabe einer Liegenschaft im Buch: Mit Eintragung der Herrenlosigkeit ist das Eigentum nach der Rechtsprechung verloren, nach dem Wortlaut nicht; mit Löschung umgekehrt; ohne Eintragung in beiden Lesarten nicht. Ein Urteil verlangt die Löschung in beiden Lesarten. -/
theorem beispiel_preisgabe :
    eigentumVerloren .rechtsprechung true (some .willeDesEigentuemers) .herrenlosigkeit = true ∧
    eigentumVerloren .wortlaut true (some .willeDesEigentuemers) .herrenlosigkeit = false ∧
    eigentumVerloren .wortlaut true (some .willeDesEigentuemers) .loeschung = true ∧
    eigentumVerloren .rechtsprechung true (some .willeDesEigentuemers) .loeschung = false ∧
    eigentumVerloren .rechtsprechung true (some .richterlicherAusspruch) .loeschung = true ∧
    eigentumVerloren .rechtsprechung true (some .richterlicherAusspruch) .herrenlosigkeit = false ∧
    eigentumVerloren .rechtsprechung true (some .gesetz) .keine = false := by
  decide

end AustrianLawLean.ABGB.EigentumFolgen
