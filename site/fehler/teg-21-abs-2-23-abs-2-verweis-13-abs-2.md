---
titel: TEG § 21 Abs 2 und § 23 Abs 2 verweisen auf „§ 13 Abs. 2“, den es seit 1. Jänner 2005 nicht mehr gibt
bestimmung: § 21 Abs 2 und § 23 Abs 2 Todeserklärungsgesetz (TEG) mit § 13 TEG
art: Verweis ins Leere (nicht nachgezogen)
issue: 909
modul: AustrianLawLean/TEG/Verfahren.lean
kurz: Beide Stellen verweisen auf den Einzelrichter in „§ 13 Abs. 2“; seit 1. 1. 2005 hat § 13 keine Absätze, der Verweis trifft nur noch Verfahren mit Antrag bis 31. 12. 2004.
---

## Wortlaut vorher

Bis 31. Dezember 2004 (`NOR12025202`):

> § 13 TEG: „(1) Zur Todeserklärung eines Verschollenen ist der Gerichtshof erster Instanz zuständig, in dessen Sprengel der Verschollene seinen letzten inländischen gewöhnlichen Aufenthalt gehabt hat, sonst das Landesgericht für Zivilrechtssachen Wien. (2) Die Verhandlung und Entscheidung obliegt einem Einzelrichter.“

Abs 2 war damals der Einzelrichter. Auf ihn verweisen zwei Stellen (RIS, Fassung vom 13. 12. 2026):

> § 21 Abs. 2 TEG (`NOR12025210`): „Auf das Verfahren finden die Bestimmungen des § 13 Abs. 2 und der §§ 14 bis 16 Anwendung.“

> § 23 Abs. 2 TEG (`NOR12025212`): „Das Gericht (§ 13 Abs. 2) entscheidet über den Antrag unter Beobachtung der Vorschriften der §§ 14 und 15 durch Beschluß.“

## Wortlaut nachher

Seit 1. Jänner 2005 (`NOR40046955`, BGBl. I Nr. 112/2003):

> § 13 TEG: „Zur Todeserklärung eines Verschollenen ist das Bezirksgericht zuständig, in dessen Sprengel der Verschollene seinen letzten gewöhnlichen Aufenthalt im Inland hatte, sonst das Bezirksgericht Innere Stadt Wien.“

Der neue § 13 ist ein Satz ohne Absätze und enthält den Einzelrichter nicht mehr. § 21 Abs 2 und § 23 Abs 2 sind unverändert geblieben.

Übergangsrecht (`NOR40046957`): „§ 13 in der im Abs. 1 genannten Fassung ist auf Verfahren anzuwenden, bei denen der verfahrenseinleitende Antrag nach dem 31. Dezember 2004 eingebracht worden ist.“ (§ 27a Abs 2 TEG)

## Was ungereimt ist

Die zwei Verweise zeigen auf „§ 13 Abs. 2“. Für ein Verfahren, dessen Antrag nach dem 31. Dezember 2004 eingebracht wurde, gilt der neue § 13 (§ 27a Abs 2), und der hat keinen Abs 2: Der Verweis geht ins Leere. Für Verfahren mit Antrag bis zum 31. Dezember 2004 gilt weiter die alte Fassung, und dort trifft der Verweis. Er ist also **teilweise leer**, nach dem Antragstag des Verfahrens, nicht nach dem Stichtag der Prüfung.

Mutmaßlich hat die Neufassung von § 13 die beiden Verweise nicht nachgezogen. Ein anderes Ziel ist aus dem Text nicht abzulesen: Dass die Verhandlung und Entscheidung einem Einzelrichter obliegt, steht im neuen § 13 nicht, und ob eine andere Bestimmung an diese Stelle getreten ist, sagt das TEG nicht. § 21 Abs 1 („bei dem in § 13 bezeichneten Gerichte“) und die übrigen Verweise auf § 13 ohne Absatz sind nicht betroffen.

## Aussage der Materialien

Die Regierungsvorlage zu BGBl. I Nr. 112/2003 (Begleitbestimmungen zum neuen Außerstreitgesetz; 225 der Beilagen XXII. GP, Art. XI Todeserklärungsgesetz 1950) ist gelesen. Die Erläuterungen „Zur Z 1 (§ 13)“ begründen nur den Wechsel der sachlichen Zuständigkeit vom Landesgericht (Gerichtshof) auf das Bezirksgericht (allgemeine Regel des § 104a JN; „Eine rechtspolitische Rechtfertigung für diese Sonderzuständigkeit des Gerichtshofs lässt sich nicht erkennen“). Die Gegenüberstellung zeigt den neuen § 13 ohne den bisherigen Abs 2 (Einzelrichter) und ohne Absatzbezeichnung. Über den Einzelrichter, den Wegfall von Abs 2 und die Verweise in § 21 Abs 2 und § 23 Abs 2 sagen die Erläuterungen nichts; die Vorlage ändert § 21 und § 23 nicht. Rechtsprechung: Zu § 13 TEG nennt das RIS (Justiz) fünf Rechtssätze aus den Jahren 1953 bis 1982 (Normfelder „TEG §13“ und „TEG §13 Abs1“), zu § 21 vier und zu § 23 zehn Rechtssätze (Abfrage am 13. 12. 2026, mit Text). Keiner der Texte nennt den Einzelrichter oder „§ 13 Abs. 2“; Rechtsprechung zu der Frage, auf welche Bestimmung der Verweis heute zeigt, wurde nicht gefunden.

## Was das Modell tut

Die beiden Verweise stehen als Daten im Modul (`TEG.Verfahren.verweis21Abs2`, `TEG.Verfahren.verweis23Abs2`), und der Satz `TEG.Verfahren.verweis_13_abs2_teilweise_leer` hält fest, dass sie für einen Antrag vom 31. 12. 2004 treffen und für einen Antrag vom 1. 1. 2005 ins Leere gehen (Prüfung gegen die Tabelle der Bestimmungen je Stichtag, `Grundlagen.Verweispruefung`). Das Modell bewertet nicht, ob es ein Redaktionsversehen ist, und ersetzt den Verweis durch nichts: Die Stelle bleibt so, wie sie im RIS steht (Issue #909).
