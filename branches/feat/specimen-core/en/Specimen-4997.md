# mii-exa-labor-specimen-spontanurin - MII IG Laborbefund v2027.0.0-ci

## Example Specimen: mii-exa-labor-specimen-spontanurin

-------

**English**

-------

Profile: [MII PR Biobank Specimen Bioprobe Core](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2027.0.0/StructureDefinition-mii-pr-biobank-specimen-core.html) version: 2027.0.0

Security Label: [test health data (Details: ActReason code HTEST = 'test health data')](http://terminology.hl7.org/7.5.0/CodeSystem-v3-ActReason.html)

**identifier**: `https://example.org/fhir/sid/test-specimens`/4997

**status**: Available

**type**: Spontanurin

**subject**: [Anonymous Patient (no stated gender), DoB Unknown ( https://example.org/fhir/sid/test-patients#111)](Patient-111.md)

**receivedTime**: 2018-11-20 08:40:00+0100

### Collections

| | |
| :--- | :--- |
| - | **Collected[x]** |
| * | 2018-11-20 08:15:00+0100 |



## Resource Content

```json
{
  "resourceType" : "Specimen",
  "id" : "4997",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore|2027.0.0"],
    "security" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/v3-ActReason",
      "code" : "HTEST",
      "display" : "test health data"
    }]
  },
  "identifier" : [{
    "system" : "https://example.org/fhir/sid/test-specimens",
    "value" : "4997"
  }],
  "status" : "available",
  "type" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "version" : "http://snomed.info/sct/900000000000207008/version/20260701",
      "code" : "278020009",
      "display" : "Spot urine specimen"
    }],
    "text" : "Spontanurin"
  },
  "subject" : {
    "reference" : "Patient/111"
  },
  "receivedTime" : "2018-11-20T08:40:00+01:00",
  "collection" : {
    "collectedDateTime" : "2018-11-20T08:15:00+01:00"
  }
}

```
