import AustrianLawLean.Grundlagen.Wertung

/-!
# Scheidewände und Grenzeinrichtungen zwischen Nachbargrundstücken (§§ 854 bis 858 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 854 (`NOR12019264`), § 855 (`NOR12019265`), § 856 (`NOR12019266`), § 857 (`NOR12019267`), § 858 (`NOR12019268`). Das Miteigentum (§§ 825 ff) steht in `ABGB.Miteigentum`, das Verfahren der Grenzerneuerung (§§ 850 bis 853a) im Modul `GrenzverfahrenGrenzzeichen` desselben Pakets (nur im Text erwähnt, kein `import`).

Zitate:
* **§ 854 ABGB:** „Erdfurchen, Zäune, Hecken, Planken, Mauern, Privat-Bäche, Canäle, Plätze und andere dergleichen Scheidewände, die sich zwischen benachbarten Grundstücken befinden, werden für ein gemeinschaftliches Eigenthum angesehen, wenn nicht Wapen (Anm.: richtig: Wappen) , Auf- oder Inschriften, oder andere Kennzeichen und Behelfe das Gegentheil beweisen.“
* **§ 855 ABGB:** „Jeder Mitgenosse kann eine gemeinschaftliche Mauer auf seiner Seite bis zur Hälfte in der Dicke benützen, auch Blindthüren und Wandschränke dort anbringen, wo auf der entgegengesetzten Seite noch keine angebracht sind. Doch darf das Gebäude durch einen Schorstein, Feuerherd oder andere Anlagen nicht in Gefahr gesetzt, und der Nachbar auf keine Art in dem Gebrauche seines Antheiles gehindert werden.“
* **§ 856 ABGB:** „Alle Miteigenthümer tragen zur Erhaltung solcher gemeinschaftlichen Scheidewände verhältnißmäßig bey. Wo sie doppelt vorhanden sind; oder das Eigenthum getheilt ist, bestreitet jeder die Unterhaltungskosten für das, was ihm allein gehört.“
* **§ 857 ABGB:** „Ist die Stellung einer Scheidewand von der Art, daß die Ziegel, Latten oder Steine nur auf einer Seite vorlaufen oder abhängen; oder sind die Pfeiler, Säulen, Ständer, Bachställe auf Einer Seite eingegraben; so ist im Zweifel auf dieser Seite das ungetheilte Eigenthum der Scheidewand, wenn nicht aus einer beyderseitigen Belastung, Einfügung, aus anderen Kennzeichen oder sonstigen Beweisen das Gegentheil erhellet. Auch derjenige wird für den ausschließenden Besitzer einer Mauer gehalten, welcher eine in der Richtung gleich fortlaufende Mauer von gleicher Höhe und Dicke unstreitig besitzt.“
* **§ 858 ABGB:** „In der Regel ist der ausschließende Besitzer nicht schuldig, seine verfallene Mauer oder Planke neu aufzuführen; nur dann muß er sie in gutem Stande erhalten, wenn durch die Oeffnung für den Gränznachbar Schaden zu befürchten stünde. Es ist aber jeder Eigenthümer verbunden, auf der rechten Seite seines Haupteinganges für die nöthige Einschließung seines Raumes, und für die Abtheilung von dem fremden Raume zu sorgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 854 (13 Treffer, die ersten zehn gelesen, **3 nicht gelesen**), § 855 (3 Treffer, alle gelesen), § 856 (3 Treffer, alle gelesen), § 857 (5 Treffer, alle gelesen), § 858 (15 Treffer, die ersten zehn gelesen, **5 nicht gelesen**). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut (nur Aussagen, die in ihnen stehen):
* **§ 854, OGH RS0013894** (`ECLI:AT:OGH0002:1969:RS0013894`, 4 Ob 540/69 u. a.; zuletzt 7 Ob 210/20p, 24. 2. 2021): »Das im § 854 ABGB genannte "gemeinschaftliche Eigentum" ist als Miteigentum iS der §§ 828 ff ABGB zu verstehen.« **RS0128837** (`ECLI:AT:OGH0002:2013:RS0128837`, 7 Ob 27/13s u. a.; 24. 2. 2021): »Der Begriff der Grenzeinrichtung (Scheidewand) umfasst Einrichtungen, die sich im Grenzbereich ‚zwischen zwei Grundstücken‘ befinden, das heißt, jeweils zum Teil auf beiden Grundstücken.« **RS0013893** (`ECLI:AT:OGH0002:1984:RS0013893`, 6 Ob 542/83; 17. 5. 1984): Eine natürliche oder künstliche Vertiefung längs der Grenzlinie sei, wenn sie zum Abfluss der Niederschlagswässer beiderseits aufrechterhalten werde, eine Grenzeinrichtung, auf die die gesetzliche Vermutung des § 854 Anwendung finde. **RS0013900** (`ECLI:AT:OGH0002:1950:RS0013900`, 1 Ob 568/49 u. a.; 1. 10. 1975): »Ein gesetzliches Recht auf Errichtung eines gemeinsamen Grenzzaunes ( auf der gemeinsamen Grenzlinie ) unter Mitbenützung des Grundstückes des Beklagten besteht nicht.« RS0013897 (Verputzarbeiten an Feuermauern), RS0015574 (Außenmauern bei Stockwerkseigentum), RS0011800 (Grenzgraben und Dienstbarkeit) und RS0109843 (Wohnungseigentum) sind nicht modelliert.
* **§ 855, OGH RS0109842** (`ECLI:AT:OGH0002:1998:RS0109842`, 5 Ob 90/98s u. a.; 28. 1. 2020): »§ 855 ABGB gilt nur für gemeinschaftliche Mauern, also gemäß § 854 ABGB nur für Scheidewände, bei denen sich kein Alleineigentum nachweisen lässt. Stellt der Grundeigentümer eine Mauer auf seinem Grundstück auf, steht sie, was § 857 ABGB sogar ausdrücklich betont, in seinem Alleineigentum (SZ 23/15).« RS0087259 (Verfahrensart bei Änderung der Benützungsregelung) ist nicht modelliert.
* **§ 856, OGH RS0123729** (`ECLI:AT:OGH0002:2008:RS0123729`, 2 Ob 79/08v; 29. 5. 2008): »Verhältnismäßig bedeutet jeweils nach der Grenzlänge.« **RS0123731** (`ECLI:AT:OGH0002:2008:RS0123731`, 2 Ob 79/08v u. a.; 16. 12. 2022): Die Regeln über die Instandhaltungspflicht betrafen das Verhältnis zwischen den Nachbarn; es handle sich nicht um eine Schutznorm, die eine Beschädigung der Rechtsgüter Dritter verhindern soll (nicht modelliert). RS0015861 lautet nur »Voraussetzungen der Erhaltungspflicht.«
* **§ 857, OGH RS0123730** (`ECLI:AT:OGH0002:2008:RS0123730`, 2 Ob 79/08v u. a.; 28. 1. 2020): »Im Gegensatz zur Miteigentumsvermutung des § 854 ABGB wird nach § 857 ABGB das Alleineigentum in jenen Fällen vermutet, in denen der Verlauf und die Gestaltung der Grenzeinrichtung darauf hinweisen.« **RS0013904** (`ECLI:AT:OGH0002:1972:RS0013904`, 5 Ob 141/72 u. a.; 9. 7. 2014): »Auch die Benützung einer Scheidewand durch beide Nachbarn stellt den Gegenbeweis gegen die Vermutung des § 857 letzter Satz ABGB und damit die Rückkehr zur Regel des § 854 ABGB dar.« **RS0128838** (`ECLI:AT:OGH0002:2013:RS0128838`, 7 Ob 27/13s; 23. 5. 2013): »Voraussetzung für die Anwendung des § 857 ABGB ist das Vorliegen einer Scheidewand, das heißt, es muss sich um eine grenzüberschreitende Abgrenzung handeln.« RS0011729 (Schikane bei Entfernung von Schrauben) ist nicht modelliert.
* **§ 858, OGH RS0013892** (`ECLI:AT:OGH0002:1973:RS0013892`, 7 Ob 72/73 u. a.; 16. 12. 2022): Die Verpflichtung nach § 858 komme nicht einer Dienstbarkeit gleich; die Verpflichtung zur Neuaufführung oder Instandsetzung des Zaunes sei in jedem wiederkehrenden Streitfall neu nach dem Gesichtspunkt zu lösen, ob durch die Öffnung für den Grenznachbarn »Schaden zu befürchten steht«; es bestehe kein fortdauernder Instandhaltungsanspruch (im entschiedenen Fall wurde der Grundnachbar zur Erneuerung des verfallenen Zaunes verurteilt). **RS0013895** (`ECLI:AT:OGH0002:1966:RS0013895`, 6 Ob 108/66 u. a.; 16. 12. 2022): »Es muss ein Schaden iS der §§ 1293 ff ABGB eingetreten sein bzw. drohen, um einen Anspruch nach § 858 erster Satz, zweiter Halbsatz, ABGB zu begründen. Ein Anspruch nach § 858 erster Satz, zweiter Halbsatz, ABGB ist ferner nur dann gegeben, wenn der Grund der Beschädigung gerade in der Öffnung der Mauer oder der Planke liegt.« **RS0013899** (`ECLI:AT:OGH0002:1973:RS0013899`, 7 Ob 77/73; 30. 5. 1973): »Die Sondervorschrift des § 858 Satz 2 ABGB betreffend die Verbindlichkeit jedes Eigentümers, auf der rechten Seite seines Haupteinganges für die nötige Einschließung seines Raumes zu sorgen, ist auf freiliegende Äcker, Wiesen und Wälder nicht anzuwenden.« **RS0013896** (`ECLI:AT:OGH0002:1964:RS0013896`, 4 Ob 507/64 u. a.; 9. 7. 2014): Eine auf § 858 gestützte Klage könne nur gegen alle Miteigentümer der betreffenden Liegenschaft gerichtet werden (nicht modelliert). **RS0013903** (`ECLI:AT:OGH0002:1970:RS0013903`, 1 Ob 53/70; 16. 4. 1970) betrifft die Bedeutung des Ortsgebrauches für die Einschließungspflicht; RS0013898 nennt nur die Stichworte »Ortsgebrauch, nötige Einschließung, Haupteingang.«; beide sind nicht modelliert. RS0013901 (Rechtsweg bei Stützung allein auf öffentliches Recht) und RS0011951 (Stützmauer nach § 364b) sind nicht modelliert.

