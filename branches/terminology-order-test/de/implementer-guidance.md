# Hinweise für Implementierende - MII IG Laborbefund v2027.0.0-ci

* [**Inhaltsverzeichnis**](toc.md)
* [**Anleitung**](guidance.md)
* **Hinweise für Implementierende**

## Hinweise für Implementierende

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

Diese Seite fasst zusammen, was für die Implementierung des Moduls Labor in FHIR-basierten Systemen nötig ist.

### Verständnis der Anforderungen

**1. Logische Modelle — fachliche Anforderungen**

Die [Logischen Modelle](logical-models.md) tragen die fachlichen und klinischen Anforderungen, unabhängig von den FHIR-Profilen:

* **Laborbefund** — Identifikation, Status, klinisches Bezugsdatum, Dokumentationsdatum
* **Probenmaterial** — Identifikation, Entnahme- und Laboreingangszeitpunkt, Probenart, Körperstelle
* **Laboruntersuchung** — Laborparameter, Messwert und Interpretation, Referenzbereich, Methode
* **Laboranforderung** — Identifikation, Status, Anforderungsdatum

Datentypen und Kardinalitäten darin sind nicht verpflichtend; die verbindlichen Vorgaben machen die Profile.

**2. UML-Diagramme — Datenbeziehungen**

Die [UML-Diagramme](uml-diagrams.md) veranschaulichen die Beziehungen zwischen den Elementen und die Verweise zwischen den Ressourcen.

**3. Begriffe**

Der Leitfaden verwendet die Begriffe der logischen Modelle: **Laborbefund**, **Laboruntersuchung**, **Laboranforderung**, **Probenmaterial**. Die Namen der FHIR-Ressourcen — `DiagnosticReport`, `Observation`, `ServiceRequest`, `Specimen` — stehen dort, wo eine Ressource, ein Element oder ein Pfad gemeint ist, und sind als Code gesetzt. Die Zeitpunkte behalten ihre eigenen Namen, etwa **Anforderungszeitpunkt** (siehe [Laborzeitstempel](laboratory-timestamps.md)).

### Konformität

Die Konformitätsregeln gelten für den gesamten Kerndatensatz und werden vom Modul Meta gepflegt, nicht hier wiederholt:

* [Konformität](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance) — die Regeln insgesamt
* [Allgemeine Anforderungen](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance#anforderungsdokumentation)
* [Must Support](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance#must-support-ms)
* [Fehlende Daten](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Conformance#fehlende-daten)
* [Sicherheit und Datenschutz](security-and-privacy.md) — modulspezifische Hinweise

### Technische Artefakte

* [Profile](profiles.md) — die Profile Laborbefund, Laboruntersuchung und Laboranforderung mit ihren Einschränkungen und Hinweisen
* [Extensions](extensions.md) — Quelle des klinischen Bezugsdatums, interpretationsbeeinflussende Eigenschaft
* [ValueSets](value-sets.md) — die neun ValueSets des Moduls
* [Terminologie](terminology.md) — LOINC-Kodierung, das MII-300-Subset, Einheiten und UCUM
* [CapabilityStatements](capability-statements.md) — die REST-Anforderungen samt Interaktionen und Suchparametern
* [Beispiele](examples.md) — Beispielressourcen
* [ImplementationGuide-Ressource](ImplementationGuide-mii-ig-labor.md) — die Paketversionen, auf die dieser Leitfaden tatsächlich auflöst, die Global Profiles und die Expansions-Parameter

### Fachliche Hinweise

Drei Themen sind für die Umsetzung eigens beschrieben:

* [Zeitpunkte im Labor](laboratory-timestamps.md) — Labordaten tragen mehrere Zeitpunkte unterschiedlicher Bedeutung: Entnahme, Laboreingang, Anforderung sowie die Dokumentation von Ergebnis und Befund. Der klinische Bezugszeitpunkt ist derjenige, der Messungen im Zeitverlauf vergleichbar macht; Zuordnung und Begründung stehen dort.
* [Interpretationen und Kommentare](interpretation.md) — die kodierte Bewertung eines Ergebnisses und das dafür vorgesehene ValueSet.
* [Probenmaterial](specimen.md) — die Abbildung des Probenmaterials über das Modul Biobank.

### Erste Schritte bei der Implementierung

**Downloads**

Die Seite [Downloads](downloads.md) stellt das FHIR-Package zur Validierung bereit, die Beispiele in JSON und XML sowie die maschinenlesbare ImplementationGuide-Ressource.

**Terminologieserver**

Für ValueSet-Expansionen und Code-Validierung steht der MII-Terminologieserver zur Verfügung:

* **URL:** [https://www.ontoserver.mii-termserv.de/](https://www.ontoserver.mii-termserv.de/)

Die Versionen, auf die dieser Leitfaden festgelegt ist, stehen in seinen Expansionsparametern; eine Expansion gegen eine andere Version kann zu einer abweichenden Code-Menge führen.

**Validierung**

Gegen das FHIR-Package validieren, etwa mit dem [FHIR Validator](https://confluence.hl7.org/spaces/FHIR/pages/35718580/Using+the+FHIR+Validator).

