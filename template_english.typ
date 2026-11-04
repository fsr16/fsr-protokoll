#let anwesenheitsliste(anwesende) = [
  *Attendees:* #anwesende
  #v(0.5em)
]

#let fsr-protokoll(
  datum: none,
  anwesende: "",
  oeffnung: datetime(hour: 16, minute: 15, second: 00),
  schliessung: none,
  geste: none,
  logo: "fsr-logo.png",
  body,
) = {
  set document(title: [Minutes of the FSR Meeting on #datum.display("[day].[month].[year]")])
  set page(paper: "a4", margin: 2.5cm, numbering: "1")
  set text(font: ("Liberation Sans", "Arial", "Helvetica",), fallback: true, size: 12pt, lang: "de")
  set par(justify: false)

  show heading.where(level: 1): set heading(numbering: "TOP 1:")

  align(center)[
    #image(logo, width: 100%)
    #v(0.3em)
    #text(size: 1.5em, weight: "bold")[Minutes of the FSR Meeting]
    #v(0.2em)
    #text(size: 1em)[#datum.display("[day].[month].[year]")]
  ]
  v(1em)

  [*Opening of the Meeting:* #oeffnung.display("[hour]:[minute]") ]
  v(0.8em)

  anwesenheitsliste(anwesende)

  if geste != none {
    [*Gesture of the day:* #geste]
    v(0.5em)
  }

  body

  if schliessung != none {
    v(1em)
    [*Closing of the Meeting:* #schliessung.display("[hour]:[minute]")]
  }
}

#let beschlussfaehigkeit(beschlussfaehig: true) = [
  = Determination of a Quorum
  - A quorum was #if not beschlussfaehig [not] determined
]

#let tagesordnung(genehmigt: true) = [
  = Approval of Agenda
  #if genehmigt [- Approved]
]

#let protokoll(datum, genehmigt: true, vorbehalt: false) = [
  = Approval of the Minutes of #datum.display("[day].[month].[year]")
  #if genehmigt [
    - Approved #if vorbehalt [with Reservations]
  ] else [
    - Not Approved
  ]
]

#let naechstertermin(datum) = [
  = Next Meeting Date
  - Next Meeting will be on #datum.display("[day].[month].[year]")
]

#let pausierung(uhrzeit, fortsetzungszeitpunkt: none) = {
  v(1em)
  [The meeting was postponed at #uhrzeit.display("[hour]:[minute]") Uhr pausiert #if fortsetzungszeitpunkt != none [and will resume on #fortsetzungszeitpunkt.display("[day].[month].[year]")].]

  if fortsetzungszeitpunkt != none {
    pagebreak()
    [*Resumption of the Meeting:* #fortsetzungszeitpunkt.display("[day].[month].[year] [hour]:[minute]") Uhr]
    v(1em)
  }
}