## Spannungen

### Nach dem Wortlaut wird derjenige, der eine fortlaufende Mauer gleicher Höhe und Dicke unstreitig besitzt, ohne Gegenbeweis für den ausschließenden Besitzer gehalten; nach der Rechtsprechung widerlegt die Benützung durch beide Nachbarn die Vermutung
**Art:** Ergänzung

**Wortlaut:** § 857 Satz 2 ABGB: „Auch derjenige wird für den ausschließenden Besitzer einer Mauer gehalten, welcher eine in der Richtung gleich fortlaufende Mauer von gleicher Höhe und Dicke unstreitig besitzt.“ Anders als Satz 1 („wenn nicht … das Gegentheil erhellet“) nennt Satz 2 keinen Gegenbeweis (`NOR12019267`).

**Rechtsprechung:** OGH RS0013904 (zuletzt 7 Ob 92/14a, 9. 7. 2014): »Auch die Benützung einer Scheidewand durch beide Nachbarn stellt den Gegenbeweis gegen die Vermutung des § 857 letzter Satz ABGB und damit die Rückkehr zur Regel des § 854 ABGB dar.«

**Modell:** `vermutung857` hat zwei Lesarten (`Lesart`): `wortlaut` (die Vermutung des Satzes 2 gilt, wenn ihre Tatbestandsmerkmale gegeben sind) und `rechtsprechung` (sie gilt nicht, wenn beide Nachbarn die Scheidewand benützen). Unterschied: `lesarten_857_weichen_ab_gdw`; Beispiel: `beispiel_vermutung857`. Zum Fall, dass die Vermutungen der Sätze 1 und 2 auf verschiedene Seiten weisen, sagt der Wortlaut nichts (`none`, `widerstreit_keine_aussage`).

