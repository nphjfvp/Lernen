# Changelog

Was sich geändert hat – das Neueste oben. Die Nummern (5a … 7t) sind die
früheren Abschnittsnummern aus der README und bleiben als Verweis erhalten.
Ausführliche Beschreibung der Funktionen: [docs/FUNKTIONEN.md](docs/FUNKTIONEN.md).

### 8f. Panik-Modus: erst verstehen, dann rechnen

- Ein **neuer Aufgabentyp** startet jetzt mit **„Erst verstehen“**: großer
  Knopf **„Vorlesung starten“** – die Vorlesung an der Tafel erklärt den Typ
  ganz langsam, du musst nichts rechnen. Beim nächsten Mal heißt er
  „Vorlesung nochmal (mehr Fragen)“.
- **Freiwillig üben mit Auswahl-Antworten und Taschenrechner**: kleine
  Multiple-Choice-Aufgaben zum Typ (erst Verständnis, dann einzelne
  Rechenschritte einer ähnlichen Aufgabe). Jede falsche Antwort ist ein
  typischer Denkfehler – die App erklärt genau diesen. Zählt nicht für den
  Lernstand.
- **Aufgaben auf Papier erst, wenn du willst** („Ich hab’s verstanden“).
  Rechnest du noch keine, kommt der Typ am nächsten Tag wieder – die
  Vorlesung dann mit mehr Fragen.
- **Jeder Typ ist jederzeit erreichbar**: unten bei „Wie sicher bist du?“
  auf einen Typ tippen → Vorlesung und Üben, auch bei Typen, die du schon
  hattest (z.B. in deinem bisherigen Mathe-Fach).

### 8e. Claude-Postfach auf allen Geräten

- Der **Postfach-Code** wird jetzt auch beim Synchronisieren per
  **Sync-Code** auf die anderen Geräte übertragen (bisher nur mit Konto).
  Einmal auf einem Gerät eingetragen, sehen Handy, Windows und Web-App
  dieselben Lieferungen.

### 8d. Panik-Modus: Vorlesung an der Tafel – langsam, wiederholbar

- Beim **Lösungsbeispiel** steht jetzt ganz oben **„Ganz langsam erklären
  lassen – Vorlesung an der Tafel, mit Fragen“** (auch nach einer falsch
  gelösten Aufgabe). Die KI erklärt erst die Idee (worum geht es, was bedeutet
  es anschaulich, ein Mini-Beispiel), führt jeden Begriff ein und erklärt jeden
  Schritt ausführlich – inklusive typischer Fehler und, wo ein Verfahren wie
  Integrieren vorkommt, kurz an einem einfachen Beispiel wie x². Zum Schluss
  eine Zusammenfassung des Vorgehens.
- **Durchgang 1: nur zuhören**, nichts selbst rechnen. Ist etwas unklar, bei
  jedem Schritt fragen oder ihn feiner erklären lassen.
- **Vorlesung wiederholen**: jeder weitere Durchgang fragt mehr Schritte ab
  (ein Drittel, zwei Drittel, dann alle) – du erklärst in eigenen Worten, was
  man dort macht und warum, die KI prüft und benennt bei einem Fehler den
  Denkfehler. Weißt du es nicht, spulst du vor und siehst den Schritt wieder.
- Die Vorlesung und die Zahl der Durchgänge werden je Aufgabe gespeichert.

### 8c. Panik-Modus: Lösungsbeispiel an der Tafel erklären lassen

- Unter jedem **Lösungsbeispiel** (und nach einer falsch gelösten oder
  aufgegebenen Aufgabe) gibt es **„Nicht verstanden? An der Tafel vorrechnen –
  mit Fragen“**: die KI rechnet genau diese Lösung an der Tafel vor, Schritt
  für Schritt mit Erklärung, und zu jedem Schritt kannst du fragen, dir eine
  Herleitung oder feinere Schritte holen.
- Die Tafel startet sofort (kein zweites „Vorrechnen“ nötig) und wird je
  Aufgabe gespeichert – beim nächsten Öffnen ohne neue KI-Anfrage.

### 8b. Panik-Modus: anders gerechnet? Nur das Ergebnis eingeben

- Bei Rechenaufgaben (auch im **Eingangstest**) muss man nicht mehr Schritt
  für Schritt mit der Musterlösung vergleichen, wenn man einen anderen Weg
  gerechnet hat: **„Gib nur dein Ergebnis ein“**. Stimmt es, gilt die Aufgabe
  als gelöst (danach „Ging leicht“/„mühsam“ wie gewohnt).
- Stimmt es nicht – oder kann die App es nicht selbst nachrechnen –, gibt es
  **„Foto meiner Rechnung prüfen lassen“**: die KI liest deinen eigenen
  Rechenweg, zeigt den Fehler, und ihre Bewertung zählt. Ein Fehler ab
  Schritt N führt zur Frage nach der Ursache wie beim Aufdecken.
- Das Aufdecken Schritt für Schritt bleibt wie bisher.

### 8a. Panik-Modus: ein großer Knopf statt vieler Optionen

- **Panik-Fach**: keine Reiter „Lernen/Verstehen/Material“ mehr (dort war
  nichts drin), sondern nur ein großer Knopf **„Panik-Modus starten“**.
- **Im Panik-Modus** steht oben immer genau **ein** großer Knopf für den
  nächsten Schritt („Jetzt: Eingangstest“, dann „Jetzt: Neu: …“, „Jetzt:
  Gemischt …“ usw.). Die Blöcke darunter sind nur noch ein Überblick mit
  Haken; sind alle erledigt, steht da „Für heute fertig“.

### 7z. Panik-Modus komplett: Tagesplan, Beispiele mit Fading, Probeklausuren, Fortschritt

- **Fach → Lernen → Panik-Modus** (bei Fächern mit Panik-Inhalten):
  Klausurdatum, Lernstunden pro Tag und ob die Laplace-Tabelle erlaubt ist
  eingeben – die App plant **jeden Tag neu** aus deinem Stand. Verpasste
  Tage verteilen sich auf die restlichen, statt sich aufzustauen.
- **Tagesplan**: neue Aufgabentypen nur in der ersten Hälfte (Pflichtkern
  zuerst, Grundlagen vor Aufbauendem), sonst gemischte Sätze ohne
  Überschrift, Wiederholung je Typ nach 2, 5 und 10 Tagen und in den letzten
  2–4 Tagen, Fehler-Typen nach 2 Tagen, Formelabruf am Abend. Blöcke à 50
  Minuten mit Pausen, nach zwei Blöcken eine lange (bewegen!). Was die Zeit
  nicht hergibt, steht offen als „gestrichen“ da.
- **Neuer Typ**: vollständiges Lösungsbeispiel → Beispiel mit verdeckten
  letzten Schritten (bei den sichtbaren kurz „Welches Prinzip?“) → Aufgabe
  mit vorgegebenem erstem Schritt → Aufgabe ohne Hilfe. Klappt etwas nicht,
  geht es eine Stufe zurück. Sitzt ein Typ („Ging leicht“), gibt es keine
  Beispiele mehr.
- **Gemischt**: vor jeder Rechenaufgabe „Welches Verfahren?“ – falsch erkannt
  zählt als Fehler. Gilt auch im Daily Quiz.
- **Eingangstest** (optional): eine Aufgabe je Pflichtkern-Typ; was sitzt,
  überspringt die Beispiele.
- **Probeklausuren** 5 und 2 Tage vorher: erst alle Aufgaben unter Zeitdruck
  auf Papier, dann abgleichen, Note und schwache Typen. Aufgaben aus einer
  Reserve, die vorher nie drankam.
- **Fortschritt**: Sicherheit je Typ nur aus Aufgaben ab dem Tag nach der
  Einführung, Pflichtkern/Ausbau in Prozent, „im Plan“ oder Rückstand.
- **Klausurtag**: kurze Hinweise gegen Prüfungsangst, kein neuer Stoff.
- „Panik-Modus beenden“ löscht nur Plan und Einstellungen; das Fach löschst
  du wie jedes andere.

### 7y. Panik-Modus, Baustein 2: Rechenaufgaben auf Papier abgleichen

- Rechenaufgaben aus Panik-Inhalten rechnest du **auf Papier**. Danach deckst
  du die Lösung **Schritt für Schritt** auf – jeder Schritt mit kurzem
  Prinzip-Etikett („Variablen trennen“, „dA = r dr dφ“) – und markierst
  „Stimmt“ oder „Hier falsch“.
- Beim ersten Fehler wählst du die **Ursache** (Verfahren falsch gewählt,
  Rechenfehler, Vorzeichen, Formel/Korrespondenz falsch, Schritt vergessen,
  Sonstiges); sie landet mit dem Schritt im Antwort-Protokoll, und die
  Aufgabe kommt bald wieder.
- Alles richtig: „Ging leicht“ oder „Ging, aber mühsam“. „Ich komme nicht
  weiter“ zeigt die ganze Lösung (zählt als „Weiß ich nicht“).
- Funktioniert überall, wo Karten drankommen (Daily Quiz, Üben …).
  Ungeprüfte Lösungen sind sichtbar markiert.

### 7x. Panik-Modus, Baustein 1: Inhalte als eigenes Fach importieren

- Die App liest jetzt **Panik-Inhaltsdateien**: Aufgabentypen mit
  Erkennungsmerkmalen, Rezept und typischen Fehlern, dazu Lösungsbeispiele,
  Aufgaben mit Rechenweg (jeder Schritt mit kurzem Prinzip-Etikett),
  „Verfahren erkennen“-Fragen und Formelkarten.
- Eine solche Datei kommt per **Claude-Postfach** („Als neues Fach anlegen“)
  oder über **Fach importieren** und wird ein **eigenes Fach** – die App
  selbst enthält keine Inhalte. Löschen wie jedes Fach.
- Die Datei wird streng geprüft; eine fehlerhafte Datei wird gar nicht
  übernommen (nie halb).
- Bis der Panik-Modus fertig ist, lernt man die Inhalte normal: Rechenwege als
  Karteikarte (Aufgabe vorn, ganzer Lösungsweg hinten), Erkennen als Auswahl.
  Reserveaufgaben für Probeklausuren kommen nicht ins Daily Quiz.

### 7w. Audit: Sync verliert keine Antwort mehr, Entsperr-Blöcke sparen KI-Kosten

- **Abgleich**: Wer genau während eines automatischen Abgleichs eine Frage
  beantwortete, konnte die Antwort später verlieren – sie galt fälschlich als
  „schon in der Cloud“ und wurde beim nächsten Abgleich mit einem anderen
  Gerät vom alten Stand überschrieben. Der Basisstand kommt jetzt aus dem
  zusammengeführten Ergebnis statt aus der Datenbank.
- **Entsperr-Blöcke (Lernzeit-Sperre)**: Scheiterte die KI-Anfrage, griff die
  20-Minuten-Pause nicht – jeder Fehler beim Üben löste nach ~3 Minuten die
  nächste große (bezahlte) Anfrage aus. Die Pause zählt jetzt ab dem Versuch.
- Aufgeräumt: Wiederholte Blöcke beim Übernehmen eines Cloud-Stands sind
  Schleifen; FSRS nutzt die gemeinsame Tageszählung (`elapsedCalendarDays`).
- Einrichtung: Hinweis, warum ein eigener Android-Signierschlüssel wichtig ist.

### 7v. Stift im Browser ohne Wartezeit, schnellerer Start ohne Netz

- **Stift-Blatt in der Web-App (iPad)**: Nach einem Strich musste man bis zu
  1–2 Sekunden warten, bevor der nächste ging (z.B. beim „x“). Ursache war
  keine Grenze von Web-Apps, sondern das Zeichnen: Der Browser rastert das
  Blatt bei jedem Bild neu, und jeder Strich bestand aus hunderten
  Einzellinien – je voller das Blatt, desto langsamer. Jetzt ist jeder Strich
  ein paar zusammenhängende Linien, und fertige Striche liegen im Browser als
  Bild vor. Gemessen: ein volles Blatt ist so schnell wie ein leeres.
- Die vorige Zeile wird erst gelesen, wenn der Strich in der neuen Zeile
  fertig ist – das Bild für die KI zu rechnen hält den Stift nicht mehr auf.
- Setzt der Stift an, verliert ein Textfeld im Browser den Fokus – so greift
  weder die Bildschirmtastatur noch die iPad-Handschrifterkennung nach den
  Strichen.
- **Start ohne Netz**: Ist der Browser offline, wartet die Web-App nicht mehr
  5 Sekunden auf den Cloud-Dienst (Start 1,6 statt 6,5 Sekunden).
- **Windows-Update repariert**: Eine neuere Compiler-Version auf GitHub ließ
  den Windows-Build an einer Warnung im Anmelde-Plugin scheitern (das letzte
  Windows-Setup fehlte deshalb) – die Warnung ist jetzt abgeschaltet.

### 7u. Lernen nach dem Vorbild von LearnHarness: messen, prüfen, laut denken

- **Laut denken** (neu, Fächer → „Laut denken“ oder im Fach): Fragen aus den
  gewählten Fächern, zu denen du deinen Gedankengang sprichst (Mikrofon der
  Tastatur bzw. Win + H) oder tippst – auch Unsicheres. Die KI liest deinen
  Weg, sagt, was trägt und wo er abbiegt, gibt nur den kleinsten nötigen
  Anstoß und zeigt die Lösung erst am Ende. Zählt für Ampel und Wiederholung.
- **Wie sicher bist du?** Vor dem Prüfen freiwillig „geraten / eher sicher /
  sicher“. Richtig, aber geraten zählt als „Schwer“ (die Ampel steigt nicht);
  sicher und falsch landet als mögliche Fehlvorstellung oben im
  Fehlertagebuch. Im Fortschritt steht, wie gut deine Sicherheit passt.
- **„Weiß ich nicht“** statt „Auflösen“: ehrliche Lücke statt Raten.
- **Tipps in Stufen**: jeder Klick hilft eine Stufe mehr (Angabe → Art der
  Aufgabe → Themengebiet → Regel → Ansatz). Stufe 1 kostet nichts, 2–3 machen
  aus richtig „Schwer“, ab 4 zählt es als nicht gewusst.
- **Denkfehler je Option**: neue Auswahlfragen bringen zu jeder falschen
  Option den Denkfehler mit – nach einer falschen Wahl steht er sofort da.
  Die KI achtet außerdem darauf, dass man die richtige Option nicht an Länge
  oder Wortwahl erkennt.
- **Wiederholungsrunde in neuer Form**: Falsches kommt im Daily Quiz mit
  anderer Situation oder anderen Zahlen wieder (per KI), nicht wortgleich.
- **Einstufen** (Fach → Lernen): je Fragen-Ordner zuerst die schwerste Stufe.
  Sicher gewusst → die leichteren werden übersprungen (zählen nicht als grün
  und kommen zurück, wenn die schwere Stufe mehrmals schiefgeht).
- **Voraussetzungen**: die KI bestimmt, welche Konzepte auf welchen aufbauen;
  neue Fragen zu einem Konzept kommen erst, wenn seine Grundlagen sitzen.
- **Prüffrage nach jedem Lektionsschritt** mit Denkfehler-Hinweis und
  „Schritt anders erklären“.
- **Im Netz nach anderen Erklärungen suchen** – nach „Einfacher erklären“,
  mit Quellen; Begriffe aus deinen Unterlagen haben Vorrang.
- Günstiger: lange KI-Anweisungen werden bei Claude/Gemini zwischengespeichert.
- Tutor-Antworten sachlicher: kein Pauschallob mehr.
- Alles Neue lässt sich unter Einstellungen → „Lernen & Bewertung“ abschalten.

### 7t. Entsperr-Blöcke: rechnen wie bei jeder Aufgabe – mit Stift und Tafel

- Die Aufgaben eines Entsperr-Blocks löst man jetzt in derselben Ansicht wie
  jede andere Aufgabe statt in einem bloßen Textfeld. Rechenaufgaben kommen als
  Rechenweg: Schritt für Schritt oder selbst rechnen – getippt oder mit dem
  Stift auf dem Blatt (jede Zeile wird gelesen und nachgerechnet), mit
  Taschenrechner und Mathe-Tasten. Vorrechnen an der Tafel und Tipps gibt es
  dort auch – sie zählen aber als Hilfe.
- Andere Fächer bekommen die passende Art: Skizze, Diagramm, Zustandsdiagramm,
  Terminierung, Stückliste – oder eine Erklärfrage, die die KI bewertet.
- Aufbereitet wird jede Aufgabe gleich beim Anlegen des Blocks (sonst beim
  ersten „Lösen“) und gespeichert – auch die neue Aufgabe nach der
  Übungseinheit. Klappt das Aufbereiten nicht, bleibt das Textfeld als
  Ausweg.
- Richtig, aber mit Hilfe: wird angezeigt („zählt nicht als ohne Hilfe“),
  dann noch einmal ohne Hilfe lösen.

### 7s. Schreiben mit Stift: flüssiger, schöner, größer

- Die Tinte ist geglättet (Kurven statt Ecken) und wird je nach Stiftdruck
  bzw. Tempo dicker oder dünner – sieht aus wie geschrieben, nicht pixelig.
  Der Strich, der gerade entsteht, hat eine eigene Zeichenebene: Beim
  Schreiben wird nicht mehr das ganze Blatt neu gezeichnet.
- Eine Zeile wird erst gelesen, wenn man in einer neuen ansetzt – nicht
  mehr nach jeder kurzen Denkpause. „Zeile lesen“ liest sofort, wer ganz
  aufhört, wird nach 10 Sekunden gelesen.
- „Großes Blatt“: dasselbe Blatt im Vollbild, vergrößert (bis 2,4×) – Striche
  und Zeilen bleiben, wo sie sind. Neben der Aufgabe ist das Blatt breiter.
- Mindestens 12 Zeilen, und unter der letzten beschriebenen immer 6 freie.

### 7r. Entsperr-Blöcke: zwei Aufgaben lösen, Handyzeit verdienen

- Neu bei der Lernzeit-Sperre: Entsperr-Blöcke – je Block zwei Aufgaben zu
  einem Thema, das man noch nicht sicher kann. Beide ohne Hilfe gelöst:
  +30 Minuten Handyzeit (im gemeinsamen Zeitkonto von Handy und PC).
- Die KI stellt sie aus Vorlesungen, Übungsblättern und Fehlern beim Üben
  zusammen: vorbereitet gleich beim Hochladen von Material, danach immer
  wieder angepasst – nach Fehlern beim Üben zuerst genau zu diesem Haken.
  Höchstens drei offene Blöcke je Fach; angefangene bleiben, unberührte
  werden ersetzt, wenn sie nicht mehr passen.
- Lösung prüft die KI (andere richtige Wege zählen). „Lösung ansehen“ zählt
  als Hilfe. Klappt es nicht: Übungseinheit – der Haken erklärt, kleinere
  Übungsaufgaben an der Vorrechnen-Tafel zum Selbst-Überlegen; fertig
  durchgearbeitet +5 Minuten. Danach kommt eine neue Aufgabe gleicher Art
  (nicht die schon gesehene) – gelöst gibt es die vollen 30 Minuten.
- Zu finden unter Einstellungen → Lernzeit-Sperre → Entsperr-Blöcke und am
  PC direkt auf dem Sperrbildschirm („Entsperr-Block lösen“); auch der
  Sperrbildschirm am Handy weist darauf hin. Minuten je Block und je
  Übungseinheit sind einstellbar. Die Blöcke reisen mit dem Abgleich.

### 7q. Vorlesung mit Aufgabe: Konzepte statt Seitenblöcke, echte Vorrechnen-Tafel

- Beim Öffnen geht die KI jetzt die GANZE Vorlesung durch und bestimmt, welche
  Konzepte vermittelt werden sollen – jedes mit allen Seiten, auf denen es
  erklärt wird (auch verteilt; eine Seite kann zu mehreren Konzepten gehören).
- Zu jedem Konzept entsteht vorab eine vollständige, prüfungsnahe Aufgabe von
  vorne bis hinten (Ansatz bis Ergebnis/Probe) – ausdrücklich keine Aufgabe
  oder kein Beispiel aus der Vorlesung, die meist nur Teile zeigen. Die
  Schritte verteilen sich über die Seiten des Konzepts. Lesen geht schon,
  während die Aufgaben vorbereitet werden.
- Die Tafel ist jetzt die von „Vorrechnen & Rezepte“: Tafel-Look mit
  Umformungen, Taschenrechner, Regeln, Fragen zu jedem Schritt, „Diesen
  Schritt genauer“, sokratisch. Neue Schritte werden angeschrieben, sobald
  ihre Seite gelesen ist; oben wechselt man zwischen den Konzepten (mit
  Fortschritt), unten liegt die Formelsammlung mit Fragen.
- Auch im eigenen Tafel-Fenster am PC (Fragen und „feiner“ funktionieren dort).
- Große Fenster (z.B. Tafel im Vollbild auf dem zweiten Bildschirm): Die Tafel
  wächst mit der Fensterhöhe statt unten viel Platz frei zu lassen, und die
  Schrift an der Tafel (Formeln, Gesucht/Gegeben, Texte, Tabellen) wird mit
  der Breite größer – auch bei „Vorrechnen & Rezepte“.

### 7p. Vorlesung mit Aufgabe: je Thema eine schwere Aufgabe, gemeinsam an der Tafel

- Neu bei Vorlesungs-PDFs („Mit Aufgabe durchgehen“ im PDF-Viewer oder im
  Menü des Materials): Die KI erkennt die Themen der Vorlesung (fein, z.B.
  „Variablen trennen“, „Substitution“) und stellt zu Beginn jedes Themas eine
  schwere Übungsaufgabe.
- Man liest die Vorlesung Seite für Seite; nach jeder Seite, die das Thema
  weiter erklärt, heißt es „Okay, lass uns mit unserer Aufgabe weitermachen“
  und die nächsten Schritte erscheinen an der Tafel – im Stil von Vorrechnen
  (rot/grün, Regeln, Umformungen).
- Neue Formeln werden an die Tafel geschrieben und kommen in die
  Formelsammlung; zu jeder Formel (und zur Aufgabe) lassen sich Fragen stellen
  – oder man liest einfach weiter.
- Am PC lässt sich die Tafel in ein eigenes Fenster ziehen (z.B. auf den
  zweiten Bildschirm); am Handy steht sie unter der Vorlesung.
- Einmal durch: „Selbst lösen“ – jede Aufgabe ohne Hilfe aufschreiben und
  prüfen lassen. Klappt es nicht, weiß die App, an welchem Schritt es hakt,
  springt zur Seite, auf der genau das erklärt wird, erklärt was, wieso und
  warum, und bietet Vorrechnen und „Visuell erklären“ an.

### 7o. Lernzeit-Sperre auch am PC (Windows): YouTube & Co. und Spiele

- Die Windows-App sperrt jetzt mit: Webseiten im Browser (Standard YouTube
  und Instagram, erkannt am Titel des Tabs) zählen zur Tageszeit, die sich
  Handy und PC teilen – 30 Minuten heißt 30 Minuten zusammen.
- Gezählt wird nur, was vorn zu sehen ist: Musik von YouTube im Hintergrund
  zählt nicht. Dazu feste Ausnahmen, die nie zählen (Standard „YouTube
  Music“).
- Spiele (Standard Minecraft und VALORANT, erkannt am Programmnamen oder
  Fenstertitel; aus den gerade offenen Programmen wählbar) haben eine eigene
  Wochenzeit: 4 Stunden ab Montag 4:00, jedes in der Woche neu gelernte Thema
  bringt +30 Minuten dazu.
- Warnungen als Windows-Benachrichtigung (bei Spielen 15, 5 und 1 Minute
  vorher, bei Webseiten 5 und 1). Ist die Zeit um, wird das Fenster minimiert
  und die Lern-App zeigt den Sperrbildschirm; wird ein Spiel trotzdem immer
  wieder geöffnet, schließt die App es beim dritten Mal.
