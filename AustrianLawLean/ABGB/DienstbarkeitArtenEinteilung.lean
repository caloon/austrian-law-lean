import AustrianLawLean.ABGB.Dienstbarkeiten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstbarkeiten: Einteilung in Grunddienstbarkeiten und persönliche, Feld- und Haus-Servituten, Arten, unregelmäßige Servituten (§§ 473 bis 479 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 473 (`NOR12018201`, „Eintheilung der Dienstbarkeiten in Grunddienstbarkeiten und persönliche“), § 474 (`NOR12018202`, „in Feld- und Haus-Servituten“), § 475 (`NOR12018203`), § 476 (`NOR12018204`), § 477 (`NOR12018205`), § 478 (`NOR12018206`), § 479 (`NOR12018207`). Begriff, Regelinhalt, Gebrauch, Wohnung und die Klagen stehen in `ABGB.Dienstbarkeiten`; Erwerb und Titel in `ABGB.DienstbarkeitErwerbTitelModus`; der Inhalt einzelner Servituten in `ABGB.FensterrechtDachtraufe`, `ABGB.WegWasserServitutInhalt` und `ABGB.WeiderechtTriebvieh`.

Zitate:
* **§ 473 ABGB:** „Wird das Recht der Dienstbarkeit mit dem Besitze eines Grundstückes zu dessen vortheilhafteren oder bequemeren Benützung verknüpft; so entsteht eine Grunddienstbarkeit; außer dem ist die Dienstbarkeit persönlich.“
* **§ 474 ABGB:** „Grunddienstbarkeiten setzen zwey Grundbesitzer voraus, deren Einem als Verpflichteten das dienstbare; dem Andern als Berechtigten das herrschende Gut gehört. Das herrschende Grundstück ist entweder zur Landwirthschaft oder zu einem andern Gebrauche bestimmt; daher unterscheidet man auch die Feld- und Haus-Servituten.“
* **§ 475 ABGB:** „Die Haus-Servituten sind gewöhnlich: 1) Das Recht, eine Last seines Gebäudes auf ein fremdes Gebäude zu setzen; 2) Einen Balken oder Sparren in eine fremde Wand einzufügen; 3) Ein Fenster in der fremden Wand zu öffnen; es sey des Lichtes oder der Aussicht wegen; 4) Ein Dach oder einen Erker über des Nachbars Luftraum zu bauen; 5) Den Rauch durch des Nachbars Schorstein zu führen; 6) Die Dachtraufe auf fremden Grund zu leiten; 7) Flüssigkeiten auf des Nachbars Grund zu gießen oder durchzuführen. Durch diese und ähnliche Haus-Servituten wird ein Hausbesitzer befugt, etwas auf dem Grunde seines Nachbars vorzunehmen, was dieser dulden muß.“
* **§ 476 ABGB:** „Durch andere Haus-Servituten wird der Besitzer des dienstbaren Grundes verpflichtet, etwas zu unterlassen, was ihm sonst zu thun frey stand. Dergleichen sind: 8) Sein Haus nicht zu erhöhen; 9) Es nicht niedriger zu machen; 10) Dem herrschenden Gebäude Licht und Luft; 11) Oder Aussicht nicht zu benehmen; 12) Die Dachtraufe seines Hauses von dem Grunde des Nachbars, dem sie zur Bewässerung seines Gartens oder zur Füllung seiner Cisterne, oder auf eine andere Art nützlich seyn kann, nicht abzuleiten.“
* **§ 477 ABGB:** „Die vorzüglichen Feld-Servituten sind: 1) das Recht, einen Fußsteig, Viehtrieb oder Fahrweg auf fremden Grund und Boden zu halten; 2) das Wasser zu schöpfen, das Vieh zu tränken, das Wasser ab- und herzuleiten; 3) das Vieh zu hüthen und zu weiden; 4) Holz zu fällen, verdorrte Aeste und Reiser zu sammeln, Eicheln zu lesen, Laub zu rechen; 5) zu jagen, zu fischen, Vögel zu fangen; 6) Steine zu brechen, Sand zu graben, Kalk zu brennen.“
* **§ 478 ABGB:** „Die persönlichen Servituten sind: der nöthige Gebrauch einer Sache; die Fruchtnießung; und die Wohnung.“
* **§ 479 ABGB:** „Es können aber auch Dienstbarkeiten, welche an sich Grunddienstbarkeiten sind, der Person allein; oder, es können Begünstigungen, die ordentlicher Weise Servituten sind, nur bloß auf Widerrufen zugestanden werden. Die Abweichungen von der Natur einer Servitut werden jedoch nicht vermuthet; wer sie behauptet, dem liegt der Beweis ob.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, jeweils Justiz, mit Text: § 473 (48 Treffer), § 474 (23), § 476 (19), § 477 (35), § 479 (61): je die ersten zehn gelesen. § 475 (6 Treffer) und § 478 (9 Treffer): alle gelesen. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 473, OGH RS0011556** (`ECLI:AT:OGH0002:1980:RS0011556`, zuletzt 2026): »Persönliche Dienstbarkeiten haben als Subjekt eine bestimmte Person, der ein Vorteil verschafft werden soll. Das aus der Dienstbarkeit erfließende Recht endet daher spätestens mit dem Tod des Berechtigten, wenn nicht die Erstreckung des Rechtes auf die Erben ausdrücklich bedungen wurde. Bei den Grunddienstbarkeiten steht das Recht hingegen dem jeweiligen Eigentümer einer bestimmten Liegenschaft (des herrschenden Gutes) zu.« Im Modell: `endetMitTodDesBerechtigten`, `tod_des_berechtigten`.
* **§ 473, OGH RS0011582** (`ECLI:AT:OGH0002:1978:RS0011582`): »Eine Dienstbarkeit kann nur bestehen, wenn sie für das herrschende Grundstück nützlich und bequem ist, und erlischt, wenn sie zwecklos wird.« **RS0011593**: Bei der Beurteilung des Utilitätserfordernisses sei kein strenger Maßstab anzuwenden. **RS0011597**: Die Grunddienstbarkeit müsse nur der vorteilhafteren oder bequemeren Benützung des herrschenden Grundstücks dienen, auch wenn ihre Ausübung nur über andere zwischen den Grundstücken liegende Parzellen möglich ist. **RS0135291**: Ein ständig abgesperrtes Tor führe nicht zu einer vorteilhafteren und bequemeren Benützung. Im Modell: `dientVorteilhafterOderBequemerBenuetzung` als Wertung der Eingabe.
* **§ 473, OGH RS0135292** (`ECLI:AT:OGH0002:2025:RS0135292`, auch zu § 474): »Eine Grunddienstbarkeit kann nicht begründet werden, wenn der Eigentümer der dienenden Liegenschaft dadurch von ihrer Nutzung komplett und dauerhaft ausgeschlossen wird.« Siehe Spannungen.
* **§ 473, OGH RS0135401** (`ECLI:AT:OGH0002:2024:RS0135401`): Die Servitut des Gebrauchs könne ebenso wie der Fruchtgenuss als unregelmäßige Grunddienstbarkeit begründet werden, sofern damit auch eine vorteilhaftere oder bequemere Benutzung einer Liegenschaft im Eigentum des Berechtigten verbunden ist und nicht dessen persönliche Bedürfnisse im Vordergrund stehen. **RS0011563**, **RS0011539**, **RS0011606**: Wegerecht als unregelmäßige Servitut, Eigentumsbeschränkung zugunsten eines bestimmten Rechtssubjekts, Zwecklosigkeit der Wasserleitung. Nicht modelliert.
* **§ 474, OGH RS0126482** (`ECLI:AT:OGH0002:2010:RS0126482`): »Ein ideeller Miteigentümer kann keine Grunddienstbarkeit erwerben, und ein ideeller Miteigentumsanteil kann als solcher nicht herrschendes Gut sein.« Siehe Spannungen.
* **§ 474, OGH RS0122304** (`ECLI:AT:OGH0002:2007:RS0122304`): »Das österreichische Sachenrecht sieht eine Eigentümerservitut nicht vor; eine solche kann daher nicht ins Grundbuch eingetragen werden.« Im Modell: `verschiedenePersonen`.
* **§ 474, OGH RS0011546** (`ECLI:AT:OGH0002:1980:RS0011546`): Grunddienstbarkeiten beschränkten das Eigentum am dienenden Gut und erweiterten oder förderten das am herrschenden Gut bestehende Eigentum; fehle auch nur eine dieser beiden Eigenschaften, seien die Voraussetzungen einer Grunddienstbarkeit nicht gegeben. **RS0011612**, **RS0113051**: Unmittelbare Nachbarschaft der Grundstücke sei nicht erforderlich. **RS0011510**: Die Duldung oder Unterlassung müsse sich auf die Nutzung des Grundstücks selbst beziehen; die Verpflichtung, ein bestimmtes Gewerbe nicht auszuüben, könne nicht Inhalt einer Grunddienstbarkeit sein. **RS0011547**, **RS0011554**: Entstehung bei Übertragung eines von zwei Grundstücken desselben Eigentümers (siehe `ABGB.DienstbarkeitErwerbTitelModus`). Nicht modelliert.
* **§§ 475 bis 477, OGH RS0011558** (`ECLI:AT:OGH0002:1976:RS0011558`): »Die Aufzählung der §§ 475 bis 477 ABGB ist keine erschöpfende.« **RS0011576** (`ECLI:AT:OGH0002:1987:RS0011576`): »Die Aufzählung der Feldservituten im § 477 ABGB ist demonstrativ. Das Recht des Fahrweges ist die umfassendste Wegservitut.« Im Modell: `hausVerpflichtung`, `nicht_aufgezaehlt_keine_aussage` (der Rechtssatz selbst, dass die Aufzählung nicht erschöpfend ist, ist als Text festgehalten, nicht als Satz bewiesen).
* **§§ 475, 476, OGH RS0011566** (`ECLI:AT:OGH0002:1980:RS0011566`): Die in § 476 Z 10 und 11 aufgezählten verneinenden Hausservituten würden zusammengefasst auch als „Fensterrecht“ bezeichnet. **RS0011557**: Auch eine Dienstbarkeit, auf fremdem Grund ein Bauwerk oder einen Teil eines Bauwerkes zu halten, könne begründet werden. **RS0105767**: Die Begründung einer Dachschneelawinenservitut durch Ersitzung sei grundsätzlich zu verneinen. **RS0011510**, **RS0011568**, **RS0123033**, **RS0011564**, **RS0015139**, **RS0011535**, **RS0015134**, **RS0015138**: Einzelfragen zu Fensterrecht, Aussicht, Cottage-Servitut und Wegerecht. Nicht modelliert.
* **§ 477, OGH RS0037968** (`ECLI:AT:OGH0002:1966:RS0037968`): »Ob die Dienstbarkeit einem der Landwirtschaft gewidmeten Grundstück oder einem städtischen Gebäude dient, ist für die Zuzählung des Wegerechtes zu den Felddienstbarkeiten unentscheidend.« Siehe Spannungen. **RS0011577**, **RS0038271**: Holzbringung sei eine Feldservitut, aber keine Wegedienstbarkeit. **RS0011675**, **RS0011000**: Fischereirecht als selbständiges dingliches Recht oder unregelmäßige persönliche Dienstbarkeit. **RS0011574**, **RS0038437**, **RS0106907**: Erlöschen, Ersitzung von Wegerechten an Waldgrundstücken, Streitgenossen. Nicht modelliert.
* **§ 478, OGH RS0011588** (`ECLI:AT:OGH0002:1972:RS0011588`): »§ 478 ABGB nennt den Fruchtgenuss (usus fructus), den nötigen Gebrauch einer Sache (usus) und das Wohnungsrecht (habitatio). Diese Aufzählung der persönlichen Dienstbarkeiten ist eine erschöpfende (GlU 10758). Das ABGB regelt das Wohnrecht nicht als eigene Dienstbarkeit, sondern als Gebrauch oder Fruchtgenuss an Wohnräumen, je nachdem, ob sie nur zum persönlichen Bedarf oder ohne diese Einschränkung benützt werden dürfen.« Im Modell: `wohnrechtAlsServitut`, `wohnrecht_ist_gebrauch_oder_fruchtgenuss`.
* **§ 478, OGH RS0125875** (`ECLI:AT:OGH0002:2010:RS0125875`): »Die Ersitzung von Personalservituten ist möglich.« **RS0125874**: Die Dienstbarkeit des Gebrauchs könne auch an nicht zu Wohnzwecken geeigneten Räumlichkeiten begründet werden. **RS0011587**: Im Zweifel erlösche auch eine unregelmäßige Dienstbarkeit mit dem Tode des Berechtigten. **RS0030723**, **RS0060369**, **RS0111633**, **RS0111632**, **RS0011590**: Vorausvermächtnis an der Ehewohnung, Fruchtgenuss an einem Gewerbe, Braunutzen, Titel. Nicht modelliert.
* **§ 479, OGH RS0011623** (`ECLI:AT:OGH0002:1972:RS0011623`, zuletzt 2026): »Dass ein Wegerecht als persönliche Dienstbarkeit bestellt wurde, hat der Belastete zu beweisen.« Der Rechtssatz sagt, wer in diesem Fall beweispflichtig ist; das Modell führt keine Beweislastverteilung (siehe Nicht modelliert). **RS0011607** (`ECLI:AT:OGH0002:1958:RS0011607`): Die Rechtsvermutung zugunsten der regelmäßigen Servitut werde nur widerlegt, wenn die Urkundenauslegung eindeutig dahin ausfällt, dass die strittige Vertragsbestimmung bloß persönliche Vorteile bestimmter Berechtigter bezweckte. Im Modell: `natur479`.
* **§ 479, OGH RS0011621** (`ECLI:AT:OGH0002:1992:RS0011621`): Es unterliege keinem Zweifel, »dass auch die seltener vorkommende Abweichung, dass ein zu den persönlichen Dienstbarkeiten gezähltes Recht dem jeweiligen Eigentümer eines Grundstückes gebühren soll, rechtlich möglich ist«. Siehe Spannungen. **RS0115508**: Der Fruchtgenuss könne auch als Grunddienstbarkeit bestellt, aber nur mit zeitlicher Begrenzung begründet und verbüchert werden. **RS0011562**, **RS0011542**, **RS0011595**: unregelmäßige Dienstbarkeit zugunsten einer juristischen Person, Skiabfahrt, Besitzanrechnung. Nicht modelliert.

