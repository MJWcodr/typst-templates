#import "iu.typ": thesis

#show: thesis.with(
  author: "Jane Beispiel",
  course_of_study: "Informatik",
  student_number: "00000000",
  paper-title: "Vergleich zweier Sortierverfahren anhand synthetischer Daten",
  tutor: "Prof. Dr. Alex Beispiel",
  date: datetime(year: 2027, month: 5, day: 11),
  abstract-de: [
    Dieses fiktive Beispiel zeigt den Aufbau einer Abschlussarbeit. Im Abstract
    fasst du Ziel, Ergebnisse und Schlussfolgerungen auf Deutsch zusammen.
  ],
  keywords-de: ("Sortierverfahren", "Laufzeit", "synthetische Daten"),
  abstract-en: [
    This fictional example illustrates the structure of a thesis. In the
    abstract, summarize your objective, findings, and conclusions in English.
  ],
  keywords-en: ("sorting algorithms", "runtime", "synthetic data"),
  bibliography: bibliography("example.bib"),
  appendices: [
    = Anhangsverzeichnis
    #link(<data>)[Anhang A: Beispieldaten] \
    #link(<tests>)[Anhang B: Testfälle]

    #pagebreak()
    #heading(outlined: false)[Anhang A: Beispieldaten] <data>
    Beispiel für ergänzende Daten.

    #pagebreak()
    #heading(outlined: false)[Anhang B: Testfälle] <tests>
    Beispiel für ergänzende Testfälle.
  ],
  // Insert the signed IU form in your own thesis.
  // declaration: image("eidesstattliche-erklaerung.png", height: 24cm),
)

= Einleitung

Formuliere die Forschungsfrage und erläutere, warum sie relevant ist.

= Theoretische Fundierung

Beispiel für einen Kurzbeleg mit Seitenangabe @smith2023quantum[S. 114].

= Methodik

Begründe die Wahl der Methode. Die #link(<data>)[Beispieldaten in Anhang A]
und die #link(<tests>)[Testfälle in Anhang B] ergänzen die Beschreibung.

= Ergebnisse

Stelle die Ergebnisse der Untersuchung dar.

= Diskussion

Ordne die Ergebnisse ein und leite Schlussfolgerungen ab.

= Fazit und Limitationen

Beantworte die Forschungsfrage und benenne die Grenzen der Untersuchung.