- Solange die Sperre an ist, startet die Lern-App mit Windows (unsichtbar,
  Symbol im Infobereich), „Schließen“ blendet sie nur aus, und es läuft immer
  nur eine Lern-App. Die genutzten Minuten reisen mit dem Abgleich, der PC holt
  alle 5 Minuten den Stand vom Handy (dort gelernte Themen, dort genutzte Zeit).
- Auch das Handy rechnet die am PC genutzte Zeit mit ein (sobald die Lern-App
  dort abgleicht). Die Wochen-Festlegung gilt auch für die PC-Regeln.

### 7n. Lernzeit-Sperre: eine Woche festgelegt

- Beim Einschalten der Lernzeit-Sperre fragt die App einmal nach und legt sie
  dann für 7 Tage fest: bis zum angezeigten Datum lässt sie sich in der App
  nicht ausschalten.
- Damit man nicht über die Regeln ausweicht, gehen sie in der Zeit nur
  strenger: keine App entfernen, nicht mehr freie Minuten oder Minuten je
  Thema, keine kürzere Serie, Daily Quiz bleibt Pflicht, der Lerntag bleibt
  bei seiner Uhrzeit. Das gilt auch für Änderungen von Windows/Web über den
  Cloud-Abgleich.
- Nach der Woche bleibt die Sperre an, lässt sich aber ausschalten – oder mit
  „Wieder für eine Woche festlegen“ erneut festlegen.

### 7m. Lernzeit-Sperre: Instagram & Co. erst nach dem Lernen (Android)

- Neu in den Einstellungen → Lernzeit-Sperre: ausgewählte Apps (Standard:
  Instagram) gibt es jeden Lerntag 30 Minuten frei. Jedes neu gelernte Thema
  bringt +30 Minuten; mit einem neuen Thema und fertigem Daily Quiz ist die
  Zeit für den Rest des Tages unbegrenzt. Der Lerntag läuft von 4:00 bis 4:00.
- Ein Thema ist fein unterteilt (z.B. unter DGL „Variablen trennen“ und
  „Substitution“ getrennt): das Konzept einer Karte, sonst ihr Aufgabentyp,
  sonst ihre Vorlesungs-Einheit. Es zählt als gelernt, sobald 2 Aufgaben bzw.
  Fragen dazu hintereinander fehlerfrei gelöst sind (richtig ohne Hilfe; bei
  Karteikarten „gewusst“) – in Daily Quiz, Üben, Der Reihe nach, Sprint,
  Probeklausur und Boss-Kampf. Jedes Thema zählt nur einmal.
- Gelerntes auf Windows, im Browser oder auf dem iPad zählt mit: das
  Lernguthaben reist mit dem Cloud-Abgleich; das Handy holt es beim Öffnen der
  App bzw. beim nächsten Abgleich.
- Ist die Zeit aufgebraucht, legt die Android-App einen Sperrbildschirm über
  die App – mit Stand, was als Nächstes Zeit bringt, und Knöpfen „Zur
  Lern-App“ und „Zum Startbildschirm“. Nötig: Nutzungszugriff und „Über anderen
  Apps einblenden“ (beides mit Knopf in den Einstellungen); läuft als
  Hintergrunddienst mit Benachrichtigung, auch nach Neustart.
- Alle Werte einstellbar: freie Minuten, Minuten je Thema, Serienlänge,
  Themen für unbegrenzt (0 = nie), Daily Quiz nötig, Beginn des Lerntags. Die
  Regeln reisen ebenfalls mit dem Abgleich (die zuletzt geänderten gelten).

### 7l. Tasten: beim Schreiben hat das Textfeld Vorrang

- Vorrechnen: Pfeiltasten und Leertaste blättern nur noch, wenn man nicht
  gerade in ein Feld schreibt – beim Schreiben bewegen die Pfeile den Cursor
  und die Leertaste macht ein Leerzeichen (Browser und Windows). Neben das
  Feld tippen beendet das Schreiben, dann blättern die Tasten wieder.
- Terminierung (Gantt): Pfeile, Entf und Rücktaste verschieben bzw. löschen
  den markierten Balken nicht mehr, während man in einem Antwortfeld tippt.

### 7k. Selbst überlegen: dein eigener Weg zählt

- Die Prüfung ist flexibel: Ein richtiger Teilschritt (erst y′ als dy/dx
  schreiben, dann trennen), eine andere Reihenfolge oder ein anderer richtiger
  Weg wird angenommen. Dein Schritt steht dann grün an der Tafel, und du machst
  von dort aus weiter, bis der Schritt erledigt ist.
- f(x), g(y) usw. lassen sich als Ganzes antippen.

### 7j. 3D: Simulation erweitern, Abläufe mit gerechneten Kräften

- **Simulation erweitern** unter jedem 3D-Modell einer Lektion: Wunsch
  eingeben oder Vorschlag antippen („lass das Auto durch ein Schlagloch
  fahren und zeig weiter alle Kraftpfeile“, „färbe alle Teile in der Zelle
  ein und setz sie zu ganzen Atomen zusammen“, „stell die Ebene steiler, bis
  der Klotz rutscht“). Die KI baut die bestehende Szene aus – nichts wird neu
  gebaut, was nicht verlangt ist.
- **Ablauf mit gerechneten Kräften**: Bei Auto, Klotz und Balken wird daraus
  ein Ablauf (z.B. Rad vorn links im Schlagloch → die anderen drei tragen),
  zum Abspielen und mit dem Schieber vorspulen. Die Kräfte rechnet die App für
  jeden Moment selbst (Statik); was nur statisch gerechnet ist, steht dabei.
- Die Erweiterung bleibt im Schritt gespeichert; „Rückgängig“ holt die vorige
  Szene zurück.

### 7i. Vorrechnen für alle Aufgaben, Rezepte, selbst überlegen

- **Nicht nur Mathe**: Vorrechnen löst auch Tabellen-, Freitext- und
  Vergleichsaufgaben Schritt für Schritt. Immer zuerst **Aufgabe verstehen**
  (gegeben, gesucht, zu beachten als farbige Kärtchen), dann wächst die
  Antwort Absatz für Absatz bzw. die Tabelle Zelle für Zelle – Neues grün.
- **Rezept (allgemein)**: einen Aufgabentyp ohne konkrete Zahlen erklären
  lassen – allgemeine Formeln, merkbare Schritt-Namen, Regeln. Erkannte
  Aufgabentypen des Fachs stehen als Vorschlag bereit, oder eine Aufgabe als
  Beispiel nehmen.
- **Selbst überlegen (sokratisch)**: Vor jedem Schritt markierst du an der
  Tafel, woran du arbeiten würdest (z.B. y′), und schreibst, was du tun
  würdest („wird zu dy/dx“). Stimmt die Idee, wird der Schritt gezeigt; sonst
  kommt ein Tipp – oder du spulst vor. Am Ende: wie viele Schritte du selbst
  wusstest, und nur die nicht gewussten noch einmal üben.
- **Als Lernkarte speichern**: Ein Rezept (oder ein Lösungsweg) wird zur
  Karte, die wie eine Vokabel wiederkommt; „Vorrechnen“ an der Karte öffnet
  die Tafel gleich zum Selbst-Überlegen.
- **Überall beim Lernen**: Daily Quiz, Gemischt üben und Der Reihe nach haben
  oben bei jeder Aufgabe ∑ (Vorrechnen) und den Taschenrechner. Im Reiter
  „Lernen“ gibt es „Vorrechnen & Rezepte“. Vor dem Lösen vorgerechnet zählt
  als „Nochmal“ – außer du hast sokratisch jeden Schritt selbst gewusst.

### 7h. Der Reihe nach: Vorrechnen und Taschenrechner bei jeder Aufgabe

- Oben bei jeder Aufgabe (nicht nur Rechenwegen): **∑ Vorrechnen** öffnet die
  Tafel mit Aufgabe, Bild und Musterlösung (grob/regulär/fein, Fragen,
  Herleitung, Taschenrechner). Danach steht ein Hinweis da, und die Aufgabe
  zählt ehrlich als „Nochmal“ – sie kommt in der nächsten Runde wieder, dann
  löst du sie selbst.
- **Taschenrechner** auf- und zuklappen: am PC neben der Aufgabe, am Handy
  als Leiste zum Aufziehen über der Aufgabe; „Ergebnis übernehmen“ kopiert
  das Ergebnis zum Einfügen. Er bleibt von Aufgabe zu Aufgabe offen (mit Ans).
- Rechenweg-Aufgaben haben hier wie überall „Selbst rechnen“ (Tippen oder
  Stift), Nebenrechnungen und das Nachrechnen jeder Zeile.

### 7g. Vorrechnen: vorhandene Aufgaben wählen

- Im Vorrechnen-Bildschirm „Vorhandene Aufgabe wählen“: alle Aufgaben des
  Fachs (Rechenwege zuerst, mit Suche, auf Wunsch auch alle anderen Karten).
  Aufgabentext, Aufgabenbild und Musterlösung gehen an die KI; wurde die
  Aufgabe schon vorgerechnet, öffnet sie sich gleich (ohne neue Anfrage).
- „Neu vorrechnen“ öffnet jetzt wirklich die Auswahl des Detailgrads, statt
  die gespeicherte Lösung wieder zu zeigen.

### 7f. Taschenrechner, der wirklich rechnet

- **Echt funktionsfähig** (ohne KI, offline, sofort): Tasten wie beim
  fx-991DE X – Bruch-Vorlage (Zähler ▼ Nenner ▶), Wurzel, x², xⁿ, x⁻¹, x!,
  log, ln, eˣ, 10ˣ, sin/cos/tan und Umkehrungen (Grad, SHIFT MENU =
  Bogenmaß), π, e, Ans, ×10ˣ, DEL, AC, Cursor ◀ ▶ ▲ ▼, M+, ENG, ∫ und d/dx
  (Komma = SHIFT „)“), SOLVE (Gleichung mit x lösen) und CALC (x einsetzen).
- **Anzeige wie auf dem Rechner**: Eingabe in natürlicher Darstellung mit
  Cursor und Lücken; Ergebnis exakt als Bruch, Wurzel oder Vielfaches von π,
  S⇔D wechselt zur Dezimalzahl; „Syntax ERROR“ / „Math ERROR“.
- **Neues Design**: Gehäuse mit Solarzelle, Display mit Statusanzeigen
  (S, A, M, D/R), runde Cursor-Wippe, Tasten mit Druck-Effekt, Zweit-
  belegungen gelb/rot.
- **Beim Selberrechnen ein- und ausklappbar** („Selbst rechnen“ und „Nur
  Ergebnis“; am PC neben dem Rechenblatt), PC-Tastatur geht auch;
  „Ergebnis übernehmen“ schreibt es in die zuletzt benutzte Zeile.
- Beim Vorrechnen führt die App die Tastenfolge auf diesem Rechner vor –
  danach kannst du selbst weiterrechnen.

### 7e. Vorrechnen lassen – an der Tafel, mit Taschenrechner

- **Aufgabe vorrechnen lassen** (Visuell lernen, und in jeder Rechenweg-Aufgabe
  „Vorrechnen lassen“): Aufgabe eingeben, **Grob**, **Regulär** oder **Fein**
  wählen – bei Fein ist jede kleinste Operation ein eigener Schritt.
- **Jede Veränderung sichtbar**: Die Zeilen stehen untereinander, am
  Gleichheitszeichen ausgerichtet. Rechts daneben die Umformung („| −5x“,
  „| :2“); im nächsten Takt wird gefärbt – was dazukommt grün, was wegfällt
  rot durchgestrichen, woran gearbeitet wird blau –, danach erscheint die
  neue Zeile. Regeln stehen mit Formel dabei (z.B. Logarithmusgesetz
  ln(aᵇ) = b·ln(a)).
- **Weiter / Zurück / automatisch**, Sprung zu jedem Schritt; am PC auch mit
  den Pfeiltasten und der Leertaste.
- **Zwischendurch fragen**: „Frage stellen“, „Herleitung“ (warum gilt die
  Regel?) und „Diesen Schritt genauer“ teilt einen Schritt in kleinere auf.
- **Simulierter Taschenrechner** mit der Tastenbelegung des fx-991DE X: Die App
  drückt die Tasten nacheinander (mit SHIFT/ALPHA), das Display zeigt
  Eingabe und Ergebnis, darunter die Tastenfolge zum Mitlesen. Die App rechnet
  das Ergebnis selbst nach.
- Vorgerechnete Aufgaben bleiben gespeichert (kein neuer Abruf nötig).

### 7d. Mathe: Nebenrechnungen, App rechnet Umformungen nach, mit Stift schreiben

- **Nebenrechnungen**: Bei „Selbst rechnen“ hängt „Nebenrechnung“ eine
  Rechnung an die zuletzt benutzte Zeile – eingerückt, ohne eigene Nummer, auf
  dem Rechenblatt am Rand. Gedacht für Substitution (`u = 2x + 1`,
  `du = 2 dx`, `dx = du/2`), neue Grenzen (`u(0) = 1`) und Ähnliches.
- **Die App rechnet Zeile für Zeile selbst nach** – ohne KI, auch Wege, die
  nicht in der Musterlösung stehen: Gleichheitsketten, Zeilen, die mit `=`
  weitergehen, Integrale (`∫ … dx`, `∫_0^1 … dx`, `[F]_0^1`), Ableitungen
  (`d/dx (…)`, `du/dx`), Stammfunktionen (bis auf die Konstante),
  Substitutionen aus den Nebenrechnungen und äquivalent umgeformte
  Gleichungen. Bei einem Fehler sagt sie, wo sich der Wert ändert (mit
  Beispielwert). Was sie nicht sicher nachrechnen kann, prüft wie bisher die
  KI. „Abgeben“ markiert alle nachgerechneten Umformungen.
- **Mit Stift schreiben**: „Mit Stift“ statt „Tippen“ zeigt ein liniertes
  Blatt mit Rand für Nebenrechnungen. Nach einer kurzen Schreibpause liest das
  Bild-Modell die Zeile und schreibt sie wörtlich ab (auch Fehler) – das
  Gelesene steht darunter, lässt sich korrigieren, unsicher Gelesenes ist
  markiert. Danach gelten alle Prüfungen wie beim Tippen; Haken und Kreuze
  erscheinen auf dem Blatt. Sobald ein Stift benutzt wird, malt nur noch der
  Stift (die Hand scrollt), die Radierer-Seite radiert, „Rückgängig“ und
  „Ganzes Blatt prüfen“ (an die Foto-Prüfung) sind dabei.

### 7c. Günstige Modelle für 3D – und Modelle zum Ausprobieren

Ziel: Günstige Modelle sollen brauchbare 3D-Modelle liefern, ohne dass sich
bei teuren etwas verschlechtert. Alle drei Hilfen sind abschaltbar
(Einstellungen → Modelle → **Hilfen für 3D-Modelle**). „Automatisch“ gilt nur
für günstige Modelle (bis 5 $ je Million Ausgabe-Tokens oder kostenlos) und
für Modelle, deren Preis die App kennt – sonst bleibt alles wie bisher.

- **Vorab-Klärung (Rückfrage vor dem Bauen):** Bevor ein 3D-Modell entsteht,
  macht das Modell für „Erklärungen & Hilfe“ aus deinem Wunsch (Text in der
  KI-Leiste, sonst der Schritt) einen konkreten Bauplan und zeigt ihn in
  Stichpunkten, oft mit einer Rückfrage („Steht das Auto eben oder am
  Hang?“). Du bestätigst, antwortest bzw. änderst oder baust **ohne Bauplan**
  wie bisher. Gezeichnet wird dann genau nach dem Plan. Hält die App eine
  flache Zeichnung für klarer, **schlägt sie 2D nur vor** – ohne deine Wahl
  bleibt es bei 3D. Standard: an.
- **Mechanik-Bausteine:** Neuer Baustein „Körper mit Kräften“ – Auto, Klotz,
  Kugel, Walze, Balken auf Lagern, auch auf schiefer Ebene und freigeschnitten.
  Das Modell nennt nur Maße und Angriffspunkte („Schwerpunkt“, „Vorderrad“,
  „2 m vom linken Lager“), die App baut den Körper und setzt die Pfeile
  maßstäblich (auch Streckenlasten, Momente, Maßlinien). Die Beschreibung
  steht nur im Prompt der Modelle, für die die Hilfe gilt. Standard:
  automatisch.
- **Prüfen und nachbessern:** Die App prüft jedes neue 3D-Modell ohne KI auf
  schwebende Teile, Pfeile in der Luft, Teile weit außerhalb, deckungsgleiche
  Körper und Beschriftungen aufeinander (vorsichtig: Kristallgitter, Raster und
  bewegte Teile gelten nie als schwebend). Gilt die Hilfe, korrigiert dasselbe
  Modell bis zu zweimal; übernommen wird nur, was **weniger** Auffälligkeiten
  hat, und das **Original lässt sich zurückholen**. Sonst zeigt ein Hinweis
  die Auffälligkeit mit „Nachbessern“ und „Anderes Modell“. Standard:
  automatisch.
- **Ausprobieren:** Unter 3D-Modellen aus Mechanik-Bausteinen gibt es den
  Schalter „Ausprobieren“. Beim **Auto** ein Rad anheben, den Schwerpunkt
  verschieben oder an den Hang stellen – die App rechnet die vier Radlasten
  neu (starrer Körper; Pfeillänge = Last) und sagt, welches Rad entlastet wird
  oder ob das Auto kippt. Beim **Klotz auf schiefer Ebene** Neigung und
  Reibungszahl ändern – haftet oder rutscht er? Beim **Balken auf zwei Lagern**
  die Kraft verschieben – die Lagerkräfte wandern mit. Steht in der
  Beschriftung eine Zahl mit Einheit („F_G = 12 kN“), rechnet die App in dieser
  Einheit, sonst in Prozent. Kostet keine Anfrage.
- **Modell-Test für 3D:** Die drei Hilfen lassen sich dort einzeln an- und
  abschalten. So siehst du direkt, ob ein günstiges Modell mit Hilfen an ein
  teures herankommt. Das Ergebnis zeigt, was die Prüfung fand, und auf Wunsch
  das Modell vor dem Nachbessern.
- Nicht gegen echte Modelle getestet – von hier ist kein Aufruf möglich.

### 7b. Modelle testen, bevor man sich festlegt

- **„Test“ neben jeder Modellauswahl** (Einstellungen → Modelle): Dieselbe
  Eingabe geht an bis zu vier Modelle gleichzeitig, die Ergebnisse stehen
  untereinander – mit **Dauer, Kosten und Tokens** je Modell.
- **Was sich testen lässt** (je Rolle):
  - *Fragenerstellen* – **Fragen erstellen** und **Visuelle Lektion** aus
    einer kleinen PDF (hochladen), einer Seite deines vorhandenen Materials
    oder eigenem Text. Bei einer PDF wählst du die Seite; bis sechs Seiten
    geht auch das ganze Dokument. Die Lektion lässt sich mit allen
    Darstellungen durchsehen.
  - *Erklärungen & Hilfe* – **Erklärung** zu einer Frage (mit „Beispiel
    einsetzen“).
  - *Vision* – **Seite abschreiben** (die Seite geht als PDF ans Modell).
  - *Crosscheck* – **Fragen gegenprüfen**: geprüft werden die Fragen, die
    zuletzt im Test „Fragen erstellen“ aus derselben Eingabe entstanden; gibt
    es keine, erstellt sie zuerst das Fragen-Modell.
  - *3D-Modelle* – **3D-Modell** aus deiner Beschreibung, drehbar.
- **Nur zum Vergleichen:** Ein Ergebnis bleibt **30 Minuten**, mit
  „Behalten“ dauerhaft; „Alle löschen“ räumt auf. Nichts davon landet bei
  Karten, Lektionen oder im Sync. Auch ein gescheiterter Test bleibt als
  Ergebnis sichtbar.
- **„Dieses Modell nehmen“** stellt das Modell für die Rolle ein.
- Jeder Test kostet wie eine normale Anfrage und zählt in „KI-Kosten“ mit.
- Nicht gegen echte Modelle getestet – von hier ist kein Aufruf möglich.

### 7a. Neues Design eingebaut: Weiter lernen, Fach in drei Reitern, eine KI-Leiste

- **Startseite:** Ganz oben die Karte **„Weiter lernen“**. Sie setzt die
  zuletzt angefangene Reihe („Der Reihe nach“) an der nächsten offenen
  Aufgabe fort; gibt es keine, schlägt sie Üben im Fach mit der nächsten
  Klausur vor. Darunter Schnellzugriffe auf **Daily Quiz** und
  **Schwachstellen**, dann alle Fächer.
- **Fach-Seite:** Drei Reiter statt einer langen Liste – **Lernen** (Üben
  mit „Der Reihe nach“/„Gemischt“/„Weiter“, Probeklausur, markierte Fragen,
  Lernstand, Labor), **Verstehen** (Vorbereiten, Nachbereiten, Visuell
  lernen, Aufgaben visuell lösen, Fragen stellen), **Material** (Dateien,
  Import, Zusammenfassungen, Konzepte, Karten, Einheiten). Der zuletzt
  gewählte Reiter bleibt je Fach; unter dem Namen steht, in wie vielen Tagen
  die Klausur ist.
- **Lektion:** **Eine KI-Leiste** unten ersetzt die drei Knöpfe unter jedem
  Schritt, die Zeile „Live ändern“ und die „Lernen“-Karte. Drei Arten:
  **Fragen** (Antwort lässt sich als Schritt behalten), **Ändern** (Schritt
  sofort umbauen, „Als 3D-Modell“, „Ausführlich …“ für die ganze Lektion),
  **Erst verstehen** (Lern-Chat ohne Lösungsverrat). Die Leiste lässt sich
  einklappen. Oben stehen „Schritt x von n“ und ein Fortschrittsbalken.
- **Abweichungen vom Entwurf:** Die Seiten-Chips zum Springen zwischen den
  Schritten sind geblieben (zusätzlich zu Zähler und Balken), und die
  KI-Leiste ist einklappbar, damit die Darstellung mehr Platz bekommt.

### 6z. Bezahlte 3D-Antworten bleiben erhalten, besseres Standard-Modell für 3D

- **Fehler behoben – „Als Lektion speichern“ im visuellen Chat** speicherte
  nicht, was zu sehen war: Die KI schrieb aus dem Gesprächstext eine neue
  Lektion, die Darstellungen (auch 3D) entstanden neu und kosteten noch
  einmal. Jetzt wird **genau das Gezeigte gespeichert, ohne neue Anfrage**:
  je Antwort ein Schritt mit ihrem Text und ihrer Darstellung, Titel = die
  Frage davor. Wer stattdessen eine ausgebaute Lektion mit Übung will, wählt
  im selben Fenster „Von der KI ausbauen“ (das kostet eine Anfrage).
- **„Frage zu diesem Schritt“ in einer Lektion:** Die Antwort war mit dem
  Schließen weg. Neu: **„Als Schritt behalten“** – die Antwort samt
  Darstellung wird ein eigener Schritt direkt hinter dem gefragten und ist
  gespeichert (mit „Rückgängig“).
- **Standard-Modell für 3D:** Ohne eigene Wahl zeichnete das Fragen-Modell
  die räumlichen Szenen. Jetzt wählt die App dafür automatisch ein günstiges
  Modell, das 3D deutlich besser kann – in dieser Rangfolge das erste, das
  dein Modell-Katalog kennt: Gemini 3.8 Flash, 3.7 Flash, 3.6 Flash,
  DeepSeek V4 Pro. Es gilt für „3D-Modell erzeugen“ und für räumliche Szenen
  der zweiten Stufe. Es bleibt beim Fragen-Modell, wenn dieses kostenlos ist,
  wenn es selbst teurer (also vermutlich stärker) ist oder wenn der Katalog
  keines der Modelle kennt. Ein selbst gewähltes 3D-Modell hat weiter Vorrang
  – mit Rückfrage vor jeder Nutzung.

