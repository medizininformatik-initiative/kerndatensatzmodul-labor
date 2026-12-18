## Medizininformatik Initiative - Kerndatensatz - Modul Laborbefund

### Übersicht

[![FHIR Project on GitHub.com](https://img.shields.io/badge/FHIR_project_on_GitHub.com-kerndatensatzmodul--labor-green)](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor)

[![IG Build](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/actions/workflows/ig-publisher.yml/badge.svg)](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/actions/workflows/ig-publisher.yml)

Das vorliegende Projekt beschreibt die FHIR-Spezifikation des Basismoduls 'Laborbefund', welches einen zentralen Teil des Kerndatensatzes der Medizininformatik-Initiative darstellt. Die hier veröffentlichten FHIR-Profile und ImplemenationGuides dienen als zentrale und verbindliche Spezifikation für die syntaktische und semantische Kodierung der Modulinhalte.

### Status:

**Aktuelle stabile Version: 2027.0.1**
[Gerenderter Leitfaden](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/2027.0.1/) · [Package](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.laborbefund/2027.0.1) · [GitHub-Release](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/releases/tag/v2027.0.1) · [Änderungen](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/2027.0.1/de/changes.html)

**Vorherige stabile Version: 2027.0.0**
[Gerenderter Leitfaden](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/2027.0.0/) · [Package](https://simplifier.net/packages/de.medizininformatikinitiative.kerndatensatz.laborbefund/2027.0.0) · [GitHub-Release](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor/releases/tag/v2027.0.0) · [Änderungen](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/2027.0.0/de/changes.html)

**Veröffentlichte Versionen**
[Versionshistorie](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/history.html) — formale Publikationen ab 2027.0.0; ältere Versionen auf Simplifier.

**Entwicklungsstand**
[Gerenderter Leitfaden aus master](https://medizininformatik-initiative.github.io/kerndatensatzmodul-labor/branches/master/) — enthält Änderungen, die noch in keiner Version publiziert sind.

<!-- Reifegrad: -->

Alle veröffentlichen FHIR-Artefakte innerhalb des Projektes verfügen über einen Status durch welchen der jeweilige Reifegrad abgeleitet werden kann.
Profile mit dem Status 'Draft' wurden noch nicht ballotiert und können noch diversen und substantiellen Änderungen unterliegen. Verpflichtende und ballotierte Ergebnisse sind unter dem Tab 'Packages' zu finden.

### Lokal bauen

Mit denselben Versionen von IG Publisher und SUSHI, die die CI verwendet:

```sh
scripts/build-local.sh
```

Die Versionen legt die CI fest: `.github/workflows/ig-publisher.yml` ruft die wiederverwendbare Build-Workflow `ci_build.yml` des [Modul-Templates](https://github.com/medizininformatik-initiative/mii-kds-module-template) auf, und das Skript liest die Pins aus genau der Fassung, auf die der Aufruf zeigt. Es lädt den IG Publisher nach `input-cache/` und prüft dessen Prüfsumme. `scripts/build-local.sh --sushi-only` führt nur SUSHI aus, `--tx <url>` wählt den Terminologieserver, `--print-pins` zeigt die Versionen und ihre Quelle.

Über das Basis-Paket hängt das Modul von zwei Paketen ab, die es nur auf dem [Zentralen Terminologieserver des BfArM](https://terminologien.bfarm.de) gibt: `kbv.all.terminology.allergyintolerance` 1.0.0 und `bfarm.terminologien.icdo3` 2019.0.0. Die CI installiert sie selbst; für einen lokalen Build lädt man sie einmal dort herunter (die Download-Bedingungen gelten) und entpackt sie nach `~/.fhir/packages/<name>#<version>/`.

Die Skripte von HL7 (`_build`, `_genonce`, `_gencontinuous`, `_updatePublisher`) gehören nicht ins Repository: Seit Version 3.0.6 meldet der IG Publisher Skripte im Wurzelverzeichnis eines IG als Fehler, und eine künftige Version bricht den Build dort ab. Wer sie verwenden möchte, lädt sie aus [HL7/ig-publisher-scripts](https://github.com/HL7/ig-publisher-scripts); `.gitignore` hält sie aus dem Repository heraus.

### Mitwirkungs- und Kommentierungsmöglichkeiten

* Kommentareinreichung via [GitHub](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor)
* Diskussionsforum im int. [FHIR-Chat](https://chat.fhir.org/#narrow/stream/179307-german.2Fmi-initiative)
* Teilnahme am [Interoperabilitätsforum](https://wiki.hl7.de/index.php?title=Interoperabilitätsforum)

### Kurzzusammenfassung

Das Basismodul Laborbefund umfasst die Beschreibung von Laboruntersuchungen und den resultierenden Laborbefunddaten. In diesem Modul werden primär die Bereiche klinische Chemie und hämatologische Labordaten abgebildet. Mikrobiologische Befunde haben ein eigenes Erweiterungsmodul.

### Wichtige Dokumente und Links
* [Beschreibung des MII-Kerndatensatzes in der Version 1.0 vom 10.3.2017 (PDF)](https://www.medizininformatik-initiative.de/sites/default/files/inline-files/MII_04_Kerndatensatz_1-0.pdf)
* [Datenmodellbeschreibung des MII-Kerndatensatzes in ART-DECOR](https://art-decor.org/art-decor/decor-project--mide-)
* [GitHub Repository](https://github.com/medizininformatik-initiative/kerndatensatzmodul-labor)

### Autoren und Ansprechpartner

Leitung des Moduls:

* Andreas Bietenbeck
* Danny Ammon
* Martin Federbusch

Technische Umsetzung:

* Alexander Zautke (Technische Umsetzung FHIR Profile und ImplemenationGuides)
* Julian Saß (Technische Umsetzung FHIR Profile und ImplemenationGuides)
* Patrick Werner (Technische Umsetzung FHIR Profile und ImplemenationGuides)