## Spannungen

**Wortlautfragen, die das Modell offenlässt oder ausdrücklich liest:**
* § 473: Der Wortlaut sagt „außer dem ist die Dienstbarkeit persönlich“; das Modell liest die Verknüpfung mit dem Grundstücksbesitz und den Vorteil für das herrschende Grundstück als beide notwendig (`grunddienstbarkeit_gdw`). „Vortheilhafteren oder bequemeren Benützung“ ist ein unbestimmter Rechtsbegriff (nach RS0011593 mit „keinem strengen Maßstab“) und im Modell eine Wertung der Eingabe; ist sie offen und die Verknüpfung gegeben, bleibt die Einteilung offen (`offener_vorteil_offen`).
* § 474 Satz 1: Der Wortlaut sagt „zwey Grundbesitzer“ und spricht dann davon, dass ihnen das Gut „gehört“. Das Modell fordert, dass dem Verpflichteten das dienstbare und dem Berechtigten das herrschende Gut gehört und beide verschiedene Personen sind (`voraussetzung`; eine Eigentümerservitut ist nach RS0122304 nicht vorgesehen).
* §§ 475 bis 477 zählen Servituten auf („gewöhnlich“, „Dergleichen sind“, „vorzüglichen“, „diese und ähnliche“); das Modell führt nur die aufgezählten Ziffern und lässt für alle anderen offen, ob sie dulden oder unterlassen lassen (`hausVerpflichtung`).
* § 475 Z 3 („es sey des Lichtes oder der Aussicht wegen“) und § 476 Z 10 und 11 nennen Licht, Luft und Aussicht; die Zusammenfassung unter „Fensterrecht“ steht in § 488 (siehe `ABGB.FensterrechtDachtraufe`). Das Modell unterscheidet bei Z 3 nicht zwischen Licht und Aussicht (für die Duldungspflicht gleich).
* § 477 zählt Rechte auf („das Recht, … zu halten“) und sagt nicht selbst, dass der Besitzer des dienenden Grundes die Ausübung zu gestatten hat; diese Pflicht folgt aus dem Regelinhalt des § 482 (`ABGB.Dienstbarkeiten`), nicht aus § 477. Das Modell ordnet den Feld-Servituten deshalb keine Pflicht zu (nur den Haus-Servituten, bei denen §§ 475 und 476 „dulden muß“ und „zu unterlassen“ sagen).
* § 478 sagt „und die Wohnung“; nach RS0011588 ist die Wohnung Gebrauch oder Fruchtgenuss an Wohnräumen. Das Modell bildet das Wohnrecht auf Gebrauch oder Fruchtgenuss ab (`wohnrechtAlsServitut`).
* § 479: „der Person allein“ und „auf Widerrufen“ sind Abweichungen; das Modell führt sie als Tatbestand (`Abweichung`). Abweichungen „werden jedoch nicht vermuthet; wer sie behauptet, dem liegt der Beweis ob“: `natur479` stellt eine Abweichung nur fest, wenn sie behauptet und bewiesen ist; wer im Einzelfall beweispflichtig ist (RS0011623: für ein persönlich bestelltes Wegerecht der Belastete), ist nicht modelliert.