### 6y. Update aus der App: abgebrochene Downloads werden erkannt

- **Fehler behoben:** Brach der Download eines Updates ab (Verbindung weg, App
  im Hintergrund), blieb die halbe APK liegen – und wurde beim nächsten
  Versuch **wiederverwendet**, weil nur der Dateianfang geprüft wurde. Android
  lehnte sie dann jedes Mal mit „App kann nicht installiert werden – Es liegt
  ein Problem mit der App-Datei vor“ ab, bis man die App neu installierte.
- Jetzt gilt ein Download nur als fertig, wenn die angekündigte Länge ankam
  und die APK vollständig ist (ZIP-Ende am Dateiende). Geladen wird in eine
  Zwischendatei; scheitert etwas, bleibt nichts zurück und der nächste Versuch
  lädt neu. Dasselbe gilt für das Windows-Setup (Länge).

### 6x. KI-Kosten, Lektionen in zwei Stufen, 3D-Bausteine, Handy-Layout

- **KI-Kosten** (Einstellungen → KI-Modelle → „KI-Kosten“): Die App zählt bei
  jeder Antwort mit, was OpenRouter dafür meldet – Tokens und Betrag in
  US-Dollar. Übersicht: heute, dieser Monat, gesamt; je Modell; die letzten
  200 Anfragen einzeln (was, wann, welches Modell, wie viel). Meldet eine
  Antwort keinen Betrag, rechnet die App ihn aus Tokens und Listenpreis und
  markiert ihn mit „≈“. Gezählt wird je Gerät (nicht synchronisiert) und erst
  ab jetzt; verbindlich bleibt die Abrechnung bei OpenRouter.
- **„3D-Modell erzeugen“ mit eigenem Modell:** Die Rückfrage nennt zusätzlich,
  was dieses Modell bei dir bisher im Schnitt gekostet hat; nach dem Erzeugen
  steht kurz der echte Preis da.
- **Lektionen in zwei Stufen** (Visuell lernen, Aufgaben visuell lösen,
  „Visuell erklären“, Lernpfad, Chat → Lektion): Stufe 1 liefert Texte,
  Formeln, Graphen/Umformungen und je Szene nur einen **Bauplan**; Stufe 2
  zeichnet jede Szene einzeln – die erste allein, sie dient den übrigen als
  Vorlage für Aufbau und Farben, der Rest bis zu drei gleichzeitig.
  - Eine einzelne Lektion **öffnet sich sofort** nach Stufe 1; die Szenen
    erscheinen nach und nach, die des sichtbaren Schritts zuerst
    („Die Darstellung wird gezeichnet …“ mit dem Bauplan darunter).
  - Scheitert eine Szene, bleibt der Rest der Lektion erhalten; „Jetzt
    zeichnen“ holt nur die fehlende nach. Fertige Szenen werden sofort
    gespeichert.
  - Mehrere Lektionen auf einmal (ganze PDF, „Alle vorbereiten“ im Lernpfad)
    werden fertig gezeichnet abgelegt.
  - Keine Szene wird doppelt angefragt – auch nicht, wenn die Lektion mit
    einem älteren Stand oder ein zweites Mal geöffnet wird, während noch
    gezeichnet wird.
  - Abschaltbar: Einstellungen → „Lektionen in zwei Stufen erzeugen“ – aus
    heißt wie bisher alles in einer einzigen Anfrage.
- **3D-Bausteine** – zusätzlich zur freien 3D-Szene, nicht statt ihr: Für zwei
  Fälle liefert die KI nur noch Parameter, die App rechnet und baut die Formen.
  - **Fläche z = f(x, y)** für Funktionen zweier Veränderlicher: aus dem Term
    gerechnet, nach Höhe gefärbt, Achsen mit den echten Werten beschriftet.
    Dazu Punkte auf der Fläche, **Tangentialebene**, **Gradient** und eine
    Kurve auf der Fläche (Nebenbedingung bei Lagrange).
  - **Welle/Achse aus Abschnitten** (Durchmesser, Länge): maßstäblich, mit
    Lagern, Kräften und markiertem Querschnitt.
  - Beide laufen in der eingebauten Ansicht und in „In 3D ansehen“.
- **Handy-Layout:** alle Oberflächen-Tests einmal in 412 px Breite mit echter
  Schrift durchlaufen lassen. Behoben: Die Knopfzeile unter einer Karte in der
  Kartenliste lief über; in der Lektion im Lernpfad der „Abschließen“-Knopf
  (nennt das nächste Thema) und die Knöpfe der Kurzfassung. Vorsorglich
  umgebaut: Knopfzeilen im Postfach und im Markierungs-Fenster. Im getippten
  Rechenweg („Selbst rechnen“) brechen lange Zeilen jetzt um, statt im
  schmalen Feld zu verschwinden.

### 6w. Fach-Seite in drei Gruppen, Reihenfolge umschalten, eigenes 3D-Modell

- **Fach-Seite neu geordnet:** drei Gruppen mit Überschrift – **Lernen**
  (Üben, Probeklausur, Markierte Fragen), **Verstehen** (Vorbereiten,
  Nachbereiten, Visuell lernen, Aufgaben visuell lösen, Fragen stellen) und
  **Material** (Import, Zusammenfassungen, Konzepte, Karten, Einheiten,
  Dateien). „Üben“ steht jetzt ganz oben; jeder Einstieg hat nur noch eine
  kurze Zeile Erklärung.
- **„Der Reihe nach“ – Reihenfolge umschalten:** „Wie im Dokument“ oder
  „Leicht → Schwer“ (erst alle leichten, dann mittlere, dann schwere; je Stufe
  wie im Dokument). Die Wahl bleibt je Einheit/PDF gespeichert, dein Stand je
  Aufgabe bleibt beim Umschalten erhalten.
- **„3D-Modell erzeugen“** unter jedem Schritt einer Lektion (bei „Live
  ändern“): baut den Schritt als drehbares 3D-Modell. In den Einstellungen →
  KI-Modelle → **3D-Modelle** lässt sich dafür ein eigenes, stärkeres Modell
  wählen. Ist eines gewählt, **fragt die App vor jeder Nutzung nach** – mit
  grober Kostenschätzung und der Wahl „Standard-Modell“ als günstigerem Weg.
- Modelle, die `temperature` oder ein Ausgabe-Limit ablehnen, funktionieren
  jetzt trotzdem: Die App wiederholt die Anfrage einmal ohne diese Angaben.

### 6v. Tiefe Durchsicht: abgeschnittene KI-Antworten, 3D-Zylinder, Fach-Seite am Handy

Ergebnis der Durchsicht in [PROJEKTBERICHT.md](PROJEKTBERICHT.md).

- **Lange KI-Antworten brechen seltener ab.** Die App schickt jetzt das
  Ausgabe-Limit des gewählten Modells mit (aus dem OpenRouter-Katalog). Ohne
  das galt die Voreinstellung des Anbieters, bei manchen nur wenige tausend
  Tokens – dann fehlten still die letzten Aufgaben oder Schritte. Bricht eine
  Antwort trotzdem ab, erscheint ein **Hinweis**, dass am Ende etwas fehlt.
- **Freitext-Antworten: die KI begründet ihr Urteil.** Unter der Antwort steht
  kurz, was stimmt oder fehlt. Zahlenwert und Einheit müssen passen; bei
  „Nenne drei …“ reicht einer nicht.
- **3D: Zylinder und Kegel** – damit lassen sich Wellen, Achsen mit Absätzen,
  Bolzen und Rohre zeigen (eingebaute Ansicht und „In 3D ansehen“). Lang
  gestreckte Szenen füllen jetzt das Bild statt winzig in der Mitte zu stehen.
- **Fach-Seite am Handy:** Dateinamen stehen über die volle Breite (vorher
  nach ~12 Zeichen abgeschnitten), „N Aufgaben der Reihe nach“ läuft nicht
  mehr über, **Löschen steht im ⋮-Menü** statt neben der Checkbox; die Karten
  „Vorbereiten“/„Nachbereiten“ sind gleich hoch.
- **Selbst rechnen:** Eine Zahl mit Einheit (`= 175 mm`, `= 61,9 N/mm^2`)
  bestätigt die App jetzt selbst, ohne KI.
- Kleinigkeiten: Der Lern-Chat wird mit seiner Lektion gelöscht; „Δ“ erscheint
  bei den Rechen-Tasten.

### 6u. Rechenblatt in Handschrift, jeden Schritt besprechen

- **Dein Rechenweg live als Lösungsblatt**: Bei „Selbst rechnen“ steht neben
  der Aufgabe (iPad, PC) bzw. über deinen Zeilen (Handy) ein Rechenblatt, das
  jede Zeile beim Tippen in **Handschrift** zeigt – blau wie auf einem
  Lösungsblatt, mit echten **Brüchen** (`F/2`, `(a+b)/2`, `dy/dx`),
  **Hochzahlen** (`x^2`, `10^6`), **Indizes** (`M_b`, `sigma_{ba,vorh}`),
  **Wurzeln** (`√(…)`), `*` als ·, `=>` als ⇒, `<=` als ≤, griechischen
  Buchstaben (`alpha`, `sigma` …). Geprüfte Zeilen bekommen rote ✓/✗, das
  bestätigte Ergebnis wird doppelt unterstrichen. Über ⤢ lässt sich das Blatt
  groß und zoombar ansehen.
- **Jeden Schritt mit der KI besprechen** – über die Sprechblase hinter der
  Zeile, **vor oder nach dem Prüfen**: „Was mache ich in diesem Schritt?“,
  „Ist mein Ansatz sinnvoll?“, „Gib mir einen Tipp – ohne die Lösung“, nach
  einem Fehler „Warum ist das falsch?“ – oder eine eigene Frage. Die KI
  verrät Lösung und nächste Schritte nicht ungefragt; das Gespräch je Zeile
  bleibt erhalten (Punkt an der Sprechblase).

### 6t. Selbst rechnen: jeden Schritt prüfen, passende Zeichen

- **Prüfen nach jedem Schritt**: Hinter jeder Zeile bei „Selbst rechnen“
  steht ✓. Ein Tipp prüft genau diesen Schritt: Entspricht er einem Schritt
  der Musterlösung, bestätigt das die App selbst; sonst prüft die KI die
  Zeile im Zusammenhang der Zeilen davor (richtig, Fehler mit Erklärung,
  Folgefehler) – ohne die nächsten Schritte oder das Ergebnis zu verraten.
  Die Korrektur der Zeile gibt es erst auf „Korrektur zeigen“. Änderst du die
  Zeile, verschwindet die alte Prüfung.
- **Zeichen passend zur Aufgabe**: Unter den Zeilen stehen die Größen und
  Funktionen der Aufgabe (z.B. y(x), x, C) und alles, was beim Aufgabentyp
  vorkommen kann – bei Ableitungen dy/dx, d/dx, y′, y″, bei Integralen ∫, dx,
  C, bei Grenzwerten lim, →, ∞, dazu sin/cos/tan, ln, e^, Σ, ∂, ±, ≤/≥,
  griechische Buchstaben … – nur, was zur Aufgabe passt. Dazu immer = ⇒ + − ·
  / ^ ² ( ) √.

### 6s. Rechenweg selbst rechnen, Aufgabenbilder ohne Lösung

- **Neuer Modus „Selbst rechnen“** beim Rechenweg (neben „Schritt für
  Schritt“ und „Nur Ergebnis“): Du schreibst deinen eigenen Rechenweg – eine
  Zeile je Schritt, **so viele Zeilen du willst** (auch 10 statt der 4 der
  Musterlösung), mit Sonderzeichen-Tasten (=, ^, √, ∫ …) – und tippst auf
  **„Abgeben“**. Erst dann prüft die App das Ergebnis (Ergebnisfeld oder
  rechte Seite der letzten Zeile) und hakt Zeilen ab, die einem Schritt der
  Musterlösung entsprechen. **„Rechenweg Zeile für Zeile von der KI prüfen
  lassen“** bewertet jede Zeile (Fehler, Folgefehler, Korrektur) wie bei der
  Foto-Prüfung. Danebengelegen: „Lösung zeigen“ oder „Geführt weiter“.
- **Keine Meldungen mehr beim Tippen** („da fehlt noch etwas“): Ob etwas
  fehlt oder falsch ist, sagt die App erst beim Prüfen bzw. Abgeben; tippst
  du danach weiter, verschwindet die alte Rückmeldung wieder.
- **Aufgabenbilder ohne Musterlösung**: Beim Erstellen interaktiver Aufgaben
  aus einer PDF zeigt das Bild nur noch die Aufgabenstellung – steht auf der
  Folie eine Lösung, wird sie weggeschnitten bzw. abgedeckt. Die Lösung
  bleibt über „Zur Stelle im Skript/Original“ separat erreichbar. Beim
  Fragen-Import gilt dasselbe. Ältere Aufgaben: am Bild über das Stift-Symbol
  die Lösung abdecken oder wegschneiden (neu auch beim Rechenweg).
- Neu erzeugte Rechenwege lassen Rechenschritte als **Eingabefeld** statt als
  Auswahl lösen; Auswahl nur noch bei reinen Entscheidungen.

### 6r. Der Reihe nach

- **Aufgaben von vorne nach hinten lösen** – je **Einheit** oder je **PDF**
  (aus Übungsblättern und aus dem Skript erstellte Aufgaben), in der
  Reihenfolge des Dokuments. Gedacht für Stoff, der aufeinander aufbaut.
- **Der Stand bleibt gespeichert** (auch auf anderen Geräten): Hast du 1–7
  geschafft, 8 nicht und 9–11 wieder, beginnt die nächste Runde bei 8 und
  überspringt 9–11. Hörst du mitten in einer Runde auf, geht es beim nächsten
  Mal genau dort weiter.
- **„Kann ich schon“** überspringt eine Aufgabe dauerhaft. In der
  **Übersicht** siehst du jede Aufgabe mit ihrem Stand (gelöst, kann ich
  schon, nicht geschafft, offen); antippen → **ab hier neu starten** oder
  „kann ich schon“/wieder öffnen. **„Neu starten …“** fragt, ab welcher
  Aufgabe (z.B. 1 oder 5) – alles davor gilt als erledigt.
- **Wo**: Fach → Üben → „Der Reihe nach“ (der Zufallsmodus bleibt darunter),
  bei jeder PDF im Fach „N Aufgaben der Reihe nach“, neben jeder Einheit und
  im geöffneten PDF oben. Antworten zählen wie beim Üben für den Lernstand.

### 6q. Lernen – erst verstehen, dann lösen

- **In jeder Aufgabe bzw. Lektion ein Knopf „Lernen“** (unter der
  Aufgabenstellung, außerdem oben als Glühbirne auf jeder Seite). Er öffnet
  einen **Lern-Chat** zu genau dieser Aufgabe: Begriffe, die du noch nie gehört
  hast („Was macht ein inhomogenes Gleichungssystem aus?“), Ideen und
  Hintergründe – erklärt von Grund auf, mit Darstellungen und eigenen kleinen
  Beispielen.
- Die KI **verrät dabei weder Lösung noch Lösungsweg**, stellt dir keine
  Aufgaben und drängt nicht – du fragst, so lange du willst. Vorschläge wie
  „Welche Begriffe muss ich dafür kennen?“ sind einen Tipp entfernt.
- **„Ich hab’s verstanden – jetzt lösen“** führt zurück zum ersten Schritt der
  Aufgabe. Das Gespräch bleibt gespeichert und geht beim nächsten „Lernen“
  weiter.
- Der sokratische Modus beim Lösen bleibt, wie er ist.

### 6p. Lektionen live ändern

- **„Live ändern“ unter jedem Schritt** einer visuellen Lektion (auch bei
  gestellten Aufgaben): einfach hinschreiben, wie es sein soll – „zeig das als
  Graph“, „noch ein Zwischenschritt beim Integrieren“, „markier die Zeit rot“ –
  oder einen Vorschlag antippen: *Anders visualisieren*, *Zwischenschritt
  einfügen*, *Kleinschrittiger*, *Größen farbig markieren*, *Als Animation*,
  *Einfacher erklären*.
- Der Schritt wird **an Ort und Stelle** umgebaut, du bleibst auf der Seite.
  Verlangt der Wunsch mehr Schritte, wird aus einem Schritt bis zu fünf; davor
  und danach bleibt alles, wie es war. Gespeichert, mit **Rückgängig**.
- „Darstellung ändern“ bleibt für Änderungen an der ganzen Lektion.

### 6o. Aufgaben visuell lösen

- **Fach → „Aufgaben visuell lösen“**: Die KI ordnet die Aufgaben und Fragen
  des Fachs in **Aufgabentypen** (z.B. „Weg-Zeit-Funktion aus der
  Beschleunigung“). Typ antippen, **Leicht / Mittel / Schwer** und
  **Vorrechnen** oder **Sokratisch** wählen – die KI stellt eine **neue**
  Aufgabe dieses Typs (im Stil deiner Übungen) und löst sie Schritt für
  Schritt mit Animationen. Fehlt ein Typ: „Eigener Typ“.
- **Farbig markiert**: Gleiche Größen haben in allen Formeln dieselbe Farbe
  (z.B. Weg grün, Zeit rot) – so sieht man, wie sie sich beim Umformen und
  Integrieren verändern. Das gilt jetzt für alle visuellen Lektionen.
- **„Im Gespräch vertiefen“** in jedem Schritt einer Lektion öffnet einen
  Chat, der Aufgabe, Lösungsweg und deinen aktuellen Schritt kennt. Vorschläge
  wie „Lass uns das an einem einfachen Beispiel durchgehen“ oder „Markier
  alles mit dem Weg grün und alles mit der Zeit rot“ sind einen Tipp entfernt.
- Die erkannten Typen bleiben gespeichert; kommen viele Aufgaben dazu, schlägt
  die App „Neu erkennen“ vor. Gestellte Aufgaben liegen unter „Visuell lernen“.

### 6n. Einführung in die App

- **Einstellungen → Einführung → „Einführung in die App öffnen“** erklärt in
  12 Kapiteln, was die App kann und **wo** du es findest: Lernkreislauf,
  Fächer und Material, Vor- und Nachbereiten, Daily Quiz und Lernstand,
  Fragetypen, Visuell lernen, Spiele, Kalender und Fortschritt, Labor, KI
  einrichten, Geräte und Sync, Claude-Postfach.
- Erst eine Übersicht zum gezielten Springen, dann zum Durchblättern
  („Weiter“/„Zurück“, „Inhalt“ führt zurück zur Übersicht).
- Startet **nie von selbst** – nur, wenn du sie öffnest.

### 6m. Claude-Postfach

- **Claude baut Aufgaben direkt für deine App**: In einer Claude-Code-Sitzung
  schickst du Claude ein Übungsblatt, eine Altklausur oder Themen. Claude baut
  die Aufgaben genau im Format der App (alle Fragetypen und interaktiven
  Aufgaben) und legt sie in dein **Postfach**.
- **In der App**: beim Start der Hinweis „Neue Lieferung von Claude“, sonst
  unter Einstellungen → **Claude-Postfach** → „Postfach öffnen“. „Ansehen &
  übernehmen“ fragt nach dem Fach (Claudes Vorschlag ist vorausgewählt) und
  öffnet den gewohnten Import zum Prüfen; erst nach dem Speichern verschwindet
  die Lieferung aus dem Postfach. „Verwerfen“ löscht sie ohne zu übernehmen.
- **Einrichten**: Einstellungen → Claude-Postfach → „Postfach-Code erzeugen“,
  den Code Claude geben. Einmalig die Firestore-Regeln neu veröffentlichen
  (Einstellungen → Cloud-Sync → „Verbindung prüfen“ → Regeln kopieren →
  Firebase-Konsole → Firestore → Regeln). Der Code reist per Konto-Sync auf
  deine anderen Geräte; Freunde erzeugen ihren eigenen.

### 6l. Echte 3D-Ansicht

- An jeder räumlichen Szene im visuellen Lernen gibt es jetzt den Knopf
  **„In 3D ansehen“** (Würfel-Symbol): dieselbe Szene als echtes 3D mit Licht
  und Schatten, mit Finger oder Maus frei drehen, zoomen und verschieben – dazu
  Abspielen, Zeitregler, Beschriftung und mitlaufende Größe wie gewohnt.
- **Android, iPad und Browser**: öffnet sich in der App. **Windows**: im
  Standardbrowser (die Windows-App hat keine eingebaute Webansicht).
- Läuft offline: die 3D-Bibliothek (three.js, MIT-Lizenz) steckt in der App.
  Formeln in Beschriftungen erscheinen dort als lesbarer Text (z.B. „a√2/4“,
  „ΔT“, „x²“), nicht gesetzt wie in der App.
- Die KI und das Format der Szenen bleiben gleich – die App rechnet weiter
  selbst, die 3D-Ansicht zeigt es nur schöner.

### 6k. Spiele: Fehlerjagd

- **Fehlerjagd** (Fortschritt → Spiele): die KI macht aus deinen schwächsten
  Karten (zuerst das Fehlertagebuch) 6–12 kurze Aussagen, in etwa der Hälfte
  steckt ein typischer Denkfehler – verwechselte Begriffe, falsches
  Vorzeichen, vertauschte Ursache und Wirkung. **Stimmt** oder **Stimmt
  nicht**? Nach jeder Antwort steht, warum.
- Am Ende: wie viele du richtig erkannt hast, die längste Serie und die
  Karten, bei denen es gehakt hat – mit **„Diese Karten üben“** direkt ins
  normale Üben.
- Zählt bewusst **nicht** für die Ampel (eine umformulierte Aussage zu
  beurteilen ist kein echter Abruf der Karte); das Nachüben zählt dann. Braucht
  den OpenRouter-Key (Modell für Erklärungen).

### 6j. Spiele: Boss-Kampf

- **Fortschritt → Spiele (Pause)** sammelt jetzt die Spiele: den bekannten
  **Sprint** und neu den **Boss-Kampf**.
- **Boss-Kampf**: die schwächsten schon gelernten Karten eines Fachs (oder
  aller Fächer, höchstens zehn) sind der Endgegner. Jede richtige Antwort
  trifft ihn, jede falsche kostet eines von fünf Herzen – und die Karte kommt
  drei Karten später noch einmal, bis sie sitzt. Besiegt ist er, wenn jede
  Karte einmal richtig war; sonst entkommt er („Revanche“). Am Ende stehen die
  Karten, die gehakt haben.
- Jede Antwort zählt wie im Daily Quiz für Ampel und Wiederholungsplan. Keine
  Münzen, nur die eigene Zahl besiegter Bosse (reist per Sync mit, die höhere
  zählt). Neue, noch nie gelernte Karten bleiben dem Daily Quiz vorbehalten.

### 6i. Sichere Sync-Codes

- **„Sicheren Code erzeugen“** unter dem Sync-Code-Feld: ein zufälliger Code
  wie `k7mq-x2vd-9hfa-tn4e`, der sich nicht erraten lässt. Selbst gewählte
  Codes müssen jetzt mindestens 16 Zeichen haben.
- **Schon einen kurzen Code?** Er funktioniert weiter, darunter steht aber ein
  Hinweis mit **„Auf sicheren Code umziehen“**: die App lädt deinen Stand
  unter einem neuen Code hoch und zeigt ihn zum Abschreiben/Kopieren. Den
  gibst du auf den anderen Geräten ein.
- **Danach** (alle Geräte umgezogen): unter „Verbindung prüfen“ die Regeln
  kopieren und in Firebase (Firestore → Regeln) neu veröffentlichen – ab
  dann lehnt Firebase kurze Codes ab. Wer nur mit Konto synchronisiert, ist
  nicht betroffen.

### 6h. KI-Prompts in eigenen Dateien

