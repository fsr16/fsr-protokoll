# Einladung für FSR-Sitzungen

Dieses Repository enthält das [Typst](https://typst.app/)-Template für das Protokoll der Sitzungen des Fachschaftsrates (FSR) des Fachbereichs 16 an der Universität Kassel.

## Verwendung

Für die Erstellung des Protokolls muss lediglich die Datei [main.typ](./main.typ) bearbeitet werden.

```typst
#import "template.typ": fsr-protokoll, beschlussfaehigkeit, tagesordnung, protokoll, naechstertermin

#show: fsr-protokoll.with(
  datum: datetime(year: 1970, month: 1, day: 1),
  anwesende: "Maxi Muster",
  oeffnung: datetime(hour: 16, minute: 15, second: 00),
  schliessung: datetime(hour: 18, minute: 00, second: 00), // optional
  geste: "Im Rahmen bleiben" // optional
)

#beschlussfaehigkeit(beschlussfaehig: true) // "Beschlussfähigkeit (nicht) festgestellt"

#tagesordnung(genehmigt: true) // "Genehmigt" oder eigener Text

#protokoll(datetime(year: 1970, month: 1, day: 1), genehmigt: true, vorbehalt: false) // "Genehmigt", "Unter Vorbehalt genehmigt" oder "Nicht genehmigt"

= Wichtiges Thema
- wichtiger Inhalt

== Unterkapitel des wichtigen Themas
- weiterer, sehr wichtiger Inhalt

= Weiteres, sehr wichtiges Thema
- weiterer, sehr wichtiger Inhalt

#naechstertermin(datetime(year: 1970, month: 1, day: 1))

= Verschiedenes
- verschiedener, sehr wichtiger Inhalt
```

TOPs werden automatisch numeriert.
Die Reihenfolge entsteht durch die Reihenfolge der Aufrufe.
Neben den vorgefertigten TOPs können durch die Nutzung von Headern (`= Überschrift`) weitere TOPs hinzugefügt werden.

Bei fehlender Beschlussfähigkeit kann durch den Aufruf von `#beschlussfaehigkeit(beschlussfaehig: false)` ein entsprechender Hinweis im Protokoll erzeugt werden.

Sollte das Protokoll nicht genehmigt werden, kann durch den Aufruf von `#protokoll(datetime(year: 1970, month: 1, day: 1), genehmigt: false)` ein entsprechender Hinweis im Protokoll erzeugt werden.
Die Annahme kann auch unter Vorbehalt erfolgen, indem `#protokoll(datetime(year: 1970, month: 1, day: 1), genehmigt: true, vorbehalt: true)` aufgerufen wird.

Sollte sich die Tagesordnung ändern, kann durch den Aufruf von `#tagesordnung(genehmigt: false)` ein entsprechender Hinweis im Protokoll erzeugt werden.
Hierbei sollten die Änderungen der Tagesordnung als Text unter dem Aufruf von `#tagesordnung` angegeben werden.

Falls die Sitzung nicht abgeschlossen werden kann, kann durch den Aufruf von `#pausierung` eine Pause mit nachfolgender Wiederaufnahme der Sitzung vermerkt werden.

```typst
// ...
#pausierung(datetime(hour: 17, minute: 30, second: 00), fortsetzungszeitpunkt: datetime(day: 1970, month: 1, year: 1, hour: 16, minute: 15, second: 0))

// optional, für neue Anwesenheitsliste nach Wiederaufnahme der Sitzung
#anwesenheitsliste("Maxi Muster")
```

Hierdurch entsteht der folgende Inhalt:

```
Die Sitzung wurde um 17:30 Uhr pausiert und wird am 01.01.1970 fortgesetzt.

*Wiedereröffnung der Sitzung:* 01.01.1970 16:15 Uhr
```

Sollte kein Fortsetzungszeitpunkt angegeben werden, fällt der Inhalt hinter "pausiert" weg.

## Typst Installation
Typst kann entweder lokal installiert oder über die [Typst Web App](https://typst.app/) verwendet werden. 
Anweisungen für die lokale Installation gibt es auf der [Typst GitHub-Seite](https://github.com/typst/typst#installation).
Das Projekt kann lokal mit `typst compile main.typ` kompiliert werden.