### Grunddienstbarkeit und die Schranken der Rechtsprechung
**Art:** Einschränkung

**Wortlaut:** § 473 ABGB: „Wird das Recht der Dienstbarkeit mit dem Besitze eines Grundstückes zu dessen vortheilhafteren oder bequemeren Benützung verknüpft; so entsteht eine Grunddienstbarkeit“ (`NOR12018201`).

**Rechtsprechung:** OGH RS0135292 (`ECLI:AT:OGH0002:2025:RS0135292`): »Eine Grunddienstbarkeit kann nicht begründet werden, wenn der Eigentümer der dienenden Liegenschaft dadurch von ihrer Nutzung komplett und dauerhaft ausgeschlossen wird.« OGH RS0126482 (`ECLI:AT:OGH0002:2010:RS0126482`): »Ein ideeller Miteigentümer kann keine Grunddienstbarkeit erwerben, und ein ideeller Miteigentumsanteil kann als solcher nicht herrschendes Gut sein.«

**Modell:** Der Wortlaut des § 473 verlangt nur die Verknüpfung mit dem Besitz des Grundstücks und den Vorteil; die beiden Rechtssätze schließen zusätzlich Fälle aus. `Lesart473` führt beide; sie weichen nur ab, wenn Verknüpfung und Vorteil vorliegen und eine der beiden Schranken greift (`lesarten_473_weichen_nur_ab`). Wie das Recht in diesem Fall einzuordnen ist, sagen die Rechtssätze nicht (`keineGrunddienstbarkeit`).

### Feld- oder Haus-Servitut: Bestimmung des herrschenden Grundstücks und Wegerecht
**Art:** Höchstgericht

**Wortlaut:** § 474 ABGB: „Das herrschende Grundstück ist entweder zur Landwirthschaft oder zu einem andern Gebrauche bestimmt; daher unterscheidet man auch die Feld- und Haus-Servituten.“ (`NOR12018202`).

**Rechtsprechung:** OGH RS0037968 (`ECLI:AT:OGH0002:1966:RS0037968`, zu § 477): »Ob die Dienstbarkeit einem der Landwirtschaft gewidmeten Grundstück oder einem städtischen Gebäude dient, ist für die Zuzählung des Wegerechtes zu den Felddienstbarkeiten unentscheidend.« Der Rechtssatz nennt neben § 477 das Vorarlberger Felddienstbarkeitengesetz; ob er darüber hinaus gilt, ist hier nicht geprüft.

**Modell:** Nach dem Wortlaut entscheidet die Bestimmung des herrschenden Grundstücks; nach dem Rechtssatz zählt ein Wegerecht in jedem Fall zu den Felddienstbarkeiten. `Lesart474` führt beide; sie weichen nur bei einem Wegerecht zugunsten eines nicht landwirtschaftlich genutzten Guts ab (`lesarten_474_weichen_nur_ab`).

### Gewöhnlich persönliche Rechte als Grunddienstbarkeit
**Art:** Ergänzung

**Wortlaut:** § 479 ABGB: „Es können aber auch Dienstbarkeiten, welche an sich Grunddienstbarkeiten sind, der Person allein; oder, es können Begünstigungen, die ordentlicher Weise Servituten sind, nur bloß auf Widerrufen zugestanden werden.“ (`NOR12018207`).

**Rechtsprechung:** OGH RS0011621 (`ECLI:AT:OGH0002:1992:RS0011621`): Es unterliege keinem Zweifel, »dass auch die seltener vorkommende Abweichung, dass ein zu den persönlichen Dienstbarkeiten gezähltes Recht dem jeweiligen Eigentümer eines Grundstückes gebühren soll, rechtlich möglich ist«.

