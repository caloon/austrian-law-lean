import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.VerwahrungHaftung

/-!
# Leihvertrag: Begriff, Bittleihe, Gebrauch, Rückstellung, Beweislast, Haftung und verlorenes Lehnstück (§§ 971–980 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 971 (`NOR12018700`), § 972 (`NOR12018701`), § 973 (`NOR12018702`), § 974 (`NOR12018703`), § 975 (`NOR12018704`), § 976 (`NOR12018705`), § 977 (`NOR12018706`), § 978 (`NOR12018707`), § 979 (`NOR12018708`), § 980 (`NOR12018709`). Die Haftung des Verwahrers, auf die § 979 verweist, steht in `VerwahrungHaftung`; die Erhaltungskosten (§ 981) und die weiteren Vorschriften sind nicht Teil dieses Moduls.

Zitate:
* **§ 971 ABGB:** „Wenn jemanden eine unverbrauchbare Sache bloß zum unentgeldlichen Gebrauche auf eine bestimmte Zeit übergeben wird; so entsteht ein Leihvertrag. Der Vertrag, wodurch man jemanden eine Sache zu leihen verspricht, ohne sie zu übergeben, ist zwar verbindlich, aber noch kein Leihvertrag.“
* **§ 972 ABGB:** „Der Entlehner erwirbt das Recht, den ordentlichen oder näher bestimmten Gebrauch von der Sache zu machen. Nach Verlauf der Zeit ist er verpflichtet, eben dieselbe Sache zurückzustellen.“
* **§ 973 ABGB:** „Wenn keine Zeit zur Zurückgabe festgesetzt, wohl aber die Absicht des Gebrauches bestimmt worden ist; so ist der Entlehner verbunden, mit dem Gebrauche nicht zu zögern, und die Sache so bald als möglich zurück zu geben.“
* **§ 974 ABGB:** „Hat man weder die Dauer, noch die Absicht des Gebrauches bestimmt; so entsteht kein wahrer Vertrag, sondern ein unverbindliches Bittleihen (Precarium), und der Verleiher kann die entlehnte Sache nach Willkühr zurückfordern.“
* **§ 975 ABGB:** „Bey einem Streite über die Dauer des Gebrauches muß der Entlehner das Recht auf den längern Gebrauch beweisen.“
* **§ 976 ABGB:** „Wenn gleich die verlehnte Sache vor Verlauf der Zeit und vor geendigtem Gebrauche dem Verleiher selbst unentbehrlich wird; so hat er ohne ausdrückliche Verabredung doch kein Recht, die Sache früher zurück zu nehmen.“
* **§ 977 ABGB:** „Der Entlehner ist zwar in der Regel berechtiget, die entlehnte Sache auch vor der bestimmten Zeit zurück zu geben: fällt aber die frühere Zurückgabe dem Verleiher beschwerlich; so kann sie wider seinen Willen nicht Statt finden.“
* **§ 978 ABGB:** „Wenn der Entlehner die geliehene Sache anders gebraucht, als es bedungen war, oder den Gebrauch derselben eigenmächtig einem Dritten gestattet; so ist er dem Verleiher verantwortlich; und dieser auch berechtiget, die Sache sogleich zurück zu fordern.“
* **§ 979 ABGB:** „Wird die geliehene Sache beschädiget, oder zu Grunde gerichtet; so muß der Entlehner nicht nur den zunächst durch sein Verschulden verursachten, sondern auch den zufälligen Schaden, den er durch eine widerrechtliche Handlung veranlaßt hat, so wie der Verwahrer einer Sache ersetzen (§. 965).“
* **§ 980 ABGB:** „Dadurch, daß der Entlehner für ein verlornes Lehnstück den Werth erlegt, hat er noch kein Recht, dasselbe, wenn es wieder gefunden wird, gegen den Willen des Eigenthümers für sich zu behalten, wenn dieser bereit ist, den empfangenen Werth zurück zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text: § 971 (46 Treffer), § 974 (66 Treffer), § 979 (15 Treffer): je die ersten zehn gelesen. § 972 (4 Treffer), § 973 (1 Treffer), § 975 (3 Treffer): alle gelesen. § 976, § 977, § 978, § 980: je 0 Treffer. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 971, OGH RS0019106** (`ECLI:AT:OGH0002:1967:RS0019106`): »Die Überlassung einer Wohnung zur unentgeltlichen Benützung, aber mit einer zeitlichen Begrenzung (hier: Dauer eines Bedarfes) ist Leihe.« Das stützt die weite Lesart der „bestimmten Zeit“ (`LesartZeit`). **RS0019159**: Unentgeltliche Überlassung eines Kraftfahrzeuges sei Leihvertrag. **RS0019081**: Werden Kunstgegenstände dem Veranstalter einer Ausstellung unentgeltlich für die Zeit der Ausstellung zur Verfügung gestellt, komme ein Leihvertrag zustande.
* **§ 971, OGH RS0016008** (`ECLI:AT:OGH0002:1949:RS0016008`): Die Entgeltlichkeit einer Wohnungsgemeinschaft spreche gegen die Annahme eines Leihverhältnisses oder eines Prekariums; das Prekarium sei eine Unterart des Leihvertrages, von dem es sich durch die Unverbindlichkeit des Vertrages für den Verleiher wesentlich unterscheide. **RS0019053**: Ob die Gegenleistungen Bestandzins oder Anerkennungszins sind, sei nach den Verhältnissen bei Vertragsabschluss zu beurteilen. **RS0025348**: Abgrenzung zwischen Bestandvertrag, Leihvertrag, Prekarium oder Innominatvertrag.
* **§ 971, OGH RS0011871** (`ECLI:AT:OGH0002:1965:RS0011871`, 40 Entscheidungen, zuletzt 2025): Obligatorische Rechtsverhältnisse (hier Wohnungsleihe) gingen bei einer Einzelnachfolge grundsätzlich nur bei einer entsprechenden Vereinbarung auf den Rechtsnachfolger über. **RS0018792**: Aufklärungspflicht des Übergebers (Leihe eines Kraftfahrzeuges ohne Versicherungsschutz). **RS0018886**, **RS0126306** (je gelesen): Dauerschuldverhältnisse, Verjährung. Nicht modelliert.
* **§ 972, OGH RS0019035** (`ECLI:AT:OGH0002:1988:RS0019035`): »Eine nicht dem Gesetz entsprechende Art der Verwendung stellt keinen ordentlichen, üblichen Gebrauch dar.« **RS0019043** (`ECLI:AT:OGH0002:1975:RS0019043`): »Der Entlehner haftet dem Verleiher für den verschuldeten Verlust der geliehenen Sache. Um haftungsfrei zu werden, muss er beweisen, dass er schuldlos ist.« **RS0019000**: Der Entlehner könne dem Verleiher den Mangel seines Eigentums nicht entgegenhalten. **RS0024348**: Der Entlehner hafte nach § 979 auch für Sachen, die im Rahmen des Leihvertrages übernommen wurden, deren Leihe aber nicht beabsichtigt war.
* **§ 974, OGH RS0019212** (`ECLI:AT:OGH0002:1981:RS0019212`, über 10 Entscheidungen, zuletzt 2025): »Auch das Prekarium ist ein Vertrag und zwar eine Abart der Leihe. Der Unterschied zu einem Leihvertrag im Sinne des § 971 ABGB besteht nur darin, dass der Verleiher die entlehnte Sache nach Willkür zurückfordern kann.« **RS0019221** (`ECLI:AT:OGH0002:1979:RS0019221`): »Die Gestattung der Benützung nur gegen jederzeitigen Widerruf ist das entscheidende Kriterium für die Annahme eine Prekariums im Sinne des § 974 ABGB.« **RS0020524** (`ECLI:AT:OGH0002:1963:RS0020524`): Kennzeichnend sei, dass keine Verbindlichkeit des Verleihers zur Gestattung des Gebrauches besteht, weil der Gebrauch »bloß gegen jederzeitigen Widerruf überlassen wurde.« Siehe Spannungen.
* **§ 974, OGH RS0019200** (`ECLI:AT:OGH0002:1966:RS0019200`, 28 Entscheidungen, zuletzt 2025): »Bittleihe wird nicht vermutet.« **RS0019196**: Das durch freie Widerruflichkeit gekennzeichnete Prekarium könne ausdrücklich vereinbart sein oder sich aus den Umständen ergeben. **RS0019187**: Die Entscheidung, ob ein Bittleihen vorliegt, sei eine revisible Rechtsfrage. **RS0019169**, **RS0019152**: Bezahlung der Betriebskosten und Geringfügigkeit des Entgelts. **RS0010416**: Räumungsanspruch gegen Dritte. Nicht modelliert.
* **§ 975, OGH RS0019153** (`ECLI:AT:OGH0002:1993:RS0019153`): »Der Verleiher braucht bei Rückforderung der Sache nur zu behaupten und zu beweisen, daß er die Sache dem Entlehner unentgeltlich zum Gebrauch übergeben hat.« **RS0024111** (`ECLI:AT:OGH0002:1959:RS0024111`): »Die Beweisregel des § 975 ABGB gilt auch für die im § 974 ABGB normierte Abgrenzung zwischen Prekarium und nicht frei widerrufbarem Vertrag.« **RS0019158**: Die Beweislast für die Behauptung, es liege kein Untervertrag, sondern ein Prekarium vor, trage der Räumungskläger.
* **§ 979, OGH RS0019188** (`ECLI:AT:OGH0002:1983:RS0019188`): »Wird ein entlehnter Gegenstand beschädigt, trifft den Entlehner die Beweislast, dass die Beschädigung ohne sein oder das Verschulden seines Erfüllungsgehilfen eintrat«. **RS0019050** (`ECLI:AT:OGH0002:1980:RS0019050`): Bei Haftung für gemischten Zufall hafte der Entlehner auch bei einer weiteren, nicht zu verantwortenden Zwischenursache, wenn der Schaden »ohne widerrechtliche Ausgangshandlung« nicht eingetreten wäre. **RS0020814**, **RS0019170**: Haftung für Personen, deren er sich bedient. **RS0112640**: Geldersatz für verschuldete, über gewöhnliche Abnützung hinausgehende Wertminderung.
* **§ 979, OGH RS0097229** (`ECLI:AT:OGH0002:1996:RS0097229`): »§ 979 ABGB ist dispositives Recht.« Die Haftung könne beschränkt werden, sofern der Haftungsausschluss nicht gegen die guten Sitten verstößt; auch eine betragliche Beschränkung auf eine Höchstsumme sei möglich. **RS0097236**, **RS0097233**: Vereinbarung einer Höchstsumme und Auslegung. **RS0019179**: Der Anspruch stehe dem Verleiher zu, auch wenn er nicht Eigentümer ist.

