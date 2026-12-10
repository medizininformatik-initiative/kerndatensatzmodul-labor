Extension: MII_EX_Labor_Quelle_Klinisches_Bezugsdatum
Id: mii-ex-labor-quelle-klinisches-bezugsdatum
Title: "MII EX Labor Quelle Klinisches Bezugsdatum"
Description: "Quelle des klinischen Bezugsdatums"
Context: "Observation.effective.ofType(dateTime)", "Observation.effective.ofType(Period)", "DiagnosticReport.effective.ofType(dateTime)", "DiagnosticReport.effective.ofType(Period)"
* ^url = "https://www.medizininformatik-initiative.de/fhir/core/modul-labor/StructureDefinition/QuelleKlinischesBezugsdatum"
* insert PR_CS_VS_Version
* insert Publisher
* insert LicenseCodeableCCBY40
* insert CRMIShareableStructureDefinition
* insert CRMIPublishableStructureDefinition
* insert CRMIKnowledgeCapabilitiesStructureDefinition
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIArtifactUsageExtension
* insert CRMIApprovalDate(2026-08-24)
* insert CRMILastReviewDate(2026-08-24)
* insert CRMIResourceEffectivePeriod
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C36292)
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C25294)
* insert CRMIArtifactContributors
* ^status = #active
* ^experimental = false
* ^date = "2026-10-09"
* url = "https://www.medizininformatik-initiative.de/fhir/core/modul-labor/StructureDefinition/QuelleKlinischesBezugsdatum" (exactly)
* value[x] 1.. MS
* value[x] only Coding
* value[x] from mii-vs-labor-quelle-klinisches-bezugsdatum (required)
* valueCoding MS
* valueCoding.system 1.. MS
* valueCoding.code 1.. MS