**Modell:** Der Wortlaut nennt die Abweichung in der einen Richtung (Grunddienstbarkeit nur der Person); die Rechtsprechung lässt auch die umgekehrte zu. `Lesart479` führt beide (`lesarten_479_weichen_nur_ab`).

## Befunde

* **§ 473: Die Dienstbarkeit ist nach dem Wortlaut genau dann eine Grunddienstbarkeit, wenn sie mit dem Besitz eines Grundstücks zu dessen vorteilhafterer oder bequemerer Benützung verknüpft ist (`grunddienstbarkeit_gdw`), sonst persönlich (`persoenlich473_gdw`); die Rechtsprechung schränkt ein (`lesarten_473_weichen_nur_ab`); die persönliche endet spätestens mit dem Tod des Berechtigten, wenn nicht die Erstreckung auf die Erben ausdrücklich bedungen wurde (sonst sagt RS0011556 nichts), die Grunddienstbarkeit nicht (`tod_des_berechtigten`).**
* **§ 474: Ohne zwei verschiedene Grundbesitzer gibt es keine Einordnung (`ohne_voraussetzung_keine_einordnung`); nach dem Wortlaut entscheidet die Nutzung des herrschenden Grundstücks (`feld_oder_haus_nach_nutzung`); das Wegerecht weicht nach der Rechtsprechung ab (`lesarten_474_weichen_nur_ab`).**
* **§§ 475 bis 477: Die Haus-Servituten der Ziffern 1 bis 7 sind Duldungs-, die der Ziffern 8 bis 12 Unterlassungsservituten (`hausservitut_duldet_gdw_ziffer_hoechstens_sieben`, `hausservitut_ziffer_injektiv`, `feldservitut_ziffer_injektiv`); die Haus-Servituten gehören zum Regelinhalt des § 482 (`aufgezaehlte_im_regelinhalt`); für nicht aufgezählte Servituten ordnen die Aufzählungen keinen Inhalt zu (`nicht_aufgezaehlt_keine_aussage`; dass die Aufzählung nicht erschöpfend ist, sagt RS0011558 und steht hier nur als Text).**
* **§ 478: Ein Wohnrecht ist Gebrauch oder Fruchtgenuss an Wohnräumen, nicht eine dritte Art (`wohnrecht_ist_gebrauch_oder_fruchtgenuss`).**
* **§ 479: Eine Abweichung von der Natur der Servitut steht nur fest, wenn sie behauptet und bewiesen ist (`abweichung_nur_wenn_bewiesen`); die beiden im Wortlaut genannten Abweichungen sind möglich (`ausdruecklich_genannte_abweichungen_479`); die Lesarten weichen nur bei der umgekehrten Abweichung ab (`lesarten_479_weichen_nur_ab`).**

**Annahmen:** (1) Alle Tatsachen (Verknüpfung, Besitzverhältnisse, Nutzung, Wegerecht, Behauptung, Beweis; der Vorteil ist eine Wertung) sind Eingaben ohne Voreinstellung; ob eine Dienstbarkeit dem herrschenden Grundstück nützlich ist (RS0011582), ist eine Wertung der Eingabe. (2) `none` und `keineGrunddienstbarkeit` heißen nur: Die Vorschrift (oder der Rechtssatz) trifft zu diesem Fall keine Aussage über die Einordnung. (3) Die Ziffern der §§ 475 bis 477 sind Beispielgruppen des Gesetzes; das Modell behauptet nicht, dass es keine anderen gibt.

## Nicht modelliert

* § 473: Der Vorteil für das herrschende Grundstück im Einzelfall (RS0011582, RS0011593, RS0011597, RS0135291), unregelmäßige Grunddienstbarkeiten im Einzelnen (RS0135401, RS0011563, RS0011539, RS0011606).
* § 474: Nachbarschaft der Grundstücke (RS0011612, RS0113051), Inhalt einer Grunddienstbarkeit (RS0011510, RS0011546), Entstehung bei Teilung (RS0011547, RS0011554).
* §§ 475 bis 477: Z 3 (Licht oder Aussicht), Z 12 (die Bedingung, dass die Dachtraufe dem Nachbarn „nützlich seyn kann“: Z 12 ist ohne diese Bedingung als Unterlassungsservitut geführt), Z 1 und Z 5 des § 477 (je drei Rechte unter einer Ziffer: Fußsteig, Viehtrieb, Fahrweg; jagen, fischen, Vögel fangen; siehe `ABGB.WegWasserServitutInhalt` für die Wege); die Pflicht des Besitzers des dienenden Grundes bei den Feld-Servituten (§ 482); einzelne Servituten und ihre Ersitzung (RS0105767, RS0011557, RS0011566, RS0123033, RS0011577, RS0038271, RS0011675, RS0011000).
* § 478: Personalservituten im Einzelnen (RS0125875, RS0125874, RS0030723, RS0060369, RS0111633, RS0111632, RS0011590).
* § 479: Die Verteilung der Beweislast im Einzelfall (RS0011623: Belasteter bei persönlich bestelltem Wegerecht), unregelmäßige Servituten im Einzelnen, Auslegung der Urkunde, Besitzanrechnung, juristische Personen (RS0011607, RS0011562, RS0011542, RS0011595, RS0115508).
* Rechtsprechung zu diesen Paragraphen jenseits der ersten zehn gelesenen Treffer, VwGH und VfGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 473 bis 479 ABGB (Einteilung der Dienstbarkeiten, Grund- und persönliche Dienstbarkeit, Haus- und Feldservituten, unregelmäßige Dienstbarkeit), OGH RS0135292, RS0126482, RS0037968, RS0011621 | `grunddienstbarkeit_gdw`, `persoenlich473_gdw`, `lesarten_473_weichen_nur_ab`, `hausservitut_ziffer_injektiv`, `wohnrecht_ist_gebrauch_oder_fruchtgenuss`, `offener_vorteil_offen`

namespace AustrianLawLean.ABGB.DienstbarkeitArtenEinteilung

open AustrianLawLean.ABGB
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Grunddienstbarkeit und persönliche Dienstbarkeit (§ 473 ABGB) -/

/-- Die Einteilung einer Dienstbarkeit nach § 473. -/
inductive Einteilung where
  /-- „so entsteht eine Grunddienstbarkeit“. -/
  | grunddienstbarkeit
  /-- „außer dem ist die Dienstbarkeit persönlich“. -/
  | persoenlich
  /-- Nach der Rechtsprechung kann hier keine Grunddienstbarkeit bestehen; wie das Recht sonst einzuordnen ist, sagt der Rechtssatz nicht. -/
  | keineGrunddienstbarkeit
  /-- Offen, weil die Wertung, ob die Dienstbarkeit der vorteilhafteren oder bequemeren Benützung dient, offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Lesart des § 473: nur der Wortlaut oder mit den Schranken der Rechtsprechung (siehe Spannungen). -/
