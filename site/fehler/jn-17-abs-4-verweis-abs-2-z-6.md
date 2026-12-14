---
titel: JN § 17 Abs 4 nennt die Enthebung „nach Abs. 2 Z 1 bis 3 und 6“, Abs 2 hat nur Z 1 bis 5
bestimmung: § 17 Abs 2, 4 und 5 Jurisdiktionsnorm (JN), Enthebung fachkundiger Laienrichter in Handelssachen
art: Verweis ins Leere (eine Ziffer, die es nicht gibt; die Lesart ist nicht belegt)
issue: 1011
modul: AustrianLawLean/JN/Zustaendigkeit.lean
kurz: Wer über die Enthebung eines Laienrichters nach „Abs. 2 Z 1 bis 3 und 6“ entscheidet, regelt Abs 4; Abs 2 hat aber nur die Ziffern 1 bis 5, und alle fünf sind in Abs 4 und 5 schon verteilt.
---

## Wortlaut vorher und nachher

Heute (`NOR40243722`, Fassung vom 14. 12. 2026, in dieser Fassung seit 1. Mai 2022; RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 61/2022). Die Gründe der Amtsenthebung stehen in Abs 2:

> § 17 Abs. 2: „Ein fachkundiger Laienrichter ist seines Amtes zu entheben, wenn er 1. eine der gesetzlichen Bestellungsvoraussetzungen verliert, 2. auf Grund seiner gesundheitlichen Verfassung seine richterlichen Aufgaben nicht mehr erfüllen kann, 3. ohne genügende Entschuldigung die Pflichten seines Amtes wiederholt vernachlässigt, 4. ein Verhalten setzt, das dem Ansehen des Amtes eines fachkundigen Laienrichters zuwiderläuft oder 5. selbst um seine Amtsenthebung ersucht.“

Abs 4 und Abs 5 sagen, wer über die Enthebung entscheidet:

> § 17 Abs. 4: „Über die Enthebung nach Abs. 2 Z 1 bis 3 und 6 hat das Gericht, das im Sinne des § 90 RStDG, BGBl. Nr. 305/1961, Dienstgericht wäre, in dem nach § 93 Abs. 1 RStDG vorgesehenen Verfahren, und über die Enthebung nach Abs. 2 Z 4 das Gericht, das im Sinne des § 111 RStDG Disziplinargericht wäre, in dem nach §§ 112 bis 120, 122 bis 149, 151, 152 lit. a, 153, 154, 155 Abs. 1, 157, 161 bis 165 RStDG vorgesehenen Verfahren mit der Maßgabe zu entscheiden, dass außer der Enthebung keine Strafe verhängt werden darf.“

> § 17 Abs. 5: „Über die Enthebung nach Abs. 2 Z 5 hat der Präsident desjenigen Gerichtshofs zu entscheiden, für den der fachkundige Laienrichter bestellt worden ist.“

Davor, bis 30. April 2022, trug § 17 JN einen anderen Inhalt (`NOR12020793`, Überschrift „Vollstreckungsorgane“, gültig seit 1. 1. 1898): „Zur Vornahme von Executionshandlungen können bei einzelnen Gerichten nach Maßgabe des Bedarfes besondere Vollstreckungsbeamte bestellt werden.“ Eine frühere Fassung des Abs 2 mit einer Z 6 gibt es im RIS deshalb nicht.

## Fassungsgeschichte

* **Bis 30. 4. 2022** (`NOR12020793`): § 17 JN regelt Vollstreckungsorgane, nicht die Enthebung von Laienrichtern.
* **Ab 1. 5. 2022** (`NOR40243722`, RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 61/2022): § 17 hat den heutigen Wortlaut. Der Text hat sich seither nicht geändert (RIS-Kopf der heutigen Fassung und Inkrafttretensdatum 1. 5. 2022 fallen zusammen). Abs 4 nennt von Anfang an „Abs. 2 Z 1 bis 3 und 6“.
* **Ursprung des Fehlers:** Die Wendung steht in der ersten Fassung des heutigen § 17. Ob Abs 2 im Gesetzgebungsverfahren eine Ziffer 6 hatte, die gestrichen wurde, oder ob „6“ ein Schreibfehler ist, lässt sich im RIS nicht belegen (Materialien nicht durchgesehen).

## Was ungereimt ist

Abs 4 Satz 1 weist die Enthebung „nach Abs. 2 Z 1 bis 3 und 6“ dem Dienstgericht zu. Abs 2 hat aber nur die Ziffern 1 bis 5. Die Verteilung der Zuständigkeit ist sonst lückenlos: Z 1 bis 3 nach Abs 4 Satz 1, Z 4 nach Abs 4 Satz 2 (Disziplinargericht), Z 5 nach Abs 5 (Präsident des Gerichtshofs). Eine Z 6, die noch zu verteilen wäre, gibt es nicht. Nach dem Zusammenhang ist mutmaßlich „Abs. 2 Z 1 bis 3“ gemeint und „und 6“ überzählig; das ist ein Schluss aus dem Text, nicht belegt. Welche Folgen die Wendung für einzelne Verfahren hätte, sagt diese Seite nicht.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: nicht ausgewertet.

## Was das Modell tut

`JN.Zustaendigkeit` modelliert die Wertgrenzen und die sachliche Zuständigkeit (§§ 49, 50, 54, 65, 66, 81, 88, 104 JN), nicht die Enthebung von Laienrichtern nach § 17. Das Modul ist das thematisch nächste, trägt die Stelle aber nicht; ein eigenes Modul dafür gibt es nicht. Das Modell ändert den Gesetzestext nicht. Issue #1011 (gefunden mit dem Verweis-Prüfwerkzeug, zweite Stichprobe zu #911, `reviews/2026-12-13-verweise-stichprobe.md`, Abschnitt 8.4 Nr. 19).