### Nach dem Wortlaut ist der ausschließende Besitzer in der Regel nicht zur Neuaufführung verpflichtet und muss nur bei drohendem Schaden erhalten; nach der Rechtsprechung kann er bei drohendem Schaden zur Neuaufführung oder Instandsetzung verurteilt werden
**Art:** Ergänzung

**Wortlaut:** § 858 Satz 1 ABGB: „In der Regel ist der ausschließende Besitzer nicht schuldig, seine verfallene Mauer oder Planke neu aufzuführen; nur dann muß er sie in gutem Stande erhalten, wenn durch die Oeffnung für den Gränznachbar Schaden zu befürchten stünde.“ (`NOR12019268`).

**Rechtsprechung:** OGH RS0013892 (zuletzt 8 Ob 126/22w, 16. 12. 2022): Die Verpflichtung zur Neuaufführung oder Instandsetzung des Zaunes sei in jedem wiederkehrenden Streitfall neu danach zu lösen, ob durch die Öffnung für den Grenznachbarn »Schaden zu befürchten steht« (im entschiedenen Fall wurde der Nachbar zur Erneuerung des verfallenen Zaunes verurteilt). RS0013895: Ein Schaden im Sinne der §§ 1293 ff müsse eingetreten sein oder drohen; der Grund der Beschädigung müsse gerade in der Öffnung liegen.

**Modell:** `pflicht858` hat zwei Lesarten: `wortlaut` (bei feststehend verneintem Schaden besteht die Pflicht nicht; sonst sagt der Satz nichts: „nur dann“ ist eine notwendige, keine hinreichende Bedingung) und `rechtsprechung` (bei feststehend drohendem Schaden besteht die Pflicht zur Neuaufführung oder Erhaltung). Die Funktion gilt für Neuaufführung und Erhaltung gleichermaßen (das Modell unterscheidet beide Maßnahmen nicht). Unterschied: `lesarten_858_weichen_ab_gdw`; Beispiel: `beispiel_pflicht858`. Dass kein fortdauernder Instandhaltungsanspruch besteht (RS0013892), ist nicht modelliert.

### § 858 Satz 2 verpflichtet „jeden Eigentümer“ zur Einschließung auf der rechten Seite des Haupteinganges; nach der Rechtsprechung gilt das nicht für freiliegende Äcker, Wiesen und Wälder
**Art:** Einschränkung

**Wortlaut:** § 858 Satz 2 ABGB: „Es ist aber jeder Eigenthümer verbunden, auf der rechten Seite seines Haupteinganges für die nöthige Einschließung seines Raumes, und für die Abtheilung von dem fremden Raume zu sorgen.“ (`NOR12019268`).

**Rechtsprechung:** OGH RS0013899 (7 Ob 77/73, 30. 5. 1973): »Die Sondervorschrift des § 858 Satz 2 ABGB … ist auf freiliegende Äcker, Wiesen und Wälder nicht anzuwenden.«