inductive Lesart473 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Die Lage einer Dienstbarkeit zu § 473. Keine Voreinstellungen. -/
structure Servitut473 where
  /-- Das Recht ist mit dem Besitz eines Grundstücks verknüpft. -/
  mitGrundstuecksbesitzVerknuepft : Bool
  /-- Es dient der vorteilhafteren oder bequemeren Benützung dieses Grundstücks (RS0011582: es erlischt, wenn es zwecklos wird); eine Wertung, nach
      RS0011593 ohne strengen Maßstab. -/
  dientVorteilhafterOderBequemerBenuetzung : Wertung
  /-- Das herrschende Gut ist nicht bloß ein ideeller Miteigentumsanteil (RS0126482). -/
  herrschendesGutNichtNurIdeellerAnteil : Bool
  /-- Der Eigentümer der dienenden Liegenschaft wird nicht komplett und dauerhaft von ihrer Nutzung ausgeschlossen (RS0135292). -/
  dienendeNutzungNichtGanzAusgeschlossen : Bool
  deriving DecidableEq, Repr

/-- § 473 ABGB: Wird das Recht der Dienstbarkeit mit dem Besitz eines Grundstücks zu dessen vorteilhafterer oder bequemerer Benützung verknüpft,
    entsteht eine Grunddienstbarkeit; sonst ist die Dienstbarkeit persönlich. Mit den Schranken der Rechtsprechung (RS0126482, RS0135292) kann es
    keine Grunddienstbarkeit sein, wenn der herrschende Teil nur ein ideeller Miteigentumsanteil ist oder die dienende Nutzung ganz ausgeschlossen wird. Fehlt
    die Verknüpfung oder verneint die Wertung den Vorteil, ist die Dienstbarkeit persönlich (feststehend schlägt offen); ist der Vorteil offen, bleibt die
    Einteilung offen. -/
def einteilung473 (l : Lesart473) (s : Servitut473) : Einteilung :=
  if !s.mitGrundstuecksbesitzVerknuepft then .persoenlich
  else match s.dientVorteilhafterOderBequemerBenuetzung with
    | nein => .persoenlich
    | offen => .offen
    | ja =>
      match l with
      | .wortlaut => .grunddienstbarkeit
      | .rechtsprechung =>
        if s.herrschendesGutNichtNurIdeellerAnteil && s.dienendeNutzungNichtGanzAusgeschlossen then .grunddienstbarkeit
        else .keineGrunddienstbarkeit

/-- RS0011556: Eine persönliche Dienstbarkeit endet spätestens mit dem Tod des Berechtigten, wenn nicht die Erstreckung auf die Erben ausdrücklich
    bedungen wurde (`some true`); ist sie bedungen, sagt der Rechtssatz nichts über das Ende (`none`). Bei der Grunddienstbarkeit steht das Recht dem jeweiligen
    Eigentümer des herrschenden Guts zu (`some false`). Bei keiner Grunddienstbarkeit nach der Rechtsprechung und bei offener Einteilung sagt das Modell
    nichts (`none`). -/
def endetMitTodDesBerechtigten (e : Einteilung) (erstreckungAufErbenAusdruecklichBedungen : Bool) : Option Bool :=
  match e with
  | .grunddienstbarkeit => some false
  | .persoenlich => if erstreckungAufErbenAusdruecklichBedungen then none else some true
  | .keineGrunddienstbarkeit => none
  | .offen => none

/-- **Befund (§ 473):** Nach dem Wortlaut ist die Dienstbarkeit genau dann eine Grunddienstbarkeit, wenn sie mit dem Besitz eines Grundstücks zu
    dessen vorteilhafterer oder bequemerer Benützung verknüpft ist. -/
theorem grunddienstbarkeit_gdw (s : Servitut473) :
    einteilung473 .wortlaut s = .grunddienstbarkeit ↔
      (s.mitGrundstuecksbesitzVerknuepft = true ∧ s.dientVorteilhafterOderBequemerBenuetzung = ja) := by
  obtain ⟨a, b, c, d⟩ := s
  cases a <;> cases b <;> simp [einteilung473]

/-- **Befund (§ 473):** In beiden Lesarten ist die Dienstbarkeit genau dann persönlich, wenn die Verknüpfung oder der Vorteil fehlt („außer dem“). -/
theorem persoenlich473_gdw (l : Lesart473) (s : Servitut473) :
    einteilung473 l s = .persoenlich ↔
      (s.mitGrundstuecksbesitzVerknuepft = false ∨ s.dientVorteilhafterOderBequemerBenuetzung = nein) := by
  obtain ⟨a, b, c, d⟩ := s
  cases l <;> cases a <;> cases b <;> cases c <;> cases d <;> simp [einteilung473]

/-- **Befund (§ 473):** Ist offen, ob der Vorteil vorliegt, bleibt die Einteilung bei gegebener Verknüpfung offen; ohne Verknüpfung steht fest, dass die Dienstbarkeit
    persönlich ist (feststehend schlägt offen). -/
theorem offener_vorteil_offen (l : Lesart473) (c d : Bool) :
    einteilung473 l ⟨true, offen, c, d⟩ = .offen ∧ einteilung473 l ⟨false, offen, c, d⟩ = .persoenlich := by
  cases l <;> simp [einteilung473]

/-- **Befund (Lesarten zu § 473):** Die Lesarten weichen nur ab, wenn Verknüpfung und Vorteil vorliegen und das herrschende Gut nur ein ideeller
    Miteigentumsanteil ist oder die dienende Nutzung ganz ausgeschlossen wird. -/
theorem lesarten_473_weichen_nur_ab (s : Servitut473) (h : einteilung473 .wortlaut s ≠ einteilung473 .rechtsprechung s) :
    s.mitGrundstuecksbesitzVerknuepft = true ∧ s.dientVorteilhafterOderBequemerBenuetzung = ja ∧
      (s.herrschendesGutNichtNurIdeellerAnteil = false ∨ s.dienendeNutzungNichtGanzAusgeschlossen = false) := by
  obtain ⟨a, b, c, d⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [einteilung473]

/-- **Befund (RS0011556):** Die persönliche Dienstbarkeit endet spätestens mit dem Tod des Berechtigten, außer die Erstreckung auf die Erben ist ausdrücklich
    bedungen (dann sagt der Rechtssatz nichts über das Ende); die Grunddienstbarkeit endet nicht mit seinem Tod. -/
theorem tod_des_berechtigten (e : Bool) :
    endetMitTodDesBerechtigten .persoenlich false = some true ∧ endetMitTodDesBerechtigten .persoenlich true = none ∧
    endetMitTodDesBerechtigten .grunddienstbarkeit e = some false ∧
    endetMitTodDesBerechtigten .keineGrunddienstbarkeit e = none ∧ endetMitTodDesBerechtigten .offen e = none := by
  simp [endetMitTodDesBerechtigten]

/-! ## Feld- und Haus-Servituten (§ 474 ABGB) -/

/-- Die Nutzung des herrschenden Grundstücks (§ 474 Satz 2). -/
inductive Gutsnutzung where
  /-- „zur Landwirthschaft“. -/
  | landwirtschaft
  /-- „zu einem andern Gebrauche“. -/
  | andererGebrauch
  deriving DecidableEq, Repr

