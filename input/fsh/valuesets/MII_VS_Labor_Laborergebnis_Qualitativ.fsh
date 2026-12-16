ValueSet: MII_VS_Labor_Laborergebnis_Qualitativ
Id: mii-vs-labor-laborergebnis-qualitativ
Title: "MII VS Labor Laborergebnis Qualitativ"
Description: "Kodierung für qualitative Laborergebnisse"
* ^meta.profile = "http://hl7.org/fhir/StructureDefinition/shareablevalueset"
* ^url = "https://www.medizininformatik-initiative.de/fhir/core/modul-labor/ValueSet/Laborergebnis-qualitativ"
* insert PR_CS_VS_Version
* insert Publisher
* insert LicenseCodeableCCBY40
* insert CRMIShareableValueSet
* insert CRMIPublishableValueSet
* insert CRMIComputableValueSet
* insert CRMIKnowledgeCapabilitiesValueSet
* insert CRMIVersionPolicyStrict
* insert CRMIPackageSourceDefinitionalResource
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C36292)
* insert CRMIArtifactTopic(http://ncicb.nci.nih.gov/xml/owl/EVS/Thesaurus.owl, C25294)
* insert CRMIArtifactContributors
* ^status = #active
* ^experimental = false
* ^date = "2023-12-12"
* $sct#10828004 "Positive"
* $sct#280416009 "Indeterminate result"
* $sct#260385009 "Negative"
* $sct#260415000 "Not detected"
* $sct#419984006 "Inconclusive"
* $sct#260373001 "Detected"
* $sct#52101004 "Present"
* $sct#410594000 "Definitely not present"
* include codes from system $sct where concept is-a #272519000