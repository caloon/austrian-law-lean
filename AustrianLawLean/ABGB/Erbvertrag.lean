import AustrianLawLean.Grundlagen.Wertung

/-!
# Erbverträge zwischen Ehegatten: Form, Wirkungen, freies Viertel, Bestand (§§ 1249, 1251 bis 1254 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), 28. Hauptstück (Ehepakte und Ausstattung):
§ 1249 (`NOR40173053`, „Erbverträge“), § 1251 (`NOR40173054`, „Bedingungen“), § 1252 (`NOR40173055`, „Wirkungen des Erbvertrags“), § 1253 (`NOR40173056`), § 1254 (`NOR40173057`). Dazu der in § 1249 genannte § 602 (`NOR40172867`) nur wegen des Kreises der Vertragspartner. Die Pflichtteile stehen in `ABGB.Erbrecht`, die Bedingung in `ABGB.Bedingung`, die Folgen der Scheidung für das Recht aus dem Erbvertrag in `ABGB.EhepakteEnde`. § 1250 steht nicht in diesem Paket.

Zitate:
* **§ 1249 ABGB:** „Zwischen Ehegatten kann auch ein Erbvertrag, wodurch die künftige Erbschaft oder ein Teil derselben versprochen und das Versprechen angenommen wird, geschlossen werden (§ 602). Ein solcher Vertrag muss als Notariatsakt und mit allen Erfordernissen eines schriftlichen Testamentes errichtet werden.“
* **§ 602 ABGB:** „Erbverträge können nur zwischen Ehegatten, eingetragenen Partnern sowie Personen, die sich verlobt oder die eingetragene Partnerschaft versprochen haben, gültig geschlossen werden.“
* **§ 1251 ABGB:** „Die Bestimmungen über Bedingungen bei Verträgen sind auch auf Erbverträge anzuwenden.“
* **§ 1252 ABGB:** „Ein Erbvertrag hindert einen Vertragspartner nicht, zu Lebzeiten über sein Vermögen nach Belieben zu verfügen. Aus dem Erbvertrag entstehende Rechte setzen den Tod eines Vertragsteils voraus und können vor Erbanfall nicht auf andere übertragen werden. Aufgrund der künftigen Erbschaft kann keine Sicherstellung gefordert werden.“
* **§ 1253 ABGB:** „Durch den Erbvertrag kann ein Vertragspartner auf das Recht zu testieren nicht gänzlich verzichten. Ein reines Viertel, das weder durch Pflichtteile noch durch andere Forderungen belastet sein darf, muss zur freien letztwilligen Verfügung stehen. Hat der Verstorbene darüber nicht verfügt, so fällt dieses Viertel nicht dem Vertragserben, auch wenn ihm im Erbvertrag die ganze Verlassenschaft versprochen wurde, sondern den gesetzlichen Erben zu.“
* **§ 1254 ABGB:** „Ein Erbvertrag kann nicht einseitig widerrufen, aber aus vertragsrechtlichen Gründen entkräftet werden. Die Rechte von Pflichtteilsberechtigten bleiben vom Erbvertrag unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1249 (22 Treffer), § 1253 (11 Treffer) und § 1254 (11 Treffer): je die ersten zehn gelesen; § 1251 und § 1252: 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 1249, OGH RS0022329** (`ECLI:AT:OGH0002:1989:RS0022329`, 1989): »Ein Erbvertrag bedarf zu seiner Gültigkeit auch zwischen Ehegatten der Aufnahme eines Notariatsaktes.« Das Modell führt es als Bedingung der Gültigkeit (`erbvertragGueltigkeit`).
* **§ 1249, OGH RS0012451** (`ECLI:AT:OGH0002:1978:RS0012451`, 1978): Die Konversion eines ungültigen Erbvertrages (hier zwischen Nicht-Ehegatten) in ein gültiges Testament sei zulässig; ausgeschlossen sei sie nur »kraft ausdrücklicher gesetzlicher Bestimmung ( Schlussatz des § 1253 ABGB )« hinsichtlich des Freiteils von einem Viertel; dieser falle »vielmehr immer den gesetzlichen Erben zu«. **RS0012448** (1978): Voraussetzung der Konversion sei die Erfüllung der Formerfordernisse des Rechtsgeschäfts, in das umgedeutet werden soll. **RS0012449** (1978): Bei der Konversion müsse feststehen, dass sie dem Willen des Erblassers entsprochen hätte; »Entgegen dem feststehenden Parteiwillen ist eine Umdeutung des Rechtsgeschäftes oder rechtsgeschäftlichen Erklärung ausgeschlossen.« Das Modell führt es als `konversion`.
* **§ 1249, OGH RS0017047** (`ECLI:AT:OGH0002:1958:RS0017047`, 7 Entscheidungen, zuletzt 2014): »Erbverträge zugunsten Dritter sind dem österreichischen Recht fremd.« **RS0017048** (`ECLI:AT:OGH0002:1950:RS0017048`, 12 Entscheidungen, zuletzt 1999): »Verfügungen auf den Todesfall in einem Erbvertrag zugunsten Dritter sind frei widerruflich.« Siehe Spannungen.
* **§ 1249, OGH RS0024205** (`ECLI:AT:OGH0002:1954:RS0024205`, 5 Entscheidungen, zuletzt 2001): Übergabsverträge auf den Todesfall seien auch zwischen Nichtehegatten zulässig. **RS0022308** (Aufgriffsrecht nicht Gegenstand eines Erbvertrages), **RS0022322** (Recht des Überlebenden, den ganzen Nachlass zu übernehmen, nicht durch einseitigen Widerruf entziehbar), **RS0022321**, **RS0022318**, **RS0022327**, **RS0012431** (Anfechtung des Erbvertrags wegen Irrtums, Entkräftung analog § 778, heilbare Irrtümer): gelesen, nicht modelliert (Irrtumsrecht, siehe `ABGB.Irrtum`).
* **§ 1253, OGH RS0019932** (`ECLI:AT:OGH0002:1938:RS0019932`, 4 Entscheidungen, zuletzt 1991): Der Auftrag auf den Todesfall sei an die Form letztwilliger Verfügungen nicht gebunden, widerruflich und »nur für das ‚reine Viertel‘ im Sinne des § 1253 ABGB wirksam«. **RS0012316** (1985): Die Anordnung des § 1253, ein Ehegatte könne auf das Recht zu testieren nicht gänzlich verzichten, könne sich auf ein vereinbartes Aufgriffsrecht, das keine Erbeinsetzung beinhaltet, nicht beziehen. **RS0022354** (1986): Ein vom Ehepakt über die Gütergemeinschaft losgelöstes, nur im Zusammenhang mit einem Erbvertrag zu begreifendes Aufgriffsrecht könne sich nur auf die Quote beziehen, auf die sich kraft Gesetzes (§ 1253) eine erbvertragliche Bindung nicht beziehen kann. Nicht modelliert (Aufgriffsrecht).
* **§ 1253, OGH RS0025468** (`ECLI:AT:OGH0002:1961:RS0025468`, 1961): »Eine Beschränkung in der Testierfreiheit wirkt relativ dh nur solange als die Beschränkung besteht.« Ein über das ganze Vermögen nach Abschluss eines Erbvertrages errichtetes Testament werde nach dem Tode des anderen Vertragspartners voll wirksam. Nicht modelliert. **RS0015384**, **RS0022363** (Anrechnung auf den Pflichtteil, Aufgriffsrecht): gelesen, nicht modelliert.
* **§ 1254, OGH RS0022332** (`ECLI:AT:OGH0002:1979:RS0022332`, 1979): Durch die in einverständlichen Aufhebungserklärungen gelegenen Erbverzichtserklärungen der Erbvertragsparteien werde der Erbvertrag wirksam im Sinne des § 1254 ‚entkräftet‘. **RS0022331** (`ECLI:AT:OGH0002:1958:RS0022331`, 2 Entscheidungen, zuletzt 1975): »§ 1254 ABGB hindert nicht Verfügungen, durch welche der andere Gatte gegenüber dem Vertragsstande nicht benachteiligt wird.« **RS0012326** (1979): Für die vertragliche Wiederherstellung der unbeschränkten Testierfreiheit durch Verzicht auf die Rechte des Vertragserben obwalteten andere Überlegungen über die Formgebundenheit als für die Begründung einer Beschränkung. Das Modell führt die Entkräftung nur als Eingabe eines vertragsrechtlichen Grundes (`vertragsrechtlicherGrund`).

