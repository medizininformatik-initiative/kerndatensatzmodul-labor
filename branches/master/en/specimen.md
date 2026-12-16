# Specimen - MII IG Laborbefund v2027.0.0-ci

## Specimen

Laboratory reports frequently carry comments about the specimen as well (for example, "specimen haemolytic"). At present this information is not captured in the Laboratory Report module, but it can be captured in the specimen profile SpecimenCore (`Specimen`) of the base package. Alternatively, comments relating to a specimen can be stored unstructured, as additional information on the corresponding measured values. That can even be the more sensible solution where the primary systems likewise handle the assignment of such comments at the level of the individual test.

### Existing profiles in the MII Core Dataset

**Base package**

The specimen profile SpecimenCore ("MII PR Biobank Specimen Bioprobe Core") was defined in the Biobank module. Since version 2027.0.0 it is part of the base package of the MII Core Dataset (`de.medizininformatikinitiative.kerndatensatz.base`), so that every module can use it. `specimen` in the laboratory order, the laboratory report and the laboratory test refers to this profile. See the profile ["MII PR Biobank Specimen Bioprobe Core"](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2027.0.0/StructureDefinition-mii-pr-biobank-specimen-core.html).

Canonical URL: `https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore`

| | | |
| :--- | :--- | :--- |
| All requirements and mandatory elements of SpecimenCore apply to laboratory specimens, among them`status`, a SNOMED CT code in`type`(local specimen types have to be mapped; if the type is unknown, 119324002 | Specimen of unknown material | ), the patient in`subject`and the collection time in`collection.collected[x]`; if it is not documented, it carries a data absent reason. |

All elements of the concept 'specimen' can be represented through the profile as follows:

| | |
| :--- | :--- |
| Specimen.identification | Specimen.identifier |
| Specimen.collectionTime | Specimen.collection.collected |
| Laboratory receipt time | Specimen.receivedTime |
| Specimen type | Specimen.type |
| Body site | Specimen.collection.bodySite |
| Comment | Specimen.note |

