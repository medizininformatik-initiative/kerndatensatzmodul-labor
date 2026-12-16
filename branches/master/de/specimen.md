# Probenmaterial - MII IG Laborbefund v2027.0.0-ci

## Probenmaterial

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

Häufig werden in einem Laborbefund auch Kommentare zur Probe angegeben (z.B. "Probe hämolytisch"). Zum jetzigen Zeitpunkt werden diese Informationen nicht im Modul Laborbefund erfasst, können aber im Probenprofil SpecimenCore (`Specimen`) des Basis-Pakets erfasst werden. Alternativ können Kommentare, die sich auf eine Probe beziehen, unstrukturiert als Zusatzinformation zu den entsprechenden Messwerten abgelegt werden. Dies kann auch die sinnvollere Lösung sein, wenn diese Kommentarzuordnung auch in den Primärsystemen auf Untersuchungsebene gehandhabt wird.

### Bestehende Profile Kerndatensatz Medizininformatik-Initiative

**Basis-Paket**

Das Probenprofil SpecimenCore („MII PR Biobank Specimen Bioprobe Core“) wurde im Modul Biobank definiert. Seit Version 2027.0.0 ist es Teil des Basis-Pakets des Kerndatensatzes der Medizininformatik-Initiative (`de.medizininformatikinitiative.kerndatensatz.base`), damit alle Module es nutzen können. `specimen` in Laboranforderung, Laborbefund und Laboruntersuchung verweist auf dieses Profil. Siehe Profil ["MII PR Biobank Specimen Bioprobe Core"](https://medizininformatik-initiative.github.io/kerndatensatz-basis/2027.0.0/StructureDefinition-mii-pr-biobank-specimen-core.html).

Canonical URL: `https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore`

| | | |
| :--- | :--- | :--- |
| Für Laborproben gelten alle Vorgaben und Pflichtelemente von SpecimenCore, darunter`status`, ein SNOMED-CT-Code in`type`(lokale Probenarten sind darauf abzubilden; ist die Art unbekannt, 119324002 | Specimen of unknown material | ), der Patient in`subject`und der Entnahmezeitpunkt in`collection.collected[x]`; ist er nicht dokumentiert, steht dort eine Data Absent Reason. |

Alle Elemente für das Konzept 'Probenmaterial' lassen sich durch das Profil wie folgt abbilden:

| | |
| :--- | :--- |
| Probenmaterial.Identifikation | Specimen.identifier |
| Probenmaterial.Ent-Abnahmezeitpunkt | Specimen.collection.collected |
| Laboreingangszeitpunkt | Specimen.receivedTime |
| Probenart | Specimen.type |
| Koerperstelle | Specimen.collection.bodySite |
| Kommentar | Specimen.note |