/-- Feld- oder Haus-Servitut. -/
inductive Servitutsart where
  | feld
  | haus
  deriving DecidableEq, Repr

/-- Lesart der Unterscheidung nach § 474: nur nach der Bestimmung des herrschenden Grundstücks (Wortlaut) oder mit der Rechtsprechung zum
    Wegerecht (RS0037968; siehe Spannungen). -/
inductive Lesart474 where
  | wortlaut
  | rechtsprechungWegerecht
  deriving DecidableEq, Repr

/-- Die Lage nach § 474. Keine Voreinstellungen. -/
structure Grunddienstbarkeit474 where
  /-- Dem Verpflichteten gehört das dienstbare Gut. -/
  verpflichteterBesitztDienstbaresGut : Bool
  /-- Dem Berechtigten gehört das herrschende Gut. -/
  berechtigterBesitztHerrschendesGut : Bool
  /-- Es sind zwei verschiedene Personen („zwey Grundbesitzer“; eine Eigentümerservitut ist nach RS0122304 nicht vorgesehen). -/
  verschiedenePersonen : Bool
  /-- Die Nutzung des herrschenden Grundstücks. -/
  nutzung : Gutsnutzung
  /-- Das Recht ist ein Wegerecht (RS0037968). -/
  istWegerecht : Bool
  deriving DecidableEq, Repr

/-- § 474 Satz 1 ABGB: Grunddienstbarkeiten setzen zwei Grundbesitzer voraus, deren einem als Verpflichtetem das dienstbare, dem anderen als
    Berechtigtem das herrschende Gut gehört. -/
def Grunddienstbarkeit474.voraussetzung (g : Grunddienstbarkeit474) : Bool :=
  g.verpflichteterBesitztDienstbaresGut && g.berechtigterBesitztHerrschendesGut && g.verschiedenePersonen

/-- § 474 Satz 2 ABGB: Ist das herrschende Grundstück zur Landwirtschaft bestimmt, ist es eine Feld-Servitut, sonst (anderer Gebrauch) eine
    Haus-Servitut; ein Wegerecht zählt nach RS0037968 in jedem Fall zu den Felddienstbarkeiten. Fehlt die Voraussetzung, trifft § 474 keine
    Aussage (`none`). -/
def servitutsart474 (l : Lesart474) (g : Grunddienstbarkeit474) : Option Servitutsart :=
  if g.voraussetzung then
    match l, g.nutzung with
    | .rechtsprechungWegerecht, _ => if g.istWegerecht then some .feld else
      (match g.nutzung with | .landwirtschaft => some .feld | .andererGebrauch => some .haus)
    | .wortlaut, .landwirtschaft => some .feld
    | .wortlaut, .andererGebrauch => some .haus
  else none

/-- **Befund (§ 474):** Ohne zwei verschiedene Grundbesitzer mit dienstbarem und herrschendem Gut gibt es keine Einordnung. -/
theorem ohne_voraussetzung_keine_einordnung (l : Lesart474) (g : Grunddienstbarkeit474) (h : g.voraussetzung = false) :
    servitutsart474 l g = none := by
  simp [servitutsart474, h]

/-- **Befund (§ 474):** Nach dem Wortlaut entscheidet die Nutzung des herrschenden Grundstücks: Landwirtschaft ist Feld-Servitut, anderer Gebrauch
    Haus-Servitut. -/
theorem feld_oder_haus_nach_nutzung (w : Bool) :
    servitutsart474 .wortlaut ⟨true, true, true, .landwirtschaft, w⟩ = some .feld ∧
    servitutsart474 .wortlaut ⟨true, true, true, .andererGebrauch, w⟩ = some .haus := by
  simp [servitutsart474, Grunddienstbarkeit474.voraussetzung]

/-- **Befund (Lesarten zu § 474):** Die Lesarten weichen nur ab, wenn alle Voraussetzungen vorliegen, das herrschende Gut nicht
    landwirtschaftlich genutzt wird und das Recht ein Wegerecht ist. -/
theorem lesarten_474_weichen_nur_ab (g : Grunddienstbarkeit474) (h : servitutsart474 .wortlaut g ≠ servitutsart474 .rechtsprechungWegerecht g) :
    g.voraussetzung = true ∧ g.nutzung = .andererGebrauch ∧ g.istWegerecht = true := by
  obtain ⟨a, b, c, n, w⟩ := g
  cases a <;> cases b <;> cases c <;> cases n <;> cases w <;> simp_all [servitutsart474, Grunddienstbarkeit474.voraussetzung]

/-! ## Haus-Servituten (§§ 475, 476 ABGB) und Feld-Servituten (§ 477 ABGB) -/

/-- Die gewöhnlichen Haus-Servituten der §§ 475 und 476 in der Reihenfolge der Ziffern 1 bis 12. -/
inductive HausServitut where
  /-- Z 1: eine Last seines Gebäudes auf ein fremdes Gebäude zu setzen. -/
  | lastAufFremdesGebaeude
  /-- Z 2: einen Balken oder Sparren in eine fremde Wand einzufügen. -/
  | balkenInFremdeWand
  /-- Z 3: ein Fenster in der fremden Wand zu öffnen. -/
  | fensterInFremderWand
  /-- Z 4: ein Dach oder einen Erker über des Nachbars Luftraum zu bauen. -/
  | dachOderErkerUeberLuftraum
  /-- Z 5: den Rauch durch des Nachbars Schornstein zu führen. -/
  | rauchDurchNachbarsSchornstein
  /-- Z 6: die Dachtraufe auf fremden Grund zu leiten. -/
  | dachtraufeAufFremdenGrund
  /-- Z 7: Flüssigkeiten auf des Nachbars Grund zu gießen oder durchzuführen. -/
  | fluessigkeitenAufNachbarsGrund
  /-- Z 8: sein Haus nicht zu erhöhen. -/
  | hausNichtErhoehen
  /-- Z 9: es nicht niedriger zu machen. -/
  | hausNichtNiedrigerMachen
  /-- Z 10: dem herrschenden Gebäude Licht und Luft nicht zu benehmen. -/
  | lichtUndLuftNichtBenehmen
  /-- Z 11: dem herrschenden Gebäude die Aussicht nicht zu benehmen. -/
  | aussichtNichtBenehmen
  /-- Z 12: die Dachtraufe seines Hauses vom Grund des Nachbarn nicht abzuleiten. -/
  | dachtraufeNichtAbleiten
  deriving DecidableEq, Repr

/-- Die Ziffer der Haus-Servitut in den §§ 475 und 476 (1 bis 12). -/
def HausServitut.ziffer : HausServitut → Nat
  | .lastAufFremdesGebaeude => 1
  | .balkenInFremdeWand => 2
  | .fensterInFremderWand => 3
  | .dachOderErkerUeberLuftraum => 4
  | .rauchDurchNachbarsSchornstein => 5
  | .dachtraufeAufFremdenGrund => 6
  | .fluessigkeitenAufNachbarsGrund => 7
  | .hausNichtErhoehen => 8
  | .hausNichtNiedrigerMachen => 9
  | .lichtUndLuftNichtBenehmen => 10
  | .aussichtNichtBenehmen => 11
  | .dachtraufeNichtAbleiten => 12

