Instance: mii-exa-labor-specimen
InstanceOf: $SpecimenCore
Usage: #example
Description: "Venous blood specimen of the renal diagnostics order. It arrived haemolysed (condition HEM), which affects the potassium result."
* id = "4999"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore|2027.0.0"
* insert TestDataLabel
* identifier.system = "https://example.org/fhir/sid/test-specimens"
* identifier.value = "4999"
* status = #available
* type.coding[sct] = $sct-no-ver#122555007 "Venous blood specimen"
* type.text = "Venöses Vollblut"
* condition = $v2-0493#HEM "Hemolyzed"
* subject.reference = "Patient/111"
* receivedTime = "2018-11-20T08:40:00+01:00"
* collection.collectedDateTime = "2018-11-20T08:00:00+01:00"

Instance: mii-exa-labor-specimen-24h-urin
InstanceOf: $SpecimenCore
Usage: #example
Description: "24-hour urine collection of the renal diagnostics order."
* id = "4998"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore|2027.0.0"
* insert TestDataLabel
* identifier.system = "https://example.org/fhir/sid/test-specimens"
* identifier.value = "4998"
* status = #available
* type.coding[sct] = $sct-no-ver#276833005 "24 hour urine specimen"
* type.text = "24-Stunden-Sammelurin"
* subject.reference = "Patient/111"
* receivedTime = "2018-11-20T08:40:00+01:00"
* collection.collectedPeriod.start = "2018-11-19T08:00:00+01:00"
* collection.collectedPeriod.end = "2018-11-20T08:00:00+01:00"

Instance: mii-exa-labor-specimen-spontanurin
InstanceOf: $SpecimenCore
Usage: #example
Description: "Spot urine specimen of the renal diagnostics order, for the urine sediment and creatinine in urine."
* id = "4997"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore|2027.0.0"
* insert TestDataLabel
* identifier.system = "https://example.org/fhir/sid/test-specimens"
* identifier.value = "4997"
* status = #available
* type.coding[sct] = $sct-no-ver#278020009 "Spot urine specimen"
* type.text = "Spontanurin"
* subject.reference = "Patient/111"
* receivedTime = "2018-11-20T08:40:00+01:00"
* collection.collectedDateTime = "2018-11-20T08:15:00+01:00"