## Spannungen

**Wortlautfragen, die das Modell offenlässt:**
* § 971 sagt „auf eine bestimmte Zeit“; § 973 regelt den Fall, dass „keine Zeit zur Zurückgabe festgesetzt, wohl aber die Absicht des Gebrauches bestimmt worden ist“, und § 974 lässt das Bittleihen erst entstehen, wenn „weder die Dauer, noch die Absicht des Gebrauches bestimmt“ ist. Das Modell führt beide Lesarten (`LesartZeit`): nur die bestimmte Zeit (dann ist ein Vertrag mit bestimmter Absicht, aber ohne Zeit, von § 971 nicht erfasst) oder Zeit oder Gebrauchszweck (`lesarten_zeit_weichen_nur_ab`). RS0019106 (Dauer eines Bedarfes) stützt die weite Lesart; sie wird dort nicht als Auslegung des § 971 formuliert.
* § 972: „den ordentlichen oder näher bestimmten Gebrauch“; was ordentlich ist, sagt der Wortlaut nicht; RS0019035 verlangt, dass die Art der Verwendung dem Gesetz entspricht. Das Modell führt es als Eingaben (`ordentlicherGebrauch`).
* § 975 sagt „bey einem Streite über die Dauer des Gebrauches“; nach RS0024111 gilt die Regel auch für die Abgrenzung des Prekariums von einem nicht frei widerrufbaren Vertrag. Das Modell wendet die Beweisregel auf beide an (`dauerstreit975`).
* § 976 sagt „ohne ausdrückliche Verabredung doch kein Recht“; ob eine stillschweigende Verabredung genügt, sagt der Wortlaut nicht; das Modell fordert die ausdrückliche.
* § 977 sagt „in der Regel“; die Ausnahme ist die Beschwerlichkeit für den Verleiher, im Modell eine Wertung (`vorzeitigeRueckgabe977`).
* § 979: „so wie der Verwahrer einer Sache ersetzen (§. 965)“ lässt offen, ob jede widerrechtliche Handlung den Zufallsschaden zurechnet oder nur die Fälle des § 965 (Gebrauch, Weitergabe, Verzögerung). Das Modell führt beide Lesarten (`Lesart979`, `lesarten_979_weichen_nur_ab`). RS0019050 spricht von ‚gemischtem Zufall‘ bei ‚widerrechtlicher Ausgangshandlung‘, ohne § 965 zu nennen.
* § 979 sagt nichts über die Beweislast; RS0019188 und RS0019043 legen sie dem Entlehner auf (siehe die entsprechende Spannung zu § 964 in `VerwahrungHaftung`); das Modell führt es als Ausgang bei ungeklärter Ursache (`haftet979_ungeklaert`).