## Spannungen

### § 1254: Der Wortlaut lässt keinen einseitigen Widerruf zu, die Rechtsprechung nimmt Verfügungen zugunsten Dritter aus
**Art:** Einschränkung

**Wortlaut:** § 1254 „Ein Erbvertrag kann nicht einseitig widerrufen, aber aus vertragsrechtlichen Gründen entkräftet werden.“ (`NOR40173057`)

**Rechtsprechung:** OGH RS0017048 (2Ob237/50 u. a., zuletzt 7Ob115/99h, 20. 10. 1999): »Verfügungen auf den Todesfall in einem Erbvertrag zugunsten Dritter sind frei widerruflich.« Dazu OGH RS0017047 (3Ob34/58 u. a., zuletzt 6Ob168/13v, 15. 5. 2014): »Erbverträge zugunsten Dritter sind dem österreichischen Recht fremd.«

**Modell:** `widerrufWirksam .wortlaut` kennt keinen wirksamen einseitigen Widerruf; `widerrufWirksam .mitRechtsprechung` lässt ihn bei Verfügungen zugunsten Dritter zu (`widerruf_lesarten`). Die Rechtsprechung nimmt nur aus, sie verschärft nie (`rechtsprechung_nur_lockerer`). Ob der Erbvertrag zugunsten Dritter wegen RS0017047 insgesamt unwirksam ist oder nur in der Verfügung widerruflich, ist nicht entschieden; das Modell führt nur den Widerruf.

