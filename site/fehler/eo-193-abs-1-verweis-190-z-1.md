---
titel: EO § 193 Abs 1 verweist auf „§ 190 Z 1“, § 190 hat keine Ziffern
bestimmung: § 193 Abs 1 Exekutionsordnung (EO), Übergang der Zwangsverwaltung in eine einstweilige Verwaltung, mit §§ 190 und 191
art: Verweis auf das falsche Ziel (Ziel unklar, Ursprung nicht belegt)
issue: 1010
modul: AustrianLawLean/EO/Existenzminimum.lean
kurz: Der Ersteher kann unter den „im § 190 Z 1 angegebenen Voraussetzungen“ zum Verwalter ernannt werden; § 190 besteht aus zwei Absätzen ohne Ziffern. Die Ziffer 1 über die Ernennung des Erstehers steht in § 191. Der Verweis steht seit der ersten Fassung (1. 7. 2021).
---

## Wortlaut vorher und nachher

Heute (`NOR40237094`, Fassung vom 14. 12. 2026):

> § 193 Abs. 1: „Eine vor dem Versteigerungstermin zu Gunsten eines Gläubigers eingeleitete Zwangsverwaltung geht mit dem Tage des Zuschlages ohne Unterbrechung in eine Verwaltung zu Gunsten des Erstehers über (§§ 190 bis 192). Der Verwalter ist von der Erteilung des Zuschlages von amtswegen zu verständigen. An dessen Stelle kann unter den im § 190 Z 1 angegebenen Voraussetzungen auf Antrag der Ersteher zum Verwalter ernannt werden.“

> § 190 (`NOR40233715`): „(1) Ab Zuschlagserteilung, jedoch nur solange die zur Versteigerung gelangte Liegenschaft dem Ersteher noch nicht übergeben wurde, können der betreibende Gläubiger, jeder auf der Liegenschaft pfandrechtlich sichergestellte Gläubiger sowie der Ersteher, wenn er mit dem Erlag des Meistbotes nicht säumig ist, beim Exekutionsgericht den Antrag auf Anordnung einer einstweiligen Verwaltung der versteigerten Liegenschaft stellen. (2) Eine einstweilige Verwaltung ist auch dann zulässig, wenn der Zuschlag auf Grund landesgesetzlicher Grundverkehrsgesetze noch nicht rechtswirksam ist.“

Die Ziffer 1 über die Ernennung des Erstehers zum Verwalter steht in § 191 (`NOR40233716`, Überschrift: Einstweilige Verwaltung – anzuwendende Bestimmungen):

> § 191 Z 1: „Sofern nicht im einzelnen Falle mit Rücksicht auf die Person des Erstehers oder aus anderen wichtigen Gründen dagegen Bedenken obwalten, kann der Ersteher zum Verwalter ernannt werden“

Der letzte Satz des unmittelbar vorhergehenden § 192 (`NOR40233717`) verwendet für denselben Gedanken fast dieselben Worte und verweist auf § 191:

> § 192: „Anstelle des früheren Verwalters kann unter den in § 191 Z 1 angegebenen Voraussetzungen der neue Ersteher auf seinen Antrag zum Verwalter ernannt werden.“

## Fassungsgeschichte

* **§ 193:** Das RIS führt zwei Fassungen: ab 1. Juli 2021 (`NOR40233718`, RIS-Kopf: zuletzt geändert durch BGBl. I Nr. 86/2021) und ab 27. Juli 2021 (`NOR40237094`, zuletzt geändert durch BGBl. I Nr. 147/2021). Beide haben in Abs 1 „§ 190 Z 1“; die zweite ändert nur Abs 2 („Tag des Zuschlages“ statt „Tage des Zuschlages“). Der Verweis steht also seit der ersten Fassung im Text.
* **§§ 190 bis 193 vor dem 1. 7. 2021:** Die Listen der geltenden Bestimmungen zu den Stichtagen 1. 1. 2005, 1. 1. 2015 und 30. 6. 2021 enthalten kein § 190, 191, 192 und 193 (auf § 189 folgt § 194). Bis 30. 9. 2000 führt das RIS dagegen einen § 190 mit anderem Inhalt (Widerspruch wegen mangelnder Deckung, `NOR12021113`). Die heutigen §§ 190 bis 193 sind also, soweit das RIS es zeigt, mit der Gesamtreform des Exekutionsrechts (GREx) neu in den Text gekommen. Die Inkrafttretensbestimmung (`NOR40237142`, § 502 Abs 1): „Das Bundesgesetz Gesamtreform des Exekutionsrechts – GREx, BGBl. I Nr. 86/2021 tritt mit 1. Juli 2021 in Kraft. Es ist, soweit im Folgenden nicht anderes bestimmt ist, auf Exekutionsverfahren anzuwenden, in denen der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist.“ Eine Sonderregel zu §§ 190 bis 193 enthält § 502 nicht.
* **Ursprung des Fehlers:** über den Zeitpunkt (1. 7. 2021) hinaus nicht belegt. Ob der Verweis in einem Entwurf auf eine andere Gliederung des § 190 passte, ist nicht belegt (Materialien zu BGBl. I Nr. 86/2021 nicht durchgesehen).

## Was ungereimt ist

§ 193 Abs 1 sagt, dass anstelle des Verwalters unter den „im § 190 Z 1 angegebenen Voraussetzungen“ der Ersteher auf Antrag zum Verwalter ernannt werden kann. § 190 hat nur Abs 1 und Abs 2, keine Ziffern. Nach dem Zusammenhang kommen zwei Ziele in Betracht, beides Lesarten und keine Belege: § 191 Z 1 (dort steht die Ernennung des Erstehers zum Verwalter, und § 192 verwendet dieselbe Formel mit „§ 191 Z 1“) oder § 190 Abs 1 (dort stehen die Antragsvoraussetzungen des Erstehers, darunter dass er mit dem Erlag des Meistbotes nicht säumig ist). Mutmaßlich liegt ein Redaktionsversehen vor; welches Ziel gemeint ist, ist offen. Die Parallele zu § 192 spricht für § 191 Z 1.

## Aussage der Materialien

Nicht durchgesehen. Rechtsprechung: keine gefunden (RIS-Abfrage nach der Norm „EO § 193“: je 0 Treffer bei Justiz, VwGH und VfGH).

## Was das Modell tut

Zwangsverwaltung und einstweilige Verwaltung nach Zwangsversteigerung sind nicht modelliert; kein Lean-Modul behandelt § 193 EO. Als Modul steht deshalb im Kopf dieser Seite das nächstliegende desselben Gesetzes (`EO.Existenzminimum`, Lohnpfändung nach §§ 290 ff), das die Stelle nicht trägt. Das Modell ändert den Gesetzestext nicht. Issue #1010 (gefunden mit dem Verweis-Prüfwerkzeug, Stichprobe zu #911, `reviews/2026-12-13-verweise-stichprobe.md`, Abschnitt 3 Nr. 10).