**Modell:** `pflichtEinschliessung` hat zwei Lesarten: `wortlaut` (rechts des Haupteinganges: Pflicht) und `rechtsprechung` (nicht bei freiliegendem Grund: Pflicht besteht nicht). Für andere Seiten sagt der Satz nichts (`none`). Unterschied: `lesarten_einschliessung_weichen_ab_gdw`; Beispiel: `beispiel_einschliessung`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 854 „zwischen benachbarten Grundstücken“: Das Modell führt als Tatsache, ob die Einrichtung eine Scheidewand zwischen benachbarten Grundstücken ist; nach RS0128837 und RS0128838 heißt das, sie liegt jeweils zum Teil auf beiden Grundstücken. Die Aufzählung der Arten (Erdfurchen, Zäune, Hecken, …) ist nicht einzeln geführt. „Gemeinschaftliches Eigenthum“ ist nach RS0013894 Miteigentum nach §§ 828 ff (`ABGB.Miteigentum`). Dass das Gegenteil bewiesen ist („Wapen (Anm.: richtig: Wappen) , Auf- oder Inschriften, oder andere Kennzeichen und Behelfe“), ist als Tatsache (gegenbeweis) geführt; sagt der Wortlaut zum Eigentum nach erbrachtem Gegenbeweis nichts (`none`; siehe § 857).
* § 855 „Mitgenosse“, „gemeinschaftliche Mauer“: Nach RS0109842 gilt § 855 nur für gemeinschaftliche Mauern (kein nachweisbares Alleineigentum); das Modell führt dies als Tatsache. „Bis zur Hälfte in der Dicke benützen, auch Blindthüren und Wandschränke dort anbringen“: Ob die Blindtüren und Wandschränke ebenfalls bis zur Hälfte der Dicke reichen dürfen, sagt der Wortlaut nicht; das Modell nimmt es an (Annahme). Wird mehr als die Hälfte der Dicke benützt, sagt der Satz nichts (`offen`: kein Umkehrschluss auf ein Verbot). „Gefahr“ und „gehindert“ sind unbestimmte Begriffe und `Wertung`en; „auf keine Art“ ist als Verbot für jede Hinderung geführt.
* § 856 Satz 1 „verhältnißmäßig“: Der Wortlaut nennt keinen Maßstab; RS0123729 sagt »Verhältnismäßig bedeutet jeweils nach der Grenzlänge.«, das Modell folgt diesem Rechtssatz (Rundung: abgerundet). Satz 2 „doppelt vorhanden“ und „Eigenthum getheilt“ sind als Tatsachen geführt; der Satz sagt nicht, ob dann auch Satz 1 gilt, das Modell nimmt an, dass Satz 2 für diese Fälle Satz 1 verdrängt (Annahme, Rangfolge der Sätze).
* § 857 Satz 1 „im Zweifel“: Das Alleineigentum „auf dieser Seite“ wird vermutet; das Modell führt, auf welcher Seite die Anzeichen liegen (Ziegel, Latten, Steine oder Pfeiler, Säulen, Ständer, Bachställe nur auf einer Seite). „Das Gegentheil erhellet“ ist als Tatsache gegenteilErhellt geführt; dann sagt der Satz nichts. Satz 2 nennt die Mauer „in der Richtung gleich fortlaufend“, „gleicher Höhe und Dicke“ und „unstreitig“: Das Modell führt dies als eine Tatsache und die Seite des unstreitigen Besitzers. Nach RS0123730 wird im Gegensatz zu § 854 Alleineigentum vermutet, wo der Verlauf und die Gestaltung der Grenzeinrichtung darauf hinweisen; das fügt dem Wortlaut nichts hinzu.
* § 858 Satz 1 „In der Regel“, „nur dann“: Das Modell führt „nur dann“ als notwendige Bedingung (siehe Spannung). Annahme: Fehlt die Voraussetzung, gibt das Modell für die Neuaufführung `some false`; das ist stärker als „in der Regel“, das Ausnahmen offen lässt. Satz 2 „nöthige Einschließung“, „Abtheilung von dem fremden Raume“ ist der Inhalt der Pflicht und nicht modelliert; zum Ortsgebrauch siehe RS0013903, RS0013898.

## Befunde

* **Vermutung (`gemeinschaftliches_eigentum_vermutet`, `gegenbeweis_keine_aussage`, `keine_scheidewand_keine_aussage`):** Scheidewände zwischen benachbarten Grundstücken gelten als gemeinschaftliches Eigentum, wenn nicht das Gegenteil bewiesen ist.
* **Benützung (`gefahr_oder_hinderung_verbietet`, `bis_zur_haelfte_ohne_hindernis`, `gefahr_offen_bleibt_offen`, `mehr_als_haelfte_keine_aussage`, `blindtuer_gegenueber_belegt_keine_aussage`, `keine_gemeinschaftliche_mauer_keine_aussage`):** Jeder Mitgenosse kann die Mauer auf seiner Seite bis zur halben Dicke benützen, solange keine Gefahr und keine Hinderung besteht.
* **Erhaltungskosten (`erhaltungsanteil_hoechstens_kosten`, `gleiche_laenge_haelfte`, `verhaeltnismaessig_bei_gemeinschaft`, `jeder_fuer_eigenes`, `ohne_gemeinschaft_keine_aussage`):** Miteigentümer tragen die Erhaltung nach Grenzlänge; wo Scheidewände doppelt sind oder das Eigentum geteilt ist, trägt jeder die Kosten für das Seine.
* **Eigentumsvermutung bei einseitiger Stellung (`einseitige_anzeichen_alleineigentum`, `gegenteil_entfaellt`, `satz2_ausschliessender_besitzer`, `widerstreit_keine_aussage`, `lesarten_857_weichen_ab_gdw`):** Bei einseitiger Stellung der Scheidewand wird Alleineigentum auf dieser Seite vermutet; wer eine gleich fortlaufende Mauer unstreitig besitzt, gilt als ausschließender Besitzer.
* **Erhaltungspflicht des ausschließenden Besitzers (`kein_schaden_keine_pflicht`, `wortlaut_nur_dann_notwendig`, `rechtsprechung_schaden_pflicht`, `lesarten_858_weichen_ab_gdw`):** Ohne drohenden Schaden besteht keine Pflicht; bei drohendem Schaden gilt nach der Rechtsprechung eine Pflicht.
* **Einschließung (`wortlaut_rechts_pflicht`, `andere_seite_keine_aussage`, `lesarten_einschliessung_weichen_ab_gdw`):** Jeder Eigentümer sorgt auf der rechten Seite seines Haupteinganges für die nötige Einschließung.