- Die 50 festen Anweisungen an die KI (System-Prompts) stehen jetzt nach Thema
  in `lib/services/ai_prompts/` (Material, Import, Prüfen und Lernhilfen,
  Aufgaben und Labor, Visuell lernen) statt mitten im KI-Code. Am Verhalten
  ändert sich nichts – die Texte sind Zeichen für Zeichen gleich.

### 6g. Doku aufgeräumt

- Die README ist jetzt ein kurzer Überblick: installieren, erste Schritte, was
  die App kann, wo welche Doku liegt.
- Die Details stehen unverändert in [docs/FUNKTIONEN.md](docs/FUNKTIONEN.md)
  (Funktionen, Architektur, Design) und [docs/EINRICHTUNG.md](docs/EINRICHTUNG.md)
  (Einrichtung, Builds, Web-App, Signierschlüssel, Backups, Tests); die
  Änderungen der Reihe nach hier im Changelog.
- CODE_ANALYSE.md zeigt oben den aktuellen Stand aller Prüfpunkte.

### 6f. Eigener Signierschlüssel (vorbereitet)

Die Android-App war mit dem öffentlichen Debug-Schlüssel aus dem Repo signiert
– damit könnte jeder eine APK bauen, die Android als Update von Lernen annimmt.
Ein eigener Schlüssel ist vorbereitet (aktiv, sobald er in den GitHub-Secrets
liegt); wechselt er, erklärt die App die einmalige Neuinstallation statt eines
Updates, das Android ablehnen würde. Einrichtung:
[docs/EINRICHTUNG.md → Eigener Signierschlüssel](docs/EINRICHTUNG.md#eigener-signierschlüssel).

### 6e. KI-Anfragen: automatisch erneut versuchen, klare Fehler

- **Überlastet oder kurz weg** (429 „zu viele Anfragen“ – bei kostenlosen
  Modellen häufig –, 502/503 Anbieter nicht erreichbar, 408/504
  Zeitüberschreitung, abgerissene Verbindung): die App versucht es nach 3 und
  nach 8 Sekunden noch einmal selbst (nennt der Server eine Wartezeit, gilt
  die, höchstens 30 s). Auch Fehler, die OpenRouter mitten in einer sonst
  normalen Antwort meldet, zählen dazu.
- **Klare Meldung statt Roh-Text**: z.B. „OpenRouter lehnt den API-Key ab
  (401) – bitte in den Einstellungen prüfen“, „Kein Guthaben mehr (402)“ oder
  „Zu viele Anfragen (429) – auch nach 3 Versuchen …“. Die vollständige
  Antwort bleibt dort, wo die App Details zeigt (z.B. beim Fragen-Import).

### 6d. Updates nur vom App-Branch

- **Android- und Windows-Builds** laufen weiter auf jedem Branch (mit Tests,
  Download am Actions-Lauf), aber **als Update veröffentlicht** (Releases
  `android-latest`/`windows-latest`, aus denen die App ihre Updates holt) wird
  nur noch vom App-Branch `claude/neue-lern-app-fokus-ej3k48`. Vorher landete
  jeder Experimentier-Branch als Update auf den Geräten.
- Läufe desselben Branches warten aufeinander – ein älterer Build kann den
  Release eines neueren nicht mehr überschreiben.

### 6c. Web-App fürs iPad (und jeden Browser)

Adresse: **<https://nphjfvp.github.io/Lernen/>** – bei jedem Push automatisch
auf dem neuesten Stand (Workflow „Web-App“, `.github/workflows/web-app.yml`,
mit denselben Tests wie Android/Windows davor).

- **Auf dem iPad/iPhone**: in Safari öffnen → **Teilen → Zum Home-Bildschirm**.
  Dann startet sie im Vollbild wie eine App, und Safari behält die Daten
  dauerhaft (normale Websites löscht Safari nach 7 Tagen ohne Besuch).
- **Daten**: liegen im Browser des Geräts; mit Konto-Anmeldung laufen sie per
  Sync wie gewohnt zwischen Pixel, PC und iPad.
- **Einmalig einrichten**: GitHub → Settings → Pages → Source „GitHub Actions“.
  Für die Google-Anmeldung in Firebase → Authentication → Settings →
  Autorisierte Domains `nphjfvp.github.io` eintragen.
- **Fürs iPad angepasst**: eigenes App-Icon, Ladeanzeige beim ersten Start,
  Farben passend zur App (hell/dunkel), Bitte um dauerhaften Speicher. Auf
  breiten Bildschirmen (iPad quer, großes Fenster – auch unter Windows) stehen
  die Hauptbereiche mittig statt über die ganze Breite gezogen.
- **PDFs im Browser**: liegen in einem eigenen Speicher und werden erst
  geladen, wenn man sie öffnet – vorher steckten sie in der App-Datenbank,
  die der Browser beim Start komplett in den Arbeitsspeicher lädt (bei vielen
  Vorlesungen wurde die App auf dem iPad langsam oder von Safari beendet).
  Schon gespeicherte PDFs ziehen beim ersten Start einmalig um.
- **Interaktive Fragen („Interaktiv“, html) im Browser**: laufen jetzt auch
  dort – in einem abgeschotteten Fenster ohne Zugriff auf die App oder das
  Internet (vorher kam im Browser nur die Karteikarte zum Umdrehen).
- **Geht im Browser nicht**: Lernerinnerungen und das Startbildschirm-Widget
  (nur Android). KI-Anfragen laufen nicht weiter, wenn man die App verlässt –
  solange eine läuft, hält die App deshalb den Bildschirm an (kein
  automatisches Sperren; Safari ab iOS 16.4, Chrome, Edge).

### 6b. Animationen laden zuverlässiger

- **Toleranter beim Einlesen**: Schreibt die KI Szenen leicht anders als
  verlangt (z.B. `pos`/`size`/`from`–`to`, „square“, „triangle“, Gruppen,
  `objects` statt `elements`, Darstellung direkt am Schritt statt unter
  `show`), wird das jetzt verstanden. Ungültige Zahlen (NaN) werden ignoriert.
- **Ein kaputtes Teil reißt nicht die ganze Szene mit**: Jedes Element (2D und
  3D) wird einzeln gezeichnet – scheitert eines, fehlt nur dieses.
- **Kein stilles Verschwinden mehr**: Lässt sich eine Darstellung nicht laden,
  steht am Schritt „Die Darstellung ließ sich nicht laden: …“ (mit Grund) und
  **Neu erzeugen** schickt die KI mit vorausgefülltem Wunsch noch einmal los.
  Im Chat gibt es dafür **Nochmal zeigen**.

### 6a. Absturz beim Lernpfad (Android) behoben, Fehler mit Code

- **Ursache**: Die Hintergrund-Übertragung der KI-Anfragen (WorkManager) darf
  einem Job höchstens 10 KB mitgeben – der Lernpfad (und andere große
  Anfragen) schickt viel mehr. Die Bibliothek hat das nicht abgefangen, die
  App wurde beendet.
- **Jetzt**: Kleine Anfragen gehen wie bisher direkt mit, große als Datei
  (im Job steht nur der Pfad) – sie laufen weiter im Hintergrund, ohne Grenze.
- **Wird die App doch mitten in einer KI-Anfrage oder beim Einlesen der PDFs
  beendet**, meldet der nächste Start das mit **Fehlercode KI-HG-01**,
  Aufgabe, Größe und Zeitpunkt (Details kopierbar) – und KI-Anfragen laufen in
  dieser Sitzung ohne Hintergrund-Dienst.
- **Sonstige Fehler der App** erscheinen als Hinweis „Fehler APP-XXXX: …“ mit
  „Details“ (kopierbar) statt still zu verschwinden.

### 5zz. Visueller Chat – frei fragen, ohne PDF

Ganz oben in **„Visuell lernen“: „Frag einfach – die KI erklärt mit Bildern“**:

- Eine Frage eintippen (oder einen Vorschlag antippen) – ohne PDF, ohne
  Thema vorher festzulegen. Je Nachricht wählst du **Visuell**,
  **Schriftlich** oder **Beides**.
- Die Antworten kommen im Chat und können alles zeigen, was die Lektionen
  können: 2D-Szenen, 3D-Modelle, Graphen mit Tangente/Fläche, Fahrzeug (Auto,
  Rakete …), Umformungen in Zeitlupe – Formeln echt gesetzt.
- **Rückfragen** beziehen sich auf das Gespräch („und wenn die Masse doppelt so
  groß ist?“).
- **„Als Lektion speichern“** (Hut oben): Aus dem Gespräch wird eine richtige
  Lektion mit Schritten und Übung.
- Gespräche werden gespeichert und synchronisiert (Sync-Version 8); die
  letzten stehen zum Fortsetzen unter dem Knopf.

### 5zy. Visuell lernen: Darstellung in der App ändern, Formeln in Szenen

- **„Darstellung ändern“** unter jedem Schritt (und beim Ergebnis bzw. in der
  Kurzfassung „Ändern“): Wunsch eintippen oder einen Vorschlag antippen
  („Formeln richtig setzen“, „Übersichtlicher“, „Anderes Beispiel“, „Rakete
  statt Auto“, „Mehr Zwischenschritte“, „Als 3D-Modell“) und wählen: **nur
  dieser Schritt** oder **ganze Lektion**. Die KI baut um – auch groß (anderes
  Beispiel inkl. Übung) – alles andere bleibt. Gespeichert, mit
  **„Rückgängig“**.
- **Formeln in Szenen**: Texte mit `$…$` in 2D- und 3D-Szenen werden jetzt
  als echte Formeln gesetzt (vorher erschienen sie als Klartext mit `$`).
- **Fahrzeug wählbar**: Statt des Autos kann eine Rakete, ein Fahrrad, Zug,
  Läufer, Ball, Flugzeug, Boot, Lkw, Bus, eine Schnecke oder ein beliebiges
  Emoji fahren – die Bewegung rechnet die App weiter exakt aus der Funktion.

### 5zx. Kaputtes JSON der KI wird automatisch repariert

„Antwort der KI konnte nicht als JSON gelesen werden“ kommt jetzt kaum noch:

- **Erst repariert die App selbst** (ohne neue Anfrage): Text oder Codefences
  um das JSON, einfache Backslashes in LaTeX, echte Zeilenumbrüche/Tabs und
  Anführungszeichen in Texten, überzählige Kommas und **abgeschnittene
  Antworten** (offener Text/Klammern werden geschlossen, ein halber letzter
  Eintrag fällt weg).
- **Klappt das nicht, geht die Antwort samt Fehlermeldung einmal automatisch an
  die KI zurück** („gib genau das als gültiges JSON zurück“) – du musst nichts
  neu eingeben. Erst wenn auch das scheitert, kommt eine Fehlermeldung.
- Gilt für alle KI-Funktionen und auch für **eingefügtes JSON einer externen
  KI** (Fragen „JSON einfügen“, interaktive Aufgaben per JSON) – dort mit
  hinterlegtem Key.

### 5zw. Lernpfad: ein ganzes Semester visuell lernen

Unter **„Visuell lernen“ → „Lernpfad erstellen“**:

- **Mehrere Vorlesungen** (PDFs des Fachs ankreuzen und/oder hochladen) oder
  eine lange – optional mit Schwerpunkt, Detailgrad und Erklären/Sokratisch.
- Die KI liest alles in Abschnitten, sammelt die Themen und **ordnet sie zu
  einem Lernpfad**: Grundlagen zuerst, was baut worauf auf, je Thema ein
  **Übergang** („warum jetzt, was brauchen wir von vorher“). Reine
  Organisation fällt weg, zu kleine Themen werden zusammengelegt. In der
  Vorschau kannst du Themen weglassen, dann speichern.
- **Lektionen entstehen nacheinander** – beim Öffnen eines Themas (oder „Alle
  vorbereiten“). Jede beginnt mit einem **Rückblick**: was aus den früheren
  Themen gebraucht wird (die KI bekommt deren Kurzfassungen) und warum es jetzt
  darauf aufbaut.
- **Ausführlich oder Kurzfassung**: Jede Lektion hat eine Kurzfassung
  (Kernpunkte, wichtigste Formel, eine Darstellung) zum schnellen
  Wiedereinsteigen – oben umschaltbar oder im Pfad direkt mit „Kurz“.
- **Fortschritt**: „Abschließen – weiter mit …“ am Ende jeder Lektion hakt das
  Thema ab; „Weiter mit …“ führt zum nächsten. Erledigt-Haken lassen sich auch
  von Hand setzen. Lernpfade werden synchronisiert (Sync-Version 7); Fortschritt
  von zwei Geräten wird zusammengeführt.

### 5zv. KI läuft im Hintergrund weiter (Android) und mehr Themen je PDF

- **App kurz verlassen bricht nichts mehr ab (Android)**: Android friert Apps
  im Hintergrund ein – dabei riss die Verbindung zu OpenRouter ab. Jetzt laufen
  alle KI-Anfragen als Hintergrund-Job des Systems (WorkManager) weiter; die
  Antwort ist da, wenn du zurückkommst. Gilt für alles mit KI (Lektionen,
  Themenliste, Importe, Erklärungen …). Klappt der Hintergrund-Weg einmal nicht,
  geht die Anfrage automatisch auf dem normalen Weg raus.
- Grenze: Wird die App ganz geschlossen (weggewischt), läuft die gerade
  laufende Anfrage zwar noch zu Ende, die App kann das Ergebnis danach aber
  nicht mehr übernehmen.
- **Themenliste ohne feste 8er-Grenze**: Lange PDFs werden in Abschnitten
  gelesen (je etwa 30.000 Zeichen bzw. 40 Seiten), damit auch der hintere Teil
  vorkommt; je Abschnitt bis zu etwa ein Thema pro 2 Seiten (4–15). Gleiche
  Themen aus mehreren Abschnitten werden zusammengelegt.

### 5zu. Visuell lernen: räumliche Szenen (3D), wo es nötig ist

Ergänzung zu den 2D-Szenen – **2D bleibt die erste Wahl**, 3D nimmt die KI nur,
wenn der räumliche Aufbau das Wesentliche ist:

- **Elementarzellen** (krz, kfz, hdp), **Packungsdichte** (Atome wachsen, bis
  sie sich berühren – die Packungsdichte läuft als Wert mit), **Lücken** im
  Gitter, **Gleitebenen und -richtungen**, Moleküle, Kräfte im Raum.
- Bausteine: Kugeln, Linien, Pfeile, Quader, ebene Flächen und Text im Raum,
  mit Schlüsselbildern (Position, Radius, Deckkraft, Farbe, „wird gezeichnet“)
  und Raster für ganze Gitter; Beschriftungen im Zeitverlauf.
- Bedienung wie beim Würfel der Kristallgitter-Aufgaben: **ziehen zum
  Drehen**, ◀ ▶ in 15°-Schritten, „Ansicht“ setzt zurück; optional dreht sich
  die Szene beim Abspielen langsam mit.
- Funktioniert in Lektionen, Rückfragen und im sokratischen Modus.

### 5zt. Fragen markieren und aus Fragen visuell lernen

- **Markieren im Daily Quiz**: Oben neben dem Fach sitzt ein Lesezeichen. Damit
  markierst du die aktuelle Frage als **„Fehler in der Frage“** (z.B. falsche
  Musterlösung, unklare Option) oder **„Merken“** – jeweils mit optionaler
  Notiz. Das Symbol zeigt den Stand (rot = Fehler, gefüllt = gemerkt);
  nochmal tippen ändert oder entfernt die Markierung.
- **„Markierte Fragen“** im Fach: alle Markierungen, filterbar nach Fehler
  oder Gemerkt, mit **Bearbeiten** (Frage korrigieren, danach Markierung
  entfernen), **Visuell erklären**, **Ändern** und **Entfernen**. Die
  Markierungen werden mit synchronisiert.
- **„Visuell erklären“ aus einer Frage** (nach dem Beantworten bei den
  Lernhilfen und in „Markierte Fragen“): Die KI baut aus Frage, Lösung,
  Erklärung und der Stelle im Skript eine Lektion wie in „Visuell lernen“ –
  wahlweise erklärt oder sokratisch, mit Animation und Übung. Sie wird im Fach
  gespeichert und gehört zur Frage: beim nächsten Mal **„Öffnen“** ohne neue
  KI-Anfrage (oder neu erstellen).
- Sync-Datenformat jetzt Version 6 – alle Geräte aktualisieren.

### 5zs. Visuell lernen: Themenliste bei mehreren PDF-Seiten

Wie bei den interaktiven Aufgaben schaut die KI bei einem **Seitenbereich oder
der ganzen PDF** erst, was drinsteckt:

- **„Themen finden“** listet die Themen der Auswahl mit Seiten, einem Satz
  Inhalt und einer **Idee, wie die App es zeigt** („So: Atome im Gitter
  schwingen stärker …“).
- Was sich **kaum sinnvoll animieren** lässt (reine Aufzählungen, Literatur,
  Organisatorisches), ist markiert – mit Grund – und nicht vorausgewählt.
- Du hakst an, was du willst → **je Thema eine eigene Lektion** mit genau
  dessen Seiten und der Darstellungs-Idee. Mehrere kleinere Anfragen statt
  einer riesigen: bessere Lektionen und seltener „KI braucht länger“.
- Eine Lektion öffnet sich gleich; bei mehreren stehen sie unten in der Liste.
  Scheitert ein Thema, bleiben die anderen erhalten (mit Hinweis).
- Eine einzelne Seite oder ein Thema ohne PDF geht wie bisher direkt.

### 5zr. Visuell lernen für jedes Fach: freie Animationen

Bisher konnte „Visuell lernen“ nur Auto, Funktionsgraph und Umformung – darum
landete die KI oft beim Auto-Beispiel, auch wenn es gar nicht um Mathe ging.
Jetzt wählt sie die Darstellung **frei nach dem Thema**:

- **Freie Szenen**: Die KI zeichnet mit Kreisen (z.B. Atome), Rechtecken
  (Körner, Bauteile), Linien, Pfeilen (Kräfte), Flächen, Kurvenzügen und Text –
  und bewegt sie über Schlüsselbilder (Position, Größe, Farbe, Drehung,
  Durchsichtigkeit, eine Kurve, die nach und nach gezeichnet wird).
  - **Raster** für Gitter (z.B. 6 × 4 Atome mit einer Angabe).
  - **Beschriftungen**, die zur Bewegung wechseln.
  - Eine **mitlaufende Größe** neben dem Zeitregler (z.B. „Temperatur =
    460 °C“).
- Beispiele: Atome, die beim Erwärmen stärker schwingen (Wärmeausdehnung), eine
  wandernde Versetzung, wachsende Körner, Diffusion, Kräfte an einem Balken,
  eine Abkühlkurve, die entsteht.
- Das **Auto nur noch bei Bewegungen**; Graphen und Umformungen weiterhin, wo
  sie passen. Mit PDF hält sich die KI an deren Inhalt und Beispiele.
- Die Übung sucht auch bei eher qualitativen Themen eine prüfbare Frage (Anzahl,
  Anteil, Abschätzung). Szenen gibt es auch in Rückfragen und im sokratischen
  Modus.

### 5zq. Visuell lernen: Erklären oder sokratisch

Beim Erstellen einer Lektion (und jederzeit oben in der Lektion umschaltbar)
wählst du, **wie** du lernst:

- **Erklären** – wie bisher: jeder Schritt wird erklärt, gezeigt und simuliert.
- **Sokratisch** – du erarbeitest dir jeden Schritt **selbst**:
  - Der Schritt bleibt zunächst verdeckt. Du siehst das Auto bzw. den Graphen
    vom Stand davor und eine **Leitfrage** (z.B. „Wie könntest du aus dem Weg
    ablesen, wie schnell das Auto gerade ist?“).
  - Du antwortest in eigenen Worten. Die KI prüft, würdigt, was stimmt, zeigt
    Widersprüche auf und stellt eine kleinere Frage – **ohne die Lösung zu
    verraten**. Dabei kann sie dir in der Simulation etwas zum Beobachten zeigen
    (z.B. die Tangente).
  - **„Tipp“** gibt einen konkreteren Hinweis, **„Auflösen“** deckt den Schritt
    auf.
  - Hast du es selbst herausgefunden: **„Selbst herausgefunden!“** – dann
    erscheinen Erklärung, Formel, Umformung und Simulation des Schritts als
    Bestätigung.
- Die Wahl wird an der Lektion gemerkt.

### 5zp. KI braucht länger: „Weiter warten“ statt Abbruch

- Antwortet OpenRouter 3 Minuten lang nicht, bricht die App nicht mehr einfach
  ab, sondern fragt: **„Weiter warten“** oder **„Abbrechen“**. Die Anfrage
  läuft dabei weiter – nichts wird neu gestartet oder doppelt bezahlt.
- Kommt die Antwort, während der Dialog offen ist, schließt er sich von selbst.
- Nach weiteren 3 Minuten fragt die App erneut. Laufen mehrere Anfragen
  gleichzeitig, gibt es nur einen Dialog.
- Typische Gründe für lange Wartezeiten: viele Seiten oder Bilder auf einmal,
  sehr lange Antworten (viele Karten), „denkende“ Modelle oder ein
  ausgelastetes Modell bei OpenRouter.

### 5zo. Visuell lernen

Im Fach unter **„Visuell lernen“** erklärt die App Mathe, Physik & Co. mit
bewegten Bildern statt nur Text:

- **Thema oder PDF**: Ein eigenes Beispiel bzw. Thema eintippen (z. B.
  „Ableitung mit einem Auto erklären“) oder leer lassen – dann sucht die KI
  selbst ein passendes Beispiel. Optional eine PDF aus dem Fach wählen oder neu
  hochladen und festlegen: **eine Seite, ein Bereich oder die ganze PDF**.
- **Detailgrad**: Kurz, Normal oder Ausführlich.
- **Lektion Schritt für Schritt**: Jeder Schritt erklärt, *warum* man ihn macht,
  *welche Formel* benutzt wird und *was das für das Beispiel bedeutet*. Dazu:
  - ein **simuliertes Auto** (Weg aus s(t) oder aufsummiert aus v(t)), mit
    Geschwindigkeitspfeil und Anzeige von Weg und Tempo,
  - **Funktionsgraphen** mit wanderndem Punkt, **Tangente** (Steigung =
    Ableitung) und **Fläche** (Integral),
  - **Umformungen langsam nacheinander** (z. B. von Δy/Δx zu dy/dx), vor- und
    zurückspulbar.
  Die KI liefert nur die Terme – alle Werte, Ableitungen und Flächen rechnet
  die App selbst nach.
- **Rückfrage zu jedem Schritt**: „Frage zu diesem Schritt“ – und wählen, ob
  die Antwort **visuell, schriftlich oder beides** sein soll (z. B. „Warum ist
  y′ = dy/dx?“ → die Umformung wird gezeigt und erklärt).
- **Danach selbst rechnen** wie bei den Rechenweg-Aufgaben. Bei einem Fehler:
  **„Simulieren“** zeigt, was deine Antwort in echt bedeuten würde (zweites,
  halb durchsichtiges Auto bzw. zweite Kurve neben der richtigen), **„Warum
  falsch?“** erklärt den Fehler visuell und schriftlich.
- Lektionen werden im Fach gespeichert und synchronisiert (Sync-Version 5 –
  alle Geräte aktualisieren).

### 5zn. Lerneinheiten zu den falschen Fragen nach dem Daily Quiz

- Ist das Daily Quiz geschafft und war heute etwas falsch (auch wenn es in der
  Wiederholung danach klappte), bietet die App **Lerneinheiten** dazu an –
  oder „Nein danke“.
- **Nach Fächern sortiert**, nicht durcheinander: erst alle Fragen eines
  Fachs, dann das nächste (Fach-Leiste oben). Je Frage: die Frage, die richtige
  Antwort und die kurze Lerneinheit (von der KI, an der Karte gespeichert, mit
  Fundstelle im Skript).
- Jede Lerneinheit lässt sich **überspringen**, ebenso der Rest eines Fachs;
  „Beenden“ bricht ganz ab.
- Nach den Lerneinheiten eines Fachs: **die Fragen nochmal versuchen** – danach
  „x von y richtig“ und die falschen erneut. Das zählt nicht für die Planung
  (die Karten wurden heute schon bewertet).
- Erledigt oder abgelehnt, erscheint das Angebot an dem Tag nicht wieder.

### 5zm. Zustandsdiagramm-Aufgaben 1:1 wie auf dem Blatt

Beispiel Blatt 6, Aufgabe 1 (Pb-Sn mit gemessener Abkühlkurve):

- **Alle Teilaufgaben in einer Karte**, in der Reihenfolge des Blatts – auch
  Wissens- und Erklärfragen („Um welchen Typ von Zweistoffsystem handelt es
  sich?“, „Schlagen Sie ein Verfahren vor …“) als Teil „Frage“: mit Auswahl
  (geprüft) oder Freitext mit Musterantwort zum Selbstbewerten.
- **Gegebene Abkühlkurve**: Ist statt einer Temperatur eine gemessene Kurve
  abgebildet, zeigt die App diese Kurve (Knick, Haltepunkt); man liest selbst
  ab, die Temperatur steht nicht mehr im Text.
- **Werte vom Blatt statt aus dem Lehrbuch**: Die KI soll alle Eckdaten aus dem
  abgebildeten Diagramm ablesen, auch wenn es vom Lehrbuch abweicht.
- **Beschriftung wie im Skript**: unter der eutektischen Linie wahlweise nach
  Gefüge („Eutektikum + α-MK“ / „Eutektikum + β-MK“, gestrichelt getrennt).
  Abkühlkurven tragen die Namen vom Blatt („100 % Pb, 0 % Sn“, „Eutektische
  Legierung“).
- Die Abbildung des Blatts wird an die Karte gehängt.

### 5zl. Gefüge skizzieren (Freihand mit KI-Bewertung) und Bilder als Antworten

- **Neuer Aufgabentyp „Freihand-Skizze“**: frei zeichnen – z.B. das Korngefüge
  vor und nach dem Walzen, nach primärer und sekundärer Rekristallisation,
  Perlit, eine Versetzung. Mehrere Zeichenflächen nebeneinander (Chips oben),
  Rückgängig/Leeren, oder **Foto der Papier-Skizze** statt Zeichnung.
- **„Von der KI prüfen lassen“**: Die Zeichnung geht als Bild an das
  Bild-Modell (Einstellungen) und wird an den hinterlegten **Kriterien**
  bewertet (je Kriterium ✓/✗/? mit Kommentar und kurzer Rückmeldung). Die
  Kriterien bleiben bis dahin verborgen. Nicht bestanden → ergänzen und
  nochmal prüfen (zählt dann als „Schwer“).
- **„Selbst prüfen“** (auch ohne KI-Key): Kriterien und Musterlösung abhaken;
  nicht alles getroffen zählt als „Nochmal“. Probeklausur: „Antwort abgeben“
  lässt die KI werten.
- Übernehmen per „Aufgabe übernehmen“ („Freihand“), aus dem ganzen Dokument
  oder per JSON-Import; im Editor Flächen, Kriterien (Pflicht/optional, je
  Fläche) und Beschreibung der Musterskizze.
- **Bilder als Antwortoptionen** bei Single-/Multiple-Choice (z.B.
  „Welches Gefügebild zeigt …?“): Beim PDF-Import mit Seitenbildern schneidet
  die App das Bild jeder Option aus der Seite aus; im Karten-Editor lässt sich
  je Option ein Bild hinzufügen oder entfernen. Beim Lernen werden die Bilder
  groß angezeigt (Lupe zum Vergrößern).
- Sync-Datenversion 4: ältere App-Versionen zeigen Freihand-Aufgaben als
  Karteikarte und Bild-Optionen nur mit ihrer Beschriftung.

### 5zk. Zustandsdiagramme (Zweistoffsysteme)

Neuer Aufgabentyp **„Zustandsdiagramm“** für Werkstoffkunde (z.B. Blei-Zinn,
Kupfer-Silber oder die Stahlecke des Eisen-Kohlenstoff-Diagramms):

- Die KI liest nur die **Eckdaten** ab: Schmelzpunkte, eutektischer
  (eutektoider) Punkt, maximale Löslichkeiten, bei Bedarf Zwischenpunkte
  gekrümmter Linien. Das Diagramm zeichnet und **rechnet die App selbst**.
- Teilaufgaben: **Phasen** an einem Punkt wählen, **Hebelgesetz** (die beiden
  Enden im Diagramm antippen, Anteile eintragen – Folgefehler aus falsch
  abgelesenen Werten werden erkannt), **Gefügeanteile** unter der eutektischen
  Temperatur, **Abkühlkurven** zeichnen (eine Kurve je Legierung, geprüft an
  Knicken und Haltepunkten), **Zusammensetzung** zu einer Liquidustemperatur,
  **maximale Löslichkeit**, **eutektische Linie**, **Gebiete benennen** und
  **Gebiet im Diagramm zeigen**.
- Ablesetoleranz 3 % der Achse, bei Anteilen 5 Prozentpunkte. Tipps in zwei
  Stufen, „Lösung zeigen“, Probeklausur ohne Rückmeldung.
- Übernehmen per Foto/Text („Aufgabe übernehmen“ → „Zustandsdiagramm“), aus dem
  ganzen Dokument oder per JSON-Import einer externen KI. Im Editor lassen sich
  alle Eckdaten und Teilaufgaben ändern; die Vorschau zeigt Diagramm und
  Musterlösung.
- Sync-Datenversion 3: Ein Gerät mit älterer App zeigt diese Aufgaben nur als
  Karteikarte (mit Musterlösung) und meldet, dass ein Update nötig ist.

### 5zj. Skizzen mit mehreren Kurven, Haltepunkten und Knicken

Der Typ „Diagramm skizzieren“ kann jetzt mehr:

- **Mehrere Kurven im selben Diagramm**, jede mit Namen und eigener Farbe
  (Abkühlkurven für 10/20/61,9/100 % Sn, Hall-Petch-Geraden für T₁/T₂ bzw.
  ε₁/ε₂, Härteverläufe für T₁ < T₂ < T₃, Streckgrenze und Bruchdehnung über der
  Glühtemperatur). Beim Lernen wählt man oben die Kurve und zeichnet sie.
- **Haltepunkt** (waagerechtes Stück bei einer Temperatur, z.B. 183 °C) und
  **Knick** (deutlicher Steigungswechsel, z.B. an der Liquidus) als Merkmale.
- **Vergleiche zwischen Kurven**: liegt über/unter, parallel verschoben,
  steiler als, Maximum früher bzw. höher als.
- Im Editor: „Weitere Kurve im selben Diagramm“, Name und Musterkurve je
  Kurve, bei jedem Merkmal die Kurve (und bei Vergleichen die zweite Kurve).
  Umbenennen nimmt die Merkmale mit.
- Eine einzelne Kurve wird wie bisher gespeichert – ältere App-Versionen
  zeigen auch Skizzen mit mehreren Kurven (dann nur mit der ersten).

### 5zi. Aufgaben von einer externen KI importieren (JSON)

Wer lieber ChatGPT, Gemini oder Claude.ai das Übungsblatt lesen lässt, kann
deren Ergebnis direkt importieren:

- **Import-Knopf** (⬆ „Aufgaben importieren“): in „Aufgabe übernehmen“ oben
  rechts und unter der Eingabe, im Aufgaben-Ordner und in „Fragen aus PDF
  importieren“ („JSON importieren“).
- **Prompt kopieren** → in die externe KI einfügen, Blatt anhängen. Der Prompt
  beschreibt dasselbe Format wie die App-KI (Rechenweg, Terminierung,
  Kristallgitter, Stückliste, Skizze, Zustandsdiagramm, Freihand-Skizze) und liefert für alles andere gleich die
  **fertige Quizfrage** mit (Auswahl, Lücken, Freitext, Tabelle, Zuordnen).
- **JSON-Datei hochladen** oder die Antwort einfügen. Auch eine Liste
  fertiger Fragen (Format aus „JSON einfügen“ im Nachbereiten) geht.
- Danach wie gewohnt: die App rechnet alles selbst nach. Fertige Fragen werden
  zusammen mit den Aufgaben gespeichert, „Ausprobieren“ zeigt sie wie im Quiz.
- **Auf Richtigkeit prüfen**: eine zweite KI (Modell „Gegenprüfung“) rechnet
  jede Aufgabe und Frage nach, meldet Fehler mit Erklärung und schlägt eine
  Korrektur vor („Korrektur übernehmen“ – die App prüft sie wieder selbst).
- **Vorlesung zuordnen**: wählt man eine Vorlesung (Folien-PDF des Fachs),
  bekommen die Aufgaben deren Einheit, und nach dem Speichern sucht die KI in
  genau dieser Vorlesung, wo die Lösung erklärt wird („Im Skript“). Ohne Wahl
  werden Aufgaben aus Übungsblättern wie bisher mit dem Skript abgeglichen.

### 5zh. Interaktive Aufgaben aus einem ganzen Dokument

Statt jede Aufgabe einzeln zu fotografieren, liest die KI ein ganzes
Übungsblatt (oder eine Altklausur) und macht daraus interaktive Aufgaben –
Rechenweg, Terminierung, Kristallgitter, Stückliste oder Diagramm-Skizze.
Man kann ihr sagen, welche: z.B. **„alle Mathe-Aufgaben als Rechenweg“**.

- **Wo**: im Fach unter „Fragen aus PDF importieren“ oben auf „Interaktive
  Aufgaben“ umschalten; im Menü (⋮) einer PDF „Interaktive Aufgaben daraus
  erstellen“; direkt nach dem Hochladen über „Interaktive Aufgaben“ in der
  Meldung; im Nachbereiten im Modus „Fragen importieren“ mit dem Schalter
  „Als interaktive Aufgaben“.
- **Wunsch und Art**: ein freies Feld „Welche Aufgaben?“ (leer = jede, die
  sich interaktiv machen lässt) und optional eine feste Art. Aufgaben, die
  nicht zum Wunsch passen, lässt die KI ganz weg.
- **Fortlaufend gelesen**: je zwei neue Seiten plus die Seite davor als
  Kontext – eine Aufgabe über den Seitenumbruch bleibt ganz, und keine wird
  doppelt übernommen. Ein fehlgeschlagener Abschnitt bricht den Rest nicht ab
  und steht als Hinweis oben.
- **Prüfen und speichern**: die Funde öffnen sich in „Aufgabe übernehmen“ –
  jede mit ihrer Seite („S. 3 · …“), ihrem Blatt (für „Im Aufgabenblatt
  ansehen“) und dem Seitenbild. Wie gewohnt: bearbeiten, abwählen, als normale
  Frage erstellen oder auf die Sammelliste „Noch nicht interaktiv“ setzen.
  Hochgeladene PDFs werden dafür als Übung im Fach abgelegt.

### 5zg. Zwei Geräte mit unterschiedlicher App-Version

Läuft auf einem Gerät noch eine ältere Version, kennt sie neue Aufgabentypen
(Stückliste, Skizze …) nicht: sie zeigt sie als Karteikarte und speichert sie
beim Lernen auch so. Jetzt:

- **Der Abgleich meldet es**: „Ein anderes Gerät hat zuletzt mit einer älteren
  App-Version abgeglichen – bitte dort aktualisieren“ (bzw. umgekehrt). Dafür
  trägt jeder Sync-Stand das Datenformat (`dataVersion`) mit.
- **Solche Karten werden repariert**: eine „Karteikarte“, die noch die Daten
  einer interaktiven Aufgabe enthält, ist beim nächsten Laden wieder die
  interaktive Aufgabe.
- **Nichts wird mehr gelöscht, nur weil die andere Version etwas nicht kennt**:
  fehlt im Cloud-Stand eine ganze Liste (z.B. „Noch nicht interaktiv“), weil
  die ältere Version sie nicht hochlädt, bleibt sie auf diesem Gerät erhalten.
- Kennt **diese** Version eine Aufgabe nicht (von einer neueren erstellt),
  steht im Quiz ein Hinweis „bitte aktualisieren“ statt einer stillen
  Karteikarte.

### 5zf. Diagramm skizzieren

Neuer Aufgabentyp **Diagramm skizzieren** für Aufgaben wie „Skizzieren Sie die
Längenänderung über der Temperatur (Sprung bei 911 °C)“, „Zeichnen Sie die
Spannungs-Dehnungs-Kurve mit R_p0,2, R_m und A“ oder „Skizzieren Sie die
Potentialkurve“. Die KI liefert beim „Aufgabe übernehmen“ die **Achsen**, eine
**Musterkurve** und die **Merkmale**, auf die es fachlich ankommt – geprüft wird
in der App, **grob statt pixelgenau**:

- **Zeichnen** mit Finger oder Maus direkt in die vorgegebenen Achsen (ein
  Sprung darf ein neuer Strich sein), **Rückgängig** / **Alles löschen**.
- **Markieren**: Kennwert wählen (z.B. R_m, A, r₀) und die Stelle antippen.
- **Prüfen** hakt jedes Merkmal ab: steigt/fällt/verläuft gerade in einem
  Bereich, Sprung nach unten/oben an einer Stelle („Der Sprung liegt bei ≈ 846
  statt bei 911“), Maximum/Minimum (auch „unter 0“), Anfang/Ende (Bruch),
  Annäherung an einen Wert (Asymptote), Asymmetrie („links steiler als
  rechts“) und Markierungen am richtigen Ort (am Maximum, am Ende, auf der
  Kurve vor dem Maximum …). Jede Rückmeldung nennt die Bedeutung („krz → kfz,
  dichter gepackt“).
- Danach erscheint die **Musterkurve grün gestrichelt** zum Vergleich.
  **Tipps** nennen die Merkmale nach und nach, „Lösung zeigen“ listet sie auf.
- Verlangt die Aufgabe zusätzlich „Erläutern Sie …“, legt die KI dafür einen
  **eigenen Freitext-Entwurf** an („Passt als normale Frage“).
- **Bearbeiten**: Achsen (von/bis, Beschriftung, Zahlen an/aus), Musterkurve als
  Punkte („x; y“, Leerzeile = neuer Strich), Merkmale mit Stelle, Toleranz und
  Rückmeldung. Die Vorschau zeichnet die Musterkurve und warnt, wenn sie ein
  eigenes Merkmal nicht erfüllt (dann stimmt Merkmal oder Kurve nicht).

### 5ze. Stücklisten aus dem Erzeugnisbaum

Neuer Aufgabentyp **Stückliste** (Produktionsmanagement): aus einem
Erzeugnisbaum die **Mengenübersichts-**, **Struktur-** oder
**Baukastenstückliste** (auch „Baustellen-“/„Baustückliste“) aufstellen. Die KI
liest beim „Aufgabe übernehmen“ **nur den Baum** ab (Sach-Nr., Bezeichnung,
Menge an jeder Verbindungslinie, Einheiten wie g/kg) – **die Listen rechnet die
App selbst**, auch wenn eine Baugruppe mehrfach vorkommt.

- **Üben**: die App zeichnet den Baum mit Stufen und Mengen. Breite Bäume
  erscheinen erst verkleinert ganz; „Vergrößern“ zeigt sie in voller Größe mit
  Scrollleiste (seitlich wischen oder mit der Maus ziehen). Beim Übernehmen von
  einem Foto/einer Seite hängt das Original an – der Baum vom Aufgabenblatt
  steht dann über dem gezeichneten (antippen = groß). Ein Teil im Baum
  **antippen** trägt es als neue Zeile ein (oder „Zeile hinzufügen“), dann Stufe,
  Menge und – bei der Baukastenstückliste – das **AK** (1 = eigene Stückliste,
  2 = keine) eintragen. Bei der Baukastenstückliste legt man die nötigen Listen
  selbst an („Liste anlegen“); sind im Blatt Formulare vorgegeben, sind sie schon da.
- **Prüfen** markiert jede Zeile grün oder rot, mit konkreter Rückmeldung:
  „Menge nicht multipliziert – entlang des Pfads alle Mengen malnehmen“,
  „kommt 3-mal im Baum vor – alle Vorkommen zusammenzählen“, „In der
  Strukturstückliste steht die Menge je übergeordnete Baugruppe, nicht die
  Gesamtmenge“, „kein direkter Bestandteil – nur eine Stufe tief“, „AK: hat
  eine eigene Stückliste → AK 1“, „steht an der falschen Stelle“ (eine
  vergessene Zeile macht nicht alle folgenden falsch), dazu was noch fehlt
  („Es fehlt noch 1 Liste“).
- **Tipps** (gestuft, der letzte nennt die Zeilenzahl bzw. die nötigen Listen),
  **Lösung zeigen** als fertige Tabelle; Bewertung wie bei den anderen Aufgaben.
- **Bearbeiten**: der Baum als Text, eine Zeile je Teil wie in der
  Strukturstückliste (`Stufe; Sach-Nr.; Bezeichnung; Menge; Einheit`), dazu,
  welche Listen gefragt sind (Mengenübersicht mit/ohne Baugruppen,
  Strukturstückliste mit Gesamtmengen, vorgegebene Baukasten-Formulare) – mit
  gezeichnetem Baum und Musterlösung als Vorschau. Unsicher gelesene Zahlen sind
  gelb und werden vor dem Speichern bestätigt.

### 5zd. Meldungen beim Rechenweg verstehen: KI fragen und korrigieren lassen

Findet die App beim Nachrechnen eines Rechenwegs etwas (z.B. „„8,63·10⁻⁹“ ist
als typischer Fehler hinterlegt, ist aber in Wahrheit richtig“), steht in der
Prüf-Box der Knopf **„Was heißt das? KI erklären & prüfen lassen“**. Die KI
erklärt jede Meldung in einfachen Worten – *ist die Aufgabe bzw. Musterlösung
falsch, nur eine hinterlegte Fehler-Rückmeldung, oder ist es harmlos?* –,
rechnet selbst nach und schlägt bei Bedarf eine **Korrektur** vor. Die App
rechnet die Korrektur wieder selbst nach („keine Unstimmigkeiten mehr“) und
übernimmt sie erst auf Knopfdruck. Unten im Fenster kann man **nachfragen**
(„Ist meine Aufgabe jetzt falsch?“); das Gespräch bleibt dabei erhalten. Zur
Einordnung: „typische Fehler“ sind absichtlich falsche Antworten, die Lernende
oft geben, mit eigener Rückmeldung – sie gehören nicht zum Lösungsweg.

### 5zc. Übersichtlicher: erstellte Aufgaben markiert, Bilder zuschneiden und groß ansehen

- **Schon erstellte Aufgaben im PDF markiert**: nach „Frage erstellen“ (bzw.
  „Interaktiv üben“) markiert der PDF-Viewer die Stelle blau – die ausgewählte
  Textstelle oder, wenn nur „Aufgabe 1a“ eingetippt wurde, die passende Zeile
  der Seite (Überschrift „Aufgabe 1“ → Teilaufgabe „a)“) – und speichert das
  gleich mit. Über dem PDF steht „✓ N Fragen aus dieser Seite erstellt“
  (antippen zeigt sie), und „Frage erstellen“ zeigt oben, was es aus der Seite
  schon gibt, und warnt, wenn man dieselbe Aufgabe noch einmal eintippt. Die
  Markierung erscheint in „Meine Markierungen“ als „Frage erstellt“ und lässt
  sich dort entfernen; für die KI zählt sie nicht als inhaltliche Markierung.