### Das Prekarium ist nach der Rechtsprechung ein Vertrag, entscheidend ist die jederzeitige Widerruflichkeit
**Art:** Höchstgericht

**Wortlaut:** § 974 „Hat man weder die Dauer, noch die Absicht des Gebrauches bestimmt; so entsteht kein wahrer Vertrag, sondern ein unverbindliches Bittleihen (Precarium), und der Verleiher kann die entlehnte Sache nach Willkühr zurückfordern.“ (`NOR12018703`)

**Rechtsprechung:** OGH RS0019212 (`ECLI:AT:OGH0002:1981:RS0019212`): »Auch das Prekarium ist ein Vertrag und zwar eine Abart der Leihe.« OGH RS0019221 (`ECLI:AT:OGH0002:1979:RS0019221`): »Die Gestattung der Benützung nur gegen jederzeitigen Widerruf ist das entscheidende Kriterium für die Annahme eine Prekariums im Sinne des § 974 ABGB.«

**Modell:** Der Wortlaut knüpft an die fehlende Bestimmung von Dauer und Zweck an, die Rechtsprechung an die jederzeitige Widerruflichkeit. `LesartBittleihe` führt beide Lesarten; sie weichen ab, wenn Dauer oder Zweck bestimmt sind und die Benützung dennoch nur gegen jederzeitigen Widerruf gestattet ist, und im umgekehrten Fall (`lesarten_bittleihe_weichen_nur_ab`, `prekarium_beispiele`).

## Befunde

* **§ 971: Ein Leihvertrag entsteht, wenn eine unverbrauchbare Sache bloß zum unentgeltlichen Gebrauch auf bestimmte Zeit übergeben wird (`leihvertrag_gdw`); das bloße Versprechen zu leihen ist verbindlich, aber kein Leihvertrag (`versprechen_kein_leihvertrag`); die Lesarten der „bestimmten Zeit“ weichen nur bei bestimmter Absicht ohne bestimmte Zeit ab (`lesarten_zeit_weichen_nur_ab`).**
* **§ 974: Sind weder Dauer noch Absicht bestimmt, ist es eine Bittleihe, die der Verleiher nach Willkür zurückfordern kann (`bittleihe_wortlaut`, `bittleihe_jederzeit`); in der Lesart der Rechtsprechung entscheidet die jederzeitige Widerruflichkeit (`lesarten_bittleihe_weichen_nur_ab`).**
* **§ 972: Der Entlehner darf den ordentlichen oder näher bestimmten Gebrauch machen (`gebrauchGedeckt_gdw`); ordentlich ist nur, was üblich und gesetzmäßig ist (`ordentlich_gdw`); zurückzustellen ist dieselbe Sache, nicht eine gleichwertige (`nur_dieselbe_sache`).**
* **§ 973: Ohne festgesetzte Zeit, aber bei bestimmter Absicht, ist die Sache nach Erledigung des Gebrauchs zurückzugeben (`faelligkeit973_gdw`).**
* **§ 975: Der Entlehner muss das Recht auf den längeren Gebrauch beweisen; gelingt es nicht, bleibt es bei der Darstellung des Verleihers (`dauerstreit975_gdw`).**
* **§§ 976, 978: Der Verleiher kann vorzeitig zurückfordern bei Bittleihe, ausdrücklicher Verabredung oder Verstoß des Entlehners; dass die Sache ihm unentbehrlich wurde, genügt nicht (`rueckforderung_gdw`, `unentbehrlich_unerheblich`); Verstoß gegen den Gebrauch oder eigenmächtige Überlassung an Dritte macht verantwortlich und erlaubt die sofortige Rückforderung (`verstoss_gdw`).**
* **§ 977: Der Entlehner darf vorzeitig zurückgeben, es sei denn, es fällt dem Verleiher beschwerlich (`vorzeitige_rueckgabe_nein`, `vorzeitige_rueckgabe_ja`, `vorzeitige_rueckgabe_offen`).**
* **§ 979: Der Entlehner ersetzt den verschuldeten Schaden und den Zufallsschaden, den er durch eine widerrechtliche Handlung veranlasst hat, bei ungeklärter Ursache nach der Beweislast (`haftet979_verschuldet`, `haftet979_ungeklaert`); die Lesarten weichen nur ab bei widerrechtlicher Handlung ohne Tatbestand des § 965 (`lesarten_979_weichen_nur_ab`); der Ersatz übersteigt weder den Schaden noch eine vereinbarte Höchstsumme (`ersatz_hoechstens_schaden`, `ersatz_hoechstens_grenze`).**
* **§ 980: Wer für ein verlorenes Lehnstück den Wert erlegt hat, darf es nicht gegen den Willen des Eigentümers behalten, wenn dieser bereit ist, den Wert zurückzugeben (`behalten980_gdw`).**

