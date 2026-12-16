### Notes on the elements

| FHIR element | Explanation |
|--------------|-----------|
| Patient.id | Must Support, but optional |
| Patient.meta | Must Support, but optional |
| ServiceRequest.identifier | Order number of the requested test, identified unambiguously at least by system and value. Serves to link the laboratory system and the ordering system. |
| ServiceRequest.status | Fixed value, since only final orders are to be represented. |
| ServiceRequest.intent | Fixed value, a laboratory order always orders diagnostics. |
| ServiceRequest.category | Fixed coding `laboratory` (observation-category), further codings permitted. |
| ServiceRequest.code | Preferably a LOINC code for orders from [MII VS Labor Order Codes](ValueSet-mii-vs-labor-order-codes.html) (binding preferred); other codes are permitted. If the laboratory parameters requested are not available in coded form -> CodeableConcept.text |
| ServiceRequest.subject | A reference to the patient must always be present |
| ServiceRequest.authoredOn | Creation date of the order; if that is not available, the date the order was received |
| ServiceRequest.specimen | Optional reference; future specifications of further Core Dataset modules may set out requirements in this regard. |

### Mapping to the logical model

| FHIR element | Logical dataset |
|--------------|-----------|
| ServiceRequest.identifier | Laborbefund.Laboranforderung.Identifikation |
| ServiceRequest.status | Laborbefund.Laboranforderung.Status |
| ServiceRequest.code | Laborbefund.Laboranforderung.Laborparameter |
| ServiceRequest.authoredOn | Laborbefund.Laboranforderung.Anforderungsdatum |
| ServiceRequest.specimen | Laborbefund.Laboranforderung.Probenmaterial |