/-- §§ 475, 476 ABGB: Die Haus-Servituten der Ziffern 1 bis 7 verpflichten zum Dulden (§ 475: „was dieser dulden muß“), die der Ziffern 8 bis 12
    zum Unterlassen (§ 476: „etwas zu unterlassen“). -/
def HausServitut.verpflichtung : HausServitut → Dienstbarkeiten.Verpflichtung
  | .lastAufFremdesGebaeude => .gestattenDerAusuebung
  | .balkenInFremdeWand => .gestattenDerAusuebung
  | .fensterInFremderWand => .gestattenDerAusuebung
  | .dachOderErkerUeberLuftraum => .gestattenDerAusuebung
  | .rauchDurchNachbarsSchornstein => .gestattenDerAusuebung
  | .dachtraufeAufFremdenGrund => .gestattenDerAusuebung
  | .fluessigkeitenAufNachbarsGrund => .gestattenDerAusuebung
  | .hausNichtErhoehen => .unterlassen
  | .hausNichtNiedrigerMachen => .unterlassen
  | .lichtUndLuftNichtBenehmen => .unterlassen
  | .aussichtNichtBenehmen => .unterlassen
  | .dachtraufeNichtAbleiten => .unterlassen

/-- Die vorzüglichen Feld-Servituten des § 477 in der Reihenfolge der Ziffern 1 bis 6. -/
inductive FeldServitut where
  /-- Z 1: Fußsteig, Viehtrieb oder Fahrweg auf fremdem Grund und Boden. -/
  | fussteigViehtriebFahrweg
  /-- Z 2: Wasser schöpfen, Vieh tränken, Wasser ab- und herleiten. -/
  | wasserSchoepfenTraenkenLeiten
  /-- Z 3: Vieh hüten und weiden. -/
  | viehHuetenWeiden
  /-- Z 4: Holz fällen, dürre Äste und Reiser sammeln, Eicheln lesen, Laub rechen. -/
  | holzFaellenSammeln
  /-- Z 5: jagen, fischen, Vögel fangen. -/
  | jagenFischenVoegelFangen
  /-- Z 6: Steine brechen, Sand graben, Kalk brennen. -/
  | steineSandKalk
  deriving DecidableEq, Repr

/-- Die Ziffer der Feld-Servitut in § 477 (1 bis 6). -/
def FeldServitut.ziffer : FeldServitut → Nat
  | .fussteigViehtriebFahrweg => 1
  | .wasserSchoepfenTraenkenLeiten => 2
  | .viehHuetenWeiden => 3
  | .holzFaellenSammeln => 4
  | .jagenFischenVoegelFangen => 5
  | .steineSandKalk => 6

/-- RS0011558: Die Aufzählungen der §§ 475 und 476 sind nicht erschöpfend. Eine nicht aufgezählte Servitut (`none`) hat nach den Aufzählungen keine bestimmte
    Pflicht; es folgt weder „Dulden“ noch „Unterlassen“. -/
def hausVerpflichtung (h : Option HausServitut) : Option Dienstbarkeiten.Verpflichtung := h.map HausServitut.verpflichtung

/-- **Befund (§§ 475, 476):** Die Ziffern 1 bis 7 sind Duldungs-, die Ziffern 8 bis 12 Unterlassungsservituten. -/
theorem hausservitut_duldet_gdw_ziffer_hoechstens_sieben (h : HausServitut) :
    h.verpflichtung = .gestattenDerAusuebung ↔ h.ziffer ≤ 7 := by
  cases h <;> simp [HausServitut.verpflichtung, HausServitut.ziffer]

/-- **Befund (§§ 475, 476):** Die Ziffern sind verschieden (jede Servitut hat genau eine). -/
theorem hausservitut_ziffer_injektiv (a b : HausServitut) (h : a.ziffer = b.ziffer) : a = b := by
  cases a <;> cases b <;> simp_all [HausServitut.ziffer]

/-- **Befund (§§ 475, 476 mit § 482):** Jede aufgezählte Haus-Servitut gehört zum Regelinhalt des § 482: Dulden oder Unterlassen, nie ein Tun. -/
theorem aufgezaehlte_im_regelinhalt (h : HausServitut) :
    Dienstbarkeiten.regelinhalt h.verpflichtung = .regelinhalt := by
  cases h <;> simp [HausServitut.verpflichtung, Dienstbarkeiten.regelinhalt]

/-- **Befund (§§ 475, 476; RS0011558):** Für eine nicht aufgezählte Servitut (`none`) ordnen die Aufzählungen keine Pflicht zu; für eine aufgezählte schon. Dass
    die Aufzählung nicht erschöpfend ist (RS0011558, RS0011576), sagt der Rechtssatz; das Modell beweist es nicht, es trifft nur keine Aussage über Servituten
    außerhalb der Aufzählung. -/
theorem nicht_aufgezaehlt_keine_aussage :
    hausVerpflichtung none = none ∧ hausVerpflichtung (some .hausNichtErhoehen) = some .unterlassen ∧
      hausVerpflichtung (some .lastAufFremdesGebaeude) = some .gestattenDerAusuebung := by
  decide

/-- **Befund (§ 477):** Die Ziffern der Feld-Servituten sind verschieden. -/
theorem feldservitut_ziffer_injektiv (a b : FeldServitut) (h : a.ziffer = b.ziffer) : a = b := by
  cases a <;> cases b <;> simp_all [FeldServitut.ziffer]

/-! ## Persönliche Dienstbarkeiten (§ 478 ABGB) -/

/-- Die persönlichen Servituten des § 478. -/
inductive PersoenlicheServitut where
  /-- „der nöthige Gebrauch einer Sache“. -/
  | gebrauch
  /-- „die Fruchtnießung“. -/
  | fruchtniessung
  /-- „und die Wohnung“. -/
  | wohnung
  deriving DecidableEq, Repr

/-- RS0011588: Das ABGB regelt das Wohnrecht nicht als eigene Dienstbarkeit, sondern als Gebrauch oder Fruchtgenuss an Wohnräumen, je nachdem, ob
    sie nur zum persönlichen Bedarf oder ohne diese Einschränkung benützt werden dürfen (§ 521, siehe `Dienstbarkeiten.wohnrechtArt`). -/
def wohnrechtAlsServitut (alleBewohnbarenTeile ohneEinschraenkung : Bool) : PersoenlicheServitut :=
  match Dienstbarkeiten.wohnrechtArt alleBewohnbarenTeile ohneEinschraenkung with
  | .wohnungsrecht => .gebrauch
  | .fruchtgenuss => .fruchtniessung

/-- **Befund (RS0011588 mit § 521):** Ein Wohnrecht ist nach der Rechtsprechung nie eine eigene Servitut „Wohnung“, sondern Gebrauch oder
    Fruchtgenuss; Fruchtgenuss genau dann, wenn alle bewohnbaren Teile ohne Einschränkung überlassen sind. -/