**Annahmen:** (1) Tatsachen (Scheidewand zwischen benachbarten Grundstücken, Gegenbeweis, Anzeichen, Gegenteil erhellt, Dicke, Tiefe, Grenzlänge) sind Pflichtfelder ohne Voreinstellung; Wertungen („Gefahr“, „gehindert“, „Schaden zu befürchten“) sind `Wertung` ohne Voreinstellung. (2) Maße und Kosten werden in ganzen Einheiten geführt, Kostenanteile abgerundet; bei gesamter Grenzlänge 0 ist der Anteil 0. (3) Bei einer `Wertung` als Ergebnis heißt `offen`: Das Modell trifft keine Aussage.

## Nicht modelliert

Die Aufzählung der Arten von Scheidewänden (§ 854), die Art und Weise der Benützung im Einzelnen und die Rechtsfolge einer unzulässigen Benützung (§ 855), die Haftung gegenüber Dritten (RS0123731), der Kostenausgleich unter den Miteigentümern im Einzelnen und die Verfahrensart (§§ 856, RS0087259), die Beweislast und das Verfahren bei der Vermutung (§§ 854, 857), die Wohnungseigentümer und das Stockwerkseigentum (RS0109843, RS0015574), das Entstehen einer Dienstbarkeit am Grenzgraben (RS0011800), das öffentliche Recht (Bauordnung, RS0013901), die Stützmauer bei Vertiefung (§ 364b, RS0011951), die Klagebefugnis bei Miteigentum (RS0013896), das fehlende Recht auf einen gemeinsamen Grenzzaun auf der Grenzlinie unter Mitbenützung fremden Grundes (RS0013900), die Bedeutung des Ortsgebrauchs und der „nötigen Einschließung“ (RS0013903, RS0013898, § 858 Satz 2) und der fehlende fortdauernde Instandhaltungsanspruch (RS0013892). Nicht gelesen sind die 3 übrigen Rechtssätze zu § 854 und die 5 übrigen zu § 858.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 854 bis 858 ABGB, OGH RS0128837, RS0123729, RS0013904, RS0013892, RS0013899 | `gemeinschaftliches_eigentum_vermutet`, `gefahr_oder_hinderung_verbietet`, `erhaltungsanteil_hoechstens_kosten`, `lesarten_857_weichen_ab_gdw`, `lesarten_858_weichen_ab_gdw`, `lesarten_einschliessung_weichen_ab_gdw`

namespace AustrianLawLean.ABGB.ScheidewandGrenzeinrichtung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Lesarten zu den Spannungen im Dateikopf. -/
inductive Lesart where
  /-- Der Wortlaut. -/
  | wortlaut
  /-- Die Rechtsprechung (OGH). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die beiden benachbarten Grundstücke beziehungsweise ihre Eigentümer. -/
inductive Seite where
  /-- Das Grundstück oder der Eigentümer A. -/
  | nachbarA
  /-- Das Grundstück oder der Eigentümer B. -/
  | nachbarB
  deriving DecidableEq, Repr

/-- Die Eigentumslage an einer Scheidewand. -/
inductive Eigentum where
  /-- Gemeinschaftliches Eigentum (Miteigentum, § 854). -/
  | gemeinschaftlich
  /-- Alleineigentum auf einer Seite (§ 857). -/
  | allein (seite : Seite)
  deriving DecidableEq, Repr

/-! ## § 854: Vermutete Gemeinschaft -/

/-- § 854: Wird die Einrichtung für gemeinschaftliches Eigentum angesehen? Eine Scheidewand zwischen benachbarten Grundstücken (`scheidewand`) wird für gemeinschaftliches Eigentum angesehen (`some gemeinschaftlich`), wenn nicht Wappen, Auf- oder Inschriften oder andere Kennzeichen und Behelfe das Gegenteil beweisen (`gegenbeweis`); sonst sagt § 854 nichts (`none`). -/
def vermutung854 (scheidewand gegenbeweis : Bool) : Option Eigentum :=
  if scheidewand && !gegenbeweis then some .gemeinschaftlich else none

/-- **Befund (§ 854):** Eine Scheidewand zwischen benachbarten Grundstücken gilt ohne Gegenbeweis als gemeinschaftliches Eigentum. -/
theorem gemeinschaftliches_eigentum_vermutet : vermutung854 true false = some .gemeinschaftlich := rfl

/-- **Befund (§ 854, Annahme):** Ist das Gegenteil bewiesen, sagt § 854 nichts (kein Umkehrschluss auf Alleineigentum). -/
theorem gegenbeweis_keine_aussage : vermutung854 true true = none := rfl

/-- **Befund (§ 854, Annahme):** Ohne Scheidewand zwischen benachbarten Grundstücken sagt § 854 nichts. -/
theorem keine_scheidewand_keine_aussage (g : Bool) : vermutung854 false g = none := rfl

/-! ## § 855: Benützung einer gemeinschaftlichen Mauer -/

/-- § 855: Darf der Mitgenosse die gemeinschaftliche Mauer auf seiner Seite so benützen? `gemeinschaftlicheMauer`: Die Mauer ist gemeinschaftlich (RS0109842; sonst `offen`). Er darf sie bis zur Hälfte der Dicke (`dicke`, `tiefe`: Benützungstiefe, Hälfte eingeschlossen) benützen und Blindtüren und Wandschränke anbringen, wo auf der entgegengesetzten Seite noch keine sind (`gegenueberFrei`). Verboten ist, dass das Gebäude in Gefahr gesetzt (`gefahr`, Wertung) oder der Nachbar gehindert wird (`hindert`, Wertung): ein feststehendes Verbot ergibt `nein`; ist es offen, bleibt es `offen`; ist es feststehend verneint, ergibt die Erlaubnis `ja`. Wird mehr als die Hälfte benützt oder sind Blindtür oder Wandschrank gegenüber nicht frei, sagt § 855 nichts (`offen`). -/
def darfBenuetzen (gemeinschaftlicheMauer : Bool) (dicke tiefe : Nat) (blindtuerOderWandschrank gegenueberFrei : Bool) (gefahr hindert : Wertung) : Wertung :=
  if gemeinschaftlicheMauer then
    (match oder gefahr hindert with
     | ja => nein
     | nein => if 2 * tiefe ≤ dicke && (!blindtuerOderWandschrank || gegenueberFrei) then ja else offen
     | offen => offen)
  else offen