- **Fach-Seite aufgeräumt**: „Aufgabe interaktiv übernehmen“ ist jetzt Teil von
  „Frage erstellen“ im PDF (Knopf „Interaktiv üben“, für alle Materialarten),
  die Liste „Noch nicht interaktiv“ steht in den Einstellungen (alle Fächer,
  nach Fach filterbar), der **Speedrun** liegt im Nachbereiten (oben rechts).
- **Bild zuschneiden**: im Bild-Editor neben Abdecken und Text das Werkzeug
  „Zuschneiden“ – Rahmen um den Teil ziehen, der bleiben soll (verschieben,
  Größe ändern, „Zuschnitt aufheben“); Stellen/Bereiche von Bildfragen wandern
  mit, was außerhalb liegt, fällt weg.
- **Bild groß ansehen**: Bilder in Fragen und Aufgaben (Quiz, Rechenweg,
  Kristallgitter) antippen öffnet sie bildschirmfüllend zum Zoomen; bei
  Bildfragen (beschriften/markieren) über „Bild groß ansehen“.

### 5zb. Kristallgitter im Würfel und die Sammelliste „Noch nicht interaktiv“

Neuer Aufgabentyp **Kristallgitter**: Richtungen und Ebenen im kubischen
Einheitswürfel (kubisch primitiv, krz, kfz). Wie bei Rechenweg und Terminierung
liefert die KI nur die Indizes – **gezeichnet und geprüft wird in der App**:

- **Richtung einzeichnen** `[u v w]`: Startpunkt antippen, dann Zielpunkt. Die
  Rückmeldung erkennt „genau andersherum“, ein falsches Vorzeichen auf einer
  Achse und einen verschobenen Ursprung (bei negativen Indizes nötig).
- **Richtungsfamilie** `⟨u v w⟩`: alle Richtungen der Familie als eigene Pfeile
  (z.B. 6 bei ⟨1 0 0⟩) – doppelte und nicht dazugehörige werden gemeldet.
- **Ebene einzeichnen** `(h k l)`: drei Punkte antippen **oder**
  Achsenabschnitte wählen (1, ½, ∞). Eine parallele Ebene an anderer Stelle
  wird als solche erkannt („ergeben (2 2 0)“).
- **Richtung / Ebene ablesen**: die App zeichnet, man tippt die Indizes ein
  (Minus = Strich über der Zahl); ungekürzte Antworten zählen mit Hinweis.
- **Atome in der Ebene markieren** (z.B. kfz (1 1 1): 3 Ecken, 3 Flächenmitten).

Die **Live-Anzeige** ist standardmäßig an: beim Zeichnen steht sofort darunter,
was die eigene Eingabe ergibt („Ziel − Start = (1, 1, 1) → [1 1 1]“ bzw.
Achsenabschnitte → Miller-Indizes). Sie lässt sich je Aufgabe ausschalten; in
der Probeklausur ist sie aus. Der Würfel lässt sich drehen (Ziehen oder ◀ ▶),
ein Schalter blendet das ½-Raster ein. Gestufte **Tipps** nennen konkrete Punkte
bzw. Achsenabschnitte; „Lösung zeigen“ zeichnet die Musterlösung grün
gestrichelt ein. Bewertung wie bei den anderen Aufgaben: ohne Fehler und Tipps
gewusst, sonst „Schwer“, mit Lösung bzw. „Auflösen“ nicht gewusst. Am breiten
Bildschirm steht die Aufgabe links, der Würfel rechts. Bearbeiten in der
Kartenliste: Gitter, Art und Indizes je Teilaufgabe, mit gezeichneter Vorschau
und Hinweis, wenn sich etwas nicht zeichnen lässt (dann „ablesen“ statt
„einzeichnen“).

**Mehrere Teilaufgaben von einem Foto**: der Import interaktiver Aufgaben macht
aus einem Übungsblatt-Foto jetzt **jede Teilaufgabe zu einem eigenen Entwurf**
(z.B. 1b Rechenweg, 2a Kristall-Richtungen, 3a Ebenen …). Jeder Entwurf hat
seinen Editor, eine Häkchen-Box zum Mitspeichern und „Ausprobieren“;
„N Aufgaben speichern“ speichert alle angehakten auf einmal. Die Art lässt sich
vorgeben (Automatisch / Rechenweg / Terminierung / Kristall / Stückliste / Skizze) oder je Teilaufgabe
neu versuchen („Als Kristallgitter“ …).