**Annahmen:** (1) Ob die Sache unverbrauchbar und unentgeltlich überlassen und übergeben wurde, ob eine Zeit oder ein Gebrauchszweck bestimmt ist, ob die Benützung nur gegen jederzeitigen Widerruf gestattet ist, die Art des Gebrauchs, ob Verabredungen getroffen wurden, ob ein Verstoß vorliegt, die Ursache des Schadens, Beträge in Cent und alle übrigen Voraussetzungen ohne Wertung sind Tatsachen und Eingaben. (2) „Beschwerlich“ (§ 977) ist eine Wertung (`ja`, `nein`, `offen`). (3) Der Verleiher darf nur vorzeitig zurückfordern, wenn eine der genannten Voraussetzungen vorliegt; „darf nicht“ heißt hier nur: Nach den Vorschriften dieses Moduls nicht. (4) `nichtErfasst` heißt nur: Die Vorschrift trifft keine Aussage.

## Nicht modelliert

* § 971: Abgrenzung zu Bestand, Prekarium und Innominatvertrag (RS0025348, RS0019053, RS0016008), Einzelnachfolge (RS0011871), Aufklärungspflichten (RS0018792), Dauerschuldverhältnisse (RS0018886).
* § 972: Gebrauch im Einzelfall, Eigentumsmangel des Verleihers (RS0019000), Sachen, deren Leihe nicht beabsichtigt war (RS0024348).
* § 973: „nicht zögern“ und „so bald als möglich“ (unbestimmte Begriffe).
* § 974: Räumungsverfahren und Dritte (RS0010416), Entgelt (RS0019169, RS0019152), Revisibilität (RS0019187), Beweis des Prekariums im Einzelfall (RS0019196, RS0019200).
* § 979: Erfüllungsgehilfen (RS0020814, RS0019170), Zwischenursachen beim gemischten Zufall (RS0019050), Haftungsausschluss bei grober Fahrlässigkeit (RS0097229), Wertminderung (RS0112640).
* § 980: die Fälle, in denen der Eigentümer nicht bereit ist, den Wert zurückzugeben.
* §§ 976, 977, 978, 980: keine Rechtsprechung abgefragt gefunden (0 Treffer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 971 bis 980 ABGB, OGH RS0019106, RS0019212 | `lesarten_zeit_weichen_nur_ab`, `lesarten_bittleihe_weichen_nur_ab`, `lesarten_979_weichen_nur_ab`

namespace AustrianLawLean.ABGB.Leihvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.VerwahrungHaftung

/-! ## Begriff des Leihvertrages und Bittleihe (§§ 971, 974 ABGB) -/

/-- Wie die „bestimmte Zeit“ des § 971 gelesen wird (siehe Spannungen). -/
inductive LesartZeit where
  /-- Nur die bestimmte Zeit. -/
  | nurBestimmteZeit
  /-- Die bestimmte Zeit oder ein bestimmter Gebrauchszweck (§§ 973, 974). -/
  | zeitOderGebrauchszweck
  deriving DecidableEq, Repr

/-- Wie die Bittleihe abgegrenzt wird (siehe Spannungen). -/
inductive LesartBittleihe where
  /-- Wortlaut des § 974: weder Dauer noch Absicht des Gebrauchs bestimmt. -/
  | wortlaut
  /-- Rechtsprechung (RS0019221, RS0020524): Gebrauch nur gegen jederzeitigen Widerruf überlassen. -/
  | jederzeitigerWiderruf
  deriving DecidableEq, Repr

/-- Die Lage bei der Überlassung einer Sache (§§ 971, 974). Keine Voreinstellungen. -/
structure Ueberlassung where
  /-- Die Sache ist unverbrauchbar. -/
  unverbrauchbar : Bool
  /-- Die Überlassung ist unentgeltlich. -/
  unentgeltlich : Bool
  /-- Die Sache wurde übergeben. -/
  uebergeben : Bool
  /-- Das Verleihen wurde versprochen. -/
  versprochen : Bool
  /-- Die Dauer (Zeit) ist bestimmt. -/
  zeitBestimmt : Bool
  /-- Die Absicht des Gebrauchs ist bestimmt. -/
  zweckBestimmt : Bool
  /-- Der Gebrauch wurde nur gegen jederzeitigen Widerruf überlassen. -/
  nurGegenJederzeitigenWiderruf : Bool
  deriving DecidableEq, Repr

/-- Einordnung nach §§ 971, 974. -/
inductive Einordnung971 where
  /-- „so entsteht ein Leihvertrag“. -/
  | leihvertrag
  /-- „ein unverbindliches Bittleihen (Precarium)“. -/
  | bittleihe
  /-- Das Versprechen ist „zwar verbindlich, aber noch kein Leihvertrag“. -/
  | verbindlichesVersprechenKeinLeihvertrag
  /-- Die Vorschriften treffen keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- §§ 971, 974: Wird jemandem eine unverbrauchbare Sache bloß zum unentgeltlichen Gebrauch auf eine bestimmte Zeit übergeben, entsteht ein
    Leihvertrag; das Versprechen zu leihen ohne Übergabe ist verbindlich, aber kein Leihvertrag; sind weder Dauer noch Absicht des Gebrauchs
    bestimmt, entsteht ein unverbindliches Bittleihen. -/
def Ueberlassung.einordnung (lz : LesartZeit) (lb : LesartBittleihe) (u : Ueberlassung) : Einordnung971 :=
  if !u.unverbrauchbar || !u.unentgeltlich then .nichtErfasst
  else if !u.uebergeben then (if u.versprochen then .verbindlichesVersprechenKeinLeihvertrag else .nichtErfasst)
  else if (match lb with
      | .wortlaut => !u.zeitBestimmt && !u.zweckBestimmt
      | .jederzeitigerWiderruf => u.nurGegenJederzeitigenWiderruf) then .bittleihe
  else if (match lz with
      | .nurBestimmteZeit => u.zeitBestimmt
      | .zeitOderGebrauchszweck => u.zeitBestimmt || u.zweckBestimmt) then .leihvertrag
  else .nichtErfasst

/-- **Befund (§ 971):** Ein Leihvertrag entsteht genau dann, wenn eine unverbrauchbare Sache unentgeltlich übergeben wird, die Zeit bestimmt ist
    und keine Bittleihe vorliegt (Lesart: nur die bestimmte Zeit; Wortlaut der Bittleihe). -/
theorem leihvertrag_gdw (u : Ueberlassung) :
    u.einordnung .nurBestimmteZeit .wortlaut = .leihvertrag ↔
      u.unverbrauchbar = true ∧ u.unentgeltlich = true ∧ u.uebergeben = true ∧ u.zeitBestimmt = true := by
  obtain ⟨a, b, c, d, e, f, g⟩ := u
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp [Ueberlassung.einordnung]

/-- **Befund (§ 971 Satz 2):** Das Versprechen, eine Sache zu leihen, ohne sie zu übergeben, ist verbindlich, aber kein Leihvertrag. -/
theorem versprechen_kein_leihvertrag (lz : LesartZeit) (lb : LesartBittleihe) (z p w : Bool) :
    (Ueberlassung.mk true true false true z p w).einordnung lz lb = .verbindlichesVersprechenKeinLeihvertrag := by
  simp [Ueberlassung.einordnung]

/-- **Befund (Lesarten zu § 971):** Die Lesarten der „bestimmten Zeit“ weichen nur ab, wenn die Zeit nicht, der Zweck aber bestimmt ist (bei
    übergebener, unverbrauchbarer, unentgeltlicher Sache und ohne Bittleihe). -/
theorem lesarten_zeit_weichen_nur_ab (lb : LesartBittleihe) (u : Ueberlassung)
    (h : u.einordnung .nurBestimmteZeit lb ≠ u.einordnung .zeitOderGebrauchszweck lb) :
    u.unverbrauchbar = true ∧ u.unentgeltlich = true ∧ u.uebergeben = true ∧ u.zeitBestimmt = false ∧ u.zweckBestimmt = true := by
  obtain ⟨a, b, c, d, e, f, g⟩ := u
  cases lb <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp_all [Ueberlassung.einordnung]

/-- **Befund (§ 974):** Sind weder Dauer noch Absicht bestimmt, ist es (nach dem Wortlaut) eine Bittleihe, in beiden Lesarten der Zeit. -/
theorem bittleihe_wortlaut (lz : LesartZeit) (w : Bool) :
    (Ueberlassung.mk true true true false false false w).einordnung lz .wortlaut = .bittleihe := by
  cases lz <;> simp [Ueberlassung.einordnung]

/-- **Befund (Lesarten zu § 974):** Die Lesarten der Bittleihe weichen nur ab, wenn der Wortlaut (weder Zeit noch Zweck) und die Widerruflichkeit
    auseinanderfallen. -/
theorem lesarten_bittleihe_weichen_nur_ab (lz : LesartZeit) (u : Ueberlassung)
    (h : u.einordnung lz .wortlaut ≠ u.einordnung lz .jederzeitigerWiderruf) :
    u.unverbrauchbar = true ∧ u.unentgeltlich = true ∧ u.uebergeben = true ∧
      ((u.zeitBestimmt = false ∧ u.zweckBestimmt = false) ↔ u.nurGegenJederzeitigenWiderruf = false) := by
  obtain ⟨a, b, c, d, e, f, g⟩ := u
  cases lz <;> cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp_all [Ueberlassung.einordnung]

/-- Beispiele (alle Ausgänge): Leihvertrag, Bittleihe, Versprechen, nicht erfasst; Prekarium nach der Rechtsprechung. -/
theorem prekarium_beispiele :
    (Ueberlassung.mk true true true false true true false).einordnung .nurBestimmteZeit .wortlaut = .leihvertrag ∧
    (Ueberlassung.mk true true true false false false true).einordnung .nurBestimmteZeit .wortlaut = .bittleihe ∧
    (Ueberlassung.mk true true false true true true false).einordnung .nurBestimmteZeit .wortlaut = .verbindlichesVersprechenKeinLeihvertrag ∧
    (Ueberlassung.mk false true true false true true false).einordnung .nurBestimmteZeit .wortlaut = .nichtErfasst ∧
    (Ueberlassung.mk true true true false true true true).einordnung .nurBestimmteZeit .wortlaut = .leihvertrag ∧
    (Ueberlassung.mk true true true false true true true).einordnung .nurBestimmteZeit .jederzeitigerWiderruf = .bittleihe ∧
    (Ueberlassung.mk true true true false false true false).einordnung .nurBestimmteZeit .wortlaut = .nichtErfasst ∧
    (Ueberlassung.mk true true true false false true false).einordnung .zeitOderGebrauchszweck .wortlaut = .leihvertrag := by
  decide

/-! ## Gebrauch und Rückstellung (§§ 972, 973 ABGB) -/

/-- § 972 und RS0019035: Ordentlich ist der Gebrauch, wenn er üblich ist und dem Gesetz entspricht. -/
def ordentlicherGebrauch (ueblich gesetzmaessig : Bool) : Bool := ueblich && gesetzmaessig

/-- **Befund (RS0019035):** Ordentlicher Gebrauch genau dann, wenn üblich und gesetzmäßig. -/
theorem ordentlich_gdw (u g : Bool) : ordentlicherGebrauch u g = true ↔ u = true ∧ g = true := by
  cases u <;> cases g <;> simp [ordentlicherGebrauch]

/-- § 972 Satz 1: Der Entlehner erwirbt das Recht, den ordentlichen oder näher bestimmten Gebrauch zu machen. Ist der Gebrauch näher bestimmt,
    muss er sich daran halten; sonst genügt der ordentliche. -/
def gebrauchGedeckt (naeherBestimmt haeltBestimmungEin ordentlich : Bool) : Bool :=
  if naeherBestimmt then haeltBestimmungEin else ordentlich

/-- **Befund (§ 972):** Gedeckt ist der Gebrauch genau dann, wenn er bei näherer Bestimmung der Bestimmung, sonst dem ordentlichen Gebrauch entspricht. -/
theorem gebrauchGedeckt_gdw (n h o : Bool) :
    gebrauchGedeckt n h o = true ↔ (n = true ∧ h = true) ∨ (n = false ∧ o = true) := by
  cases n <;> cases h <;> cases o <;> simp [gebrauchGedeckt]

/-- § 972 Satz 2: Nach Verlauf der Zeit ist der Entlehner verpflichtet, eben dieselbe Sache zurückzustellen. -/
def rueckstellungErfuellt972 (dieselbeSache _gleichwertigeErsatzsache : Bool) : Bool :=
  dieselbeSache

/-- **Befund (§ 972):** Zurückzustellen ist dieselbe Sache; eine gleichwertige Ersatzsache genügt nicht. -/
theorem nur_dieselbe_sache (e : Bool) :
    rueckstellungErfuellt972 true e = true ∧ rueckstellungErfuellt972 false e = false := by
  cases e <;> decide

/-- Fälligkeit nach § 973. -/
inductive Faelligkeit973 where
  /-- Die Rückgabe ist noch nicht fällig (der Gebrauch ist nicht erledigt). -/
  | nochNichtFaellig
  /-- Der Entlehner muss die Sache so bald als möglich zurückgeben. -/
  | faelligNachGebrauch
  /-- § 973 trifft keine Aussage (eine Zeit ist festgesetzt oder auch der Zweck nicht bestimmt). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 973: Ist keine Zeit zur Zurückgabe festgesetzt, wohl aber die Absicht des Gebrauchs bestimmt, ist der Entlehner verbunden, mit dem Gebrauch
    nicht zu zögern und die Sache so bald als möglich zurückzugeben. -/
def faelligkeit973 (zeitFestgesetzt zweckBestimmt gebrauchErledigt : Bool) : Faelligkeit973 :=
  if zeitFestgesetzt || !zweckBestimmt then .nichtErfasst
  else if gebrauchErledigt then .faelligNachGebrauch else .nochNichtFaellig

/-- **Befund (§ 973):** Fällig nach dem Gebrauch genau dann, wenn keine Zeit festgesetzt, der Zweck bestimmt und der Gebrauch erledigt ist. -/
theorem faelligkeit973_gdw (z b g : Bool) :
    faelligkeit973 z b g = .faelligNachGebrauch ↔ z = false ∧ b = true ∧ g = true := by
  cases z <;> cases b <;> cases g <;> simp [faelligkeit973]

/-! ## Beweislast bei Streit über die Dauer (§ 975 ABGB) -/

/-- Ausgang eines Streits über die Dauer des Gebrauchs. -/
inductive Dauerstreit where
  /-- Das Recht auf den längeren Gebrauch ist bewiesen. -/
  | laengererGebrauch
  /-- Das Recht auf den längeren Gebrauch ist nicht bewiesen: Es bleibt bei der Darstellung des Verleihers. -/
  | dauerNachVerleiher
  deriving DecidableEq, Repr

/-- § 975: Bei einem Streit über die Dauer des Gebrauchs muss der Entlehner das Recht auf den längeren Gebrauch beweisen. -/
def dauerstreit975 (entlehnerBeweistLaengerenGebrauch : Bool) : Dauerstreit :=
  if entlehnerBeweistLaengerenGebrauch then .laengererGebrauch else .dauerNachVerleiher

/-- **Befund (§ 975):** Der längere Gebrauch gilt genau dann, wenn ihn der Entlehner beweist. -/
theorem dauerstreit975_gdw (b : Bool) : dauerstreit975 b = .laengererGebrauch ↔ b = true := by
  cases b <;> simp [dauerstreit975]

/-! ## Rückforderung durch den Verleiher (§§ 974, 976, 978 ABGB) -/

/-- Die Lage zur Rückforderung. Keine Voreinstellungen. -/
structure Lage976 where
  /-- Einordnung des Vertrages nach §§ 971, 974. -/
  einordnung : Einordnung971
  /-- Der Verleiher hat sich ausdrücklich das Recht zur früheren Rücknahme verabredet. -/
  ausdruecklicheVerabredung : Bool
  /-- Der Entlehner hat gegen § 978 verstoßen (anderer Gebrauch oder eigenmächtige Überlassung an Dritte). -/
  verstoss978 : Bool
  /-- Die Sache ist dem Verleiher selbst unentbehrlich geworden. -/
  unentbehrlichGeworden : Bool
  deriving DecidableEq, Repr

/-- Ausgang der Rückforderung. -/
inductive Rueckforderung where
  /-- Der Verleiher darf die Sache vor Zeitablauf und Gebrauchsende zurückfordern. -/
  | darfVorzeitigZurueckfordern
  /-- Der Verleiher darf es nach diesen Vorschriften nicht (§ 976). -/
  | darfNichtVorzeitig
  /-- Keine Aussage (kein Leihvertrag und keine Bittleihe). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- §§ 974, 976, 978: Bei der Bittleihe kann der Verleiher die Sache nach Willkür zurückfordern; beim Leihvertrag hat er, auch wenn die Sache ihm
    unentbehrlich wird, ohne ausdrückliche Verabredung kein Recht, sie früher zurückzunehmen; bei anderem Gebrauch oder eigenmächtiger
    Überlassung an Dritte darf er sie sogleich zurückfordern. -/
def Lage976.rueckforderung (l : Lage976) : Rueckforderung :=
  match l.einordnung with
  | .bittleihe => .darfVorzeitigZurueckfordern
  | .leihvertrag => if l.ausdruecklicheVerabredung || l.verstoss978 then .darfVorzeitigZurueckfordern else .darfNichtVorzeitig
  | _ => .nichtErfasst

/-- **Befund (§§ 974, 976, 978):** Beim Leihvertrag darf der Verleiher vorzeitig zurückfordern genau dann, wenn eine ausdrückliche Verabredung oder
    ein Verstoß des Entlehners vorliegt. -/
theorem rueckforderung_gdw (a v u : Bool) :
    (Lage976.mk .leihvertrag a v u).rueckforderung = .darfVorzeitigZurueckfordern ↔ a = true ∨ v = true := by
  cases a <;> cases v <;> cases u <;> simp [Lage976.rueckforderung]

/-- **Befund (§ 976):** Dass die Sache dem Verleiher unentbehrlich wurde, ändert nichts. -/
theorem unentbehrlich_unerheblich (l : Lage976) (b : Bool) : { l with unentbehrlichGeworden := b }.rueckforderung = l.rueckforderung := by
  rfl

/-- **Befund (§ 974):** Die Bittleihe kann der Verleiher jederzeit zurückfordern. -/
theorem bittleihe_jederzeit (a v u : Bool) : (Lage976.mk .bittleihe a v u).rueckforderung = .darfVorzeitigZurueckfordern := by
  rfl

/-- Folge eines Verstoßes nach § 978. -/
inductive Folge978 where
  /-- Der Entlehner ist verantwortlich und der Verleiher kann die Sache sogleich zurückfordern. -/
  | verantwortlichUndSofortRueckforderung
  /-- § 978 trifft keine Aussage. -/
  | keineFolge
  deriving DecidableEq, Repr

/-- § 978: Gebraucht der Entlehner die Sache anders, als bedungen war, oder gestattet er den Gebrauch eigenmächtig einem Dritten, ist er dem
    Verleiher verantwortlich, und dieser kann die Sache sogleich zurückfordern. -/
def folge978 (gebrauchGedeckt drittemEigenmaechtigGestattet : Bool) : Folge978 :=
  if !gebrauchGedeckt || drittemEigenmaechtigGestattet then .verantwortlichUndSofortRueckforderung else .keineFolge

/-- **Befund (§ 978):** Verantwortlich ist der Entlehner genau dann, wenn der Gebrauch nicht gedeckt war oder er ihn eigenmächtig einem Dritten
    gestattet hat. -/
theorem verstoss_gdw (g d : Bool) :
    folge978 g d = .verantwortlichUndSofortRueckforderung ↔ g = false ∨ d = true := by
  cases g <;> cases d <;> simp [folge978]

/-! ## Vorzeitige Rückgabe durch den Entlehner (§ 977 ABGB) -/

/-- § 977: Der Entlehner ist in der Regel berechtigt, die Sache auch vor der bestimmten Zeit zurückzugeben; fällt dies dem Verleiher beschwerlich,
    kann es gegen seinen Willen nicht stattfinden. Ergebnis (Wertung): Darf der Entlehner vorzeitig zurückgeben? -/
def vorzeitigeRueckgabe977 (beschwerlichFuerVerleiher : Wertung) : Wertung := nicht beschwerlichFuerVerleiher

/-- **Befund (§ 977):** Ist die frühere Rückgabe dem Verleiher beschwerlich, darf der Entlehner nicht. -/
theorem vorzeitige_rueckgabe_nein : vorzeitigeRueckgabe977 .ja = .nein := by
  rfl

/-- **Befund (§ 977):** Ist sie ihm nicht beschwerlich, darf er. -/
theorem vorzeitige_rueckgabe_ja : vorzeitigeRueckgabe977 .nein = .ja := by
  rfl

/-- **Befund (§ 977):** Ist die Beschwerlichkeit offen, bleibt es offen. -/
theorem vorzeitige_rueckgabe_offen : vorzeitigeRueckgabe977 .offen = .offen := by
  rfl

/-! ## Haftung des Entlehners (§ 979 ABGB) -/

/-- Wie die Verweisung auf den Verwahrer (§ 965) gelesen wird. -/
inductive Lesart979 where
  /-- Jede widerrechtliche Handlung des Entlehners rechnet den Zufallsschaden zu. -/
  | jedeWiderrechtlicheHandlung
  /-- Nur die Fälle des § 965: Gebrauch, Weitergabe an einen Dritten ohne Not, Verzögerung der Zurückstellung. -/
  | nurFaelleVon965
  deriving DecidableEq, Repr

/-- Ursache des Schadens an der geliehenen Sache. -/
inductive Ursache979 where
  /-- Verschuldet. -/
  | verschuldet
  /-- Zufall. -/
  | zufall
  /-- Nicht geklärt. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Ein Schaden an der geliehenen Sache. Keine Voreinstellungen. -/
structure Schaden979 where
  /-- Ursache. -/
  ursache : Ursache979
  /-- Der Entlehner hat den Schaden durch eine widerrechtliche Handlung veranlasst. -/
  widerrechtlicheHandlungVeranlasst : Bool
  /-- Die Umstände des § 965. -/
  umstaende : Umstaende965
  deriving DecidableEq, Repr

/-- § 979: Wird die geliehene Sache beschädigt oder zugrunde gerichtet, muss der Entlehner nicht nur den durch sein Verschulden verursachten,
    sondern auch den zufälligen Schaden, den er durch eine widerrechtliche Handlung veranlasst hat, wie der Verwahrer ersetzen. Bei
    ungeklärter Ursache trifft ihn die Beweislast (RS0019188, RS0019043). -/
def haftet979 (l : Lesart979) (ls : LesartSonderschaden) (s : Schaden979) : Bool :=
  match s.ursache with
  | .verschuldet => true
  | .ungeklaert => true
  | .zufall =>
    match l with
    | .jedeWiderrechtlicheHandlung => s.widerrechtlicheHandlungVeranlasst
    | .nurFaelleVon965 => s.umstaende.zugerechnet ls

/-- **Befund (§ 979):** Für den verschuldeten Schaden haftet der Entlehner immer. -/
theorem haftet979_verschuldet (l : Lesart979) (ls : LesartSonderschaden) (w : Bool) (u : Umstaende965) :
    haftet979 l ls ⟨.verschuldet, w, u⟩ = true := by
  rfl

/-- **Befund (§ 979, Beweislast nach RS0019188):** Bei ungeklärter Ursache haftet der Entlehner. -/
theorem haftet979_ungeklaert (l : Lesart979) (ls : LesartSonderschaden) (w : Bool) (u : Umstaende965) :
    haftet979 l ls ⟨.ungeklaert, w, u⟩ = true := by
  rfl

/-- **Befund (Lesarten zu § 979):** Die Lesarten weichen nur ab, wenn ein Zufallsschaden vorliegt und widerrechtliche Handlung und die Umstände des
    § 965 auseinanderfallen. -/
theorem lesarten_979_weichen_nur_ab (ls : LesartSonderschaden) (s : Schaden979)
    (h : haftet979 .jedeWiderrechtlicheHandlung ls s ≠ haftet979 .nurFaelleVon965 ls s) :
    s.ursache = .zufall ∧ s.widerrechtlicheHandlungVeranlasst ≠ s.umstaende.zugerechnet ls := by
  obtain ⟨u, w, um⟩ := s
  cases u <;> simp_all [haftet979]

/-- Beispiele (alle Ausgänge). -/
theorem haftet979_beispiele :
    haftet979 .jedeWiderrechtlicheHandlung .fuerAlleDrei ⟨.zufall, true, ⟨false, false, false, false⟩⟩ = true ∧
    haftet979 .nurFaelleVon965 .fuerAlleDrei ⟨.zufall, true, ⟨false, false, false, false⟩⟩ = false ∧
    haftet979 .nurFaelleVon965 .fuerAlleDrei ⟨.zufall, true, ⟨true, false, false, true⟩⟩ = true ∧
    haftet979 .nurFaelleVon965 .fuerAlleDrei ⟨.zufall, false, ⟨false, false, false, false⟩⟩ = false ∧
    haftet979 .jedeWiderrechtlicheHandlung .fuerAlleDrei ⟨.zufall, false, ⟨true, false, false, true⟩⟩ = false := by
  decide

/-- Der Ersatz in Cent: höchstens der Schaden, bei vereinbarter Höchstsumme höchstens diese (RS0097229: § 979 ist dispositives Recht). -/
def ersatz979Cent (haftet : Bool) (schadenCent : Nat) (vereinbarteHoechstsummeCent : Option Nat) : Nat :=
  if haftet then
    match vereinbarteHoechstsummeCent with
    | none => schadenCent
    | some g => min schadenCent g
  else 0

/-- **Befund (RS0097229):** Der Ersatz übersteigt den Schaden nie. -/
theorem ersatz_hoechstens_schaden (h : Bool) (s : Nat) (g : Option Nat) : ersatz979Cent h s g ≤ s := by
  unfold ersatz979Cent
  split <;> try omega
  split <;> omega

/-- **Befund (RS0097229):** Bei vereinbarter Höchstsumme übersteigt der Ersatz sie nie. -/
theorem ersatz_hoechstens_grenze (h : Bool) (s g : Nat) : ersatz979Cent h s (some g) ≤ g := by
  unfold ersatz979Cent
  split <;> simp <;> omega

/-! ## Verlorenes Lehnstück (§ 980 ABGB) -/

/-- Ausgang nach § 980. -/
inductive Behalten980 where
  /-- Der Entlehner hat kein Recht, das Lehnstück gegen den Willen des Eigentümers zu behalten. -/
  | keinRechtZuBehalten
  /-- § 980 trifft keine Aussage. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 980: Dadurch, dass der Entlehner für ein verlorenes Lehnstück den Wert erlegt, hat er noch kein Recht, es, wenn es wieder gefunden wird, gegen
    den Willen des Eigentümers für sich zu behalten, wenn dieser bereit ist, den empfangenen Wert zurückzugeben. -/
def behalten980 (wertErlegt wiedergefunden eigentuemerBereitWertZurueckzugeben : Bool) : Behalten980 :=
  if wertErlegt && wiedergefunden && eigentuemerBereitWertZurueckzugeben then .keinRechtZuBehalten else .nichtErfasst

/-- **Befund (§ 980):** Kein Recht zu behalten genau dann, wenn der Wert erlegt, das Stück wiedergefunden und der Eigentümer bereit ist, den Wert
    zurückzugeben. -/
theorem behalten980_gdw (a b c : Bool) :
    behalten980 a b c = .keinRechtZuBehalten ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> simp [behalten980]

end AustrianLawLean.ABGB.Leihvertrag