/-- **Befund (§ 855 Satz 2):** Feststehende Gefahr für das Gebäude oder feststehende Hinderung des Nachbarn verbietet die Benützung. -/
theorem gefahr_oder_hinderung_verbietet (d t : Nat) (b f : Bool) (g h : Wertung) (hv : g = ja ∨ h = ja) :
    darfBenuetzen true d t b f g h = nein := by
  rcases hv with hv | hv
  · subst hv; cases h <;> rfl
  · subst hv; cases g <;> rfl

/-- **Befund (§ 855 Satz 1):** Bis zur Hälfte der Dicke darf die Mauer auf der eigenen Seite benützt werden, wenn weder Gefahr noch Hinderung besteht. -/
theorem bis_zur_haelfte_ohne_hindernis (d t : Nat) (f : Bool) (h : 2 * t ≤ d) : darfBenuetzen true d t false f nein nein = ja := by
  simp [darfBenuetzen, oder, h]

/-- **Befund (§ 855, Annahme):** Wird mehr als die Hälfte der Dicke benützt, sagt der Paragraph nichts (kein Umkehrschluss auf ein Verbot). -/
theorem mehr_als_haelfte_keine_aussage (d t : Nat) (b f : Bool) (h : d < 2 * t) : darfBenuetzen true d t b f nein nein = offen := by
  have h2 : ¬ (2 * t ≤ d) := by omega
  simp [darfBenuetzen, oder, h2]

/-- **Befund (§ 855, Wertungsregel):** Ist die Gefahr oder die Hinderung offen und keine feststehend gegeben, bleibt die Benützung offen. -/
theorem gefahr_offen_bleibt_offen (d t : Nat) (b f : Bool) : darfBenuetzen true d t b f offen nein = offen ∧ darfBenuetzen true d t b f nein offen = offen := by
  constructor <;> rfl

/-- **Befund (§ 855 Satz 1):** Blindtüren und Wandschränke dürfen nur dort angebracht werden, wo auf der entgegengesetzten Seite noch keine angebracht sind; sonst sagt der Satz nichts. -/
theorem blindtuer_gegenueber_belegt_keine_aussage (d t : Nat) : darfBenuetzen true d t true false nein nein = offen := by
  simp [darfBenuetzen, oder]

/-- **Befund (§ 855, Annahme):** Für eine nicht gemeinschaftliche Mauer sagt § 855 nichts (RS0109842). -/
theorem keine_gemeinschaftliche_mauer_keine_aussage (d t : Nat) (b f : Bool) (g h : Wertung) : darfBenuetzen false d t b f g h = offen := rfl

/-! ## § 856: Erhaltungskosten -/

/-- § 856 Satz 1 (nach RS0123729: „verhältnismäßig“ heißt nach der Grenzlänge): Der Anteil eines Miteigentümers an den Erhaltungskosten ist Kosten mal eigene Grenzlänge durch gesamte Grenzlänge, abgerundet. -/
def erhaltungsanteil (kosten eigeneGrenzlaenge gesamteGrenzlaenge : Nat) : Nat :=
  kosten * eigeneGrenzlaenge / gesamteGrenzlaenge

/-- **Befund (§ 856 Satz 1):** Der Anteil ist nie höher als die Gesamtkosten, wenn die eigene Grenzlänge nicht größer ist als die gesamte. -/
theorem erhaltungsanteil_hoechstens_kosten (k e g : Nat) (h : e ≤ g) : erhaltungsanteil k e g ≤ k := by
  unfold erhaltungsanteil
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm g k]
  exact Nat.mul_le_mul_left k h

/-- **Befund (§ 856 Satz 1):** Bei gleich langen Grenzstrecken zweier Miteigentümer trägt jeder die Hälfte (bei geraden Kosten). -/
theorem gleiche_laenge_haelfte (k l : Nat) (h : 0 < l) : erhaltungsanteil (2 * k) l (2 * l) = k := by
  unfold erhaltungsanteil
  rw [Nat.mul_comm 2 k, Nat.mul_assoc]
  exact Nat.mul_div_cancel k (by omega)

/-- Wer die Erhaltungskosten trägt (§ 856). -/
inductive Erhaltung where
  /-- Alle Miteigentümer verhältnismäßig (Satz 1). -/
  | verhaeltnismaessig
  /-- Jeder für das, was ihm allein gehört (Satz 2). -/
  | jederFuerEigenes
  deriving DecidableEq, Repr

/-- § 856: Wer trägt die Erhaltungskosten? Wo die Scheidewände doppelt vorhanden sind (`doppelt`) oder das Eigentum geteilt ist (`geteilt`), bestreitet jeder die Kosten für das Seine; sonst tragen bei gemeinschaftlichen Scheidewänden (`gemeinschaftlich`) alle Miteigentümer verhältnismäßig; im Übrigen sagt der Paragraph nichts (`none`). -/
def erhaltung (gemeinschaftlich doppelt geteilt : Bool) : Option Erhaltung :=
  if doppelt || geteilt then some .jederFuerEigenes
  else if gemeinschaftlich then some .verhaeltnismaessig
  else none