theorem wohnrecht_ist_gebrauch_oder_fruchtgenuss (a b : Bool) :
    wohnrechtAlsServitut a b ≠ .wohnung ∧ (wohnrechtAlsServitut a b = .fruchtniessung ↔ (a = true ∧ b = true)) := by
  cases a <;> cases b <;> simp [wohnrechtAlsServitut, Dienstbarkeiten.wohnrechtArt]

/-! ## Unregelmäßige Dienstbarkeiten (§ 479 ABGB) -/

/-- Die Abweichungen von der Natur einer Servitut. -/
inductive Abweichung where
  /-- Eine Grunddienstbarkeit, die „der Person allein“ zugestanden wird (§ 479). -/
  | grunddienstbarkeitNurDerPerson
  /-- Eine Begünstigung, die ordentlicherweise Servitut ist, nur auf Widerruf zugestanden (§ 479). -/
  | beguenstigungNurAufWiderruf
  /-- Ein gewöhnlich persönliches Recht, als Grunddienstbarkeit bestellt (RS0011621). -/
  | persoenlichesRechtAlsGrunddienstbarkeit
  deriving DecidableEq, Repr

/-- Lesart des § 479: nur die beiden ausdrücklich genannten Abweichungen (Wortlaut) oder auch die umgekehrte (Rechtsprechung). -/
inductive Lesart479 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 479 ABGB (mit RS0011621): Welche Abweichungen von der Natur einer Servitut möglich sind. Die dritte Abweichung nennt der Wortlaut nicht (`none`). -/
def abweichungMoeglich (l : Lesart479) (a : Abweichung) : Option Bool :=
  match l, a with
  | _, .grunddienstbarkeitNurDerPerson => some true
  | _, .beguenstigungNurAufWiderruf => some true
  | .rechtsprechung, .persoenlichesRechtAlsGrunddienstbarkeit => some true
  | .wortlaut, .persoenlichesRechtAlsGrunddienstbarkeit => none

/-- Die Natur der Servitut nach § 479. -/
inductive Natur where
  /-- Die gewöhnliche Natur, die Servitut ist nicht abweichend. -/
  | regelmaessig
  /-- Die Abweichung steht fest. -/
  | abweichend
  deriving DecidableEq, Repr

/-- § 479 Satz 2 ABGB: Abweichungen „werden jedoch nicht vermuthet; wer sie behauptet, dem liegt der Beweis ob“. Ohne bewiesene Behauptung gilt die
    gewöhnliche Natur (RS0011607). -/
def natur479 (abweichungBehauptet abweichungBewiesen : Bool) : Natur :=
  if abweichungBehauptet && abweichungBewiesen then .abweichend else .regelmaessig

/-- **Befund (§ 479):** Eine Abweichung steht nur fest, wenn sie behauptet und bewiesen ist; behauptet, aber nicht bewiesen, bleibt es bei der
    gewöhnlichen Natur („nicht vermuthet“). -/
theorem abweichung_nur_wenn_bewiesen (b w : Bool) :
    natur479 b w = .abweichend ↔ (b = true ∧ w = true) := by
  cases b <;> cases w <;> simp [natur479]

/-- **Befund (Lesarten zu § 479):** Die Lesarten weichen nur bei der umgekehrten Abweichung ab (gewöhnlich persönliches Recht als
    Grunddienstbarkeit). -/
theorem lesarten_479_weichen_nur_ab (a : Abweichung) (h : abweichungMoeglich .wortlaut a ≠ abweichungMoeglich .rechtsprechung a) :
    a = .persoenlichesRechtAlsGrunddienstbarkeit := by
  cases a <;> simp_all [abweichungMoeglich]

/-- **Befund (§ 479):** Die beiden im Wortlaut genannten Abweichungen sind in beiden Lesarten möglich. -/
theorem ausdruecklich_genannte_abweichungen_479 (l : Lesart479) :
    abweichungMoeglich l .grunddienstbarkeitNurDerPerson = some true ∧ abweichungMoeglich l .beguenstigungNurAufWiderruf = some true := by
  cases l <;> decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Alle Ausgänge der Entscheidungsfunktionen. -/
theorem beispiele_dienstbarkeit_arten :
    einteilung473 .wortlaut ⟨true, ja, false, false⟩ = .grunddienstbarkeit ∧
    einteilung473 .rechtsprechung ⟨true, ja, false, true⟩ = .keineGrunddienstbarkeit ∧
    einteilung473 .rechtsprechung ⟨true, ja, true, false⟩ = .keineGrunddienstbarkeit ∧
    einteilung473 .rechtsprechung ⟨true, ja, true, true⟩ = .grunddienstbarkeit ∧
    einteilung473 .wortlaut ⟨false, ja, true, true⟩ = .persoenlich ∧
    einteilung473 .wortlaut ⟨true, nein, true, true⟩ = .persoenlich ∧
    einteilung473 .wortlaut ⟨true, offen, true, true⟩ = .offen ∧
    endetMitTodDesBerechtigten .persoenlich false = some true ∧ endetMitTodDesBerechtigten .persoenlich true = none ∧
    endetMitTodDesBerechtigten .grunddienstbarkeit false = some false ∧ endetMitTodDesBerechtigten .offen false = none ∧
    servitutsart474 .wortlaut ⟨true, true, true, .landwirtschaft, false⟩ = some .feld ∧
    servitutsart474 .wortlaut ⟨true, true, true, .andererGebrauch, true⟩ = some .haus ∧
    servitutsart474 .rechtsprechungWegerecht ⟨true, true, true, .andererGebrauch, true⟩ = some .feld ∧
    servitutsart474 .rechtsprechungWegerecht ⟨true, true, true, .andererGebrauch, false⟩ = some .haus ∧
    servitutsart474 .rechtsprechungWegerecht ⟨true, true, true, .landwirtschaft, false⟩ = some .feld ∧
    servitutsart474 .wortlaut ⟨true, true, false, .landwirtschaft, false⟩ = none ∧
    HausServitut.lastAufFremdesGebaeude.verpflichtung = .gestattenDerAusuebung ∧
    HausServitut.dachtraufeNichtAbleiten.verpflichtung = .unterlassen ∧
    HausServitut.fluessigkeitenAufNachbarsGrund.ziffer = 7 ∧ HausServitut.hausNichtErhoehen.ziffer = 8 ∧
    FeldServitut.steineSandKalk.ziffer = 6 ∧
    wohnrechtAlsServitut true true = .fruchtniessung ∧ wohnrechtAlsServitut true false = .gebrauch ∧
    abweichungMoeglich .wortlaut .grunddienstbarkeitNurDerPerson = some true ∧
    abweichungMoeglich .wortlaut .persoenlichesRechtAlsGrunddienstbarkeit = none ∧
    abweichungMoeglich .rechtsprechung .persoenlichesRechtAlsGrunddienstbarkeit = some true ∧
    natur479 true true = .abweichend ∧ natur479 true false = .regelmaessig ∧ natur479 false false = .regelmaessig ∧
    natur479 false true = .regelmaessig := by
  decide

end AustrianLawLean.ABGB.DienstbarkeitArtenEinteilung
