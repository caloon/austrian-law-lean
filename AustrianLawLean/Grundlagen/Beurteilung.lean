/-!
# Beurteilung: verletzt, nichtAusgeschlossen, nichtErfasst (reine Logik)

Dieses Modul zitiert keine Norm und keine Entscheidung. Es trägt das Ergebnis einer Vorprüfung aus Tatsachen, das die B-VG-Module der
Pakete zu den Art 82 bis 120c gemeinsam verwenden.

## Konvention: Beurteilung, Wertung, Option

* **`Beurteilung`** steht für Vorschriften, die eine **notwendige Bedingung** nennen („nur wenn“, „es sind erforderlich“, „darf nur“): Fehlt eine
  Voraussetzung feststehend, ist die Maßnahme `verletzt`; sind alle Voraussetzungen erfüllt, ist sie `nichtAusgeschlossen` (nicht „zulässig“: weitere
  Voraussetzungen anderer Vorschriften prüft das Modell nicht); liegt der Fall außerhalb der Vorschrift, ist er `nichtErfasst`. Die Beurteilung
  rechnet aus Tatsachen (`Bool`, `Nat`, Daten) und hat keinen Offen-Ausgang.
* **`Wertung`** (`Grundlagen.Wertung`) steht dort, wo ein unbestimmter Rechtsbegriff ein Eingang oder das Ergebnis ist und `offen` ein gültiger Ausgang
  sein muss. Ein `ja` einer Wertungsfunktion heißt nur dann „zulässig“, wenn die Vorschrift eine **hinreichende** Bedingung nennt.
* **`Option`** steht für das Schweigen des Textes: `none` heißt, der Text sagt zu diesem Fall nichts; ein `false` oder `nein` ist nur dort
  zulässig, wo der Text es sagt.

Die Beurteilung ist keine Doppelung der Wertung: Sie kennt kein `offen` und braucht deshalb keine Schnittstelle `Verfeinerbar` oder `Monoton`.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vorprüfung aus Tatsachen: `verletzt`, `nichtAusgeschlossen`, `nichtErfasst`; Konvention Beurteilung, Wertung, Option (reine Logik, keine Norm) | `Beurteilung`

namespace AustrianLawLean.Grundlagen.Beurteilung

/-- Ergebnis einer verfassungsrechtlichen Vorprüfung: `verletzt` (eine Voraussetzung fehlt feststehend), `nichtAusgeschlossen` (die Voraussetzungen
    des Artikels sind erfüllt; die einfachgesetzlichen Voraussetzungen prüft das Modell nicht) und `nichtErfasst` (der Fall liegt außerhalb des
    Artikels). -/
inductive Beurteilung where
  /-- Eine Voraussetzung fehlt feststehend. -/
  | verletzt
  /-- Die verfassungsrechtlichen Voraussetzungen sind erfüllt. -/
  | nichtAusgeschlossen
  /-- Der Fall liegt außerhalb des Artikels. -/
  | nichtErfasst
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen.Beurteilung