### § 1249: Der Wortlaut nennt nur Ehegatten, § 602 auch eingetragene Partner und Verlobte
**Art:** Ergänzung

**Wortlaut:** § 1249 „Zwischen Ehegatten kann auch ein Erbvertrag … geschlossen werden (§ 602).“ (`NOR40173053`); § 602 „Erbverträge können nur zwischen Ehegatten, eingetragenen Partnern sowie Personen, die sich verlobt oder die eingetragene Partnerschaft versprochen haben, gültig geschlossen werden.“ (`NOR40172867`)

**Modell:** `kreisErlaubt` folgt § 602 (Ehegatten, eingetragene Partner, Verlobte, Personen mit versprochener eingetragener Partnerschaft); § 1249 Satz 1 verweist auf ihn. Welche Folge die eingetragene Partnerschaft für die übrigen Vorschriften dieses Hauptstücks hat, regelt § 1217 Abs 2 (Paket 8, nur genannt); gelesene Rechtssätze dazu: keine.

**Wortlautfragen, die das Modell offenlässt:**
* § 1249 Satz 2 verlangt einen „Notariatsakt“ und „allen Erfordernissen eines schriftlichen Testamentes“; das Modell nimmt beides als Eingabe (`notariatsakt`, `testamentserfordernisse`) und prüft die Erfordernisse nicht (siehe `ABGB.TestamentForm`).
* § 1252 Satz 2 spricht von „Tod eines Vertragsteils“ und von „Erbanfall“; das Modell setzt beides als einen Zeitpunkt (Eingabe erbanfallEingetreten).
* § 1252 sagt, vor Erbanfall dürften die Rechte nicht übertragen und keine Sicherstellung gefordert werden; was danach gilt, sagt der Wortlaut nicht; das Modell gibt dann nichtErfasst.
* § 1253 „reines Viertel“: Der Wortlaut sagt nicht, wovon das Viertel berechnet wird: vom Nachlass nach Abzug der Pflichtteile und Forderungen oder vom Nachlass vor dem Abzug, wobei dieses Viertel nach dem Abzug unbelastet übrig bleiben muss. Beide Lesarten stehen im Modell (`ViertelLesart`); sie führen zu verschiedenen Ergebnissen (`viertel_lesarten`), die zweite ist die strengere (`bruttolesart_strenger`).
* § 1253 „weder durch Pflichtteile noch durch andere Forderungen belastet“: Ob Verbindlichkeiten, die erst nach dem Erbvertrag entstehen, mitzählen, sagt der Wortlaut nicht; das Modell nimmt die Belastungen beim Tod als Eingabe.
* § 1253 Satz 3: Wer „darüber“ verfügt hat, ist nicht im Wortlaut geregelt; das Modell führt nur, ob eine Verfügung über das Viertel vorliegt (verfuegtDarueber).
* § 1254 Satz 1 „vertragsrechtliche Gründe“ nennt keine; RS0022332 nennt die einverständliche Aufhebung, RS0022318 die Anfechtung wegen Willensmängeln; das Modell führt den Grund als Eingabe.