**Passt als normale Frage**: Ist eine Teilaufgabe eigentlich eine ganz normale
Quizfrage (kurze Erklärung, Zuordnung in eine Tabelle, Auswahl, Bild markieren …),
erkennt die KI das und schlägt den passenden Fragetyp vor („Passt als normale Frage
(Freitext)“) – ein Tipp auf **„Als normale Frage erstellen“** legt sie an, statt sie
auf die Sammelliste zu setzen. Mit Foto sieht die KI dabei das Bild der Aufgabe (oft
stehen Tabellen oder Kriterien nur dort), sonst nur den Text. Klappt es trotzdem
nicht, setzt **„Auf die Liste setzen“** die Aufgabe selbst auf die Sammelliste –
auf Wunsch mit der fehlenden Bedienart als Gruppe (z.B. „Kriterien-Tabelle
ankreuzen“). Den Knopf gibt es auch bei unvollständig erkannten Aufgaben. Fehlende Tabellenwerte (z. B. eine Streckgrenze zum
Nachschlagen) nimmt die KI sinnvoll an und schreibt „angenommen: …“ dazu.

**Sammelliste „Noch nicht interaktiv“**: Teilaufgaben, die die App (noch) nicht
selbst prüfen kann, landen **automatisch** auf einer Liste – mit der Begründung
der KI und der **fehlenden Bedienart** in wenigen Wörtern („Kurve in Diagramm
zeichnen“, „Netzplan zeichnen“ …). Die Liste steht **in den Einstellungen**
(„Noch nicht interaktiv“ → „Liste öffnen“, alle Fächer zusammen, oben nach Fach
filterbar; auch im „Aufgabe übernehmen“-Bildschirm oben rechts erreichbar): die
Aufgaben sind nach fehlender Bedienart
gruppiert (häufigste zuerst), **„Liste kopieren“** legt alles als Text in die
Zwischenablage – zum Einfügen und Weiterschicken, damit man sieht, welcher
Aufgabentyp als Nächstes am meisten bringt. Einträge lassen sich einzeln
löschen, alle auf einmal leeren oder „Interaktiv versuchen“. **„Fragen dazu
erstellen“** (je Aufgabe oder alle auf einmal) legt sie trotzdem als Karten an –
wie beim Fragen-Import meist als Lernaufgabe mit ausführlichem Lösungsweg, ohne
Prüfung durch die App; die Aufgabe bleibt mit „✓ Frage erstellt“ auf der Liste,
weil die Bedienart ja weiter fehlt. Wird eine gesammelte
Aufgabe doch noch interaktiv gespeichert, verschwindet sie von der Liste. Die
Liste wird mit synchronisiert und beim Löschen des Fachs mit gelöscht.

### 5za. Rechenwege und Terminierung interaktiv üben

*Zahlen werden relativ geprüft*: auch sehr kleine Ergebnisse (z.B.
Diffusionskoeffizient 5,8·10⁻⁹ cm²/s) werden genau verglichen – „0“ oder ein
falscher Exponent zählt nicht als richtig, gerundete Werte in
Zehnerpotenz-Schreibweise („5,8*10^-9“, mindestens zwei gültige Ziffern) schon.

Zwei neue Aufgabentypen, bei denen **die App selbst nachrechnet** – die KI
liefert nur die Struktur und die erwarteten Antworten:

- **Rechenweg** (z.B. Differentialgleichungen, Integrale, Werkstoff- oder
  BWL-Rechnungen): **Schritt für Schritt** – je Schritt eine Auswahl oder ein
  Formelfeld (`-1/u`, `x - sqrt(12 - 2*x)`, `pi*sqrt(3)/8` …, mit Hilfstasten
  und „So lese ich es“-Vorschau). Jede gleichwertige Schreibweise zählt, bei
  Integrationskonstanten jede Form derselben Lösungsschar. Typische Fehler
  bekommen eine eigene Rückmeldung („Prüf den Vorfaktor“, „Die Konstante C
  fehlt“), dazu gestufte **Tipps** und „Schritt zeigen“. Oder **Nur Ergebnis**:
  auf Papier rechnen, Ergebnis eintippen – die **Probe** (DGL und Anfangswert
  an mehreren Stellen eingesetzt) zeigt, wo es nicht passt. Wer auf Papier
  gerechnet hat, kann den Rechenweg **fotografieren und prüfen lassen**: die KI
  liest Zeile für Zeile und markiert Fehler und Folgefehler, das Endergebnis
  rechnet die App selbst nach; ab dem ersten Fehler geht es in der App Schritt
  für Schritt weiter.
- **Terminierung** (Vorwärts-/Rückwärtsterminierung): Balken im
  **Gantt-Diagramm** setzen (Tag antippen, mit ◀ ▶ / Ziehen / Pfeiltasten
  verschieben), Start, Ende, Liegezeiten bzw. Puffer eintragen („Start/Ende aus
  Diagramm“ übernimmt die eigenen Balken). Rückmeldung **sofort** oder **erst am
  Ende**; **Folgefehler** werden erkannt (passt zum eigenen Diagramm, obwohl
  davor etwas falsch war). Tipp, Lösung zeigen mit „So rechnet man“, und
  „Mit anderen Zahlen üben“. Zählweise wie im Skript (Tage einschließlich oder
  Zeitpunkte). Am breiten Bildschirm: Aufgabe links, Diagramm rechts.

**Aufgabe übernehmen**: im PDF-Viewer unter „Frage erstellen“ der Knopf
„Interaktiv üben (Rechenweg, Terminierung, Kristall)“ (aktuelle Seite als Bild,
Fokus-Text bzw. markierter Text wie „Aufgabe 1a“) oder im Aufgaben-Ordner
„Interaktiv üben“ an jeder Aufgabe (Text, Erklärung, Bild und Quelle vorbelegt). Aufgabentext und/oder Fotos eingeben (bei
einem Seitenfoto reicht „Aufgabe 2b“), optional die vorhandene Lösung. Die KI
schlägt die Aufgabe vor, die App prüft die Musterlösung sofort („Musterlösung
von der App nachgerechnet“ oder die gefundenen Unstimmigkeiten) bzw. rechnet
die Terminierung selbst aus. Alles ist bearbeitbar (Schritte, erwartete
Antworten, Teile, Dauern, Termine, Zählweise, was gefragt ist), „Ausprobieren“
zeigt die Aufgabe wie im Quiz. Passt eine Aufgabe nicht (z.B. Zeichnen), sagt
die KI warum – man kann es trotzdem als Rechenweg, Terminierung oder
Kristallgitter versuchen (mehrere Teilaufgaben und Sammelliste: Abschnitt 5zb).
Gespeicherte Aufgaben kommen bald im Lernplan dran, zählen in der Probeklausur
(dort nur das Ergebnis, ohne Hilfen) und lassen sich in der Kartenliste
bearbeiten.

### 5z. Vorlesung kürzen (anhand von Übungsaufgaben)

Aus einer **schon hochgeladenen Vorlesung** wird eine gekürzte Fassung, die nur
noch enthält, was man für bestimmte Übungsaufgaben braucht – mit allen
Erklärungen dazu, ohne den Rest. Einstieg: im Fach **„Vorlesung kürzen“** (unter
„Material hochladen“), im Menü einer Folie **„Kürzen …“** oder beim Vorbereiten
die Karte **„Vorlesung kürzen“**.

1. **Vorlesung wählen**, **Übungsaufgaben** hochladen oder aus dem Fach wählen
   (optional – ohne Aufgaben richtet sich die KI nur nach dem Auftrag) und den
   **Auftrag** eingeben, z.B. „Alles, was man braucht, um diese Übungsaufgaben
   zu lösen“. Die **Strenge** (Knapp / Ausgewogen / Großzügig) steuert, wie
   viel Zusammenhang mitkommt.
2. Die KI wertet zuerst die Aufgaben aus („was muss man können?“) und geht dann
   die Vorlesung **abschnittsweise durch** (Rolling-Kontext: spätere Abschnitte
   wissen, was schon erklärt ist, was noch fehlt und welche Überschriften schon
   behalten wurden). Sie **schreibt nichts um**: die Vorlesung ist in Blöcke
   zerlegt, die KI nennt nur die Kennungen der Blöcke, die bleiben – das
   gekürzte Dokument besteht also immer aus dem Originaltext, es kann nichts
   erfunden werden.
3. **Vorschau**: wie viele Seiten bleiben („3 von 40 Seiten, 8 %“), die
   behaltenen Abschnitte mit Begründung (einzeln abwählbar), was weggelassen
   wurde, und was **die Vorlesung nicht erklärt** („für Aufgabe 3 fehlt die
   Laplace-Transformation“). Zwei Schalter wirken sofort, ohne neue
   KI-Anfrage: **Beispielaufgaben der Vorlesung mitnehmen** (die Erklärungen
   bleiben in jedem Fall) und **Markierungen setzen**.
4. **Speichern** legt im Fach ein Material „<Name> – gekürzt.pdf“ ab: eine PDF
   mit nur den behaltenen Seiten – auf Wunsch mit einem **gelben Streifen dort,
   wo der relevante Teil auf der Seite beginnt** (und klein in der Ecke „Original:
   S. 12“, damit man mit dem Skript abgleichen kann) – plus die **Textfassung**
   (Menü „Text ansehen und kopieren“). Bei einer Vorlesung ohne PDF auf diesem
   Gerät (oder PowerPoint/Word) entsteht nur die Textfassung.

Gescannte Seiten ohne Textebene liest die App vorher per KI (Texterkennung), die
Markierungen entfallen dort mangels Text. Das gekürzte Dokument zählt nicht als
Skript (keine Doppelung im Frage-Chat und bei der „Im Skript“-Suche).

### 5y. Zweite Code-Analyse (Oktober 2026)

Neue Durchsicht der Erweiterungen seit der ersten Analyse (Rechnen mit der KI,
Berichtsentwurf, Laborfach und Fotos, Überspringen/Auflösen, Formelsammlung,
Sync mit Zusammenführen). **Kein hoher oder blockierender Befund**; fünf kleine
Befunde sind behoben und haben Regressionstests (Nr. 52–56 in `CODE_ANALYSE.md`):

- Fehlermeldungen des Rechners zeigen einen sehr langen Ausdruck nur gekürzt.
- Ein Fragetyp ohne KI-Namen wirft nicht mehr, wenn eine Karte befördert wird.
- Fotos auslesen: Liefert die KI die Zellen in falscher Form, kommt der Rest
  des Fotos (Beschreibung, Notizen, Zuordnung) trotzdem an.
- **Fotos zu gelöschten Versuchen** (auf einem anderen Gerät gelöscht oder durch
  eine Wiederherstellung entfernt) werden nach dem Abgleich aufgeräumt statt als
  unsichtbarer Speicher liegen zu bleiben.
- Rechnen und Berichtsentwurf melden auch unerwartete Fehler.

Neu ist außerdem ein Wächter-Test, der prüft, dass keine Kopier-Methode einer
Karte ein Feld verliert. Die offenen Hinweise (Zusammenführen je Eintrag statt
je Feld, Fotos nur lokal, Dezimalkomma im Ausdruck) stehen am Ende von
`CODE_ANALYSE.md`.

### 5x. Formelsammlung aus Vorlesungen (Grob / Mittel / Fein)

