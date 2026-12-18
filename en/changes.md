# Changelog - MII IG Laborbefund v2027.0.1

## Changelog

### Version: 2027.0.1

Correction release. Changes compared to 2027.0.0.

#### FHIR / Content Changes:

##### MII_CPS_Labor_CapabilityStatement

* Observation: search parameter `code-value-date` removed. `value[x]` allows neither `dateTime` nor `Period`, so the parameter could never match (issue #207).
* DiagnosticReport: search parameter `conclusion` removed. The R4 parameter searches `conclusionCode`, which the profile does not flag Must Support; the conclusion is free text in `conclusion` (issue #207).
* DiagnosticReport: search parameter `based-on` **NEW**, optional (SHOULD), for the mandatory `basedOn`, as in the Microbiology module (issue #207).
* DiagnosticReport: search parameter `identifier` **NEW**, optional (SHOULD). `identifier` is Must Support but had no search parameter.
* ServiceRequest: search parameters `identifier` and `specimen` **NEW**, optional (SHOULD). Both elements are Must Support but had no search parameter.

### Version: 2027.0.0

Changes compared to the ballot version 2027.0.0-ballot.

#### FHIR / Content Changes:

##### General:

* All profiles, extensions, ValueSets, the logical model and the ImplementationGuide carry `date`, the date of their last change, as the CRMI publishable profiles require.
* Dependencies follow the versions the Meta module 2027.0.0 pins: Meta `2027.0.0` (was `2027.0.0-ballot`), CRMI `3.0.0-ballot` (was `2.0.0`), HL7 Extensions Pack `5.4.1` (was `5.2.0`), HL7 Terminology `7.5.0` (was `7.1.0`). The CodeSystem versions the ValueSets pin from HL7 Terminology are unchanged.
* specimen in MII_PR_Labor_Laboranforderung, MII_PR_Labor_Laborbefund and MII_PR_Labor_Laboruntersuchung refers only to SpecimenCore, which moved from the Biobank module into the base package; its canonical and its content are unchanged. The guide already required SpecimenCore for specimens; the profiles now enforce it, so a specimen that does not meet SpecimenCore's mandatory elements — `status`, a SNOMED CT code in `type` (local specimen types have to be mapped), `subject` and the collection time `collection.collected[x]` — no longer validates. The module depends on `de.medizininformatikinitiative.kerndatensatz.base` 2027.0.0 (issue #184).

##### MII_PR_Labor_Laborbefund and MII_PR_Labor_Laboruntersuchung

* effective[x]: `Period` is allowed alongside `dateTime`; Must Support applies to both types. The element is not sliced, its element ids are unchanged (issue #140). A period states a collection interval, for example of 24-hour urine. Instances with a `dateTime` stay valid; systems processing the data must now be able to handle a period. On the laboratory test, constraint mii-lab-1 requires the start and end of a period to be given at least to the day, as for a `dateTime`.

##### MII_PR_Labor_Laboranforderung

* code: The binding to [MII VS Labor Order Codes](ValueSet-mii-vs-labor-order-codes.md) — LOINC codes for orders — is raised from `example` to `preferred`. Other codes stay permitted.

##### MII_PR_Labor_Laborbefund

* **Breaking change:** imagingStudy: excluded (`0..0`), as in the HL7 Europe Laboratory Report (`DiagnosticReport-eu-lab`). A laboratory report does not refer to an ImagingStudy. The element was not Must Support; instances carrying it are no longer valid (issue #141).

##### MII_CPS_Labor_CapabilityStatement

* Observation: search parameters `value-ratio` (composite), `value-ratio-numerator` and `value-ratio-denominator` **NEW**, optional (SHOULD). They are defined in the Meta module; `value-quantity` does not cover `valueRatio` (issue #123).

##### MII_EX_Labor_Quelle_Klinisches_Bezugsdatum

* Context extended to `effective` of type `Period` on Observation and DiagnosticReport.

##### Examples

* The examples form one case: an order for renal diagnostics, one report grouping all five laboratory tests, and three specimens of the same patient (venous blood, 24-hour urine, spot urine). Order, report and every test refer to the encounter; every test refers to the order and to its specimen and has an identifier of its own; the examples of order, report, tests and specimens carry the versioned `meta.profile` and the test data label; the Examples page presents them grouped by order, report and specimen (issues #118, #122).
* The blood specimen is haemolysed (`condition` `v2-0493#HEM`). **NEW**: `mii-exa-labor-laborwert-haemolyse` — potassium from that specimen, reported with a value, interpretation H and the interpretation-affecting property. The creatinine example no longer carries the property.
* `mii-exa-labor-laborwert-data-absent-reason` is creatinine in spot urine (LOINC 14683-7) with the status `cancelled` and the `dataAbsentReason` `not-performed`; a note states that the urine sediment used up the specimen. It carries neither an interpretation nor a reference range. Before, it was creatinine in blood with the status `final` and the reason `unknown` (issue #117).
* The 24-hour urine example states its collection period as `effectivePeriod`, the report the period from the earliest to the latest collection.
* The report example names the laboratory in `performer`; its `issued` time now follows the collection (it was 2018-03-11, before the collection).
* The laboratory test examples carry `performer.identifier`; `performer.display` names the referenced example organization. The reference range of the creatinine example carries its unit.
* **NEW**: the specimen examples 4997 (spot urine) and 4998 (24-hour urine). All three specimen examples, with 4999 (venous blood), conform to SpecimenCore: `status`, a SNOMED CT code without a version in `type`, the versioned `meta.profile` and the test data label.

##### Terminology:

* LOINC is pinned to version 2.83 instead of 2.82, in step with the Microbiology module, so that both modules expand against the same LOINC version. The ValueSets MII_VS_Labor_Laborbereich and MII_VS_Labor_Order_Codes include LOINC 2.83; the expansion parameters (`system-version`, `force-system-version`) and the examples' `Coding.version` state 2.83. All LOINC codes listed in this module are active in 2.83, none with a changed display.
* MII_VS_Labor_Laborergebnis_Qualitativ and MII_VS_Labor_Laborergbenis_Semiquantitativ list their SNOMED CT concepts with the preferred term instead of the fully specified name, for example `Negative` instead of `Negative (qualifier value)`. The codes are unchanged.
* SNOMED CT is pinned to the German Edition 20261115 (`http://snomed.info/sct/11000274103/version/20261115`) instead of the International Edition 20260701, as Meta 2027.0.0 prescribes; it contains the International Edition's concepts. ValueSets name it in `compose.include.version`, the expansion parameters in `system-version`, the laboratory test examples in `Coding.version`; the specimen examples state their SNOMED CT code without a version.

##### Logical Model

* MII_LM_Labor follows the profiles and the UML diagram (issue #165): 
* `KlinischerBezugszeitpunkt[x]` on the laboratory report and the laboratory test, and `EntAbnahmezeitpunkt[x]` on the specimen, are a `dateTime` or a `Period`.
* `Laboruntersuchung.Untersuchungszeitpunkt` is removed: the test time is the clinical reference time of the laboratory test (`KlinischerBezugszeitpunkt[x]`), see [Laboratory Timestamps](laboratory-timestamps.md).
* `Laboruntersuchung.Messwert[x]` takes the types of `Observation.value[x]`.
* **NEW**: element `Laborbefund.Labor`, mapped to `DiagnosticReport.performer`.
 
* Mapping corrected: `Laborparameter` to `Observation.code`, `KlinischerBezugszeitpunkt[x]` to `Observation.effective[x]` instead of its source extension, `Messwert[x]` to `Observation.value[x]`, collection time and body site of the specimen to `Specimen.collection`, the specimen comment to `Specimen.note`. `Laborparameter.Bezeichnung` maps to `Observation.code.coding.display` instead of `Observation.code.text` (issue #119), on the laboratory order to `ServiceRequest.code.coding.display`.

#### Implementation Guide:

* The project context (relationships to other modules, microbiology data in the Microbiology module) is now part of the [home page](index.md); the separate page Project Context has been removed.
* The pages Laboratory Report, Laboratory Test and Laboratory Request are dropped; their element notes and the mapping to the logical model appear on the profile pages.
* UML diagram: the clinical reference time of the laboratory report and the laboratory test is a `dateTime` or a `Period`; the laboratory test refers to the laboratory order via `basedOn`.
* `fix:` The notes on `category` match the profiles: on the laboratory report and the laboratory test only the HL7 category is mandatory, LOINC 26436-6 is permitted; the laboratory order fixes `observation-category` `laboratory`, not an HL7 v2 code.
* Notes on the laboratory report profile: the clinical reference time must be identical to `Observation.effective[x]` only where all tests come from one specimen. A report from several specimens states the period from the earliest to the latest collection (issue #140).
* Notes on the laboratory report profile: `DiagnosticReport.performer` states the laboratory responsible for the report.
* Notes on the laboratory test profile: when `valueRatio` is the right type — a genuine ratio such as a titre, numerator 1 — and that rates take `valueQuantity` with a composed UCUM unit (issue #123).
* Notes on the laboratory test profile: the reference range given is the one the laboratory assigns to the patient; further ranges state their kind in `type`.
* Notes on the laboratory test profile: a test that was not performed has the status `cancelled`, with `dataAbsentReason`.
* Notes on the laboratory test profile: the laboratory's local code should be given as a further coding of `code`, beside LOINC, not in `code.text` (issue #119).
*  

| | | |
| :--- | :--- | :--- |
| Notes on the Specimen page: an unknown specimen type takes 119324002 | Specimen of unknown material | in`type`; a collection time that was not documented carries a data absent reason. |

 
* Terms: the guide says **laboratory order** instead of **laboratory request** and, in German, **Laboranforderung** instead of **Laborauftrag** or **Beauftragung**; FHIR resource names appear only where the resource is meant. [Guidance for Implementers](implementer-guidance.md) states the convention (issue #179).

### Version: 2027.0.0-ballot

Ballot version for 2027.0.0. It contains the following changes compared to the previous version 2026.0.3.

#### FHIR / Content Changes:

##### General:

* All profiles, ValueSets, the CapabilityStatement and the ImplementationGuide resource carry CRMI metadata (shareable, publishable, ValueSets additionally computable), including approval and review date, effective period, version policy, package provenance and contributors. See [Metadata Overview](metadata.md).
* The package id is now `de.medizininformatikinitiative.kerndatensatz.laborbefund`, which is the id the module is distributed under. The repository previously declared `…kerndatensatz.labor`, so a consumer following the packageId stated in the guide could not resolve the package. The canonical is unaffected.
* `Coding.version` is flagged Must Support on `Observation.code`, `Observation.valueCodeableConcept` and `ServiceRequest.code`.
* The Meta module dependency is raised from 2026.0.0 to `2027.0.0-ballot`, the version this module is balloted alongside. The CapabilityStatement references that module's Observation `interpretation` search parameter.

##### MII_PR_Labor_Laborbefund and MII_PR_Labor_Laboruntersuchung

* category: `category` is sliced, open, with one mandatory slice carrying the mandatory HL7 coding — `$v2-0074#LAB` on the laboratory report, `$observation-category#laboratory` on the laboratory test. LOINC `26436-6` stays permitted as a further coding but is no longer required. The slicing deliberately sits on `category`, not on `category.coding`: `category` is `1..*`, and constraints below a repeating element apply to every repetition, so on `category.coding` every further category would have to repeat the mandatory codes. A laboratory area belongs beside the mandatory slice as its own `category` entry. The slice names changed — `v2-lab` and `observation-category`; in 2026.0.3 they were `lab-category`. Names appear in validator messages and in profile diffs. Measured against the category shapes of every release since 2025.0.2, including the microbiology module's: all validate.

##### MII_PR_Labor_Laboruntersuchung

* **Breaking change:** basedOn: **NEW** on the laboratory test — reference to the laboratory order it is based on. `0..*`, constrained to `Reference(ServiceRequest)` and flagged Must Support (issue #82). The cardinality stays that of the base profile; `basedOn` is mandatory only on the laboratory report, and has been so unchanged since 2025.0.2. Instances referring to anything other than a ServiceRequest are no longer valid; the element was not Must Support before.
* code: The binding moves from `code` onto the new open slice `code.coding[loinc]`, is tightened from `preferred` to `extensible`, and points at a different IPS ValueSet — `results-laboratory-pathology-observations-uv-ips` instead of `results-laboratory-observations-uv-ips`. `Observation.code` itself no longer carries a binding.
* valueCodeableConcept: Extensible binding to the new ValueSet [Coded laboratory result](ValueSet-mii-vs-labor-laborergebnis-codiert.md), which combines the qualitative and semiquantitative result ValueSets. The slices `qualitativ` and `semiquantitativ` originally foreseen have been dropped, because the two ValueSets overlap and can therefore not be discriminated.
* interpretation: Extensible binding to the new ValueSet [Interpretation](ValueSet-mii-vs-labor-interpretation.md), a restricted selection from HL7 v3 ObservationInterpretation (`L`, `LU`, `N`, `H`, `HU`). Locally common scales such as `--, -, N, +, ++` or `L N H` map onto these; beyond the "alarm" limits the abnormal codes `A`, `HH`, `LL` and `AA` may additionally be used.
* category: Definition made precise ("classification of the laboratory test within the diagnostic discipline and the laboratory group").
* `fix:` Invariant mii-lab-2: the expression `hasMember.exists() xor value.exists().not() implies dataAbsentReason.exists()` did not evaluate as described and now reads `hasMember.exists() or value.exists() or dataAbsentReason.exists()` — at least one of the three elements has to be present.

##### MII_CPS_Labor_CapabilityStatement

* Observation: search parameter `based-on` is now mandatory (SHALL); it had been commented out.
* Observation: search parameter `interpretation` **NEW** and mandatory (SHALL). R4 defines no such search parameter; the definition in the Meta module is referenced instead, with identical code and type.
* ServiceRequest: search parameter `requester` removed (issue #82).

##### ValueSets

* **NEW**: MII_VS_Labor_Interpretation — a restricted selection from HL7 v3 ObservationInterpretation for assessing a laboratory result.
* **NEW**: MII_VS_Labor_Laborergebnis_Codiert — the qualitative and semiquantitative result ValueSets combined.
* MII_VS_Labor_Laborbereich: displays switched to the LOINC preferred terms (for example "Blood bank studies (set)" instead of "BLOOD BANK STUDIES"). The list of concepts itself is unchanged.
* The CodeSystem references from hl7.terminology.r4 are version-bound (v2-0074 3.0.0, v2-0203 5.0.0, v3-ObservationInterpretation 4.0.0), because the package arrives in two states and resolution would otherwise be ambiguous.

##### Examples

* `mii-exa-labor-laborwert-ratio` states its result as `valueQuantity` with the composed UCUM unit `mg/(24.h)` instead of as a `valueRatio`. A ratio cannot be reached through `value-quantity` — the R4 expression is `(Observation.value as Quantity) | (Observation.value as SampledData)` — while the CapabilityStatement requires that parameter as SHALL. The instance id keeps its `-ratio` suffix, because the URL has been published before.
* The examples are named after what they contain rather than after their resource type: laboratory report and result **creatinine**, order **full blood count**, **albumin in 24-hour urine**, **epithelial cells in urine sediment**.

##### Logical Model

* MII_LM_Labor: `experimental` set to `false`. `status` was already `active`.

#### Implementation Guide:

* The guide is published with the IG Publisher instead of Simplifier, bilingual (English default, German translation) and rendered at the module URL.
* New page [Interpretations and Comments](interpretation.md), treating the subject in three parts: the coded interpretation and which codes apply, the comments in `Observation.note`, and the interpretation-affecting properties. It sets out how the narrow FHIR sense of "interpretation" relates to its wider use in the Rili-BÄK and ISO 15189 (both linked), what a coded interpretation is worth for secondary use and where its data quality is limited.
* The module description is split by subject: [Laboratory Timestamps](laboratory-timestamps.md), [Interpretations and Comments](interpretation.md) and [Specimen](specimen.md) are pages of their own.
* The guidelines are cited uniformly across the guide as "Rili-BÄK 2023" and "ISO 15189:2024".
* [Project Context](index.md) no longer describes the Microbiology module as planned — it is published — and now names the findings that belong there rather than in this module, together with how that module binds its examination types to LOINC.

### Version: 2026.0.3

Version 2026.0.3 contains the following changes compared to the previous version 2026.0.2 (for a complete overview of the changes, the [differential view on GitHub](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.2...2026.0.3) can be used).

Note: Version `2026.0.3` is a package release carrying out technical corrections. The Implementation Guide was not changed in substance.

#### FHIR / Content Changes:

##### General:

* `fix:` Unification of the version designation of the 2026 artifacts on `2026.0.3`; several profiles, extensions, ValueSets and the CapabilityStatement still referenced `2026.0.0`.
* `fix:` Update of the `meta.profile` and `supportedProfile` references from `2026.0.0` to `2026.0.3`.

##### Examples:

* `fix:` Update of the example instances to profile version `2026.0.3`; some profile references still pointed at `2026.0.0`.

#### Implementation Guide:

* Update of the IG version from `2026.0.0` to `2026.0.3` in `package.json`, `sushi-config.yaml`, `qc/custom.rules.yaml` and the FSH rule sets.
* Update of the reference to the current stable version in `README.md` from `2026.0.0` to `2026.0.3`.

### Version: 2026.0.2

Version 2026.0.2 contains the following changes compared to the previous version 2026.0.1 (for a complete overview of the changes, the [differential view on GitHub](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.1...2026.0.2) can be used).

Note: Version `2026.0.2` is a package release carrying out technical corrections. The Implementation Guide was not changed in substance.

#### FHIR / Content Changes:

##### General:

* `fix:` Correction of the dependency from `hl7.fhir.uv.extensions` to `hl7.fhir.uv.extensions.r4`, so that the R4 extensions in use resolve correctly.
* `fix:` Version specification of the referenced FHIR ValueSet `identifier-type` on `4.0.1`.

##### Examples:

* `fix:` Correction of the LOINC display text in the example `mii-exa-labor-laborwert` ("hohe Vergrößerung").

### Version: 2026.0.1

Version 2026.0.1 contains the following changes compared to the previous version 2026.0.0 (for a complete overview of the changes, the [differential view on GitHub](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2026.0.0...2026.0.1) can be used).

Note: Version `2026.0.1` is a package release carrying out technical corrections. The Implementation Guide was not changed in substance.

#### FHIR / Content Changes:

##### General:

* `fix:` hl7.fhir.uv.extensions was added as a dependency in order to support snapshot generation by Simplifier. MII_PR_Labor_Laboruntersuchung had no snapshot until then.

### Version: 2026.0.0

Version 2026.0.0 contains the following changes compared to the previous version 2025.0.2 (for a complete overview of the changes, the [differential view on GitHub](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/compare/2025.0.2...2026.0.0) can be used).

#### FHIR / Content Changes:

##### General:

* All profiles and ValueSets now carry a CC BY 4.0 licence statement
* Extended Must Support (MS) flags on the child elements of complex datatypes, for better interoperability
* Improved multilingual documentation (German/English) with translation inserts for MS elements
* All profiles: coding elements (system, code, display) are now flagged MS
* Update of the IPS dependency to 2.0.0

##### MII_PR_Labor_Laboruntersuchung

* New modifierExtension for interpretation-affecting properties (0..* MS) 
* Allows laboratory tests to be marked with particular properties that affect the interpretation of the laboratory value (for example haemolysis, lipaemia, icterus)
 
* identifier[analyseBefundCode]: Short descriptions and definitions added
* value[x]: Extended Must Support flags 
* valueQuantity.comparator is now MS
* valueQuantity.extension now uses [extension-quantity-translation](http://hl7.org/fhir/StructureDefinition/extension-quantity-translation) instead of the deprecated [pq-translation-ex](http://hl7.org/fhir/StructureDefinition/iso21090-PQ-translation) extension.
 
* effective[x]: Definition made precise as "clinical reference time"

##### MII_PR_Labor_Laboranforderung

* Extended multilingual documentation

##### MII_PR_Labor_Laborbefund

* category: Structural change from 1..1 MS to 1.. MS 
* New slice "lab-category" (1..1 MS) with pattern-based constraints
* Replaces the previous coding slices (loinc-lab, diagnostic-service-sections)
* category[lab-category] combines $loinc#26436-6 and $v2-0074#LAB as a pattern
* category[lab-category].coding requires at least 2 codings (system, code, display as MS)
 

##### Extension - MII_EX_Labor_Interpretationsbeeinflussende_Probeneigenschaft (NEW)

* New modifierExtension for marking interpretation-affecting properties
* Context: Observation
* value[x]: 1.. MS, only Coding permitted
* Bound to the new ValueSet MII_VS_Labor_InterpretationsbeeinflussendeProbeneigenschaften_SNOMEDCT
* Important: Flagged as isModifier, because the interpretation of the measured value is affected

##### Extension - MII_EX_Labor_Quelle_Klinisches_Bezugsdatum

* Context extended: DiagnosticReport.effective.ofType(dateTime) added
* CC BY 4.0 licence added

##### ValueSets

* All ValueSets: CC BY 4.0 licence statement added
* **NEW**: MII_VS_Labor_InterpretationsbeeinflussendeProbeneigenschaften_SNOMEDCT 
* Codes for haemolysis, lipaemia, icterus (SNOMED CT)
 

#### Implementation Guide:

* Improved documentation of the timestamps in the laboratory
* Documentation on interpretation-affecting specimen properties added
* Updated examples for all profiles