## Befunde

* **§ 1249 (mit § 602): Der Erbvertrag ist gültig, wenn er zwischen einem erlaubten Personenkreis als Notariatsakt und mit den Erfordernissen eines schriftlichen Testamentes geschlossen ist; fehlt eines, ist er ungültig (`gueltig_beispiele`, `gueltig_gdw`); ein ungültiger Erbvertrag kann in ein Testament umgedeutet werden, wenn dessen Form gewahrt ist und der Wille es trägt, nie für das freie Viertel (`konversion_beispiele`).**
* **§ 1252: Verfügungen zu Lebzeiten bleiben frei; vor Erbanfall sind die Übertragung der Rechte, die Sicherstellung und die Geltendmachung unzulässig (`zulaessigkeit_beispiele`).**
* **§ 1253: Das freie Viertel muss gewahrt bleiben; ein gänzlicher Verzicht auf das Testierrecht ist unwirksam, in jeder Lesart (`gaenzlicher_verzicht_unwirksam`); die Grenze liegt beim Viertel (`viertel_grenze`); ein nicht verfügtes Viertel fällt den gesetzlichen Erben zu (`viertel_empfaenger`).**
* **§ 1254: Ein Erbvertrag kann nicht einseitig widerrufen, aber aus vertragsrechtlichen Gründen entkräftet werden (`bestand_beispiele`); die Pflichtteilsrechte bleiben unberührt (`pflichtteil_unberuehrt`); die Rechtsprechung nimmt Verfügungen zugunsten Dritter aus (`widerruf_lesarten`).**

**Annahmen:** (1) Alle Tatsachen (Beziehung, Notariatsakt, Erfordernisse, Beträge in ganzen Cent, Erbanfall, Verfügung, Grund) sind Eingaben ohne Voreinstellung. (2) Ob die Umdeutung dem Willen entspricht, ist eine Wertung (`ja`, `nein`, `offen`). (3) § 1251 (Bedingungen) ist nur zitiert. (4) Die Belastungen beim Tod (Pflichtteile und Forderungen) sind als eine Zahl gegeben; die Pflichtteile selbst werden nicht berechnet.

## Nicht modelliert