Im **Vorbereiten-Modus** gibt es neben "Kurz" und "Ausführlich" den dritten Weg
**Formelsammlung erstellen**: Folien hochladen (oder "Vorhandenes Material
verwenden"), **Genauigkeit wählen**, die KI sammelt die Formeln und Regeln. Das
Ergebnis liegt im Fach unter **Zusammenfassungen** (Funktions-Symbol,
"Formelsammlung · Mittel · 14 Formeln").

Die KI ordnet jeden Eintrag einer Stufe zu – die Genauigkeit entscheidet dann,
welche sichtbar sind (am Beispiel Integralrechnung):
- **Fein** – alles, was man braucht: der Stoff selbst (Stammfunktionen,
  Integrationsregeln, partielle Integration, Substitution) **plus** die Regeln aus
  früheren Themen (Produkt-, Ketten-, Quotientenregel) **plus** die elementaren
  Rechenregeln (Bruch-, Potenz-, Wurzel-, Logarithmusgesetze, binomische Formeln).
- **Mittel** – die Rechenregeln fallen weg, der Rest bleibt (also auch die
  Ableitungsregeln, weil man sie für partielle Integration und Substitution braucht).
- **Grob** – auch die Ableitungsregeln fallen weg, **solange sie nichts Neues
  sind**: führen die Folien eine Regel selbst neu ein, bleibt sie auch bei Grob.

**Alles wird gespeichert, die Genauigkeit ist nur die Ansicht:** über dem Inhalt
steht der Umschalter Grob/Mittel/Fein ("3 von 5 Formeln"), du kannst jederzeit –
auch Wochen später – umstellen, ohne die KI noch einmal zu fragen (die Wahl wird
gespeichert). Die Formeln werden als LaTeX gesetzt.
- **Ergänztes ist markiert:** Was nicht in den Folien steht, sondern von der KI als
  Standardregel ergänzt wurde (vor allem Hilfs- und Rechenregeln), trägt die Marke
  "ergänzt – bitte prüfen". Die KI soll nur allgemein bekannte, sichere Regeln
  ergänzen und nichts erfinden – prüfen solltest du trotzdem.
- **Bearbeiten:** Stift-Symbol → jeden Eintrag ändern (Name, LaTeX mit Vorschau,
  Hinweis, "gehört zu" Kernstoff/Hilfsregel/Rechenregel), löschen oder je Abschnitt
  "Formel hinzufügen". Änderungen werden sofort gespeichert; der Titel lässt sich
  ändern ("Fertig").
- **Kopieren:** Knopf oben rechts legt die Sammlung bei der gewählten Genauigkeit
  als Markdown mit `$$…$$` in die Zwischenablage (zum Einfügen in ein Dokument).
- Lange Foliensätze werden abschnittsweise verarbeitet und zusammengeführt (gleiche
  Formeln nur einmal); es gilt das Fragen-Modell aus den Einstellungen. Die
  Sammlung reist mit dem Cloud-Sync und dem Fach-Export.

### 5w. Fragen überspringen und auflösen

Im **Daily Quiz**, in **Üben** (auch beim Üben aus dem Fehlertagebuch) und im
**Sprint** gibt es unter jeder Frage zwei Knöpfe (nicht in der Probeklausur – die
hat ihr eigenes "Überspringen", das sofort als falsch zählt):
- **Überspringen** – die Frage wird weggelegt, **nichts wird verbucht** (kein
  Lernstand, keine Ampel). Sie kommt am **Ende** der Runde noch einmal dran: im
  Daily Quiz nach der Hauptrunde und vor der Wiederholungsrunde ("⏭ Übersprungen ·
  noch N"), in Üben und Sprint ganz hinten in der Runde. Wieder überspringen legt
  sie erneut nach hinten; bei der letzten übrigen Frage gibt es den Knopf nicht
  mehr (sie käme sofort wieder).
- **Auflösen** – wer eine Frage gar nicht beantworten will: die richtige Lösung
  erscheint sofort (Optionen, Lücken, Tabellenzellen, Stellen im Bild, Zuordnung,
  Rückseite der Karteikarte), die Frage **zählt als falsch** (wie eine falsche
  Antwort: Ampel, Wiederholungsrunde, Fehler-Leiter). Es gibt keine KI-Prüfung und
  kein "Als richtig werten"; die Erklärung der KI steht danach wie sonst bereit.

### 5v. Laborfach-Schalter und Fotos zu Versuchen

**Laborfach.** Beim Anlegen (und später unter "Fach bearbeiten") gibt es den
Schalter **Laborfach**. Nur dann zeigt das Fach den Abschnitt **Laborversuche**
(Versuche, Fotos, "Rechnen mit KI"); ohne den Schalter bleibt das Fach schlank,
und Kalender sowie Startseiten-Hinweise für Versuche tauchen dort nicht auf.
Ältere Fächer zählen als normales Fach – hat eines schon Versuche, bleibt der
Abschnitt sichtbar. Der Schalter reist mit Sync und Fach-Export (ein importiertes
Fach mit Versuchen wird zum Laborfach).

**Fotos zuordnen & auslesen** (`lib/ui/lab/lab_photos_screen.dart`) – im Fach
unter Laborversuche ("Fotos zuordnen & auslesen", sobald es einen Versuch gibt)
und im Reiter *Durchführung* eines Versuchs ("Fotos auslesen"; dann geht es nur
um diesen Versuch). Bis zu 10 Fotos auf einmal (Messprotokoll, Geräteanzeige,
Notizen, Tafel). Je Foto fragt die App das **Bild-Modell**: es erkennt, was zu
sehen ist, ordnet es einem **Versuch und Versuchsteil** zu (Titel, Größen,
Einheiten, Spalten der Tabellen; unsicher → keine Zuordnung, die du dann selbst
wählst) und liest die Werte in die **leeren Messwertfelder** ab. Weitere Werte
(Einstellungen, Skalen) kommen als Notiz in den Teil, Unleserliches wird nur
gemeldet, nichts wird erfunden.
- **Du entscheidest:** Versuch und Teil sind per Auswahl änderbar, jeder
  erkannte Wert hat ein Häkchen; ersetzt ein Wert etwas, das du schon eingetragen
  hast, steht das dabei. Erst "Übernehmen" (oder "Alle übernehmen") schreibt in den
  Versuch. Ändert man das Ziel gegenüber der KI, gehen die Werte als Notiz in den
  Teil (die Nummerierung der KI passt dann nicht zu den Tabellen).
- **Fotos bleiben beim Versuch:** abgelegt als Streifen im Reiter *Durchführung*
  (Antippen = groß mit Zoom, Löschen). Die Bilder liegen **nur auf diesem Gerät**
  (eigener Speicher, nicht im Cloud-Sync und nicht im Fach-Export); die
  ausgelesenen Werte stehen im Versuch und reisen mit. Wird ein Versuch oder das
  Fach gelöscht, verschwinden auch seine Fotos.
- Gelesene Werte lassen sich danach mit "Rechnen mit KI" weiterverwenden.

### 5u. Rechenaufgaben an/aus, Modell für Erklärungen, Formeln überall

**Schalter "Rechenaufgaben"** – oben im Daily Quiz, in "Üben" (vor dem Start)
und im Sprint: **an** am Schreibtisch, **aus**, wenn gerade kein
Taschenrechner zur Hand ist (Handy im Bett). Der Schalter gilt nur auf diesem
Gerät (am PC an, auf dem Handy aus – wird nicht synchronisiert).
- **Was als Rechenaufgabe zählt:** beim Erstellen und Importieren markiert die
  KI jede Frage (`"calc": true/false` – echtes Rechnen mit Taschenrechner, nicht
  2·3 oder eine Formel nennen). Für ältere Karten ohne Markierung erkennt die App
  es am Text (`lib/services/calc_task_detector.dart`): eine Rechenaufforderung
  ("Berechne", "Wie groß ist …") oder eine Zahl mit Einheit als Lösung, dazu
  mehrere echte Größen in der Aufgabe (Zahlen mit Einheit, Kommazahlen,
  Zehnerpotenzen). In der Kartenliste steht "Rechenaufgabe" dabei; in
  "Bearbeiten" lässt es sich je Karte festlegen (Automatisch / Ja / Nein).
- **Aus:** Rechenaufgaben kommen im Daily Quiz nicht dran (auch nicht in der
  Wiederholungsrunde und bei "freiwillig weiterlernen"); die App merkt sich, welche
  heute dran gewesen wären ("3 Rechenaufgaben heute aufgehoben").
- **Wieder an:** aufgehobene Rechenaufgaben kommen **zuerst und zusätzlich** zum
  normalen Tagesbudget dran (höchstens 10 extra je Fach und Tag), überfällige
  Wiederholungen ohnehin. In "Üben" stehen sie vorne. Beim Beantworten verschwindet
  die Markierung "aufgehoben". Die Probeklausur nimmt bewusst immer alles.

**Modell für Erklärungen & Hilfe** – Einstellungen → KI-Modelle: eigener Eintrag
"Erklärungen & Hilfe". Ohne Wahl gilt das Fragen-Modell; wählst du dort dasselbe,
folgt es ihm wieder (Rückgängig-Knopf). Gilt für "Erklär mir das", Tipps, Rückfragen
im Quiz, Lerneinheit, Sokrates-Dialog, Frage-Chat, Fehlertagebuch und das
Gegenlesen im Laborversuch; Antwortprüfung (Freitext, Lücken) und Fragenerstellung
bleiben beim Fragen-Modell, Bild-Fragen beim Vision-Modell. Reist mit dem Sync.

**Formeln (LaTeX) überall:** auch in Zuordnen-Begriffen, Kategorien, Optionen und
Lösungen der Kartenliste, Konzepten, Zusammenfassungen, Vorschauen beim Erstellen,
Probeklausur- und Fehlertagebuch-Listen, Seitennotizen, Rückfragen und im
Laborversuch. Außerdem erkennt die App Formeln, bei denen die KI die Dollarzeichen
vergessen hat ("Es gilt U = R \cdot I"), Formeln in Backticks und `$ … $` mit
Leerzeichen; `\frac`, `\beta`, `\theta` u.ä. ohne Dollarzeichen werden beim Einlesen
nicht mehr zu Steuerzeichen.

### 5t. Rechnen mit KI und Berichtsentwurf (Laborversuch)

**Rechnen mit KI** (`lib/ui/calc/calc_screen.dart`) – erreichbar im
Laborversuch (Durchführung: Knopf **"Rechnen mit KI"** je Versuchsteil und
**"Rechnen"** je Auswertungsaufgabe; die Messwerte des Teils stehen dann schon
im Werte-Feld) und im Fach (Abschnitt Laborversuche: **"Rechnen mit KI (Werte
oder Bilder)"**). Du gibst eine Aufgabe, Werte als Text oder Tabelle und/oder
**Fotos** (Aufgabenblatt, Messprotokoll, Tabelle, Messgerät, Oszilloskop; bis zu
6, werden auf 1600 px verkleinert) ein und drückst **"Berechnen"**.

- **Die KI rechnet nicht, die App schon.** Das Modell liest die Werte und stellt
  einen *Rechenplan* auf (gegebene Größen mit Einheit, Schritte mit Formel,
  Annahmen); ausgewertet wird er lokal (`lib/services/calc_engine.dart`, ein
  sicherer Formel-Auswerter ohne `eval`). Sprachmodelle verrechnen sich, ein
  Auswerter nicht. Erlaubt: Zahlen, Größen, `+ - * / ^`, Klammern und Funktionen
  wie `sqrt`, `sin`, `ln`, `lg`, `exp`, `hypot`, `pow`, `rad`; über **Messreihen**
  `mean`, `median`, `stdev`, `min`, `max`, `rms`, `sum` sowie `slope`,
  `intercept`, `r2` (Ausgleichsgerade). Eine Größe mit mehreren Werten rechnet
  Zeile für Zeile (Ergebnis als Tabelle).
- **Rechenweg** je Schritt: Name, Formel (LaTeX), Erklärung, **eingesetzte
  Werte** (`R = 12,3 V / 0,45 A`) und Ergebnis mit Einheit (deutsches Komma, vier
  gültige Ziffern, Zehnerpotenz bei sehr großen/kleinen Werten). Ganz oben steht
  das Ergebnis. Fehler (Division durch 0, unbekannte Größe) stehen am Schritt,
  unabhängige Schritte rechnen trotzdem.
- **Gelesene Werte prüfen und korrigieren:** unter "Gegeben – bitte prüfen"
  steht jeder Wert samt dem, was im Bild stand; unsicher Gelesenes ist markiert.
  Tippst du einen anderen Wert ein, rechnet die App **sofort neu** – ohne weitere
  KI-Anfrage. Reihen mit Semikolon.
- **Anpassen lassen:** "Rechne zusätzlich die Leistung" / "Nimm für R_2 den Wert
  220 Ω" überarbeitet den Plan (die KI sieht den bisherigen Plan; Bilder nur auf
  Wunsch erneut). Fehlende Angaben nennt die KI unter "Es fehlt noch" statt zu
  raten; Annahmen und Plausibilitätshinweise stehen darunter.
- **Rechenweg kopieren** oder **"In Notizen speichern"** (an die Notizen des
  Versuchsteils angehängt) – von dort nutzt ihn der Berichtsentwurf.
- Modell: mit Bildern das **Vision-Modell**, sonst das Fragen-Modell (Einstellungen).

**Berichtsentwurf zur Inspiration** (`lib/ui/lab/lab_draft_screen.dart`) – im
Reiter Bericht der Knopf **"Entwurf zur Inspiration"** (alle Abschnitte) bzw. je
Abschnitt (nur dieser). Die KI schreibt aus den Daten des Versuchs (Messwerte,
Notizen samt Rechenwegen, Antworten, Auszüge aus Skript und Anleitung) einen
groben Entwurf; **nichts wird erfunden** – Fehlendes steht als
`[ergänzen: …]` darin, Abbildungen als `[Abbildung: …]`, und eine Liste nennt,
was noch fehlt.

- **Vorlage und Vorgaben:** eine Berichtsvorlage hochladen (Word, PDF,
  PowerPoint – wird wie andere Unterlagen im Fach abgelegt und beim Versuch
  gemerkt), aus dem Fach wählen oder als **Foto** mitgeben, dazu eigene Vorgaben
  (Umfang, Gliederung, Passiv, Formalia). Die KI folgt Gliederung und Formalia der
  Vorlage; "Gliederung der Vorlage übernehmen" legt Abschnitte, die nur die
  Vorlage kennt (z. B. Anhang), als neue Berichtsabschnitte an.
- **Ausformuliert oder nur Gerüst** (Stichpunkte); die bisherigen eigenen Texte
  können berücksichtigt werden.
- **Getrennt vom eigenen Text:** der Entwurf steht in einem eigenen Feld unter
  dem Abschnitt (markier- und kopierbar), **"In meinen Text übernehmen"** hängt
  ihn an deinen Text an (und räumt ihn weg), **"Neu erzeugen"** und **Verwerfen**
  ebenso. Dein Text und das Gegenlesen bleiben unberührt; Entwürfe kommen nicht
  in den Export.
- Grenzen: der Entwurf ist keine Abgabe – Zahlen, Aussagen und Quellen prüfst du
  selbst; ohne Daten (keine Messwerte, keine Notizen) bleibt er dünn und voller
  Lücken-Hinweise.

### 5s. Sync: Geräte abgleichen, frühere Cloud-Stände

**Warum:** vorher gewann bei einem Konflikt immer EIN ganzer Stand – hatte das
Handy zuletzt hochgeladen, war die Arbeit vom PC weg. Jetzt gilt: nichts
überschreiben, sondern zusammenführen.

**Wie der Abgleich arbeitet** (`lib/services/sync_merge.dart`,
`sync_merge_apply.dart`, `SyncService.merge`): drei Stände werden verglichen –
der lokale, der der Cloud und der **Basisstand** (was beide beim letzten
Abgleich gemeinsam hatten; je Eintrag ein Hash, nur auf diesem Gerät
gespeichert, `sync_base_store.dart`).
- *Nur auf einer Seite vorhanden:* neu → wird übernommen. War es im Basisstand
  und ist dort unverändert, wurde es auf der anderen Seite gelöscht → fällt
  auch hier weg. Wurde es hier weiterbearbeitet und dort gelöscht, bleibt es.
- *Auf einer Seite seit dem Basisstand geändert:* diese Fassung gilt.
- *Auf beiden Seiten geändert:* Karten – der **spätere Lernstand** (letzte
  Wiederholung, dann Anzahl Wiederholungen); Laborversuche – der mit mehr
  eigenem Text; Materialien – Markierungen, Seitennotizen und Notizen beider
  Seiten bleiben; alles andere – die lokale Fassung. Was dabei nicht gewinnt,
  steht in der Sicherung.
- Lerntage werden vereinigt, Probeklausuren und Chats ergänzt, der heutige
  Daily-Stand zusammengeführt. Einträge, deren Fach wegfällt, gehen mit.
- **Erster Abgleich** eines Geräts (noch kein Basisstand, oder nach dem
  Wiederherstellen einer Sicherung): es wird nur ergänzt, nie gelöscht.
- Ändert sich dabei etwas auf diesem Gerät, entsteht vorher eine **Sicherung**
  ("Vor dem Zusammenführen", die letzten 5). Das Ergebnis geht anschließend in
  die Cloud; hat währenddessen ein weiteres Gerät hochgeladen, wird nichts
  überschrieben, sondern neu abgeglichen.

**Automatisch:** mit Auto-Sync gleicht die App bei einem Konflikt selbst ab,
kurz nach dem Start und beim Zurückkehren in die App nach, ob ein anderes Gerät
weitergelernt hat (Status unter dem Schalter: z.B. "In der Cloud neu oder
geändert: 3 Karten."). Läuft das mehrmals hintereinander in einen Konflikt (ein
anderes Gerät lädt gerade ständig hoch), bleibt es beim Knopf "Abgleichen".

**Frühere Cloud-Stände** (`sync_cloud_history.dart`): beim Hochladen bleibt der
ersetzte Stand in der Cloud liegen (Teil-Dokumente `sync_parts/{pushId}_n`, Liste
`history` im Hauptdokument) – wenn er von einem ANDEREN Gerät stammt (genau dann
geht fremder Fortschritt verloren), wenn der Verlauf leer ist oder wenn er einen
Tag älter als der letzte Eintrag ist; es bleiben höchstens fünf. Der Dialog zeigt
Datum, Umfang und Gerät; "Wiederherstellen" sichert lokal, übernimmt den Stand
und lädt ihn hoch – der ersetzte Stand landet selbst wieder im Verlauf. Mehr
Speicher in der Cloud: bis zu fünf zusätzliche komprimierte Stände.

**Grenzen:** zwei Geräte, die dieselbe Karte gleichzeitig ändern, werden nach
obiger Regel entschieden, nicht Feld für Feld. Ein gelöschter Eintrag wird nur
erkannt, wenn dieses Gerät schon einmal abgeglichen hat (Basisstand). PDF-Dateien
selbst laufen weiter über den eigenen PDF-Speicher.

### 5q. PDF-Viewer: KI-Frage-Panel neben der Seite, Notizen zu Seiten

**"Frage zur Seite"** (Sprechblasen-Symbol oben im Viewer, `lib/ui/widgets/
page_qa_panel.dart`): auf **breiten Bildschirmen** (ab ca. 900 px, z.B. Windows)
dockt das Fenster **neben dem PDF** an statt es zu verdecken – bei 50 % Zoom
passt die Seite daneben, und das Panel kann dauerhaft offen bleiben, während
man blättert. Jede Frage sieht die Seite, die im Moment des Fragens angezeigt
wird (plus den Dokumenttext); die Kopfzeile zeigt die aktuelle Seite.
**Pfeil-Symbol** im Panel: auf die andere Seite (links/rechts) schieben, **X**:
schließen (das Gespräch bleibt erhalten). Auf schmalen Bildschirmen (Handy)
kommt es wie bisher als Bottom-Sheet.

- **Antworten speichern:** unter jeder KI-Antwort **"Auf Seite N speichern"**
  heftet sie als **Seitennotiz** an ihre Seite (`MaterialItem.pageNotes`,
  sofort gespeichert, reist mit Sync und Fach-Export, fließt als Notiz in
  spätere KI-Kontexte ein). Der Reiter **"Notizen"** listet sie – die der
  aktuellen Seite zuerst –, **Seite N** springt dorthin, das Papierkorb-Symbol
  löscht.
- **Markieren und kopieren:** alle KI-Texte im Panel (und im Frage-Chat des
  Fachs) lassen sich mit der Maus/dem Finger markieren; "Antwort kopieren"
  kopiert eine ganze Antwort.

### 5r. Quiz: mit der KI über die Antwort sprechen

Unter der KI-Erklärung im Quiz (auch im Üben, Sprint usw.) gibt es **"Mit der
KI besprechen"** (`lib/ui/study/explain_chat.dart`, `AiService.followUpAnswer`):
ein kleiner Chat, der Frage, richtige Lösung, deine Antwort und die Erklärung
kennt. Damit kannst du
- **Rückfragen** stellen ("Das habe ich nicht verstanden: …", "Anderes
  Beispiel"),
- **in eigenen Worten erklären** und prüfen lassen ("Ich erkläre es mal in
  meinen Worten: …") – die KI sagt zuerst, ob es stimmt (Ja / Fast / Nicht
  ganz), was richtig ist und was fehlt,
- die KI bitten, **auf einen Punkt genauer einzugehen**.
Die Chips füllen den Satzanfang vor, gesendet wird mit dem Knopf oder
**Strg+Enter**. Die KI-Antworten sind markierbar. Das Gespräch gilt für die
eine Karte; mit "Weiter" ist es weg (die Frage-Chats des Fachs bleiben
gespeichert).

### 5p. Laborversuch: Vorbereitung, Durchführung, Bericht

Für Praktika, bei denen du dich **vor dem Versuch vorbereiten**, ihn im Labor
**durchführen** und danach einen **Bericht** schreiben musst (und am
Semesterende darüber geprüft wirst): im Fach unter **Laborversuche** →
"Laborversuch anlegen" (`lib/ui/lab/`).

**Anlegen.** Name (optional), **Labortermin** und **Berichtsabgabe**, dazu die
Unterlagen: **Versuchsanleitung/Durchführung** und – falls vorhanden – das
**Theorie-Skript** (neu hochladen oder "Aus dem Fach"; hochgeladene Dateien
liegen danach auch unter Materialien). "Versuch einlesen": die KI liest
daraus die **Vorbereitungsaufgaben** (Wortlaut und Nummerierung wie im
Skript), die **Versuchsteile** mit Schritten, **Messwerttabellen** (Vorgaben
fest, leere Felder zum Ausfüllen) und **Auswertungsfragen** sowie die
Hinweise (z.B. "USB-Stick mitbringen"). Alles lässt sich danach von Hand
ändern, ergänzen und löschen. Ohne KI-Key geht "Leer anlegen".

**Vier Reiter** (der Versuch öffnet je nach Termin auf dem passenden):
- **Vorbereitung**: Aufgaben mit **eigener Antwort** (wird nach einer kurzen
  Pause von selbst gespeichert). **"Gegenlesen lassen"**: die KI sagt
  *Passt / Teilweise / Noch nicht getroffen*, was **fehlt** und **wo du
  nachschauen** kannst – **keine Musterlösung**. Sie stützt sich dabei auf die
  passenden Skript-Seiten (lokaler Stichwortabgleich, dazu Chips zum direkten
  Öffnen der Seite). Ändert man den Text danach, steht die Einschätzung als
  veraltet da. **"Im Skript nachschlagen"** geht auch ohne KI.
  **Exportieren/Drucken**: PDF, Text oder in die Zwischenablage (nur Aufgaben
  und *deine* Antworten – die KI-Einschätzung steht nicht darin).
- **Durchführung** (auch am Handy am Platz): Schritte abhaken, **Messwerte in
  die Tabellen** eintragen, Notizen je Versuchsteil, Auswertungsfragen mit
  demselben Gegenlesen (die KI sieht dabei deine Messwerte).
- **Bericht**: ein Abschnitt je Versuchsteil plus Einleitung und Fazit – du
  schreibst, die KI liest jeden Abschnitt **gegen**: stimmen Werte mit der
  Tabelle, fehlen Einheiten/Messabweichungen, sind die Fragen beantwortet,
  trägt der Schluss? Beim Gegenlesen schreibt sie den Text nicht um und liefert
  keine Formulierungen. Auf Wunsch gibt es zusätzlich einen **groben Entwurf
  zur Inspiration** (Abschnitt 5t) – getrennt von deinem Text. Export als
  PDF/Text (mit den Messwerten im Anhang; Entwürfe sind nicht dabei);
  "Abgegeben" abhaken.
- **Rechnen mit KI**: je Versuchsteil und je Auswertungsaufgabe der Knopf
  **"Rechnen"** – aus Werten oder Fotos zum Ergebnis mit Rechenweg (Abschnitt 5t).
- **Lernen**: **"Karten aus dem Skript erstellen"** öffnet Nachbereiten mit
  Theorie-Skript und Anleitung schon eingetragen; **"Meine Antworten als
  Karten"** macht aus deinen Antworten, die beim Gegenlesen *Passt* bekamen,
  Karteikarten (schon vorhandene Fragen werden übersprungen); dazu der
  Frage-Chat und die Unterlagen.

**Kalender und Startseite.** Labortermin und Berichtsabgabe stehen im
Kalender (Tippen öffnet den Versuch); auf der Startseite erscheint am Fach ein
Hinweis, wenn die Vorbereitung eines Versuchs in den nächsten 14 Tagen noch
nicht beantwortet ist oder ein Bericht in den nächsten 7 Tagen fällig und
unfertig ist.

**Sync/Export.** Laborversuche reisen mit dem Cloud-Sync und dem Fach-Export;
ein weitergegebenes Fach enthält die Aufgaben, aber keine Antworten, Messwerte,
Berichtstexte oder Termine.

Grenzen: Die KI liest nur Text (Oszillogramme/Abbildungen der Anleitung und
Messkurven werden nicht ausgewertet), es gibt keine Diagramme oder
Messdaten-Auswertung, und sehr lange Unterlagen werden auf etwa 45 000
Zeichen je Gruppe gekürzt (die App weist darauf hin). In PDFs werden nur die
Standard-Schriften genutzt – Ω, µ (griechisch) und Pfeile erscheinen daher als
"Ohm", "µ" und "->"; der Text-Export bleibt unverändert.

### 5o. Import: zweite KI prüft die Vollständigkeit, Schwierigkeitsstufen

Beim **Fragen-Import aus einem Dokument** – Nachbereiten → "Fragen
importieren" und "Fragen aus PDF importieren" (Fach → PDF) – gibt es vor dem
Start die Karte **"Genauigkeit und Schwierigkeit"** mit zwei Schaltern:

- **Zweite KI prüft die Vollständigkeit**: Nach dem Import liest eine zweite
  KI (das **Zweitmeinungs-Modell** aus den Einstellungen) den Text der
  PDF-Seiten selbst, zählt die dort stehenden Fragen/Aufgaben (Teilaufgaben
  einzeln) und gleicht sie mit den übernommenen ab. Sieht sie etwas anderes
  als die erste KI, **begründet sie jede Abweichung** (mit Zitat aus dem
  Dokument), und **du entscheidest**:
  - *Fehlt im Import* → **Ergänzen** (die erste KI liest diese eine Aufgabe
    gezielt nach) oder **Ignorieren**.
  - *Steht nicht im Dokument / doppelt / weicht ab* → **Entfernen** (im
    PDF-Import abgewählt, in Nachbereiten aus der Vorschau gelöscht) oder
    **Behalten**.
  Oben steht die Zählung ("Zweite KI zählt 12 Fragen im Dokument ·
  übernommen: 11"). Es wird nichts von allein geändert. Auch nachträglich
  möglich: in der Vorschau **"Jetzt prüfen"/"Erneut prüfen"**.
  Grenzen: nur PDFs mit Textebene bzw. OCR-Text (Seiten ohne lesbaren Text
  meldet die Prüfung als "nicht geprüft"); Word/PowerPoint-Dateien werden
  nicht geprüft; Bilder sieht die zweite KI nicht.
- **Verschiedene Schwierigkeitsstufen**: Zu jeder übernommenen Frage ergänzt
  die KI dasselbe Wissen in den gewählten Stufen (Leicht/Mittel/Schwer, per
  Chip abwählbar). Die **Original-Frage bleibt unverändert** und bekommt ihre
  Stufe; die ergänzten Fragen sind in der Vorschau gekennzeichnet ("Stufe
  Leicht · von der KI ergänzt") und einzeln abwählbar/löschbar. Original und
  Stufen teilen sich einen Ordner (siehe 5h): beim Lernen kommt erst die
  leichte Stufe, dann die nächste. Der Typ je Stufe folgt den Vorgaben aus
  Einstellungen → "Frage erstellen" (5l), sonst Auswahl → Lücke → Freitext.

In der Nachbereiten-Vorschau hat jede Karte jetzt außerdem einen
**Löschen-Knopf** (nimmt ergänzte Stufen mit).

### 5n. KI-Modell-Favoriten

Im Modellwähler (Einstellungen und "Frage erstellen") hat jedes Modell einen
**Stern**: markierte Modelle stehen im Wähler ganz oben unter "Favoriten"
(auch beim Suchen). Beim **Frage erstellen** erscheinen die Favoriten
zusätzlich als **Schnellwahl** unter dem Modell-Feld – ein Tipp wechselt das
Modell für diese Aktion, das Standard-Modell als Favorit setzt zurück auf
"Standard". Favoriten reisen mit dem Sync auf andere Geräte.

### 5m. Skript-Abgleich: Erklärung im Skript statt nur im Übungsblatt

Fragen, die aus einem **Übungsblatt** erstellt wurden, verwiesen bei "Im
Skript" bisher nur auf das Blatt selbst – die Erklärung steht aber in den
Vorlesungsfolien. Jetzt gleicht die App die Fragen mit dem Skript ab:

- **Automatisch nach dem Erstellen** (Nachbereiten – Erstellen und Import,
  "Frage erstellen" im PDF-Viewer, PDF-Fragen-Import): Für Fragen aus einem
  Übungsblatt oder einer Altklausur sucht die KI im Skript des Fachs die Seite,
  auf der die Erklärung bzw. Lösung steht. Ein Hinweis unten zeigt Start und
  Ergebnis ("3 von 4 Fragen im Skript verortet"). Fragen direkt aus Folien
  brauchen das nicht.
- **Von Hand**: Kartenliste → Menü **"Erklärungen im Skript suchen"** für
  alle Karten des Fachs (auch ältere ohne bekannte Quelle). Mit dem Häkchen
  "Auch die schon gesuchten erneut prüfen" lässt sich eine frühere Suche
  wiederholen. In der Kartenliste steht an gefundenen Karten "Erklärung im
  Skript, S. N".
- **Wie gesucht wird**: lokal die fünf wahrscheinlichsten Folien (seltene
  Begriffe zählen mehr, Folien derselben Vorlesungseinheit werden bevorzugt),
  dann wählt die KI daraus die Seite – oder "keine passt". Das Ergebnis wird
  an der Karte gespeichert (`scriptMaterialId`/`scriptPage`); die Quelle
  (das Übungsblatt) bleibt erhalten.
- **Zwei Knöpfe**: Bei Fragen aus Übungsblättern heißt der Knopf vor dem
  Antworten **"Aufgabenblatt"** (die Aufgabe im Original), danach zusätzlich
  **"Im Skript"** (die Erklärung). Ist keine Erklärung bekannt, vermutet "Im
  Skript" die Stelle per Textabgleich; passt nichts, kommt der Hinweis "Im
  Skript keine passende Erklärung gefunden – hier ist das Übungsblatt."
- **Voraussetzungen**: OpenRouter-API-Key und Vorlesungsfolien als **PDF auf
  diesem Gerät** (nur die werden durchsucht). Ohne beides passiert beim
  Erstellen nichts, die Kartenliste erklärt, was fehlt.
- Fundstellen reisen mit dem Fach-Export/-Import und Sync mit.

### 5l. Frage erstellen: Typ-Vorgaben je Stufe

Statt bei jeder Stufe (Leicht/Mittel/Schwer) neu zu wählen, lässt sich der
Fragetyp je Stufe vorgeben – z.B. **Schwer = Freitext**:

- **Einstellungen → "Frage erstellen"**: je Stufe ein Typ oder "KI
  entscheidet" (wirkt sofort).
- Im Fenster "Frage erstellen" sind die Stufen damit vorausgewählt. **Von Hand
  ändern** geht vor dem Erstellen weiterhin – das gilt dann nur für dieses
  Mal. Mit **"Typ-Auswahl als Standard merken"** wird die aktuelle Wahl zur
  neuen Vorgabe. Welche Stufen eingeschaltet sind, bleibt wie bisher (Leicht
  an).
- Die Vorgaben reisen mit dem Sync auf andere Geräte.

### 5k. Fragetyp "Lernen" und der Aufgaben-Ordner

Manche Aufgaben lassen sich in einer Quiz-App schlicht nicht prüfen:
zeichnen, entwerfen (Gantt-Diagramm, Netzplan …), programmieren, beweisen,
lange Rechen- und Herleitungswege. Dafür gibt es den Typ **"Lernen"**:

- Die KI übernimmt die Aufgabe **1:1 wie im Dokument** (alle Teilaufgaben und
  Zahlenwerte, nicht aufgeteilt; bei einem PDF-Import samt Ausschnitt der
  Seite) und schreibt dazu eine **Erklärung / den Lösungsweg** Schritt für
  Schritt (steht eine Musterlösung im Dokument, erklärt sie diese). Sie wählt
  den Typ nur, wenn keiner der prüfbaren Typen passt – auch nicht "Interaktiv".
  Beim "Frage erstellen" lässt er sich außerdem fest als Typ wählen.
- Im Lernen (Daily Quiz, Üben) steht die Aufgabe, ein Tipp deckt die
  Erklärung auf, dann bewertest du selbst, **wie gut du sie verstanden hast**:
  Unklar / Teilweise / Verstanden / Sicher (wirkt wie Nochmal / Schwer / Gut /
  Leicht auf den Lernplan). Lernaufgaben stehen für sich (keine
  Leicht/Mittel/Schwer-Ordner), kommen nicht in die Probeklausur und nicht in
  den Sprint (zu lang).
- **Aufgaben-Ordner:** Im Fach gibt es (sobald es solche Aufgaben gibt) den
  Knopf "Aufgaben-Ordner": alle Lernaufgaben des Fachs, dauerhaft
  einsehbar – geordnet nach Datei und Seite, mit Aufgabe, Erklärung, "Im
  Skript" (springt zur Stelle im Original) und Bearbeiten/Löschen, unabhängig
  vom Lernplan.
- **Rot vor der Klausur:** Ab **20 Tage** vor der Klausur (auch am
  Klausurtag, danach nicht mehr) wird der Ordner rot – der Knopf im Fach
  ("Klausur in 12 Tagen"), ein Hinweis auf der Fachkarte der Startseite und
  ein roter Kasten oben im Ordner: jetzt außerhalb der App durcharbeiten,
  z.B. auf Papier. Dafür braucht das Fach ein Klausurdatum.

### 5j. Fragetyp Tabelle: Tabellen direkt in der App ausfüllen

- Enthält ein Übungsblatt oder eine Folie eine auszufüllende Tabelle, legt
  die KI beim Import/Nachbereiten/"Frage erstellen" eine **Tabellen-Frage**
  an: vorgegebene Zellen werden angezeigt, die auszufüllenden sind
  Eingabefelder (die Lösung – mit Varianten, per `;` getrennt – ist
  hinterlegt). Breite Tabellen lassen sich seitlich scrollen.
- Prüfen je Zelle mit Tippfehler-Toleranz; lehnt der Abgleich eine Zelle ab,
  prüft die KI (mit API-Key) nach, ob sie trotzdem stimmt. Danach
  **Teilpunkte**: alle Zellen richtig = richtig, ab 80 % = "fast richtig"
  (zählt als *Schwer*, die Ampel steigt nicht), darunter = falsch. Falsche
  Zellen zeigen ihre Lösung.
- Tabellen zählen zur Stufe *Schwer*. In der Probeklausur zählt nur die
  komplett richtige Tabelle.
- Bearbeiten in der Kartenliste: jede Zelle ist ein Textfeld, das Schloss
  schaltet zwischen *vorgegeben* und *auszufüllen*; Zeilen/Spalten lassen
  sich anhängen und entfernen.
- KI-Format (auch für "JSON einfügen"): `"type": "table", "table": [["Kopf",
  "Kopf"], ["gegeben", {"answer": "Lösung; Variante"}]]` – statt des Objekts
  geht auch `"[[Lösung]]"`.

### 5i. Ampel je Fach und mehrere Karten auf einmal bearbeiten

- Auf der Startseite zeigt jedes Fach einen Balken mit den Anteilen gut
  (grün), mittel (gelb) und schwach (rot) seiner gelernten Karten, darunter
  die Prozente und wie viele noch neu sind.
- Kartenliste → Knopf "Mehrere auswählen" (oder lange auf eine Karte
  drücken): Karten ankreuzen (das Häkchen an einem Ordner wählt alle seine
  Fragen), dann über das Bearbeiten-Menü Gewichtung, Stufe, Ordner oder
  Einheit für alle setzen, den Lernstand zurücksetzen oder alle löschen.

### 5h. Leicht → Mittel → Schwer: erst die leichte Stufe, dann die nächste

Fragen zum selben Sachverhalt kommen nicht mehr alle gleichzeitig dran:

- **Nur die aktuelle Stufe wird gelernt.** Solange eine leichte Frage noch
  nicht grün ist (an 4 verschiedenen Tagen richtig), warten Mittel und Schwer.
  Sitzt Leicht, ruht sie und Mittel kommt dran, danach Schwer. Ist auch Schwer
  grün, bleibt nur sie in der Wiederholung (Spaced Repetition), die leichteren
  zählen in der Ampel als grün.
- **Fehlt eine Stufe**, rückt die nächste nach (z.B. direkt Schwer, wenn es
  kein Leicht gibt); gibt es kein Schwer, bleibt Mittel dauerhaft in der
  Wiederholung. Eine Frage ohne andere Stufen läuft ganz normal.
- **Welche Fragen zusammengehören – als Ordner sichtbar**: In der
  Kartenliste liegen zusammengehörige Fragen in einem zugeklappten Ordner.
  Darauf stehen der Name (was die Fragen abfragen), die schwerste Frage und
  der Stufenstand (✓ geschafft, ▶ gerade dran, 🔒 wartet). Aufgeklappt
  stehen die Fragen nach Leicht / Mittel / Schwer sortiert darunter. Über ⋮
  lässt sich ein Ordner umbenennen oder auflösen.
- **Woher die Ordner kommen**: neue Fragen aus Nachbereiten bekommen Ordner
  und Stufe direkt von der KI; "Frage erstellen" mit Leicht/Mittel/Schwer
  ist eine einzige Karte mit Stufen (aufgeklappt unter "Stufen dieser
  Frage" zu sehen). Für bereits vorhandene Karten gilt zunächst: gleiches
  Konzept = ein Ordner, Stufe aus dem Fragetyp (Auswahl leicht,
  Lückentext/Zuordnen mittel, Freitext/interaktiv/Tabelle schwer) – die
  Liste weist darauf hin, dass das ungeprüft ist. **"Per KI in Ordner
  sortieren"** (Menü der Kartenliste) geht alle Fragen des Fachs durch: in
  einen Ordner kommen nur Fragen, die wirklich dasselbe Wissen verschieden
  schwer abfragen – sonst würde eine leichte Frage zu früh aus dem Plan
  genommen. Die KI arbeitet in Portionen zu 80 Fragen und bekommt die
  Ordnernamen der vorigen Portionen mit, damit Zusammengehöriges auch
  portionsübergreifend in einem Ordner landet.
- Von Hand: "Stufe" an einer Karte; mehrere auswählen → "In Ordner legen"
  (vorhandener oder neuer Ordner) bzw. "Aus Ordner nehmen".
- Gilt im Daily Quiz, in Üben, Sprint und im Fehlertagebuch – nicht in der
  Probeklausur (die fragt je Ordner die schwerste Stufe, wie in der echten
  Klausur).

**Fehler-Leiter**: Geht eine Frage 2× in Folge schief, erscheint vor dem
Antworten automatisch eine KI-Hilfestellung; nach dem 3. Fehler eine zweite,
deutlichere. Beim 4. Fehler in Folge kommt die leichtere Stufe zurück in den
Plan (bei einer Stufenkette die vorige Stufe, sonst die leichteren Fragen
desselben Sachverhalts), bis sie wieder sitzt. Die Hilfestellungen werden an
der Karte gespeichert (auch offline wieder da). Richtig mit Hilfestellung
zählt, lässt die Ampel aber nicht steigen.

### 5g. Gewichtung: wichtige Aufgaben und Fächer öfter üben

Jede Karte und jedes Fach hat eine **Gewichtung** (Standard 1×). Sie bestimmt,
wie oft eine Frage drankommt: der Abstand bis zur nächsten Wiederholung wird
durch das Gewicht geteilt – eine 2×-Karte kommt also etwa doppelt so oft
wie eine 1×-Karte mit demselben Wissensstand. Der Wissensstand (Ampel) selbst
bleibt davon unberührt.

- **Standard beim Erstellen**: Fragen aus Vorlesungsfolien 1×, Aufgaben aus
  Übungsblättern 1,5× (PDF-Fragen-Import, Import-Modus in Nachbereiten,
  "Frage erstellen" und Zwischen-Check auf einem Übungsblatt).
- **Je Karte ändern**: Kartenliste → Karte aufklappen → "Gewichtung"
  (0× bis 3×; für mehrere Karten auf einmal: Auswählen → "Gewichtung
  setzen"). Abweichende Gewichte stehen in der Statuszeile ("1,5×
  gewichtet").
- **Ganz auf 0 = stummgeschaltet**: Zieht man den Regler einer Karte ganz
  nach links ("Aus"), kommt die Frage **nie mehr dran** – nicht im Daily Quiz
  (weder als neue noch als fällige Karte, auch nicht bei "Freiwillig
  weiterlernen"), nicht beim Üben, im Sprint, in der Probeklausur und bei den
  Schwachstellen. Sie zählt auch **nicht in Ampel und Statistik** (eine
  stumme rote Karte zieht die Ampel nicht runter) und hält die Stufen ihrer
  Gruppe (Leicht → Mittel → Schwer, siehe 5h) nicht auf: die nächste Stufe
  ist dann dran. Eine stumme Lernaufgabe steht nicht im Aufgaben-Ordner (5k).
  Die Karte bleibt in der Kartenliste ("Stummgeschaltet – kommt nie dran")
  und lässt sich dort jederzeit wieder einschalten; im Fach steht, wie viele
  stumm sind. Für das **Fach** geht der Regler weiterhin nur bis 0,5×.
- **Je Fach**: Fach bearbeiten → "Gewichtung". Ein höher gewichtetes Fach
  (z.B. Technik 2×) wirkt auf ALLE seine Karten (Karten- × Fach-Gewicht) und
  bringt im Daily Quiz zusätzlich mehr neue Karten pro Tag (höchstens 15, in
  den letzten 3 Tagen vor der Klausur weiterhin keine neuen).

Die Gewichtung gilt überall, wo Antworten verbucht werden (Daily Quiz, Üben,
Sprint, Probeklausur), und bleibt bei Export/Import und "Lernstand
zurücksetzen" erhalten.

### 5f. Unsichere Fragen beim Import: Fragetyp-Fallback sichtbar statt stumm

Beim Import aus einer PDF (Altklausur/Übungsblatt, "Fragen aus PDF
importieren" und der Import-Modus in Vorbereiten/Nachbereiten) prüft die KI
je Frage der Reihe nach, ob sie sich sinngemäß in einen der bestehenden
Fragetypen (Auswahl, Lückentext, Zuordnen, Freitext) übernehmen lässt, sonst
ob sie sich als eigenständige interaktive **html**-Aufgabe nachbauen lässt,
und wählt erst als letzten Ausweg eine schlichte Karteikarte
(`_scanPdfQuestionsSystemPrompt`/`_importQuestionsSystemPrompt` in
`lib/services/ai_service.dart`). Ist die Antwort der KI für den gewählten
Typ unvollständig (z.B. eine Auswahlfrage ohne Optionen), wird das nicht mehr
still auf eine Karteikarte heruntergestuft: `QuestionParsing.
normalizeGeneratedFlashcard` markiert solche Einträge (`typeDowngraded` +
`requestedType`), die Vorschau zeigt sie mit einem Warnhinweis ("Unsicher:
sollte … sein"), und vor dem Speichern wird gefragt, wie damit verfahren
werden soll: trotzdem als Karteikarte speichern oder weglassen.

### 5e. "Im Skript" schon während der Aufgabe, nicht erst danach

Beim Lernen (Daily Quiz, Üben, Sprint, html-Fragen, Probeklausur-Durchsicht)
lässt sich das Original-Arbeitsblatt/Skript jetzt schon SEHEN, WÄHREND man an
der Aufgabe sitzt – nicht erst nach dem Antworten. Gerade bei aus einem
Übungsblatt importierten Fragen transkribiert die KI die Aufgabenstellung
nicht immer perfekt; der Button "Im Skript" (`SourceLinkButton` in
`lib/ui/study/study_aids.dart`) springt über `SourceLocator`/`openMaterialAt`
zur passenden Seite (exakt über `Flashcard.sourceMaterialId`/`sourcePage`,
sonst über eine Textsuche als Vermutung) und ist jetzt zusätzlich schon VOR
dem Beantworten sichtbar, sowie in der Durchsicht nach einer Probeklausur.
Bewusst ausgenommen bleibt die laufende Probeklausur selbst (`examMode`) –
wie in einer echten Klausur gibt es dort keine Hilfen während der Bearbeitung.

### 5d. Direkt aus einer Seite: Konzept speichern / Frage erstellen

Zwei weitere Buttons in derselben AppBar machen den Lernmodus vollständig:
Während man eine Vorlesung durchgeht, lässt sich zu JEDER einzelnen Seite
sofort ein Konzept oder eine Frage erzeugen, statt dafür extra in den
Nachbereiten-Modus zu wechseln.

- **Konzept speichern** (`PageConceptSheet`) – die KI erstellt aus dem Text
  GENAU dieser Seite einen Titel + eine ausführliche Erklärung
  (`AiService.generatePageConcept`). Nachbarseiten-Text wird nur als
  optionaler Zusatzkontext mitgegeben – die KI nutzt ihn laut Systemprompt
  ausschließlich, wenn die aktuelle Seite allein sonst unklar/unvollständig
  wäre, statt ihn immer einzuarbeiten. Vor dem Speichern lässt sich das
  Ergebnis direkt bearbeiten oder per freier Anweisung ("kürzer",
  "umformulieren", "mehr Fokus auf …") iterativ überarbeiten. Gespeichert
  wird es als ganz normales Konzept in der Konzepte-Liste des Fachs, aber
  mit einem Quasi-Link zurück zu Material + Seite
  (`Concept.linkedMaterialId`/`linkedPageNumber`) – ein Klick auf "Seite N"
  im Modul-Detail öffnet den Viewer direkt auf genau dieser Seite
  (`MaterialViewerScreen.initialPage`).
- **Frage erstellen** (`PageQuestionCreationSheet`) – erzeugt aus derselben
  Seite **1 bis 5 Fragen** auf einmal – oder mit Anzahl **"KI"** so viele,
  wie die Seite hergibt (eine je prüfungsrelevantem Fakt, höchstens
  `AiService.maxAutoPageQuestions` = 8; eine inhaltsarme Seite ergibt eine
  Frage) – (mehrere prüfen unterschiedliche
  Aspekte), jede in bis zu drei Stufen **Leicht/Mittel/Schwer** desselben
  Fakts. Jede Stufe ist einzeln an-/abwählbar, der Fragetyp pro Stufe per
  Dropdown wählbar – auch **"Interaktiv"** (html, auf Android/iOS und
  im Browser interaktiv, unter Windows Karteikarte) – oder auf **"KI entscheidet"** (Standard)
  – dann wählt die KI das Format passend zur Stufe (leicht eher Auswahl,
  schwer eher freies Erinnern, siehe `_variantTypeRule`/Schwierigkeits-
  Eskalation); "Interaktiv", "Bild beschriften" und "Bild markieren" wählt
  sie dabei nie von selbst. Bei den beiden Bildfragen setzt die KI die
  Stellen bzw. den Bereich selbst (relativ zum markierten Ausschnitt oder
  zur ganzen Seite); in der Vorschau lassen sie sich mit "Bild & Stellen
  bearbeiten" korrigieren. Unter **"Bildfrage selbst erstellen"** geht es
  ohne KI: Ausschnitt bzw. Seite im Bild-Editor öffnen, Stellen setzen oder
  Bereich ziehen, Beschriftungen abdecken, Frage eingeben – die Frage
  landet wie die KI-Fragen in der Vorschau ("Selbst erstellt") und bleibt
  bei einer Neu-Generierung erhalten.
  **Fokus**, alles optional und kombinierbar: per **"Bereich markieren"**
  einen Rahmen um einen Teil der Seite ziehen (`PageRegionPicker` – ideal für
  Diagramme/Formeln, die sich nicht als Text auswählen lassen; der
  Ausschnitt geht als zweites Bild an die KI, `cropImageRelative`), eine
  Textstelle bzw. eigene Anweisung vorgeben (vorbelegt aus der Textauswahl
  im PDF oder einer roten Markierung) und optional die erwartete Antwort.
  Bleibt alles leer, wählt die KI selbst das Wichtigste der Seite.
  **KI-Modell wechseln:** Über dem Knopf "Frage erstellen" steht das
  Modell, das gerade gilt (Standard: das Vision-Modell aus den
  Einstellungen); ein Tipp darauf öffnet die durchsuchbare Modellliste
  (nur Modelle mit Bildverständnis, mit Preis), "Standard" setzt zurück. Die
  Wahl gilt nur für dieses Fenster – die Einstellungen bleiben. Bei
  Tabellen, interaktiven Seiten, Bildfragen und sehr inhaltsreichen Seiten
  steht ein Hinweis, dass sich ein stärkeres Modell lohnt. In der Vorschau
  gibt es dasselbe Feld samt **"Neu"**: alle KI-Fragen mit dem gewählten
  Modell komplett neu erstellen (selbst erstellte Bildfragen bleiben) –
  "Überarbeiten" nutzt es ebenfalls. Dasselbe Feld gibt es in Nachbereiten
  ("KI erstellt" und "Fragen importieren", beim Import mit PDF nur Modelle
  mit Bildverständnis); die Zweitmeinung (Crosscheck) behält ihr Modell.
  Bewusst IMMER multimodal (Seiten-Screenshot ans Vision-Modell) statt
  optional umschaltbar – einfacher UND robuster, da Folienseiten oft
  Diagramme/Formeln enthalten, die reiner Text nicht wiedergibt. Die
  generierten Karten lassen sich vor dem Speichern eins zu eins wie im
  echten Quiz durchklicken (`QuestionAnswerView`, dieselbe Ansicht wie
  Daily Quiz/Üben statt einer reinen Textvorschau), per freier Anweisung
  ("einfacher formulieren", "anderer Fokus") überarbeiten und bei mehreren
  Fragen einzeln abwählen (Fragen-Chips oben in der Vorschau). Beim Speichern werden die Stufen einer Frage NICHT
  als unabhängige Karten abgelegt, sondern zu einer Eskalationskette
  zusammengeführt (siehe oben): nur die leichteste Stufe landet sofort
  fällig (`due: jetzt`) im Daily Quiz, die übrigen liegen bereits fertig
  ausformuliert als `Flashcard.pendingVariants` bereit und werden erst bei
  Beförderung sichtbar.
  Die KI entscheidet zusätzlich pro Karte, ob der Seiten-Screenshot für den
  Kontext der Frage nötig ist (`"needsImage"` im JSON-Ergebnis, z.B. bei
  einem Diagramm/einer Formel/einer Skizze, ohne die die Frage nicht
  verständlich wäre) – nur dann wird der Screenshot (bzw. mit markiertem
  Bereich genau dieser Ausschnitt) als `Flashcard.imageBase64`
  mitgespeichert und später beim Beantworten (Daily Quiz, Üben, überall wo
  `QuestionAnswerView` genutzt wird) oberhalb der Frage angezeigt. Rein
  textbasierte Fragen bekommen bewusst KEIN Bild angehängt, um die lokale
  Datenbank nicht unnötig aufzublähen. Im Zweifel hängt die KI lieber ein
  Bild an – ein unnötiges lässt sich mit **"Bild entfernen"** wieder
  löschen: in der Vorschau, in der Kartenliste und direkt beim Lernen
  (Knopf oben rechts am Bild; nicht bei Bildfragen, die ihr Bild brauchen).
  Solche direkt beim Betrachten selbst erstellten Fragen tragen zusätzlich
  `Flashcard.priorityIntroduction = true`: sie umgehen damit das Einheiten-
  "behandelt"-Gate im DailyScheduler (eine bewusst JETZT gestellte Frage ist
  per Definition schon relevant, unabhängig davon, ob die zugehörige
  Vorlesungseinheit separat als "behandelt" markiert wurde) und werden beim
  Auffüllen des Tages-Budgets vor der reinen createdAt-Reihenfolge
  einsortiert – ohne das würde eine frisch gestellte Frage sonst hinter
  einem großen Altbestand noch nicht eingeführter Bulk-generierter Karten
  verschwinden und tagelang nicht im Daily Quiz auftauchen.

### 5c. Lernmodus-Zwischen-Check (Checkpoint-Quiz)

`MaterialViewerScreen` ist damit schon ein vollwertiger "Lernmodus": Folie
ansehen, markieren, Notiz schreiben, Fragen zur Seite stellen, speichern –
alles an einem Ort. Zusätzlich bietet der Viewer alle
`AppSettings.checkpointQuizPageInterval` gelesenen Seiten (Einstellungen →
"Lernmodus", Default 5, 0 = aus) einen kurzen, überspringbaren Zwischen-
Check per SnackBar an: 2-3 KI-generierte Kurzfragen NUR zum gerade gelesenen
Seitenabschnitt (`AiService.generateCheckpointQuiz`, per-Seite-Textextraktion
über `PdfTextExtractor`), angezeigt über dieselbe `QuestionAnswerView` wie
Daily Quiz/Üben. Wer den Check ignoriert oder abbricht ("Später"), verliert
nichts – bewusst nicht blockierend. Falsch beantwortete Fragen werden aber
automatisch als neue, fällige Karteikarte gespeichert (`due: jetzt`): so
"merkt sich die KI", wo es hakt, ohne dass man selbst etwas dafür tun müsste
– die nächste Daily-Quiz-Session enthält sie automatisch. Ist eine
Übungsklausur hochgeladen (siehe oben), fließt sie hier als Stil-Referenz
mit ein.

### 5b. Frage zur aktuellen Seite (Vision-Modell)

Im selben `MaterialViewerScreen` öffnet der Button "Frage zur Seite" (in der
AppBar) einen Frage-Chat zu genau der Seite, die gerade sichtbar ist: ein
Screenshot des aktuellen PDF-Viewer-Ausschnitts (`RepaintBoundary` um
`SfPdfViewer`, kein PDF-Rendering – 1:1 das, was der Nutzer gerade sieht,
inkl. Zoom) geht zusammen mit dem Volltext des GESAMTEN Dokuments als
zusätzlicher Kontext an das **Vision-Modell** aus den Einstellungen
(`AppSettings.visionModelId` – bis hierhin nur vorbereitet, aber ungenutzt;
dies ist die erste tatsächliche Verwendung). So sieht die KI Diagramme,
Formeln oder Layout, die reiner Text nicht wiedergibt, UND kann Begriffe
einordnen, die an anderer Stelle im Dokument erklärt werden
(`AiService.answerPageQuestion`). Der Chat ist session-lokal (nicht
persistiert) und öffnet als Bottom-Sheet, ohne den restlichen
Viewer-Zustand (Markierungen/Notiz) zu beeinflussen.

### 5a2. Folie direkt in Vorbereiten/Nachbereiten ansehen

Die reine Bytes-Persistenz (siehe oben) reicht für sich genommen nicht: die
Session-Ansicht von "Ausführlich vorbereiten" zeigte bis eben nur die von
der KI markierten Textstellen + den Frage-Chat, nie die Folie selbst – die
Bytes lagen zwar im Speicher, aber ohne UI-Zugriff darauf. Deshalb öffnet ein
Augen-Symbol pro Foliendatei – im Dateien-Auswahlschritt (Kurz **und**
Ausführlich, in `PrepareScreen`) sowie zusätzlich pro markierter Datei direkt
in der Ausführlich-Session – `PdfPreviewScreen`: eine reine Lese-Ansicht der
tatsächlichen, noch nicht gespeicherten PDF-Bytes samt eigenem "Frage zur
Seite"-Button (nutzt denselben `PageQuestionSheet`/`AiService.answerPageQuestion`
wie `MaterialViewerScreen`, nur ohne Markier-Funktion, da dafür ein
gespeichertes `MaterialItem` fehlt). Dieselbe Ansicht steht in `ReviewScreen`
(Nachbereiten) für die Folien-Liste zur Verfügung. Nach dem Speichern ist die
Folie zusätzlich wie gewohnt über `MaterialViewerScreen` mit voller
Markier-Funktion erreichbar.

### 5a. Folien markieren (rot/grün/gelb) + KI-Vorschläge

Ein Tippen auf ein hochgeladenes PDF-Foliendokument (Materialien-Liste im
Fach) öffnet `MaterialViewerScreen`: Text auswählen und mit rot (eignet
sich als Prüfungsfrage), grün (Antwort/Schlüsselfakt) oder gelb (sonst
relevant) markieren, dazu eine kurze Notiz. Der "KI-Vorschläge"-Button
lässt das Fragenerstellen-Modell (`AiService.suggestHighlights`) selbst
wichtige Stellen vorschlagen; sie werden per Text-Matching
(`HighlightMatcher`) im PDF wiedergefunden und automatisch platziert – nicht
auffindbare Zitate bleiben als reiner Kontext-Eintrag erhalten (erscheinen
unten in der Liste, aber nicht sichtbar im Dokument). Alle Markierungen +
die Notiz fließen als "vom Nutzer als besonders wichtig markiert"-Kontext
in Vorbereiten/Nachbereiten/Chat mit ein (`HighlightContext`). Nur für
PDF-Folien verfügbar (Original-Bytes werden dafür beim Upload zusätzlich
gespeichert, siehe `MaterialFileStore`); andere Formate/Übungsaufgaben
funktionieren weiterhin rein textbasiert.

Platz für die Folie: eine schmale Werkzeugzeile über der PDF. Links blendet
der Stift die Markier-Farben ein und aus, rechts öffnet "Markierungen &
Notiz" den unteren Bereich (standardmäßig zu). Beides merkt sich die App bis
zum Neustart. Dazwischen der Zoom wie in Word: − / + in Stufen oder direkt
10 %, 25 %, 50 %, 75 %, 100 % (Seitenbreite) bis 800 %; Zoomen per Geste oder
Mausrad wird übernommen. Unter 100 % wird die Seite verkleinert und
zentriert (der PDF-Viewer selbst zoomt nicht unter die Seitenbreite).

Diese Original-Bytes werden bei JEDEM Upload-Weg gespeichert – nicht nur
beim direkten "Material hochladen" in `ModuleDetailScreen`, sondern
genauso beim Foliten-Upload in `PrepareScreen` (Kurz **und** Ausführlich)
und in `ReviewScreen` (Nachbereiten). Dadurch ist eine Folie unabhängig
vom Weg, über den sie ins Fach kam, immer über `MaterialViewerScreen`
einsehbar, markierbar und für "Frage zur Seite" (siehe 5b) nutzbar – ohne
das läge nach Vorbereiten/Nachbereiten nur der extrahierte Text vor
(`hasViewablePdf == false`), die eigentlichen Folien wären unsichtbar.
