import AustrianLawLean.StGB.GefahrRahmen

/-!
# Gefährdung von Menschen durch übertragbare Krankheiten (§§ 178, 179 StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch
(BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 178 (`NOR40173679`), § 179 (`NOR40173680`). Keine kundgemachte künftige Fassung gelesen.

Zitate:
* **§ 178:** „Wer eine Handlung begeht, die geeignet ist, die Gefahr der Verbreitung einer übertragbaren Krankheit unter Menschen herbeizuführen, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen, wenn die Krankheit ihrer Art nach zu den wenn auch nur beschränkt anzeige- oder meldepflichtigen Krankheiten gehört.“
* **§ 179:** „Wer die im § 178 mit Strafe bedrohte Handlung fahrlässig begeht, ist mit Freiheitsstrafe bis zu einem Jahr oder mit Geldstrafe bis zu 720 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 178 (8 Treffer, alle gelesen), § 179 (2 Treffer, beide gelesen). Nicht abgefragt: VwGH und VfGH. Eingeordnet:

* § 178, OGH **RS0133917** (`ECLI:AT:OGH0002:2022:RS0133917`): »§ 178 StGB umschreibt ein potenzielles Gefährdungsdelikt. Das bedeutet, die im Tatbestand beschriebene (Verbreitungs-)Gefahr muss zwar nicht tatsächlich eintreten, die Tathandlung muss aber typischerweise geeignet sein, sie herbeizuführen.« Das trägt das Merkmal `Gefaehrdung.handlungGeeignet`: die Eignung, nicht der tatsächliche Eintritt der Gefahr.
* § 178, OGH **RS0133918** (`ECLI:AT:OGH0002:2022:RS0133918`): »Beim Tatbestand des § 178 StGB ist der Rechtsfrage nach der Gefährdungseignung die – auf der Feststellungsebene angesiedelte – Frage nach dem Vorliegen einer übertragbaren Krankheit logisch vorgelagert. Um überhaupt in die Eignungsprüfung der Tathandlung eintreten zu können, muss das Gericht daher jeweils fallbezogen das Vorhandensein eines entsprechenden Krankheitserregers feststellen.« Das trägt `Gefaehrdung.krankheitFestgestellt` als eigenes, vorgelagertes Merkmal.
* § 178, OGH **RS0133916** (`ECLI:AT:OGH0002:2022:RS0133916`): »Die Strafbarkeit nach § 178 StGB ist an die objektive Bedingung geknüpft, dass die Krankheit ihrer Art nach zu den wenn auch nur beschränkt anzeige- oder meldepflichtigen Krankheiten gehört, womit sich der Vorsatz nicht auf die Anzeige- oder Meldepflicht beziehen muss.« Das trägt `Gefaehrdung.meldepflichtigeKrankheit` als objektive Bedingung: Der Vorsatz in `beurteile178` bezieht sich nicht darauf.
* § 178, OGH **RS0134136** (`ECLI:AT:OGH0002:2022:RS0134136`): »Das Verhalten einer symptomlosen Person, das unter Einhaltung zur Tatzeit empfohlener Vorsichtsmaßnahmen Kontakt mit anderen Personen mit sich bringen kann, ist ‑ ungeachtet verwaltungsstrafrechtlicher Konsequenzen der Missachtung einer bescheidmäßig verfügten Quarantäne ‑ unter dem Aspekt einer Strafbarkeit nach §§ 178 f StGB dann nicht als sozialinadäquat anzusehen, wenn per (zum Tatzeitpunkt geltender) Verordnung geregelt ist, dass (etwa) bei einer bestimmten Viruslast nicht von einer Ansteckungsgefahr auszugehen ist.« Das ist ein Beispiel für die Wertung `handlungGeeignet` (hier `nein`, wenn die Handlung sozialadäquat ist).
* § 178, OLG **RL0000214** (`ECLI:AT:OLG0459:2021:RL0000214`): »Nicht jede COVID-19-Infektion einer Person geht mit einer potentiellen Ansteckungsgefahr für andere Personen einher. Die Frage der Ansteckungsgefahr ist letztlich aufgrund der Virenlast anhand des Laborbefundes zu klären.« OLG **RG0000192** (`ECLI:AT:OLG0639:2021:RG0000192`): »Das Husten einer nicht mit dem Erreger SARS-CoV-2 infizierten Person (Viruslast: null) ist nicht geeignet, die Gefahr der Verbreitung der übertragbaren Krankheit COVID-19 unter Menschen herbeizuführen und kommt solcherart als Tathandlung des § 178 StGB nicht in Betracht. Beisatz: vgl auch OLG Linz, 7 Bs 48/21i« Beide betreffen die Wertung `krankheitFestgestellt` und `handlungGeeignet` (Viruslast); Entscheidungen von Oberlandesgerichten, keine OGH-Rechtssätze.
* §§ 178 und 179, **RS0134354** (`ECLI:AT:OGH0002:2023:RS0134354`, Zivilrecht, Schutzgesetz nach § 1311 ABGB) und LG **RFE0000065** (`ECLI:AT:LG00929:2002:RFE0000065`, zivilrechtliche Aufklärungspflicht) betreffen keine Tatbestandsmerkmale des Strafrechts und sind nicht modelliert.

## Spannungen

Keine. Die Rechtssätze ergänzen den Wortlaut („geeignet“, „der Art nach … meldepflichtig“) und widersprechen ihm nicht.

## Befunde

* **Drei Verneinungen, drei Ausgänge (`beurteile178_faelle`):** Fehlt feststehend die Krankheit, die Eignung der Handlung, die meldepflichtige Art oder der Vorsatz, ist § 178 nicht erfüllt (nicht „straflos“: § 179 kann bei Fahrlässigkeit erfüllt sein, `vorsatzlos_faellt_auf_179`);
  ist eine davon offen und keine verneint, ist der Ausgang offen.
* **Fahrlässig nie strenger (`fahrlaessig_milder`):** § 179 hat dieselbe Tat, eine niedrigere Obergrenze und wahlweise Geldstrafe.
* **Vergehen (`beide_vergehen`):** Auch § 178 mit drei Jahren ist nur ein Vergehen (genau auf der Grenze).
* **Annahmen:** Alle Merkmale sind Wertungen (Voreinstellung `offen`); die Eignung entscheidet der Aufrufer, die Rechtsprechung nennt nur Beispiele (Viruslast null, SARS-CoV-2).

## Nicht modelliert

* Konkurrenzen, Versuch, Strafzumessung, die Listen der anzeige- und meldepflichtigen Krankheiten (Epidemiegesetz u. a.), Rechtswidrigkeit und Schuld, verwaltungsrechtliche Maßnahmen (Quarantäne).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 178, 179 StGB (Gefährdung durch übertragbare Krankheiten), OGH RS0133917, RS0133918, RS0133916, RS0134136 | `beurteile178_faelle`, `vorsatzlos_faellt_auf_179`, `fahrlaessig_milder`, `beide_vergehen`

namespace AustrianLawLean.StGB.UebertragbareKrankheiten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.GefahrRahmen (Rahmen Ergebnis aus)
open AustrianLawLean.StGB.AllgemeinerTeil (deliktsart Deliktsart)

/-- Sachverhalt zu §§ 178 und 179 (Tatseite; Vorsatz oder Fahrlässigkeit als eigener Parameter). -/
structure Gefaehrdung where
  /-- Eine übertragbare Krankheit liegt (bei der Person) vor, ein entsprechender Erreger ist festgestellt (OGH RS0133918; Wertung). -/
  krankheitFestgestellt : Wertung := .offen
  /-- Die Handlung ist geeignet, die Gefahr der Verbreitung unter Menschen herbeizuführen (potentielles Gefährdungsdelikt, OGH RS0133917; Wertung). -/
  handlungGeeignet : Wertung := .offen
  /-- Die Krankheit gehört ihrer Art nach zu den, wenn auch nur beschränkt, anzeige- oder meldepflichtigen Krankheiten (objektive Bedingung, OGH RS0133916; Wertung). -/
  meldepflichtigeKrankheit : Wertung := .offen

/-- Die objektive Tat des § 178: Krankheit, Eignung der Handlung und meldepflichtige Art. -/
def Gefaehrdung.tatbestand (g : Gefaehrdung) : Wertung :=
  und g.krankheitFestgestellt (und g.handlungGeeignet g.meldepflichtigeKrankheit)

/-- Strafdrohung des § 178: Freiheitsstrafe bis zu drei Jahren (keine Geldstrafe). -/
def rahmen178 : Rahmen := Rahmen.bis' 36

/-- Strafdrohung des § 179: Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu 720 Tagessätzen. -/
def rahmen179 : Rahmen := Rahmen.bisOderGeld 12 720

/-- **§ 178 StGB:** vorsätzlich. Der Vorsatz bezieht sich nicht auf die Anzeige- oder Meldepflicht (OGH RS0133916).
    @key p178/t1 -/
def beurteile178 (g : Gefaehrdung) (vorsatz : Wertung) : Ergebnis := aus (und g.tatbestand vorsatz) rahmen178

/-- **§ 179 StGB:** dieselbe Handlung fahrlässig.
    @key p179/t1 -/
def beurteile179 (g : Gefaehrdung) (fahrlaessig : Wertung) : Ergebnis := aus (und g.tatbestand fahrlaessig) rahmen179

/-- Beispiel: alle drei Merkmale stehen fest. -/
def beispielGefaehrdung : Gefaehrdung := ⟨.ja, .ja, .ja⟩

/-- **Satz (Verneinungen und offene Merkmale):** Jedes feststehend fehlende Merkmal oder der fehlende Vorsatz ergibt „nicht erfüllt“; ein offenes Merkmal ohne
    verneintes ergibt offen; ein verneintes schlägt ein offenes. -/
theorem beurteile178_faelle :
    let g := beispielGefaehrdung
    beurteile178 g .ja = .strafbar (Rahmen.bis' 36) ∧
    beurteile178 { g with krankheitFestgestellt := .nein } .ja = .nichtErfuellt ∧
    beurteile178 { g with handlungGeeignet := .nein } .ja = .nichtErfuellt ∧
    beurteile178 { g with meldepflichtigeKrankheit := .nein } .ja = .nichtErfuellt ∧
    beurteile178 g .nein = .nichtErfuellt ∧
    beurteile178 { g with krankheitFestgestellt := .offen } .ja = .offen ∧
    beurteile178 { g with handlungGeeignet := .offen } .ja = .offen ∧
    beurteile178 { g with meldepflichtigeKrankheit := .offen } .ja = .offen ∧
    beurteile178 g .offen = .offen ∧
    beurteile178 { g with krankheitFestgestellt := .offen, handlungGeeignet := .nein } .ja = .nichtErfuellt := by decide

/-- **Satz (nicht erfüllt ist nicht straflos):** Wer die Krankheit verbreiten kann, aber nicht mit Vorsatz handelt, erfüllt § 178 nicht, wohl aber § 179 bei
    feststehender Fahrlässigkeit; ohne Fahrlässigkeit auch § 179 nicht. -/
theorem vorsatzlos_faellt_auf_179 :
    let g := beispielGefaehrdung
    beurteile178 g .nein = .nichtErfuellt ∧ beurteile179 g .ja = .strafbar (Rahmen.bisOderGeld 12 720) ∧
    beurteile179 g .nein = .nichtErfuellt ∧ beurteile179 g .offen = .offen ∧
    beurteile179 { g with handlungGeeignet := .nein } .ja = .nichtErfuellt := by decide

/-- **Satz:** § 179 ist in der Obergrenze milder als § 178 und hat wahlweise Geldstrafe. -/
theorem fahrlaessig_milder : rahmen179.bis.zahl < rahmen178.bis.zahl ∧ rahmen179.geldTagessaetze = some 720 ∧ rahmen178.geldTagessaetze = none := by decide

/-- **Satz (§ 17):** § 178 mit genau drei Jahren ist ein Vergehen, § 179 ebenso. -/
theorem beide_vergehen :
    deliktsart true rahmen178.strafdrohung = .vergehen ∧ deliktsart false rahmen179.strafdrohung = .vergehen ∧
    rahmen178.mehrAls 36 = false ∧ rahmen178.mehrAls 35 = true := by decide

end AustrianLawLean.StGB.UebertragbareKrankheiten
