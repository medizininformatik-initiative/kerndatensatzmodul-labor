# Änderungen - MII IG Laborbefund v2027.0.1

## Änderungen

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Version: 2027.0.1

Korrekturrelease. Änderungen gegenüber 2027.0.0.

#### FHIR/Inhaltliche Änderungen:

##### MII_CPS_Labor_CapabilityStatement

* Observation: Suchparameter `code-value-date` entfernt. `value[x]` erlaubt weder `dateTime` noch `Period`; der Parameter konnte nie treffen (Issue #207).
* DiagnosticReport: Suchparameter `conclusion` entfernt. Der R4-Parameter sucht `conclusionCode`, das das Profil nicht als Must Support führt; die Schlussfolgerung steht als Freitext in `conclusion` (Issue #207).
* DiagnosticReport: Suchparameter `based-on` **NEU**, optional (SHOULD), für das verpflichtende `basedOn`, wie im Modul Mikrobiologie (Issue #207).
* DiagnosticReport: Suchparameter `identifier` **NEU**, optional (SHOULD). `identifier` ist Must Support, hatte aber keinen Suchparameter.
* ServiceRequest: Suchparameter `identifier` und `specimen` **NEU**, optional (SHOULD). Beide Elemente sind Must Support, hatten aber keinen Suchparameter.

### Version: 2027.0.0

Änderungen gegenüber der Ballot-Fassung 2027.0.0-ballot.

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* Alle Profile, Extensions, ValueSets, das logische Modell und der ImplementationGuide tragen `date`, das Datum ihrer letzten Änderung, wie es die CRMI-Profile „publishable“ verlangen.
* Die Abhängigkeiten folgen den Versionen, die das Modul Meta 2027.0.0 festlegt: Meta `2027.0.0` (bisher `2027.0.0-ballot`), CRMI `3.0.0-ballot` (bisher `2.0.0`), HL7 Extensions Pack `5.4.1` (bisher `5.2.0`), HL7 Terminology `7.5.0` (bisher `7.1.0`). Die CodeSystem-Versionen aus HL7 Terminology, auf die die ValueSets festgelegt sind, bleiben gleich.
* specimen in MII_PR_Labor_Laboranforderung, MII_PR_Labor_Laborbefund und MII_PR_Labor_Laboruntersuchung verweist nur noch auf SpecimenCore, das aus dem Modul Biobank in das Basis-Paket gewandert ist; Canonical und Inhalt bleiben gleich. Der Leitfaden hat SpecimenCore für Proben schon vorgegeben; jetzt prüfen es auch die Profile. Eine Probe, die die Pflichtelemente von SpecimenCore nicht erfüllt — `status`, ein SNOMED-CT-Code in `type` (lokale Probenarten sind abzubilden), `subject` und der Entnahmezeitpunkt `collection.collected[x]` — ist damit nicht mehr valide. Das Modul hängt von `de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0 ab (Issue #184).

##### MII_PR_Labor_Laborbefund und MII_PR_Labor_Laboruntersuchung

* effective[x]: Neben `dateTime` ist `Period` zulässig; Must Support gilt für beide Typen. Das Element ist nicht geschnitten, seine Element-IDs bleiben unverändert (Issue #140). Ein Zeitraum gibt ein Sammelintervall an, z. B. bei 24-Stunden-Sammelurin. Instanzen mit `dateTime` bleiben valide; Systeme, die die Daten verarbeiten, müssen nun auch einen Zeitraum verarbeiten können. An der Laboruntersuchung verlangt der Constraint mii-lab-1 für Beginn und Ende eines Zeitraums mindestens eine taggenaue Angabe, wie für ein `dateTime`.

##### MII_PR_Labor_Laboranforderung

* code: Das Binding an [MII VS Labor Order Codes](ValueSet-mii-vs-labor-order-codes.md) — LOINC-Codes für Anforderungen — wird von `example` auf `preferred` angehoben. Andere Codes bleiben zulässig.

##### MII_PR_Labor_Laborbefund

* **Breaking Change:** imagingStudy: ausgeschlossen (`0..0`), wie im HL7 Europe Laboratory Report (`DiagnosticReport-eu-lab`). Ein Laborbefund verweist nicht auf eine ImagingStudy. Das Element war bisher nicht Must Support; Instanzen, die es befüllen, sind nicht mehr valide (Issue #141).

##### MII_CPS_Labor_CapabilityStatement

* Observation: Suchparameter `value-ratio` (composite), `value-ratio-numerator` und `value-ratio-denominator` **NEU**, optional (SHOULD). Sie sind im Modul Meta definiert; `value-quantity` erfasst `valueRatio` nicht (Issue #123).

##### MII_EX_Labor_Quelle_Klinisches_Bezugsdatum

* Kontext um `effective` vom Typ `Period` an Observation und DiagnosticReport erweitert.

##### Beispiele

* Die Beispiele bilden einen Fall: eine Anforderung Nierendiagnostik, ein Befund mit allen fünf Laboruntersuchungen und drei Proben desselben Patienten (venöses Vollblut, 24-Stunden-Sammelurin, Spontanurin). Anforderung, Befund und jede Untersuchung verweisen auf den Aufenthalt; jede Untersuchung verweist auf die Anforderung und auf ihre Probe und hat einen eigenen Identifier; die Beispiele für Anforderung, Befund, Untersuchungen und Proben tragen das versionierte `meta.profile` und das Testdaten-Label; die Beispielseite zeigt sie nach Anforderung, Befund und Probe gegliedert (Issues #118, #122).
* Die Blutprobe ist hämolytisch (`condition` `v2-0493#HEM`). **NEU**: `mii-exa-labor-laborwert-haemolyse` — Kalium aus dieser Probe, berichtet mit Wert, Interpretation H und interpretationsbeeinflussender Eigenschaft. Das Kreatinin-Beispiel trägt die Eigenschaft nicht mehr.
* `mii-exa-labor-laborwert-data-absent-reason` ist Kreatinin im Spontanurin (LOINC 14683-7) mit dem Status `cancelled` und dem `dataAbsentReason` `not-performed`; eine Notiz sagt, dass das Urinsediment die Probe aufgebraucht hat. Es trägt weder eine Interpretation noch einen Referenzbereich. Bisher war es Kreatinin im Blut mit dem Status `final` und dem Grund `unknown` (Issue #117).
* Das Beispiel aus dem 24-Stunden-Sammelurin gibt seinen Sammelzeitraum als `effectivePeriod` an, der Befund den Zeitraum von der frühesten bis zur spätesten Entnahme.
* Das Befundbeispiel nennt das Labor in `performer`; sein `issued` liegt jetzt nach der Entnahme (bisher 2018-03-11, vor der Entnahme).
* Die Beispiele der Laboruntersuchung tragen `performer.identifier`; `performer.display` nennt die referenzierte Beispiel-Organisation. Der Referenzbereich des Kreatinin-Beispiels trägt seine Einheit.
* **NEU**: die Probenbeispiele 4997 (Spontanurin) und 4998 (24-Stunden-Sammelurin). Alle drei Probenbeispiele, mit 4999 (venöses Vollblut), entsprechen SpecimenCore: `status`, ein SNOMED-CT-Code ohne Version in `type`, das versionierte `meta.profile` und die Kennzeichnung als Testdaten.

##### Terminologie:

* LOINC ist auf Version 2.83 statt 2.82 festgelegt, gemeinsam mit dem Modul Mikrobiologie, damit beide Module gegen dieselbe LOINC-Version expandieren. Die ValueSets MII_VS_Labor_Laborbereich und MII_VS_Labor_Order_Codes binden LOINC 2.83 ein; die Expansionsparameter (`system-version`, `force-system-version`) und `Coding.version` in den Beispielen nennen 2.83. Alle in diesem Modul aufgeführten LOINC-Codes sind in 2.83 aktiv, keiner mit geändertem Display.
* MII_VS_Labor_Laborergebnis_Qualitativ und MII_VS_Labor_Laborergbenis_Semiquantitativ führen ihre SNOMED-CT-Konzepte mit dem Preferred Term statt mit dem Fully Specified Name, z. B. `Negative` statt `Negative (qualifier value)`. Die Codes bleiben gleich.
* SNOMED CT ist auf die German Edition 20261115 (`http://snomed.info/sct/11000274103/version/20261115`) statt auf die International Edition 20260701 festgelegt, wie es Meta 2027.0.0 vorgibt; sie enthält die Konzepte der International Edition. ValueSets nennen sie in `compose.include.version`, die Expansionsparameter in `system-version`, die Beispiele der Laboruntersuchung in `Coding.version`; die Probenbeispiele geben ihren SNOMED-CT-Code ohne Version an.

##### Logisches Modell

* MII_LM_Labor entspricht den Profilen und dem UML-Diagramm (Issue #165): 
* `KlinischerBezugszeitpunkt[x]` an Laborbefund und Laboruntersuchung sowie `EntAbnahmezeitpunkt[x]` an der Probe sind ein `dateTime` oder ein `Period`.
* `Laboruntersuchung.Untersuchungszeitpunkt` entfällt: Der Untersuchungszeitpunkt ist der klinische Bezugszeitpunkt der Laboruntersuchung (`KlinischerBezugszeitpunkt[x]`), siehe [Laborzeitstempel](laboratory-timestamps.md).
* `Laboruntersuchung.Messwert[x]` hat die Typen von `Observation.value[x]`.
* **NEU**: Element `Laborbefund.Labor`, abgebildet auf `DiagnosticReport.performer`.
 
* Mapping korrigiert: `Laborparameter` auf `Observation.code`, `KlinischerBezugszeitpunkt[x]` auf `Observation.effective[x]` statt auf seine Quell-Extension, `Messwert[x]` auf `Observation.value[x]`, Entnahmezeitpunkt und Körperstelle der Probe auf `Specimen.collection`, der Probenkommentar auf `Specimen.note`. `Laborparameter.Bezeichnung` wird auf `Observation.code.coding.display` abgebildet statt auf `Observation.code.text` (Issue #119), an der Laboranforderung auf `ServiceRequest.code.coding.display`.

#### Implementation Guide:

* Der Projektkontext (Bezüge zu anderen Modulen, mikrobiologische Daten im Modul Mikrobiologie) steht jetzt auf der [Startseite](index.md); die eigene Seite Projektkontext entfällt.
* Die Seiten Laborbefund, Laboruntersuchung und Laboranforderung entfallen; ihre Element-Erläuterungen und die Zuordnung zum logischen Modell stehen auf den Profilseiten.
* UML-Diagramm: Der klinische Bezugszeitpunkt von Laborbefund und Laboruntersuchung ist ein `dateTime` oder ein `Period`; die Laboruntersuchung verweist über `basedOn` auf die Laboranforderung.
* `fix:` Die Hinweise zu `category` entsprechen den Profilen: Bei Laborbefund und Laboruntersuchung ist nur die HL7-Kategorie verpflichtend, LOINC 26436-6 ist erlaubt; die Laboranforderung fixiert `observation-category` `laboratory`, keinen HL7-v2-Code.
* Hinweise zum Profil Laborbefund: Der klinische Bezugszeitpunkt muss nur dann identisch zu `Observation.effective[x]` sein, wenn alle Untersuchungen aus einer Probe stammen. Ein Befund aus mehreren Proben gibt den Zeitraum von der frühesten bis zur spätesten Entnahme an (Issue #140).
* Hinweise zum Profil Laborbefund: `DiagnosticReport.performer` gibt das für den Befund verantwortliche Labor an.
* Hinweise zum Profil Laboruntersuchung: wann `valueRatio` der richtige Typ ist — ein echtes Verhältnis wie ein Titer, Zähler 1 — und dass Raten als `valueQuantity` mit zusammengesetzter UCUM-Einheit angegeben werden (Issue #123).
* Hinweise zum Profil Laboruntersuchung: Angegeben wird der Referenzbereich, den das Labor dem Patienten zuordnet; weitere Bereiche geben ihre Art in `type` an.
* Hinweise zum Profil Laboruntersuchung: Eine nicht durchgeführte Untersuchung hat den Status `cancelled`, mit `dataAbsentReason`.
* Hinweise zum Profil Laboruntersuchung: Der lokale Code des Labors soll als weiteres Coding von `code` neben dem LOINC angegeben werden, nicht in `code.text` (Issue #119).
*  

| | | |
| :--- | :--- | :--- |
| Hinweise auf der Seite Probenmaterial: Ist die Probenart unbekannt, steht in`type`119324002 | Specimen of unknown material | ; ist der Entnahmezeitpunkt nicht dokumentiert, trägt er eine Data Absent Reason. |

 
* Begriffe: Der Leitfaden sagt **laboratory order** statt **laboratory request** und im Deutschen **Laboranforderung** statt **Laborauftrag** oder **Beauftragung**; FHIR-Ressourcennamen stehen nur dort, wo die Ressource gemeint ist. Die [Hinweise für Implementierende](implementer-guidance.md) halten die Regel fest (Issue #179).

### Version: 2027.0.0-ballot

Ballot-Fassung für 2027.0.0. Sie enthält die folgenden Änderungen gegenüber der Vorversion 2026.0.3.

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* Alle Profile, ValueSets, das CapabilityStatement und die ImplementationGuide-Ressource tragen CRMI-Metadaten (shareable, publishable, ValueSets zusätzlich computable), einschließlich Freigabe- und Reviewdatum, Gültigkeitszeitraum, Versionspolitik, Package-Herkunft und Beitragenden. Siehe [Metadatenübersicht](metadata.md).
* Die Package-ID lautet nun `de.medizininformatikinitiative.kerndatensatz.laborbefund` — die ID, unter der das Modul ausgeliefert wird. Das Repository deklarierte zuvor `…kerndatensatz.labor`; wer der im Leitfaden genannten packageId folgte, konnte das Package nicht auflösen. Die Canonical bleibt unverändert.
* `Coding.version` ist auf `Observation.code`, `Observation.valueCodeableConcept` und `ServiceRequest.code` als Must Support gekennzeichnet.
* Die Abhängigkeit zum Modul Meta steigt von 2026.0.0 auf `2027.0.0-ballot`, die Version, neben der dieses Modul ballotiert wird. Das CapabilityStatement referenziert den Observation-Suchparameter `interpretation` jenes Moduls.

##### MII_PR_Labor_Laborbefund und MII_PR_Labor_Laboruntersuchung

* category: `category` ist offen gesliced, mit einem verpflichtenden Slice, der die verpflichtende HL7-Kodierung trägt — `$v2-0074#LAB` im Laborbefund, `$observation-category#laboratory` in der Laboruntersuchung. LOINC `26436-6` bleibt als weiteres Coding zulässig, ist aber nicht mehr verpflichtend. Das Slicing sitzt bewusst auf `category` und nicht auf `category.coding`: `category` ist `1..*`, und Constraints unterhalb eines wiederholbaren Elements gelten für jede Wiederholung — auf `category.coding` müsste jede weitere Kategorie die Pflichtcodes wiederholen. Ein Laborbereich gehört als eigener `category`-Eintrag neben den Pflicht-Slice. Die Slice-Namen haben sich geändert — `v2-lab` und `observation-category`; in 2026.0.3 hießen sie `lab-category`. Namen erscheinen in Validator-Meldungen und in Profil-Diffs. Gegen die category-Formen aller Releases seit 2025.0.2 und die des Moduls Mikrobiologie geprüft: alle validieren.

##### MII_PR_Labor_Laboruntersuchung

* **Breaking Change:** basedOn: **NEU** in der Laboruntersuchung — Referenz auf die Laboranforderung, auf der sie beruht. `0..*`, eingeschränkt auf `Reference(ServiceRequest)` und als Must Support gekennzeichnet (Issue #82). Die Kardinalität bleibt die des Basisprofils; verpflichtend ist `basedOn` nur im Laborbefund, und das unverändert seit 2025.0.2. Instanzen, die auf etwas anderes als einen ServiceRequest verweisen, sind nicht mehr valide; das Element war bisher nicht Must Support.
* code: Die Bindung wandert von `code` auf den neuen offenen Slice `code.coding[loinc]`, wird von `preferred` auf `extensible` verschärft und zeigt auf ein anderes IPS-ValueSet — `results-laboratory-pathology-observations-uv-ips` statt `results-laboratory-observations-uv-ips`. `Observation.code` selbst trägt keine Bindung mehr.
* valueCodeableConcept: Extensible-Bindung an das neue ValueSet [Laborergebnis codiert](ValueSet-mii-vs-labor-laborergebnis-codiert.md), das die ValueSets für qualitative und semiquantitative Ergebnisse zusammenfasst. Die ursprünglich vorgesehenen Slices `qualitativ` und `semiquantitativ` entfallen, da sich die beiden ValueSets überschneiden und daher nicht unterscheidbar sind.
* interpretation: Extensible-Bindung an das neue ValueSet [Interpretation](ValueSet-mii-vs-labor-interpretation.md), eine eingeschränkte Auswahl aus HL7 v3 ObservationInterpretation (`L`, `LU`, `N`, `H`, `HU`). Lokal gebräuchliche Skalen wie `--, -, N, +, ++` bzw. `L N H` bilden darauf ab; jenseits der „Alarm"-Grenzen können zusätzlich die abnormal-Codes `A`, `HH`, `LL` und `AA` verwendet werden.
* category: Definition präzisiert („Einordnung der Laboruntersuchung in die diagnostische Disziplin und die Laborgruppe").
* `fix:` Invariante mii-lab-2: Der Ausdruck `hasMember.exists() xor value.exists().not() implies dataAbsentReason.exists()` wertete nicht wie beschrieben aus und lautet jetzt `hasMember.exists() or value.exists() or dataAbsentReason.exists()` — mindestens eines der drei Elemente muss vorhanden sein.

##### MII_CPS_Labor_CapabilityStatement

* Observation: Suchparameter `based-on` ist jetzt verpflichtend (SHALL); er war auskommentiert.
* Observation: Suchparameter `interpretation` **NEU** und verpflichtend (SHALL). R4 definiert keinen solchen Suchparameter; stattdessen wird die Definition aus dem Modul Meta referenziert, mit identischem Code und Typ.
* ServiceRequest: Suchparameter `requester` entfernt (Issue #82).

##### ValueSets

* **NEU**: MII_VS_Labor_Interpretation — eingeschränkte Auswahl aus HL7 v3 ObservationInterpretation für die Bewertung eines Laborwertes.
* **NEU**: MII_VS_Labor_Laborergebnis_Codiert — die ValueSets für qualitative und semiquantitative Ergebnisse zusammengefasst.
* MII_VS_Labor_Laborbereich: Displays auf die LOINC-Vorzugsbezeichnungen umgestellt (z. B. „Blood bank studies (set)" statt „BLOOD BANK STUDIES"). Die Konzeptliste selbst bleibt unverändert.
* Die CodeSystem-Referenzen aus hl7.terminology.r4 sind versionsgebunden (v2-0074 3.0.0, v2-0203 5.0.0, v3-ObservationInterpretation 4.0.0), da das Package in zwei Ständen hereinkommt und die Auflösung sonst mehrdeutig wäre.

##### Beispiele

* `mii-exa-labor-laborwert-ratio` gibt sein Ergebnis als `valueQuantity` mit der zusammengesetzten UCUM-Einheit `mg/(24.h)` an statt als `valueRatio`. Ein Ratio ist über `value-quantity` nicht erreichbar — die R4-Expression lautet `(Observation.value as Quantity) | (Observation.value as SampledData)` —, während das CapabilityStatement diesen Suchparameter als SHALL fordert. Die Instanz-ID behält ihr `-ratio`, weil die URL bereits publiziert ist.
* Die Beispiele sind nach ihrem Inhalt benannt statt nach ihrem Ressourcentyp: Laborbefund und Laborergebnis **Kreatinin**, Anforderung **Großes Blutbild**, **Albumin im 24-Stunden-Urin**, **Epithelzellen im Urinsediment**.

##### Logisches Modell

* MII_LM_Labor: `experimental` auf `false` gesetzt. `status` war bereits `active`.

#### Implementation Guide:

* Der Leitfaden wird mit dem IG Publisher statt mit Simplifier publiziert, zweisprachig (Englisch als Standardsprache, Deutsch als Übersetzung) und unter der Modul-URL gerendert.
* Neue Seite [Interpretationen und Kommentare](interpretation.md), die das Thema in drei Teilen behandelt: die kodierte Interpretation und welche Codes in Frage kommen, die Kommentare in `Observation.note` und die interpretationsbeeinflussenden Eigenschaften. Sie erläutert, wie sich der enge FHIR-Begriff „Interpretation" zur weiteren Verwendung in Rili-BÄK und ISO 15189 verhält (beide verlinkt), was die kodierte Interpretation für die Sekundärnutzung leistet und wo ihre Datenqualität begrenzt ist.
* Die Modulbeschreibung ist nach Themen aufgeteilt: [Zeitpunkte im Labor](laboratory-timestamps.md), [Interpretationen und Kommentare](interpretation.md) und [Probenmaterial](specimen.md) sind eigene Seiten.
* Die Vorgaben werden im gesamten Guide einheitlich als „Rili-BÄK 2023" und „ISO 15189:2024" zitiert.
* Der [Projektkontext](index.md) bezeichnet das Modul Mikrobiologie nicht mehr als geplant — es ist publiziert — und benennt jetzt die Befunde, die dorthin gehören statt in dieses Modul, samt der Art, wie jenes Modul seine Untersuchungsarten an LOINC bindet.

### Version: 2026.0.3

Die Version 2026.0.3 enthält im Vergleich zur Vorversion 2026.0.2 folgende Änderungen (für einen vollständigen Überblick über die Änderungen kann der [Differential-View auf Github](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.2...2026.0.3) verwendet werden).

Hinweis: Version `2026.0.3` ist ein Package-Release zur Durchführung technischer Korrekturen. Der Implementation Guide wurde inhaltlich nicht verändert.

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* `fix:` Vereinheitlichung der Versionskennzeichnung der 2026er Artefakte auf `2026.0.3`; mehrere Profile, Extensions, ValueSets und das CapabilityStatement referenzierten zuvor noch `2026.0.0`.
* `fix:` Aktualisierung der `meta.profile`- und `supportedProfile`-Referenzen von `2026.0.0` auf `2026.0.3`.

##### Beispiele:

* `fix:` Aktualisierung der Beispielinstanzen auf die Profilversion `2026.0.3`; bisherige Profilreferenzen standen teilweise noch auf `2026.0.0`.

#### Implementation Guide:

* Aktualisierung der IG-Version von `2026.0.0` auf `2026.0.3` in `package.json`, `sushi-config.yaml`, `qc/custom.rules.yaml` und den FSH-Regelsätzen.
* Aktualisierung der Referenz auf die aktuelle stabile Version in der `README.md` von `2026.0.0` auf `2026.0.3`.

### Version: 2026.0.2

Die Version 2026.0.2 enthält im Vergleich zur Vorversion 2026.0.1 folgende Änderungen (für einen vollständigen Überblick über die Änderungen kann der [Differential-View auf Github](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.1...2026.0.2) verwendet werden).

Hinweis: Version `2026.0.2` ist ein Package-Release zur Durchführung technischer Korrekturen. Der Implementation Guide wurde inhaltlich nicht verändert.

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* `fix:` Korrektur der Dependency von `hl7.fhir.uv.extensions` auf `hl7.fhir.uv.extensions.r4`, damit die verwendeten R4-Extensions korrekt aufgelöst werden.
* `fix:` Versionsspezifizierung des referenzierten FHIR-ValueSets `identifier-type` auf `4.0.1`.

##### Beispiele:

* `fix:` Korrektur des LOINC-Displaytexts im Beispiel `mii-exa-labor-laborwert` ("hohe Vergrößerung").

### Version: 2026.0.1

Die Version 2026.0.1 enthält im Vergleich zur Vorversion 2026.0.0 folgende Änderungen (für einen vollständigen Überblick über die Änderungen kann der [Differential-View auf Github](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.0...2026.0.1) verwendet werden).

Hinweis: Version `2026.0.1` ist ein Package-Release zur Durchführung technischer Korrekturen. Der Implementation Guide wurde inhaltlich nicht verändert.

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* `fix:` hl7.fhir.uv.extensions wurde als dependency hinzugefügt um die snapshot Generierung von Simplifier zu unterstützen. MII_PR_Labor_Laboruntersuchung hatte bislang keinen Snapshot.

### Version: 2026.0.0

Die Version 2026.0.0 enthält im Vergleich zur Vorversion 2025.0.2 folgende Änderungen (für einen vollständigen Überblick über die Änderungen kann der [Differential-View auf Github](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2025.0.2...2026.0.0) verwendet werden).

#### FHIR/Inhaltliche Änderungen:

##### Generell:

* Alle Profile und ValueSets enthalten nun eine CC-BY-4.0 Lizenzangabe
* Erweiterte Must-Support (MS) Flags für verbesserte Interoperabilität auf den Unterelementen komplexer Datentypen
* Verbesserte mehrsprachige Dokumentation (Deutsch/Englisch) mit Translation-Inserts für MS Elemente
* Alle Profile: coding-Elemente (system, code, display) sind nun als MS gekennzeichnet
* Update der IPS dependency auf 2.0.0

##### MII_PR_Labor_Laboruntersuchung

* Neue modifierExtension für interpretationsbeeinflussende Eigenschaften (0..* MS) 
* Ermöglicht die Kennzeichnung von Laboruntersuchungen mit besonderen Eigenschaften, die die Interpretation des Laborwerts beeinflussen (z.B. Hämolyse, Lipämie, Ikterus)
 
* identifier[analyseBefundCode]: Ergänzung der Kurzbeschreibungen und Definitionen
* value[x]: Erweiterte Must-Support Flags 
* valueQuantity.comparator ist nun MS
* valueQuantity.extension verwendet nun [extension-quantity-translation](http://hl7.org/fhir/StructureDefinition/extension-quantity-translation) statt der deprecated [pq-translation-ex](http://hl7.org/fhir/StructureDefinition/iso21090-PQ-translation) Extension.
 
* effective[x]: Präzisierte Definition als "Klinischer Bezugszeitpunkt"

##### MII_PR_Labor_Laboranforderung

* Erweiterte mehrsprachige Dokumentation

##### MII_PR_Labor_Laborbefund

* category: Strukturelle Änderung von 1..1 MS zu 1.. MS 
* Neuer Slice "lab-category" (1..1 MS) mit Pattern-basierten Constraints
* Ersetzt bisherige coding-Slices (loinc-lab, diagnostic-service-sections)
* category[lab-category] kombiniert $loinc#26436-6 und $v2-0074#LAB als Pattern
* category[lab-category].coding mindestens 2 Codings erforderlich (system, code, display als MS)
 

##### Extension - MII_EX_Labor_Interpretationsbeeinflussende_Probeneigenschaft (NEU)

* Neue modifierExtension zur Kennzeichnung interpretationsbeeinflussender Eigenschaften
* Kontext: Observation
* value[x]: 1.. MS, nur Coding erlaubt
* Gebunden an neues ValueSet MII_VS_Labor_InterpretationsbeeinflussendeProbeneigenschaften_SNOMEDCT
* Wichtig: Als isModifier gekennzeichnet, da die Interpretation des Messwertes beeinflusst wird

##### Extension - MII_EX_Labor_Quelle_Klinisches_Bezugsdatum

* Kontext erweitert: DiagnosticReport.effective.ofType(dateTime) hinzugefügt
* CC-BY-4.0 Lizenz hinzugefügt

##### ValueSets

* Alle ValueSets: CC-BY-4.0 Lizenzangabe hinzugefügt
* **NEU**: MII_VS_Labor_InterpretationsbeeinflussendeProbeneigenschaften_SNOMEDCT 
* Codes für Hämolyse, Lipämie, Ikterus (SNOMED CT)
 

#### Implementation Guide:

* Verbesserte Dokumentation der Zeitpunkte im Labor
* Ergänzung der Dokumentation zu interpretationsbeeinflussenden Probeneigenschaften
* Aktualisierte Beispiele für alle Profile