* § 1251: reine Verweisvorschrift auf die Bestimmungen über Bedingungen bei Verträgen; sie begründet keine eigene Rechenregel (siehe `ABGB.Bedingung`); Rechtsprechung: 0 Treffer.
* Die Prüfung der Erfordernisse eines schriftlichen Testamentes und des Notariatsakts (siehe `ABGB.TestamentForm`; Notariatsaktsgesetz), Aufgriffsrecht und Auftrag auf den Todesfall (RS0022308, RS0012316, RS0022354, RS0019932), Anfechtung und Entkräftung im Einzelnen (RS0022321, RS0022318, RS0022327, RS0012431, RS0022332, RS0012326), die Wirkung der Testierfreiheit nach dem Tod (RS0025468) und die Anrechnung auf den Pflichtteil (RS0015384).
* Die Rechte aus dem Erbvertrag nach der Scheidung (§ 1266, siehe `ABGB.EhepakteEnde`) und die sinngemäße Anwendung auf eingetragene Partner (§ 1217 Abs 2, Paket 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1249, 1251–1254 ABGB, § 602 ABGB, OGH RS0017048 | `gueltig_gdw`, `viertel_grenze`, `viertel_lesarten`, `pflichtteil_unberuehrt`

namespace AustrianLawLean.ABGB.Erbvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gültigkeit (§ 1249 mit § 602 ABGB) -/

/-- Beziehung der Vertragspartner (§ 602). -/
inductive Beziehung where
  /-- Ehegatten. -/
  | ehegatten
  /-- Eingetragene Partner. -/
  | eingetragenePartner
  /-- Verlobte. -/
  | verlobte
  /-- Personen, die die eingetragene Partnerschaft versprochen haben. -/
  | partnerschaftVersprochen
  /-- Andere Personen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 602: Erbverträge können nur zwischen Ehegatten, eingetragenen Partnern sowie Verlobten und Personen, die die eingetragene Partnerschaft versprochen haben, gültig geschlossen werden. -/
def kreisErlaubt (b : Beziehung) : Bool :=
  match b with
  | .andere => false
  | _ => true

/-- Gültigkeit des Erbvertrags. -/
inductive Gueltigkeit where
  /-- Gültig. -/
  | gueltig
  /-- Ungültig. -/
  | ungueltig
  deriving DecidableEq, Repr

/-- § 1249 Satz 2 mit § 602: Der Erbvertrag ist gültig, wenn er zwischen einem erlaubten Personenkreis als Notariatsakt und mit allen Erfordernissen eines schriftlichen Testamentes errichtet ist. -/
def erbvertragGueltigkeit (b : Beziehung) (notariatsakt testamentserfordernisse : Bool) : Gueltigkeit :=
  if kreisErlaubt b = true ∧ notariatsakt = true ∧ testamentserfordernisse = true then .gueltig else .ungueltig

/-- **Befund (§ 1249):** Gültig genau dann, wenn Kreis, Notariatsakt und Testamentserfordernisse vorliegen. -/
theorem gueltig_gdw (b : Beziehung) (n t : Bool) :
    erbvertragGueltigkeit b n t = .gueltig ↔ kreisErlaubt b = true ∧ n = true ∧ t = true := by
  simp [erbvertragGueltigkeit]

/-- **Beispiel (§ 1249, jede Bedingung einzeln verletzt):** Mit allen Voraussetzungen gültig; ohne Notariatsakt, ohne Testamentserfordernisse, zwischen anderen Personen ungültig; Verlobte sind erlaubt. -/
theorem gueltig_beispiele :
    erbvertragGueltigkeit .ehegatten true true = .gueltig ∧ erbvertragGueltigkeit .ehegatten false true = .ungueltig ∧
    erbvertragGueltigkeit .ehegatten true false = .ungueltig ∧ erbvertragGueltigkeit .andere true true = .ungueltig ∧
    erbvertragGueltigkeit .verlobte true true = .gueltig := by
  decide

/-- Ob ein ungültiger Erbvertrag in ein Testament umgedeutet werden kann (RS0012448, RS0012449, RS0012451). -/
inductive Konversion where
  /-- Der Erbvertrag ist gültig, keine Umdeutung nötig. -/
  | nichtNoetig
  /-- Die Umdeutung ist möglich. -/
  | moeglich
  /-- Die Umdeutung ist ausgeschlossen. -/
  | ausgeschlossen
  /-- Es hängt an der offenen Wertung (Wille). -/
  | offen
  deriving DecidableEq, Repr

/-- Umdeutung eines ungültigen Erbvertrags in ein Testament: nicht für das freie Viertel (RS0012451), nur bei gewahrter Testamentsform (RS0012448) und nur, wenn der Wille es trägt (RS0012449). -/
def konversion (g : Gueltigkeit) (betrifftFreiesViertel testamentsformGewahrt : Bool) (willeTraegt : Wertung) : Konversion :=
  match g with
  | .gueltig => .nichtNoetig
  | .ungueltig =>
    if betrifftFreiesViertel = true ∨ testamentsformGewahrt = false then .ausgeschlossen
    else match willeTraegt with
      | .ja => .moeglich
      | .nein => .ausgeschlossen
      | .offen => .offen

/-- **Beispiel (RS0012448, RS0012449, RS0012451, alle Ausgänge):** Gültig: nicht nötig; ungültig mit Form und Wille: möglich; ohne Form oder für das freie Viertel oder gegen den Willen: ausgeschlossen; bei offenem Willen offen. -/
theorem konversion_beispiele :
    konversion .gueltig false true .ja = .nichtNoetig ∧ konversion .ungueltig false true .ja = .moeglich ∧
    konversion .ungueltig false false .ja = .ausgeschlossen ∧ konversion .ungueltig true true .ja = .ausgeschlossen ∧
    konversion .ungueltig false true .nein = .ausgeschlossen ∧ konversion .ungueltig false true .offen = .offen ∧
    konversion .ungueltig true true .offen = .ausgeschlossen := by
  decide

/-! ## Wirkungen (§ 1252 ABGB) -/

/-- Handlung im Zusammenhang mit dem Erbvertrag. -/
inductive Handlung where
  /-- Zu Lebzeiten über das Vermögen verfügen. -/
  | verfuegenZuLebzeiten
  /-- Ein Recht aus dem Erbvertrag geltend machen. -/
  | rechtGeltendMachen
  /-- Ein Recht aus dem Erbvertrag auf andere übertragen. -/
  | rechtUebertragen
  /-- Aufgrund der künftigen Erbschaft Sicherstellung fordern. -/
  | sicherstellungFordern
  deriving DecidableEq, Repr

/-- Zulässigkeit einer Handlung. -/
inductive Zulaessigkeit where
  /-- Zulässig. -/
  | zulaessig
  /-- Unzulässig. -/
  | unzulaessig
  /-- § 1252 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1252: Die Verfügung zu Lebzeiten bleibt frei; Rechte aus dem Erbvertrag setzen den Tod eines Vertragsteils voraus und können vor Erbanfall nicht übertragen werden; vor Erbanfall kann keine Sicherstellung gefordert werden. -/
def zulaessigkeit (h : Handlung) (erbanfallEingetreten : Bool) : Zulaessigkeit :=
  match h with
  | .verfuegenZuLebzeiten => .zulaessig
  | .rechtGeltendMachen => if erbanfallEingetreten then .nichtErfasst else .unzulaessig
  | .rechtUebertragen => if erbanfallEingetreten then .nichtErfasst else .unzulaessig
  | .sicherstellungFordern => if erbanfallEingetreten then .nichtErfasst else .unzulaessig

/-- **Beispiel (§ 1252, alle Ausgänge, vor und nach dem Erbanfall):** Verfügen zu Lebzeiten ist immer zulässig; die anderen drei Handlungen sind vor dem Erbanfall unzulässig, danach sagt § 1252 nichts. -/
theorem zulaessigkeit_beispiele :
    zulaessigkeit .verfuegenZuLebzeiten false = .zulaessig ∧ zulaessigkeit .verfuegenZuLebzeiten true = .zulaessig ∧
    zulaessigkeit .rechtGeltendMachen false = .unzulaessig ∧ zulaessigkeit .rechtGeltendMachen true = .nichtErfasst ∧
    zulaessigkeit .rechtUebertragen false = .unzulaessig ∧ zulaessigkeit .rechtUebertragen true = .nichtErfasst ∧
    zulaessigkeit .sicherstellungFordern false = .unzulaessig ∧ zulaessigkeit .sicherstellungFordern true = .nichtErfasst := by
  decide

/-- **Befund (§ 1252 Satz 1):** Der Erbvertrag hindert die Verfügung zu Lebzeiten in keinem Zeitpunkt. -/
theorem verfuegung_immer_frei (e : Bool) : zulaessigkeit .verfuegenZuLebzeiten e = .zulaessig := by
  cases e <;> rfl

/-! ## Das freie Viertel (§ 1253 ABGB) -/

/-- Lesarten der Berechnung des „reinen Viertels“ (§ 1253 Satz 2). -/
inductive ViertelLesart where
  /-- Ein Viertel des Nachlasses nach Abzug der Belastungen (Pflichtteile und Forderungen). -/
  | reinerNachlass
  /-- Ein Viertel des Nachlasses vor dem Abzug; es muss nach dem Abzug der Belastungen und der Bindung unbelastet übrig bleiben. -/
  | bruttoUnbelastet
  deriving DecidableEq, Repr

/-- Der Betrag (Cent), der nach Abzug der Belastungen und der erbvertraglichen Bindung frei bleibt (nie negativ). -/
def freierTeil (aktiven belastungen gebunden : Nat) : Nat := aktiven - belastungen - gebunden

/-- Der Betrag, von dem das Viertel gerechnet wird. -/
def bezugsgroesse (les : ViertelLesart) (aktiven belastungen : Nat) : Nat :=
  match les with
  | .reinerNachlass => aktiven - belastungen
  | .bruttoUnbelastet => aktiven

/-- § 1253 Satz 2: Ein reines Viertel muss zur freien letztwilligen Verfügung stehen: Das Vierfache des freien Teils erreicht die Bezugsgröße. -/
def viertelGewahrt (les : ViertelLesart) (aktiven belastungen gebunden : Nat) : Bool :=
  decide (bezugsgroesse les aktiven belastungen ≤ 4 * freierTeil aktiven belastungen gebunden)

/-- **Befund (§ 1253 Satz 1):** Wird der ganze Nachlass gebunden, ist ein gänzlicher Verzicht auf das Testierrecht in jeder Lesart unwirksam. -/
theorem gaenzlicher_verzicht_unwirksam (les : ViertelLesart) (a b g : Nat) (h0 : 0 < a - b) (hg : a - b ≤ g) :
    viertelGewahrt les a b g = false := by
  unfold viertelGewahrt bezugsgroesse freierTeil
  cases les <;> simp <;> omega

/-- **Befund (Wortlautfrage zu § 1253):** Die Lesart mit der Bezugsgröße vor dem Abzug ist die strengere: Ist das Viertel nach ihr gewahrt, auch nach der anderen. -/
theorem bruttolesart_strenger (a b g : Nat) :
    viertelGewahrt .bruttoUnbelastet a b g = true → viertelGewahrt .reinerNachlass a b g = true := by
  unfold viertelGewahrt bezugsgroesse freierTeil
  simp
  omega

/-- **Befund (Wortlautfrage zu § 1253):** Die Lesarten unterscheiden sich: Nachlass 100, Belastungen 20, Bindung 60: nach dem reinen Nachlass (80, frei 20) ist das Viertel gewahrt, nach der Bruttolesart (100 gegen 4 mal 20) nicht. -/
theorem viertel_lesarten :
    viertelGewahrt .reinerNachlass 100 20 60 = true ∧ viertelGewahrt .bruttoUnbelastet 100 20 60 = false := by
  decide

/-- **Beispiel (§ 1253 Satz 2, Grenze beidseitig, reiner Nachlass):** Nachlass 100, keine Belastung: Bindung 75 lässt genau das Viertel frei (gewahrt), Bindung 76 nicht. -/
theorem viertel_grenze :
    viertelGewahrt .reinerNachlass 100 0 75 = true ∧ viertelGewahrt .reinerNachlass 100 0 76 = false ∧
    viertelGewahrt .bruttoUnbelastet 100 0 75 = true ∧ viertelGewahrt .bruttoUnbelastet 100 0 76 = false := by
  decide

/-- Wem das freie Viertel zufällt (§ 1253 Satz 3). -/
inductive Empfaenger where
  /-- Den gesetzlichen Erben (nicht dem Vertragserben). -/
  | gesetzlicheErben
  /-- Nach der Verfügung des Verstorbenen. -/
  | nachVerfuegung
  deriving DecidableEq, Repr

/-- § 1253 Satz 3: Hat der Verstorbene über das Viertel nicht verfügt, fällt es den gesetzlichen Erben zu, auch wenn dem Vertragserben die ganze Verlassenschaft versprochen wurde. -/
def empfaengerFreiesViertel (verfuegtDarueber : Bool) : Empfaenger :=
  if verfuegtDarueber then .nachVerfuegung else .gesetzlicheErben

/-- **Befund (§ 1253 Satz 3):** Ohne Verfügung fällt das Viertel den gesetzlichen Erben zu, mit Verfügung nicht ihnen. -/
theorem viertel_empfaenger :
    empfaengerFreiesViertel false = .gesetzlicheErben ∧ empfaengerFreiesViertel true = .nachVerfuegung := by
  decide

/-! ## Bestand (§ 1254 ABGB) -/

/-- Lesarten: allein der Wortlaut des § 1254 oder der Wortlaut mit RS0017048. -/
inductive Lesart where
  /-- Nur der Wortlaut. -/
  | wortlaut
  /-- Der Wortlaut mit dem genannten Rechtssatz. -/
  | mitRechtsprechung
  deriving DecidableEq, Repr

/-- § 1254 Satz 1 mit RS0017048: Ein einseitiger Widerruf ist wirksam? Nach dem Wortlaut nie; mit der Rechtsprechung bei Verfügungen zugunsten Dritter. -/
def widerrufWirksam (les : Lesart) (zugunstenDritter : Bool) : Bool :=
  match les with
  | .wortlaut => false
  | .mitRechtsprechung => zugunstenDritter

/-- Bestand des Erbvertrags. -/
inductive Bestand where
  /-- Der Erbvertrag besteht fort. -/
  | fortbestand
  /-- Der Erbvertrag ist entkräftet. -/
  | entkraeftet
  deriving DecidableEq, Repr

/-- § 1254 Satz 1: Ein einseitiger Widerruf entkräftet nicht (außer nach der Rechtsprechung bei Verfügungen zugunsten Dritter), ein vertragsrechtlicher Grund (Anfechtung, einverständliche Aufhebung) schon. -/
def bestand (les : Lesart) (einseitigerWiderruf zugunstenDritter vertragsrechtlicherGrund : Bool) : Bestand :=
  if vertragsrechtlicherGrund = true ∨ (einseitigerWiderruf = true ∧ widerrufWirksam les zugunstenDritter = true) then .entkraeftet
  else .fortbestand

/-- **Befund (Spannung zu § 1254):** Ein einseitiger Widerruf einer Verfügung zugunsten Dritter wirkt nach dem Wortlaut nicht, nach der Rechtsprechung schon; bei Verfügungen unter den Vertragspartnern wirkt er in keiner Lesart. -/
theorem widerruf_lesarten :
    widerrufWirksam .wortlaut true = false ∧ widerrufWirksam .mitRechtsprechung true = true ∧
    widerrufWirksam .mitRechtsprechung false = false := by
  decide

/-- **Befund (Spannung zu § 1254):** Die Rechtsprechung lockert nur: Was nach dem Wortlaut wirkt, wirkt auch nach ihr. -/
theorem rechtsprechung_nur_lockerer (z : Bool) : widerrufWirksam .wortlaut z = true → widerrufWirksam .mitRechtsprechung z = true := by
  simp [widerrufWirksam]

/-- **Beispiel (§ 1254, alle Ausgänge):** Ein einseitiger Widerruf lässt den Erbvertrag fortbestehen; ein vertragsrechtlicher Grund entkräftet ihn; nach der Rechtsprechung entkräftet der Widerruf zugunsten Dritter; ohne beides besteht er fort. -/
theorem bestand_beispiele :
    bestand .wortlaut true false false = .fortbestand ∧ bestand .wortlaut false false true = .entkraeftet ∧
    bestand .wortlaut true true false = .fortbestand ∧ bestand .mitRechtsprechung true true false = .entkraeftet ∧
    bestand .mitRechtsprechung true false false = .fortbestand ∧ bestand .mitRechtsprechung false true false = .fortbestand := by
  decide

/-- § 1254 Satz 2: Die Rechte von Pflichtteilsberechtigten bleiben vom Erbvertrag unberührt: Ob jemand pflichtteilsberechtigt ist, hängt nicht vom Erbvertrag ab. -/
def pflichtteilsrecht (_erbvertrag pflichtteilsberechtigt : Bool) : Bool := pflichtteilsberechtigt

/-- **Befund (§ 1254 Satz 2):** Mit oder ohne Erbvertrag bleibt das Pflichtteilsrecht dasselbe. -/
theorem pflichtteil_unberuehrt (p : Bool) : pflichtteilsrecht true p = pflichtteilsrecht false p := rfl

end AustrianLawLean.ABGB.Erbvertrag