/-- **Befund (§ 856 Satz 1):** Bei gemeinschaftlichen Scheidewänden tragen alle Miteigentümer verhältnismäßig bei. -/
theorem verhaeltnismaessig_bei_gemeinschaft : erhaltung true false false = some .verhaeltnismaessig := rfl

/-- **Befund (§ 856 Satz 2):** Wo die Scheidewände doppelt vorhanden sind oder das Eigentum geteilt ist, bestreitet jeder die Kosten für das Seine. -/
theorem jeder_fuer_eigenes (g : Bool) :
    erhaltung g true false = some .jederFuerEigenes ∧ erhaltung g false true = some .jederFuerEigenes := by
  cases g <;> exact ⟨rfl, rfl⟩

/-- **Befund (§ 856, Annahme):** Ohne gemeinschaftliche Scheidewand, ohne Doppelung und ohne Teilung sagt der Paragraph nichts. -/
theorem ohne_gemeinschaft_keine_aussage : erhaltung false false false = none := rfl

/-! ## § 857: Alleineigentum bei einseitiger Stellung -/

/-- § 857: Wessen Alleineigentum (`Eigentum.allein`, Seite) wird vermutet? `satz1`: Auf welcher Seite die Ziegel, Latten oder Steine nur vorlaufen oder abhängen oder die Pfeiler, Säulen, Ständer, Bachställe eingegraben sind (`none`: auf keiner Seite einseitig); `gegenteilErhellt`: Das Gegenteil erhellt aus beiderseitiger Belastung, Einfügung, anderen Kennzeichen oder sonstigen Beweisen (dann entfällt Satz 1); `satz2`: Die Seite dessen, der eine gleich fortlaufende Mauer gleicher Höhe und Dicke unstreitig besitzt (`none`: keiner); `benutztVonBeiden`: Beide Nachbarn benützen die Scheidewand. Wortlaut: Satz 2 gilt, wenn seine Merkmale gegeben sind; Rechtsprechung (RS0013904): nicht, wenn beide benützen. Weisen die Vermutungen auf verschiedene Seiten, sagt der Paragraph nichts (`none`). -/
def vermutung857 (l : Lesart) (satz1 : Option Seite) (gegenteilErhellt : Bool) (satz2 : Option Seite) (benutztVonBeiden : Bool) : Option Eigentum :=
  let s1 : Option Seite := if gegenteilErhellt then none else satz1
  let s2 : Option Seite :=
    match l with
    | .wortlaut => satz2
    | .rechtsprechung => if benutztVonBeiden then none else satz2
  match s1, s2 with
  | some a, some b => if a = b then some (.allein a) else none
  | some a, none => some (.allein a)
  | none, some b => some (.allein b)
  | none, none => none

/-- **Befund (§ 857 Satz 1):** Bei einseitiger Stellung wird das Alleineigentum auf dieser Seite vermutet (beide Lesarten). -/
theorem einseitige_anzeichen_alleineigentum (l : Lesart) (a : Seite) : vermutung857 l (some a) false none false = some (.allein a) := by
  cases l <;> rfl

/-- **Befund (§ 857 Satz 1):** Erhellt das Gegenteil, entfällt die Vermutung des Satzes 1. -/
theorem gegenteil_entfaellt (l : Lesart) (a : Seite) : vermutung857 l (some a) true none false = none := by
  cases l <;> rfl

/-- **Befund (§ 857 Satz 2, Wortlaut):** Wer eine gleich fortlaufende Mauer gleicher Höhe und Dicke unstreitig besitzt, wird für den ausschließenden Besitzer gehalten (Wortlaut, auch bei Benützung durch beide). -/
theorem satz2_ausschliessender_besitzer (a : Seite) : vermutung857 .wortlaut none false (some a) true = some (.allein a) := rfl

/-- **Befund (§ 857, Annahme):** Weisen die Vermutungen der Sätze 1 und 2 auf verschiedene Seiten, sagt der Paragraph nichts. -/
theorem widerstreit_keine_aussage (l : Lesart) : vermutung857 l (some .nachbarA) false (some .nachbarB) false = none := by
  cases l <;> rfl

/-- **Befund (Spannung zu § 857, RS0013904):** Die Lesarten weichen genau dann ab, wenn beide Nachbarn die Scheidewand benützen, eine Vermutung des Satzes 2 vorliegt und sie nicht schon vom (ungestörten) Satz 1 bestätigt wird. -/
theorem lesarten_857_weichen_ab_gdw (s1 : Option Seite) (g : Bool) (s2 : Option Seite) (b : Bool) :
    vermutung857 .wortlaut s1 g s2 b ≠ vermutung857 .rechtsprechung s1 g s2 b ↔
      (b = true ∧ s2 ≠ none ∧ (if g then none else s1) ≠ s2) := by
  cases b <;> cases g <;> rcases s1 with _ | a <;> rcases s2 with _ | y <;> (try cases a) <;> (try cases y) <;> decide

/-- Nicht-Leerheit: Die Lesarten bei Benützung durch beide und ohne Satz 1. -/
theorem beispiel_vermutung857 :
    vermutung857 .wortlaut none false (some .nachbarA) true = some (.allein .nachbarA) ∧
    vermutung857 .rechtsprechung none false (some .nachbarA) true = none ∧
    vermutung857 .rechtsprechung none false (some .nachbarA) false = some (.allein .nachbarA) := by
  decide

/-! ## § 858: Erhaltung der Mauer, Einschließung -/

/-- § 858 Satz 1: Ist der ausschließende Besitzer zur Neuaufführung der verfallenen Mauer oder Planke beziehungsweise zu ihrer Erhaltung in gutem Stand verpflichtet (das Modell unterscheidet beide nicht)? `schaden`: Durch die Öffnung ist für den Grenznachbarn Schaden zu befürchten (Wertung). Ist der Schaden feststehend nicht zu befürchten, besteht die Pflicht nicht („in der Regel nicht“, „nur dann“): `some false`. Bei feststehend zu befürchtendem Schaden: Wortlaut `none` („nur dann“ ist notwendige, keine hinreichende Bedingung); Rechtsprechung (RS0013892, RS0013895): `some true`. Ist der Schaden offen, sagt der Satz nichts (`none`). -/
def pflicht858 (l : Lesart) (schaden : Wertung) : Option Bool :=
  match schaden with
  | nein => some false
  | ja =>
    (match l with
     | .wortlaut => none
     | .rechtsprechung => some true)
  | offen => none

/-- **Befund (§ 858 Satz 1):** Ist kein Schaden für den Grenznachbarn zu befürchten, besteht weder eine Pflicht zur Neuaufführung noch zur Erhaltung. -/
theorem kein_schaden_keine_pflicht (l : Lesart) : pflicht858 l nein = some false := by
  cases l <;> rfl

/-- **Befund (§ 858 Satz 1, Wortlaut, „nur dann“):** Bei zu befürchtendem Schaden folgt aus dem Wortlaut allein keine Pflicht (notwendige, nicht hinreichende Bedingung). -/
theorem wortlaut_nur_dann_notwendig : pflicht858 .wortlaut ja = none := rfl

/-- **Befund (Spannung zu § 858 Satz 1, RS0013892):** Nach der Rechtsprechung besteht bei zu befürchtendem Schaden die Pflicht. -/
theorem rechtsprechung_schaden_pflicht : pflicht858 .rechtsprechung ja = some true := rfl

/-- **Befund (Spannung zu § 858 Satz 1):** Die Lesarten weichen genau dann ab, wenn der Schaden feststehend zu befürchten ist. -/
theorem lesarten_858_weichen_ab_gdw (s : Wertung) :
    pflicht858 .wortlaut s ≠ pflicht858 .rechtsprechung s ↔ s = ja := by
  cases s <;> decide

/-- Nicht-Leerheit: Alle Ausgänge beider Lesarten. -/
theorem beispiel_pflicht858 :
    pflicht858 .rechtsprechung ja = some true ∧ pflicht858 .wortlaut ja = none ∧
    pflicht858 .rechtsprechung nein = some false ∧ pflicht858 .rechtsprechung offen = none := by
  decide

/-- Wo der Eigentümer einschließt (§ 858 Satz 2). -/
inductive Lage where
  /-- Auf der rechten Seite seines Haupteinganges. -/
  | rechtsDesHaupteinganges
  /-- Auf einer anderen Seite: § 858 Satz 2 sagt dazu nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- § 858 Satz 2: Ist der Eigentümer zur Einschließung seines Raumes und zur Abteilung vom fremden Raum verpflichtet? Auf der rechten Seite seines Haupteinganges ja (`some true`); Rechtsprechung (RS0013899): nicht bei freiliegenden Äckern, Wiesen und Wäldern (`freiliegend`, `some false`); auf anderen Seiten sagt der Satz nichts (`none`). -/
def pflichtEinschliessung (l : Lesart) (lage : Lage) (freiliegend : Bool) : Option Bool :=
  match lage with
  | .andere => none
  | .rechtsDesHaupteinganges =>
    (match l with
     | .wortlaut => some true
     | .rechtsprechung => if freiliegend then some false else some true)

/-- **Befund (§ 858 Satz 2, Wortlaut):** Der Eigentümer ist auf der rechten Seite seines Haupteinganges zur Einschließung verpflichtet. -/
theorem wortlaut_rechts_pflicht (f : Bool) : pflichtEinschliessung .wortlaut .rechtsDesHaupteinganges f = some true := rfl

/-- **Befund (§ 858 Satz 2, Annahme):** Für andere Seiten sagt der Satz nichts. -/
theorem andere_seite_keine_aussage (l : Lesart) (f : Bool) : pflichtEinschliessung l .andere f = none := by
  cases l <;> rfl

/-- **Befund (Spannung zu § 858 Satz 2, RS0013899):** Die Lesarten weichen genau dann ab, wenn es um die rechte Seite geht und der Grund freiliegt. -/
theorem lesarten_einschliessung_weichen_ab_gdw (lage : Lage) (f : Bool) :
    pflichtEinschliessung .wortlaut lage f ≠ pflichtEinschliessung .rechtsprechung lage f ↔ (lage = .rechtsDesHaupteinganges ∧ f = true) := by
  cases lage <;> cases f <;> decide

/-- Nicht-Leerheit: Die Lesarten bei freiliegendem Grund und sonst. -/
theorem beispiel_einschliessung :
    pflichtEinschliessung .wortlaut .rechtsDesHaupteinganges true = some true ∧
    pflichtEinschliessung .rechtsprechung .rechtsDesHaupteinganges true = some false ∧
    pflichtEinschliessung .rechtsprechung .rechtsDesHaupteinganges false = some true ∧
    pflichtEinschliessung .rechtsprechung .andere true = none := by
  decide

end AustrianLawLean.ABGB.ScheidewandGrenzeinrichtung
