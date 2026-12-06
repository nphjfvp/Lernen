# AI-Historie – Lernen

Alle umgesetzten Punkte der Reihe nach (1 = ältester), mit den Namen von
Klassen, Keys, Tests und Entscheidungen – Nachschlagewerk für KI-Sitzungen.
Der allgemeine Kontext (Regeln, Datenmodell, Stolperfallen, Stand) steht in
[AI_CONTEXT.md](../AI_CONTEXT.md); nutzerseitige Beschreibung der Änderungen
in [CHANGELOG.md](../CHANGELOG.md).

Umgesetzt (alle vom Nutzer freigegebenen Punkte, je ein Commit):
1. Gemeinsamer `ReviewService`/`CardReviewMixin` für Daily Quiz, Üben, Sprint,
   Probeklausur.
2. Beförderung erst bei Ampel-Grün, Neustart der neuen Stufe, 7-Tage-Deckel
   für Durchgangsstufen; „Schwer“ senkt die Ampel nicht; Sprint zählt.
3. Daily-Quiz-Tagesstand übersteht Neustart; „Aktualisieren“ ohne zweites
   Neu-Karten-Budget.
4. Sync komprimiert + aufgeteilt (1-MiB-Limit gelöst), PDFs reisen nicht mit,
   Auto-Sync mit Offline-Retry und Schutz vor Überschreiben.
5. KI-Tipp vor, KI-Erklärung („Erklär mir das“, „Einfacher erklären“) nach
   der Antwort.
6. Schwachstellen/Fehlertagebuch (`WeaknessService`, `WeaknessScreen`) inkl.
   „die 20 schwächsten üben“ und KI-Musteranalyse.
7. Probeklausur mit Zeitlimit, Note (Hochschulskala), Auswertung je Einheit,
   Durchsicht mit KI-Erklärung, Verlauf.
8. LaTeX-Darstellung + JSON-Reparatur für Formeln.

Zweite Runde (nach `AUDIT.md`/`DESIGN_IDEEN.md`, Stand 26.09.2026):
9. Audit-Fixes B1–B3, H1, H3, H4, H6–H8, H11 + Kleinkram (siehe AUDIT.md).
10. Einheiten mit Termin (automatisch behandelt), „Termine aus Stundenplan“,
    KI-Einheitenvorschläge.
11. Texterkennung für gescannte PDFs (automatisch + manuell).
12. PDF-Sync über den eigenen Speicher (S3/WebDAV), ohne Zugangsdaten aus.
13. CSV-Export/-Import von Karten (Backup, Anki).
14. „Frage erstellen“: Typ je Stufe oder „KI entscheidet“, 1–5 Fragen auf
    einmal, Bereich auf der Seite markieren, „Interaktiv“ wählbar.

Dritte Runde (gründliche Code-Analyse, siehe `CODE_ANALYSE.md`):
15. Zuordnen-Blocker (doppelte Ziele) und ~50 weitere Befunde behoben –
    u.a. Lückentext-KI-Prüfung, verlorene Updates/Zombie-Karten,
    Kalendertage/Zeitumstellung, Sync-Download-Schutz, Export mit
    Zusammenfassungen und Lernstand-Wahl, Doppelspeichern, Daily-Quiz-
    Wiederholungsrunde (Fehler zählen einmal pro Tag).
16. Bildfragen „Bild beschriften“/„Bild markieren“ (aus der Vorgänger-App)
    und Bild-Editor (abdecken, beschriften, Stellen/Bereich setzen) in
    „Frage erstellen“, Kartenliste und beim Lernen.
17. Sync-Lücken: geänderte Einstellungen (API-Key, Modelle, PDF-Speicher)
    lösen den Auto-Sync aus; Einstellungsfelder folgen einem Download (vorher
    konnte ein leeres Feld den geholten Key überschreiben); Lerntage,
    Probeklausuren, Chats, Ampel-Trend, Daily-Stand und Vorlieben reisen mit.
    Nach der Anmeldung Cloud-Stand anbieten, „Passwort vergessen“, Editor für
    alle Fragetypen und Suche in der Kartenliste, PdfJs für die Web-Version.
18. Bild beschriften v2: austauschbare Stellen (Gruppen), Eintippen mit
    Tippfehler-Toleranz + KI-Nachprüfung, Bild-Editor mit Verschieben/
    Skalieren/Schriftgröße, KI deckt Original-Beschriftungen selbst ab
    (bearbeitbar) und liest Positionen an einem Koordinatenraster ab.
19. „Fragen aus PDF importieren“ (jede Seite, jede/inhaltliche Fragen,
    fehlende Lösungen ergänzen), Anzahl „KI“ bei „Frage erstellen“, Bilder
    aus Fragen entfernen.
20. Import 1:1: Seiten als Bild an die KI, Aufgabenform bleibt (auch
    interaktiv und Bildfragen), Abbildungen als Ausschnitt; tolerantes
    Einlesen der KI-Antworten (Ursache für „nur Freitext“); Übungs-PDFs
    ansehbar; Nachbereiten-Import nutzt den seitenweisen Import.
21. Lernhilfen: Karten kennen ihre Quellseite (`sourceMaterialId`/
    `sourcePage`, sonst `SourceLocator`: Konzept-Link oder Textabgleich über
    `extractPageTexts`, im Speicher gecacht), „Im Skript“ öffnet sie
    (`openMaterialAt` in `material_opener.dart`, lädt bei Bedarf aus dem
    Cloud-Speicher), „Kurze Lerneinheit“ (`miniLesson`, per
    `FlashcardRepository.updateStudyAids` am gespeicherten Stand), Sokrates-
    Dialog bei oft falschen Karten und im Fehlertagebuch.
22. Drei Farb-Skins ("Ruhig", "Klar", "Lebendig") unter Einstellungen →
    Erscheinungsbild, "Klar" als neuer Standard, jederzeit ohne Neustart
    umschaltbar. Bewusst nur Farben (Nutzer-Entscheidung) – Layout, Formen
    und Typografie bleiben in allen drei Skins identisch. Jeder Skin ist ein
    eigenes, vollständiges `AppColors`-Set für Hell/Dunkel
    (`AppColors.of(AppThemeSkin, Brightness)`), `AppTheme.forSkin(...)` baut
    das passende `ThemeData`; `main.dart` liest den gewählten Skin reaktiv aus
    `SettingsRepository` (kein Neustart nötig). `AppSettings.themeSkin`
    (Standard `'klar'`) reist über Konto-Sync/Sync-Code mit, ein leerer/
    fehlender Cloud-Wert überschreibt nie die lokale Wahl. Grundlage waren
    drei Hell/Dunkel-Mockup-Paare (Design-Richtungen A/B/C), aus denen der
    Nutzer B ("Klar") als Vorlage bestätigt hat.
23. Hell/Dunkel-Vorgabe unabhängig von der Systemeinstellung: drei Optionen
    (System/Hell/Dunkel) unter Einstellungen → Erscheinungsbild.
    `AppSettings.themeModePreference` (Standard `'system'`) wird über
    `AppThemeModePreference.themeMode` (`lib/theme/app_theme.dart`) auf
    `MaterialApp.themeMode` gemappt, reaktiv aus `SettingsRepository` gelesen
    wie der Farb-Skin, reist ebenso über Sync/Sync-Code mit.
24. "Im Skript" beim Lernen jetzt schon VOR dem Antworten sichtbar (neuer
    `SourceLinkButton`, `lib/ui/study/study_aids.dart`), nicht mehr erst nach
    dem Beantworten/Umdrehen – zusätzlich auch in der Durchsicht nach einer
    Probeklausur. Weiterhin ausgenommen: die laufende Probeklausur selbst
    (`examMode`). `PdfQuestionImportScreen` meldet zusätzlich sichtbar, wenn
    das hochgeladene Arbeitsblatt selbst nicht gespeichert werden konnte
    (statt die Karten stillschweigend ohne funktionierende Quellseite zu
    importieren).
25. Import-Fragetyp-Fallback nicht mehr stumm: `QuestionParsing.
    normalizeGeneratedFlashcard` markiert einen Eintrag, dessen erklärter Typ
    (single_choice/free_text/html/…) unvollständig war und deshalb auf
    `flashcard` zurückgestuft wurde (`typeDowngraded`/`requestedType`).
    `PdfQuestionImportScreen` und `ReviewScreen` zeigen das in der Vorschau
    als Warnhinweis und fragen vor dem Speichern, wie damit verfahren werden
    soll (trotzdem speichern oder weglassen) – vorher landeten solche Karten
    ohne jeden Hinweis als einfache Karteikarte in der App. Die Import-
    Prompts (`ai_service.dart`) wurden zusätzlich verschärft: die KI soll vor
    der Typwahl selbst prüfen, ob sie ihn wirklich vollständig ausfüllen
    kann, statt einen Typ zu behaupten, den sie nur halb befüllt.
26. Gewichtung von Karten und Fächern (`Flashcard.weight`, `Module.weight`,
    Standard 1,0; Karten aus Übungsblättern 1,5): höher gewichtet = kürzere
    Abstände (FSRS-Intervall ÷ Gewicht), beim Fach zusätzlich mehr neue
    Karten pro Tag. Einstellbar im Fach-Formular („Gewichtung“) und je Karte
    in der Kartenliste (Knopf „Gewichtung“, Statuszeile zeigt „1,5×
    gewichtet“). Export/Import und „Lernstand zurücksetzen“ behalten die
    Gewichte; CSV-Import legt 1,0 an.
27. Stufen-Fix (Nutzer-Befund: „alle erstellten Fragen werden abgefragt“):
    getrennte Karten desselben Konzepts liefen bisher unabhängig. Jetzt
    Leicht → Mittel → Schwer je Gruppe (5.6b), Fehler-Leiter mit zwei
    KI-Hilfestellungen und Rückfall (5.6), Nachbereiten liefert Stufe/Gruppe
    gleich mit, KI-Knopf ordnet Altbestand ein. Dazu: Ampel-Balken je Fach
    auf der Startseite (`MasteryBar`, wie im Design-Entwurf), sichtbarer
    „Auswählen“-Modus in der Kartenliste mit Sammel-Bearbeiten (Gewichtung,
    Stufe, zusammenfassen/einzeln, Einheit, Lernstand zurücksetzen, Löschen).
28. Fragetyp Tabelle (`QuestionType.table`, `Flashcard.tableRows` =
    Zeilen aus `QuestionTableCell {text, given}`; gespeichert als
    `{'t': …, 'fill': true}`, `QuestionTableCell.parse` liest auch
    `{"answer": …}` und `"[[Lösung]]"`). Prüfung `AnswerChecker.tableHits`/
    `tableResult` (lokal + KI über `checkFillBlankAnswers` für abgelehnte
    Zellen); alle richtig = richtig, ≥ `tablePartialShare` (0,8) = richtig
    mit `Grade.hard`, sonst falsch; Probeklausur: nur komplett richtig.
    Stufe schwer. Editor in `card_edit_screen.dart` (Schloss je Zelle),
    Anzeige in Listen über `TablePreview`. Klasse heißt bewusst nicht
    `TableCell` (Kollision mit Flutters Widget).
29. Ordner in der Kartenliste (Nutzer: „weiß die KI, was zusammengehört?
    Das soll sichtbar sein“): zusammengehörige Fragen als zugeklappter
    Ordner mit Name, schwerster Frage und Stufenstand, aufgeklappt nach
    Leicht/Mittel/Schwer; KI-Sortierung über das ganze Fach mit
    portionsübergreifenden Ordnernamen und strengerer Regel (5.6b).
30. Audit (September 2026), behoben: Tippfehler-Toleranz
    (`AnswerChecker._isTypo`) nie bei abweichenden Ziffern oder reiner
    Vorsilbe (homogen/inhomogen), Dezimalpunkt = -komma; Rückfall-Karten
    (`ReviewOutcome.reopened`) kommen sofort in die laufende Runde (Daily:
    Wiederholungsrunde, Üben: als Nächstes); wiederhergestellte
    Wiederholungsrunde ohne inzwischen gesperrte Karten; „Als richtig
    werten“ auch bei Tabellen; `copyWithContent` verwirft `aiHints`, wenn
    Frage/Lösung sich ändern; KI-Hilfen bekommen `Flashcard.promptText`
    (Optionen bzw. Tabelle mit „___“); Probeklausur je ausdrücklichem Ordner
    nur die schwerste Stufe (`StageGate.hardestPerFolder`, Konzept-Ordner
    vollständig); „In Ordner legen“ in einen Konzept-Ordner gibt ihm einen
    eigenen Gruppenwert (keine Konzept-ID als Name), Import übersetzt eine
    als Gruppe gespeicherte Konzept-ID; Ordnername-Dialog besitzt seinen
    Controller selbst; CSV-Ampel mit Stufen; Startseite lädt die Ampel nur
    sichtbar neu; KI-Sortierung schickt höchstens 200 bekannte Ordnernamen.
31. Geschenkte Fragen (Nutzer-Befund: Zuordnen mit nur einem Paar aus
    „Frage erstellen“, Stufe Mittel): `_noGiveawayRule` in allen Prompts,
    die selbst Fragen erstellen (≥3 Paare, ≥2 Kategorien/4 Begriffe,
    plausible Ablenker, Lösung nicht im Fragetext); Stufen-Hinweis im
    Seiten-Prompt empfiehlt Zuordnen nur bei mehrteiligen Fakten.
    `QuestionParsing._isComplete` verlangt ≥2 Paare mit ≥2 Zielen; eine
    Zuordnung mit genau einem Ziel wird zu free_text (Begriffe in „…“ an
    die Frage gehängt, Ziel = correctText). Gespeicherte:
    `AnswerChecker.isTrivialDrag` → nicht beantwortbar → Karteikarten-
    Ersatzansicht mit `Flashcard.promptText` (Begriffe) und Lösung zuerst.
32. Modellwechsel je Aktion (Nutzer-Wunsch: stärkeres Modell für Tabellen/
    große Aufgaben): `ModelOverrideTile` (`lib/ui/widgets/`) zeigt Standard
    aus den Einstellungen bzw. die Wahl, öffnet `showModelPickerSheet`
    (Katalog aus `ModelCatalogRepository?`, sonst `kFallbackModels`; mit
    `vision: true` nur Bild-Modelle); gewählt = null-Standard zurück. Die
    Wahl ist reiner Fensterzustand (`_modelOverride`), NICHT in den
    Einstellungen. `PageQuestionCreationSheet` (Vision-Modell; `aiFactory`
    nur für Tests; Vorschau: „Neu“ = `_generate()` nach Rückfrage, ersetzt KI-
    Fragen, behält `manual`) und `ReviewScreen` (Modi create/import;
    Import mit PDF vision; Wahl wird beim Moduswechsel verworfen; nicht
    beim Crosscheck). Weitere KI-Aufrufe (Prepare, Seiten-Frage, Chat …)
    haben noch keine Modellwahl.
33. Fragetyp `QuestionType.learn` („Lernen“, Nutzer-Wunsch für nicht quiz-
    fähige Aufgaben): `front` = Aufgabe 1:1, `back` = KI-Erklärung/Lösungsweg
    (Parser: `explanation`/`lösungsweg`/… → `back`; `_isComplete` verlangt
    `back`, sonst verworfen). Anzeige = Karteikarten-Ansicht mit anderen
    Beschriftungen (Unklar/Teilweise/Verstanden/Sicher = again/hard/good/
    easy) in `QuestionAnswerView._buildFlashcard` (`learn`-Flag). Keine
    Stufen-Gruppe (`StageGate.groupOf` → null, nicht `assignable`), NICHT in
    Probeklausur (`MockExamService.eligible`) und Sprint. KI-Prompts: Import
    (Text + PDF-Seiten, mit `imageBox` um die ganze Aufgabe), Konzepte/
    externes JSON, `_variantTypeRule`, wählbar im Seiten-Fenster. Aufgaben-
    Ordner: KEIN eigener Speicher – `TaskFolderService.tasksOf` filtert die
    `learn`-Karten (Sync/Export/Löschen kommen so gratis mit);
    `TaskFolderScreen`; rot per `TaskFolderService.isWarning` (Aufgaben > 0,
    Klausur 0…20 Kalendertage, UTC-gerechnet) im Fach-Knopf, auf der
    Home-Fachkarte und im Ordner. Kein „erledigt“-Häkchen (nur Hinweis).
34. Typ-Vorgaben je Stufe: `AppSettings.pageQuestionTierTypes`
    (`leicht`/`mittel`/`schwer` → `QuestionType.name`, fehlend = KI), im Sync
    (`syncedSettingsOf`/`mergeAiSettings`: fehlendes Feld lässt Lokales
    stehen, vorhandenes auch leeres gilt). Einstellungen-Abschnitt „Frage
    erstellen“ und `PageQuestionCreationSheet` (Vorbelegung in `initState`,
    „Typ-Auswahl als Standard merken“; nur Typen, keine An/Aus-Zustände).
    Gemeinsames Widget `QuestionTypeDropdown`.
35. Skript-Abgleich (Nutzer-Wunsch: „Im Skript“ bei Übungsblatt-Fragen soll
    die Erklärung zeigen): `Flashcard.scriptMaterialId`/`scriptPage`
    (`hasScript`, `scriptSearched`, `copyWithScript`; `scriptPage == 0` =
    gesucht/ohne Treffer, `null` = nie gesucht; in allen Rekonstruktions-
    stellen durchgereicht, Export-Reset + Import-Remap). `SourceLocator.locate`
    ist skript-first (`preferScript`, Standard): gespeicherte Skript-Seite →
    Übungsblatt-Quelle bevorzugt per `_guessInScript` in Folien → Blatt als
    Fallback → Konzept → Textabgleich; `PageIndex.rank` (IDF, ≥2 Treffer,
    Einheiten-Boost) ist die lokale Kandidatensuche. `ScriptMatchService`
    (`needsMatch`/`candidatesFrom`/`match`): je Karte Top-5-Seiten, KI
    (`AiService.matchCardsToScript`, Batches à 8, ungültige IDs → null) wählt
    Seite oder keine; Karten ohne Kandidaten brauchen keine KI, ein
    fehlgeschlagener Batch zählt in `failedCards` und wird nicht gespeichert.
    Speichern: `FlashcardRepository.updateScriptLocations`. UI:
    `ScriptMatchContext`/`matchNewCardsToScript` (`lib/ui/study/
    script_match_runner.dart`; liest Repos vor dem ersten await, Test-Seam
    `aiFactory`, still ohne Key/Folien-PDF) aus ReviewScreen,
    PageQuestionCreationSheet, PdfQuestionImportScreen, TaskFolderScreen;
    Kartenliste-Menü „Erklärungen im Skript suchen“ (Häkchen erneut prüfen,
    Chunks à 40). `SourceLinkButton`: bei Übungsblatt-Fragen vor dem
    Antworten „Aufgabenblatt“ (`preferScript: false`), danach „Im Skript“.
    Automatisch nur für Karten mit Nicht-Folien-Quelle; ohne Quelle nur von
    Hand (`includeUnsourced`). Nur Folien-PDFs auf dem Gerät zählen
    (`SourceLocator.scriptPdfs`).
36. KI-Modell-Favoriten: `AppSettings.favoriteModelIds` (Reihenfolge des
    Markierens, tolerant gelesen via `parseModelIds`, `favoritesToggled`),
    im Sync (fehlendes Feld lässt Lokales stehen, vorhandenes auch leeres
    gilt). `showModelPickerSheet` liest `SettingsRepository?` selbst
    (Stern je Zeile, Abschnitte „Favoriten“/„Alle Modelle“; ohne Repository
    keine Sterne); `ModelOverrideTile` zeigt Favoriten als `ChoiceChip`-
    Schnellwahl (Standard-Modell wählen = Override null).
37. Import-Optionen (Nutzer-Wunsch: beim „einfachen“ KI-Import eine zweite KI
    die Vollständigkeit prüfen lassen + Schwierigkeitsstufen): `ImportOptions`
    (`verify`, `levels` = Namen leicht/mittel/schwer) + `ImportOptionsCard`
    (`lib/ui/widgets/import_options_card.dart`) in `PdfQuestionImportScreen`
    und `ReviewScreen` (nur Import-Modus). Prüfung: `ImportVerifyService`
    (`lib/services/import_verify_service.dart`) liest die Seitentexte
    (`PdfService.extractPageTexts`, Seiten < 15 Zeichen = „nicht geprüft“) in
    Paketen à 4 Seiten mit `AiService.verifyImportedQuestions` (Zweitmeinungs-
    Modell `crosscheckModelId`, Prompt `_verifyImportSystemPrompt`; Antwort
    `documentCount`/`missing`/`surplus`+`kind`+`reason`/`note`, geparst von
    `parseImportVerification`). Ergebnis `ImportCheckReport` (Befunde
    `ImportFinding` mit `ref` = Position in der geprüften Liste; mehrere
    Dateien via `ImportCheckReport.merge`). Ändert NIE selbst etwas: UI
    `ImportCheckPanel` (`lib/ui/widgets/import_check_panel.dart`) zeigt
    Zählung + Begründung, Entscheidung je Befund (`FindingDecision`):
    missing → „Ergänzen“ = `PdfQuestionImportService.scan(..., focus: task)`
    für genau diese Seite (`AiService.scanPdfPagesForQuestions(focus:)`),
    surplus → „Entfernen“ (PDF-Import: abwählen inkl. Stufen; Nachbereiten:
    aus `_result['flashcards']` löschen). Stufen: `ImportStageService`
    (`lib/services/import_stage_service.dart`, Batches à 8) +
    `AiService.expandQuestionStages`/`parseStageExpansions`: Original bleibt
    unverändert (bekommt `level`/`group`), Varianten (nur gewünschte Stufen,
    nicht die des Originals, keine zurückgestuften) hinter dem Original,
    Ordnername je Frage eindeutig (`takenGroups`). Markierung an den Rohkarten:
    Nachbereiten `importId`/`variantOf`/`addedByCheck` (Crosscheck-Fixes
    behalten sie), PDF-Import `ScannedQuestion.variantOf`/`addedByCheck`;
    `PdfQuestionImportService.toFlashcards` schreibt `stageLevel`/`stageGroup`
    (Ordner + `#<Zeitstempel>` je Import). Test-Seams:
    `PdfQuestionImportScreen.aiFactory`, `ReviewScreen.aiFactory`.
38. Fortlaufender Import (Nutzer-Wunsch: alle PDFs hoch, sinnvolle Seitenzahl
    an die KI, dann letzte Seite erneut + neue Seiten, prüfen ob der letzten
    Frage Kontext fehlte): siehe „Fragen aus PDF importieren“ oben.
    Ersetzt die festen 3er-Pakete (parallel) durch überlappende, nacheinander
    gelesene Abschnitte; `PdfQuestionImportService.defaultPagesPerRequest` = 4,
    `defaultCharBudget` = 7000. `AiService.scanPdfPagesForQuestions` bleibt als
    dünner Wrapper um `scanPdfWindow`. Tests: `test/services/rolling_import_test.dart`,
    `test/ui/multi_pdf_import_test.dart`.
39. Gewichtung 0 = stumm (Nutzer-Wunsch: Fragen, die nie drankommen): `Flashcard.
    weight` darf 0 sein (`_sanitizeWeight`: ≤0 → 0, sonst 0,25–4;
    `Flashcard.isMuted`); `Module.weight` bleibt ≥ 0,25 und `WeightSlider`
    ohne `allowZero` ab 0,5 (nur der Karten-Regler/`_WeightDialog`/Sammel-
    Aktion gehen bis 0, Beschriftung „Aus“ via `weightLabel`). Zentral über
    `StageStatus.muted` (`StageGate.statuses`: stumme Karten sofort markiert
    und aus den Gruppen genommen → halten Stufen nicht auf): alles, was
    `statuses`/`learnable` nutzt, lässt sie aus – Daily-Plan und Extra-Batch
    (`_eligible`), Üben, Sprint, Schwachstellen-Übung, Wrong-Queue. Zusätzlich
    ausdrücklich gefiltert: `MockExamService.eligible`,
    `WeaknessService.rank`, `TaskFolderService.tasksOf`,
    `StageGate.reactivateEasier` (holt keine stumme Stufe zurück),
    `StatsService.compute` (Modulzahlen/Ø-Behaltensrate), `MasteryService.
    breakdown` (Ampel; `levelFor(stage: muted)` = neu), Fach-Detail
    (Zähler + Hinweis „N stummgeschaltet“). Bewusst NICHT: stumme Karten
    aus Export/Sync/CSV entfernen. Test-Falle: Widget-Tests, die in DERSELBEN
    Datei nach einem Test mit noch laufendem Speichern (`update`) weitere
    `saveAll` machen, können die Datenbank blockieren – neue Tests in eigene
    Datei (`test/ui/muted_weight_ui_test.dart`).
40. Daily Quiz unter der schwebenden Navigation (Nutzer-Screenshot: „Weiter“
    nicht erreichbar): die `FloatingNavBar` schwebt in `RootShell` ÜBER dem Tab
    (Stack), nimmt ihm also keinen Platz weg. `FloatingNavClearance`
    (`lib/ui/widgets/floating_nav_bar.dart`, Höhe `floatingNavClearance` =
    Rand 24 + Leiste 68 + 12) hält unten Platz frei – `DailyQuizScreen` packt
    seinen Inhalt hinein; die anderen Tabs (Home/Fortschritt/Kalender/
    Einstellungen) haben dafür festes Bottom-Padding (140–160). Neuer Tab mit
    Knöpfen ganz unten → `FloatingNavClearance` benutzen. Tests in
    `test/widget_test.dart`.
41. Laborversuch (Nutzer-Wunsch: Vorbereitung, Durchführung, Bericht eines
    Praktikumsversuchs; am Semesterende Prüfung darüber). Modell
    `lib/models/lab_experiment.dart` (`LabExperiment` mit Vorbereitungs-
    `LabQuestion`s, `LabPart`s aus `LabStep`/`LabTable`/Auswertungsfragen,
    `LabReportSection`s, `LabFeedback`; `LabPhase` aus Labortermin, `phase(now)`,
    `preparationOverdue`). Speicher: Sembast-Store `lab_experiments`,
    `LabExperimentRepository` hält ALLES im Speicher (`save` aktualisiert und
    benachrichtigt zuerst, schreibt dann; Konstruktor `openDatabase` nur für
    Tests). Hängt an: Fach löschen (`ModuleRepository.deleteCascade`), Cloud-
    Sync (`labExperiments`), Fach-Export/-Import (`reassigned` vergibt neue
    IDs und übersetzt Material-IDs; `withoutProgress` für "ohne Lernstand").
    KI (`AiService`): `structureLabExperiment` (Anleitung/Theorie → JSON für
    `LabExperiment.fromStructure`), `reviewLabAnswer`, `reviewReportSection`,
    `parseLabFeedback` – Regel: KI ist Gegenleser, KEINE Musterlösung und
    kein Umformulieren; leere Texte werden lokal als "leer" beurteilt (kein
    Aufruf). `LabContextService` sucht per `PageIndex` die passenden Skript-
    Seiten (Theorie vor Anleitung; Nicht-PDFs als Pseudo-Seiten ohne
    Fundstelle). `LabExportService`: Text und PDF (Standard-Schriften →
    `latin1Safe` ersetzt Ω/µ/Pfeile). UI in `lib/ui/lab/` (Anlegen,
    `LabExperimentScreen` mit vier Reitern, `LabExperimentsSection` im Fach);
    `LabAnswerField` speichert entprellt und beim Verlassen; `LabCard` hat ein
    eigenes durchsichtiges `Material` (sonst wirft `ListTile` in der Karte eine
    Assertion). Kalender: `CalendarEventType.lab/labReport` (`eventsInRange(
    labs:)`, abgegebene Berichte ohne Frist); Startseite: `labHomeHint`.
    `ReviewScreen(initialSlideMaterialIds:)` übernimmt Materialien vorab. Die
    Provider werden in Home/Kalender/Fach-Abschnitt/Export/Sync-Pull als
    `LabExperimentRepository?` gelesen (ältere Tests ohne den Provider).
    Falle (Test fand es): `cond ? [...a, x] : [...a]..[i] = x` bindet die
    Kaskade an die GANZE Bedingung – nie so schreiben. Tests: `test/models/
    lab_experiment_test.dart`, `test/services/lab_*_test.dart`, `test/
    repositories/lab_experiment_repository_test.dart`, `test/ui/lab_*_test.dart`,
    `test/ui/review_preselect_test.dart`. Grenzen: nur Text (keine Oszillogramm-
    Bilder), keine Diagramme/Messdaten-Auswertung, Quellen je Gruppe auf
    `AiService.labSourceCap` (45 000 Zeichen) gekürzt.
42. Sync Windows↔Android (Nutzer: "funktioniert nicht", ohne Fehlertext).
    Statisch geprüft: Windows-Plugin kann Blobs lesen/schreiben (seit
    cloud_firestore 6.7), die Web-Firebase-Konfiguration für alle Plattformen
    ist bei FlutterFire für Windows üblich. Gefunden und behoben: (a)
    `AutoSyncService.watchedStores` kannte `labExperiments` nicht (Lab-Änderungen
    lösten keinen Upload aus); (b) `Firebase.initializeApp(...).timeout(5 s)`
    galt auf allen Plattformen – dauerte die Initialisierung länger, war
    Firebase beim Start "nicht verbunden" und `AutoSyncService.start()` kehrte
    für die ganze Sitzung zurück; jetzt nur im Web; (c) Firestore-Lesezugriffe
    ohne `Source.server` lieferten offline still einen alten Cache-Stand,
    Schreibvorgänge hingen offline endlos (`_running` im Auto-Sync blieb true) –
    jetzt `SyncService._get` (Server, 45 s) und 2-min-Frist beim Schreiben;
    (d) `INTERNET` ausdrücklich im Main-Manifest. Neu: `SyncService.diagnose` +
    `SyncDiagnostics` (Fehlertexte, Ziel-Anzeige ohne ganzen Sync-Code,
    Vergleich mit dem Cloud-Stand) + Dialog "Verbindung prüfen" in den
    Einstellungen. Häufigste echte Ursachen, die die Diagnose sichtbar macht:
    Konto auf dem einen, Sync-Code auf dem anderen Gerät (Google-Anmeldung gibt
    es auf Windows nicht → Passwort zum Konto hinzufügen); Firestore-Regeln
    (`sync_parts`) nie veröffentlicht, obwohl der Stand über 900 KB komprimiert
    ist; Auto-Sync lädt nur HOCH – Herunterladen bleibt manuell ("Herunterladen"),
    das ist Absicht (kein stilles Überschreiben lokaler Änderungen). [Überholt
    durch Punkt 46: der Auto-Sync gleicht jetzt selbst ab.]
    Merke: `dart format` ohne `-l 120` bricht die Projektdateien um und
    bläht Diffs auf.
43. Sync-Verlust (Nutzer: Fortschritt vom PC weg; Android hatte hochgeladen,
    Windows-Upload/Android-Download gingen nicht). Ursachenlage: der Auto-Sync
    kann nur erkennen, dass die CLOUD seit dem letzten eigenen Abgleich
    gewechselt hat – nicht, dass ein anderes Gerät ungesicherte lokale Arbeit
    hat (Auto-Upload ist standardmäßig aus). Ein altes Gerät darf deshalb einen
    Cloud-Stand überschreiben, der seinem eigenen letzten Stand entspricht.
    Zusätzlich war der Multi-Part-Upload nicht atomar: Teile "0..n-1" wurden an
    Ort und Stelle überschrieben, ein abgebrochener Upload (Timeout, fehlende
    sync_parts-Regel mitten drin, App beendet) machte den bisherigen Stand
    unlesbar ("gerade aktualisiert"). Umgesetzt: (a) Format 3 – Teile heißen
    `{pushId}_{i}` (`syncPartId`/`syncPartIdsOf`), das Hauptdokument schaltet
    erst nach allen Teilen um, alte Teile werden danach gelöscht, bei Fehlern
    die eigenen; Reader lesen Format 1/2/3; (b) `SyncBackupService`
    (`lib/services/sync_backup_service.dart`, Stores `sync_backups` +
    `sync_backup_data`): Sicherung vor JEDEM Pull (bricht den Pull ab, wenn sie
    fehlschlägt), tägliche Sicherung 45 s nach dem Start, `restore` sichert
    vorher den jetzigen Stand; Behalten: pull 5, daily 3, restore 2; (c)
    `buildSyncPayload`/`applySyncPayload` sind jetzt Top-Level-Funktionen in
    sync_service.dart (Pull, Backup und Restore nutzen dasselbe); (d) Rückfrage
    mit Cloud-Zahlen vor Pull und – wenn ein fremdes Gerät neuer hochgeladen hat
    (`AutoSyncService.isBlockedByOtherDevice`) – vor manuellem Upload; (e)
    `firestoreRulesText` (Test hält ihn gleich `firestore.rules`) + Knopf
    "Regeln kopieren". [Zusammenführen und Cloud-Verlauf: siehe Punkt 46.]
44. PDF-Viewer-Panel + Seitennotizen (Nutzer-Screenshot: Frage-Fenster deckte die
    Seite bei 100 % zu). `PageQaPanel` (`lib/ui/widgets/page_qa_panel.dart`) mit
    `PageQaController` (Gespräch getrennt vom Widget, bleibt bei Schließen/
    Wechsel Sheet↔Dock erhalten). Im `MaterialViewerScreen`: ab 900 px Breite
    angedockt (`_qaPanelOpen`/`_qaDockRight` sind static = Sitzungsgedächtnis),
    sonst `showModalBottomSheet`; `capturePage` erfasst bei JEDER Frage die
    aktuelle Seite (Panel bleibt beim Blättern offen; frühere Fragen anderer
    Seiten stehen als "[Seite N] …" im Verlauf). `PageQuestionSheet` (nur noch
    PdfPreviewScreen/ungespeicherte Dateien) ist ein dünner Wrapper darum, ohne
    Notizen. `PageNote` + `MaterialItem.pageNotes` (toMap/fromMap/copyWith, Sync
    über die Materialien, Export/Import, `HighlightContext`);
    `MaterialRepository.savePageNotes` schreibt NUR dieses Feld (sofort, ohne die
    PDF). KI-Texte: `SelectionArea` um `MathText`.
45. Quiz-Chat (Nutzer: Rückfragen an die KI, in eigenen Worten erklären lassen,
    genauer eingehen). `ExplainChat` unter der Erklärung in
    `QuestionAnswerView._buildExplainArea` (nicht im Prüfungsmodus, nur mit
    API-Key), `AiService.followUpAnswer` (System-Prompt mit drei Fällen:
    Rückfrage / eigene Worte prüfen mit Urteil zuerst / vertiefen; widerspricht
    der Lösung nicht; ≤ 8 Sätze). Verlauf nur im Widget (pro Karte). Chips füllen
    Satzanfänge, "Anderes Beispiel" sendet sofort, Strg+Enter sendet.
46. Sync: Geräte abgleichen (Nutzer: "alte Stände?" und "das Neueste von beidem
    nehmen"). (a) `lib/services/sync_merge.dart` – reine 3-Wege-Logik
    `mergeSyncPayloads(local, remote, base)` über Einträge mit Kennung (`_keyed`:
    modules, materials, summaries, concepts, flashcards, lectureUnits,
    labExperiments, chatMessages, masterySnapshots, mockExamResults); Vergleich per
    `recordHash` (sortierte Schlüssel, 1.0 = 1). Regeln: nur einseitig da → neu,
    außer im Basisstand unverändert = dort gelöscht; einseitig geändert → diese
    Fassung; beidseitig → Karten spätere `lastReview` (dann `reps`), Labor mehr
    eigener Text (`_labWork`), Materialien Union aus highlights/pageNotes/notes,
    sonst lokal; ohne Basisstand nie löschen; Einträge ohne Fach fallen weg;
    Lerntage vereinigt. (b) Basisstand = `SyncBaseStore` (Store `sync_base`, Hashes
    je Sammlung, geräte-lokal): gespeichert nach erfolgreichem Push (`_push`), in
    der Pull-Transaktion und nach einem Abgleich ohne Upload – NIE nach einem
    nur lokal angewendeten, nicht hochgeladenen Merge (sonst würde die alte Cloud
    beim nächsten Mal "gewinnen"); `SyncBackupService.restore` und
    `restoreCloudState` löschen ihn (sonst sähe Neueres wie "gelöscht" aus).
    (c) `mergeRemoteIntoLocal` (`sync_merge_apply.dart`): Vorschau, Sicherung
    `kindMerge` (5) nur bei lokalen Änderungen (scheitert sie → Abbruch), dann
    EINE Transaktion aus lesen + mergen + `applySyncPayload`; ohne lokale
    Änderung nur der Daily-Stand. `SyncService.merge(target, deviceId,
    alwaysUpload)` → `SyncMergeOutcome`: liest Cloud, merged, übernimmt
    aiSettings nur von einem ANDEREN Gerät (`root['deviceId'] != deviceId`),
    lädt hoch wenn `changedRemotely>0` oder `alwaysUpload` (`abortIf`: Cloud-
    `pushId` unverändert seit dem Lesen, sonst `SyncConflictException`).
    (d) Cloud-Verlauf: `sync_cloud_history.dart` (`CloudStateEntry`,
    `planCloudHistory`, max 5, Aufheben bei fremdem Gerät / leerem Verlauf / ≥ 24 h
    Abstand / `force`); `_push` behält die Teile des ersetzten Stands (`history`
    im Hauptdokument), kopiert einen Ein-Dokument-Stand vorher nach
    `{pushId}_0`, löscht Teile herausfallender Einträge erst NACH dem
    Umschalten; `cloudHistory`, `restoreCloudState` (lokal sichern, anwenden,
    Basis löschen, `_push(forceHistory: true)`); Dialog
    `SyncCloudHistoryDialog`. (e) `AutoSyncService`: Konflikt beim Upload →
    `_mergeWithCloud` (statt Status `conflict`; nach 3 gescheiterten Versuchen
    `conflict`, dann manuell), `checkCloud()` kurz nach Start
    (`startCheckDelay`) und bei Resume (`isBlockedByOtherDevice` → merge),
    `onDataChanged` (main.dart lädt Fächer/Labore neu; Tab-Wechsel lädt den
    Rest), `lastMergeMessage` (`describeMerge`). (f) Einstellungen: Knopf
    "Abgleichen (empfohlen)" (`alwaysUpload: true`), Rückfrage beim Hochladen mit
    Abgleichen/Cloud ersetzen, "Frühere Cloud-Stände", Anmeldung bietet Abgleichen
    statt Herunterladen. Test-Falle: `SyncService` lässt sich mit einer
    Unterklasse faken (`isAvailable`, `push`, `merge`, `cloudMeta` überschreiben);
    `AutoSyncService.startCheckDelay` in Tests hochsetzen.
47. Rechnen mit KI + Berichtsentwurf (Nutzer: "aus Bildern oder Werten alles
    ausrechnen, inklusive Rechenweg" und "aus Vorlage/Vorgaben einen groben
    Bericht als Inspiration"). (a) Kernidee: das Modell plant, die App rechnet.
    `AiService.planCalculation` (Vision-Modell bei Bildern, Temperatur 0) liefert
    JSON → `CalcPlan.fromJson` (`lib/services/calc_plan.dart`: `CalcGiven`
    Reihe von Werten in Grundeinheit + `raw` + `uncertain`, `CalcStep` mit
    `expression`/`latex`/`unit`, `result`, `assumptions`/`notes`/`missing`,
    tolerantes Parsen mit `problems`); `CalcPlan.evaluate()` rechnet mit
    `CalcEngine` (`calc_engine.dart`, Rekursiv-Abstieg, KEIN eval; Werte sind
    `List<double>` mit Broadcasting; Funktionen, Aggregate, `slope/intercept/r2`;
    kein unsichtbares Malzeichen; NaN/∞ → verständlicher Fehler;
    `parseNumber` liest 1,5 / 1.234,5 / 1,5·10^-3, `format` = 4 gültige Ziffern,
    Komma, Zehnerpotenz mit Hochzahl-Zeichen). Ein fehlgeschlagener Schritt
    blockiert nur abhängige. `asText` = Rechenweg als Text (Kopieren, Notizen).
    `latex` kommt MIT Dollarzeichen (`escapeLatexInJson` repariert nur $…$),
    zusätzlich `_repairLatex` gegen Steuerzeichen. (b) UI `CalcScreen`
    (`lib/ui/calc/`): Aufgabe + Werte + Bilder (`downscaleImage` 1600 px, max. 6),
    `CalcGivenRow` (Wert korrigieren → `withGiven` → lokal neu rechnen), `CalcStepCard`
    (Formel per `MathText`, Einsetzen, Reihen als `DataTable`), Überarbeiten mit
    `previous`+`instruction`, Kopieren, `onSaveNote` → `_appendToNotes` im
    Versuchsbildschirm (Feld-Schlüssel `_notesRevision`, weil `LabAnswerField` nur
    `initial` liest). Einstiege: `_partCard` (calc-<partId>), `LabQuestionCard.onCalc`
    (nur Auswertungsfragen), `LabExperimentsSection` (calc-open, ohne Versuch).
    (c) Berichtsentwurf: `LabReportSection.draft` (getrennt von `text`, im
    Sync/`toMap`; `withoutProgress` leert ihn) und `LabExperiment.reportTemplateIds`
    + `reportSpecs` (`reassigned` übersetzt die Material-IDs).
    `AiService.draftLabReport` (Temperatur 0.4; Prompt: nichts erfinden,
    `[ergänzen: …]`, Vorlage geht vor Abschnittsliste, `sectionId` oder null) →
    `LabReportDraft.fromJson` + `applyTo(experiment, adoptStructure, onlySectionId)`
    (neue Abschnitte hinter dem zuletzt bedienten, sonst als Unterpunkt; ersetzt
    alte Entwürfe bzw. nur den einen Abschnitt). Daten: `LabContextService.reportData`
    / `ownReportTexts`. UI `LabDraftScreen` (Vorlage hochladen → Material `slide`,
    aus dem Fach wählen, Foto, Vorgaben, Modus, Optionen) und `_draftPanel` im
    Abschnitt (übernehmen = anhängen + Entwurf/Feedback löschen + `_sectionRevision`).
    Bewusst: der Entwurf ist getrennt und nie im Export; das Gegenlesen (Punkt 41)
    bleibt ohne Formulierungen. Test-Fallen: DB-Writes in `testWidgets` brauchen
    mehrere `pump(Duration)`; `downscaleImage` braucht `runAsync`; PNG-Testbytes
    müssen gültig sein (sonst Bilddecoder-Fehler).
48. Review-Fixes + Rechenaufgaben-Schalter + Hilfe-Modell + LaTeX (Nutzer:
    Code-Review "gern"; "LaTeX wird ab und zu nicht gerendert"; "die KI für
    Erklärungen ändern"; "Toggle, ob Rechenaufgaben drankommen, aufgeschobene
    später höher gewichten"). (a) Review: `CalcEngine.substitute` wirft nie
    (unlesbar → Ausdruck unverändert) und setzt negative Werte bzw. Werte mit
    Einheit an Potenzen in Klammern; `evaluate` macht aus jedem Fehler eine
    `CalcException` (min/max ohne Wert, round mit ∞/großen Stellen);
    `CalcPlan.evaluate` fängt zusätzlich alles je Schritt; Funktionsnamen sind als
    Größe erlaubt (`reservedNames` = nur Konstanten, `functionNameSet` für den
    Rest); `parseNumber(germanGrouping:)` für Eingaben ("4.700" = 4700);
    `prepareImageForAi` (image_crop.dart: kleines JPEG/WebP unverändert, sonst
    stufenweise verkleinern bis ≤ 1,5 MB – ein JPEG-Encoder hätte archive 3→4
    erzwungen); `LabReportDraft.fromJson` ordnet unbekannte Kennungen über Präfix
    (≥ 8 Zeichen) und Titel (`normalizeTitle`) zu, `applyTo` bei `onlySectionId`
    nimmt alles Gelieferte für diesen Abschnitt (alter Entwurf bleibt, wenn nichts
    kam), legt Vorlagen-Abschnitte vor dem ersten bekannten nach vorne und
    verwendet gleichnamige wieder; `LabAnswerField.flushPending()` vor
    `_adoptDraft`/`_appendToNotes`. (b) Rechenaufgaben: `Flashcard.needsCalculator`
    (bool?, KI/Hand; null = `CalcTaskDetector.looksLikeCalc`) und
    `calcDeferredAt` (durch alle expliziten Kopien gefädelt; `copyWithReview`
    löscht es; Export/Import nimmt beide mit, `resetLearningState` nur das erste).
    `AiService._calcFlagRule` in allen Erzeugungs-/Import-Prompts,
    `QuestionParsing.parseCalcFlag` (auch im Karteikarten-Fallback von
    normalize), gesetzt in review_screen, page_question_creation_sheet,
    material_viewer (Zwischen-Check), pdf_question_import_service.
    `AppSettings.includeCalcTasks` (geräte-lokal, NICHT in `syncedSettingsOf`).
    `DailySchedulerService.buildPlan(includeCalcTasks:)`: aus → Plan ohne
    Rechenaufgaben + `deferredCalc` (= Rechenaufgaben des Plans mit an), die
    DailyQuizScreen per `updateAll` mit `calcDeferredAt` markiert; an → zurückgestellte
    zuerst sortiert und als Bonus aufs Budget (`maxCalcCatchUpPerModule` = 10,
    `calcCatchUp`), beim Kürzen nach Priorität. `buildExtraBatch` ebenso.
    UI: `CalcTasksToggle` (lib/ui/widgets) im Daily Quiz (über dem Inhalt, nur
    wenn es Rechenaufgaben gibt; Umschalten → `_loadPlan`), Üben (über der
    Ampel-Auswahl; Filter + aufgehobene zuerst), Sprint (Intro, `_loadPool`);
    Speedrun übt Konzepte (keine Karten), Probeklausur bewusst alles. Kartenliste
    zeigt "Rechenaufgabe", CardEditScreen Automatisch/Ja/Nein. (c) Hilfe-Modell:
    `AppSettings.helpModelId` (null = wie Fragen-Modell, `effectiveHelpModelId`),
    Sync als '' = zurücksetzen / fehlend = lokal behalten; genutzt in
    QuestionAnswerView (`_helpAiOrNull`: Tipps, Erklärung), ExplainChat,
    study_aids (ohne Bild), ModuleChatScreen, WeaknessScreen, MockExam-Erklärung,
    Laborversuch-Gegenlesen; Einstellungen: Kachel "Erklärungen & Hilfe" mit
    Zurücksetzen. (d) LaTeX: `MathMarkup.split` erkennt Formeln ohne Begrenzer
    (`_bareMath`: Token-Folgen mit bekanntem Befehl aus `latexCommands` bzw. `^{`/
    `_{`, je Zeile, Satzzeichen beendet die Formel; Pfade wie `C:\Users` nicht),
    Backtick-Formeln und `$ … $` mit Leerzeichen nur bei `looksLikeLatex`;
    `escapeLatexInJson` verdoppelt außerhalb von Formeln `\f`/`\b` vor Buchstaben
    immer und `\t`/`\n`/`\r` nur vor bekannten Befehlen (> 2 Zeichen). MathText hat
    `maxLines`/`overflow`; ersetzt Text in QuestionAnswerView (Zuordnen,
    Kategorien, Bild-Lösung), Kartenliste (Titel, Optionen, Lücken, Paare, html),
    Probeklausur-/Fehlertagebuch-Liste, Konzepte (Fach), Zusammenfassung,
    Vorbereiten (Stellen, Fragen/Antworten, Kernkonzepte), Nachbereiten-Vorschau,
    ExplainChat (eigene Nachrichten), Seitennotizen, Laborversuch (Aufgaben,
    Einschätzung, Hinweise), Rechenweg-Erklärung.
49. Laborfach-Schalter + Fotos zu Versuchen (Nutzer: "beim Fach hinzufügen
    vorher entscheiden, ob Laborfach – sonst brauch ich die Features nicht";
    "hochgeladene Fotos den Versuchen zuordnen und Daten extrahieren").
    (a) `Module.isLab` (Standard false, in toMap/fromMap/copyWith; Schalter
    `module-is-lab` im ModuleFormScreen; Fach-Import: `isLab || es gibt Versuche`).
    `Module.showsLab(hasExperiments:)` steuert den Labor-Abschnitt im
    ModuleDetailScreen: Laborfach ODER schon Versuche vorhanden (Altdaten nie
    verstecken). Kalender/Startseiten-Hinweis brauchten nichts (ohne Versuche
    nichts anzuzeigen). (b) Fotos: `LabPhoto` + `LabPhotoRepository` (Store
    `DatabaseService.labPhotos`, **nur lokal**: nicht in sync_service/
    auto_sync/Export; `version` zählt Änderungen; Löschen kaskadiert über
    `LabExperimentRepository.delete` und `ModuleRepository.deleteCascade`;
    Provider in main.dart, in Tests per `context.read<LabPhotoRepository?>()`
    optional). `AiService.readLabPhoto` (Vision-Modell, ein Aufruf je Foto;
    `describeExperimentsForPhoto` = Versuche/Teile/Tabellen, Zeilen/Spalten ab 1,
    leere Zellen `·`) → `LabPhotoReading.fromJson` (löst Versuch/Teil über
    Kennung/Präfix/Titel auf, sonst null; Teil nur bei genau einem Teil geraten;
    Zellen ab 1 → ab 0). `targetFor(e, partId)`: gültige, ausfüllbare Zellen als
    `LabCellFill` (mit `existing`/`overwrites`), alles andere – und ALLES, wenn
    das Ziel nicht das der KI ist – als Text für die Notizen. `apply` schreibt
    Zellen via `LabTable.withCell` und hängt Notizen mit Kopfzeile an.
    `LabPhotosScreen` (aiFactory/pickImagesHook für Tests; `experimentId` =
    nur dieser Versuch): Fotos → `prepareImageForAi` → "Auslesen" → Karte je Foto
    (Versuch/Teil-Dropdowns, Häkchen je Wert, Notiz-Häkchen, "Übernehmen"/"Alle
    übernehmen"); Übernehmen speichert Versuch und legt das Foto ab.
    `LabPhotoStrip` im Reiter Durchführung (Groß-Ansicht, Löschen);
    `LabExperimentScreen._dataRevision` baut Tabellen-/Notizfelder nach der
    Rückkehr neu auf (Feldschlüssel `notes-<id>-<rev>-<dataRev>`, Tabelle
    `<part>-<t>-<dataRev>`). Test-Falle: FutureBuilder-Futures im Streifen
    brauchen `runAsync` + `pump(Duration)`; fromStructure verwirft leere
    Teile/füllt nur leere Zellen als ausfüllbar (gefüllte sind fest).
50. Überspringen/Auflösen im Quiz (Nutzer: "in Quizzen Fragen skippen, die
    kommen ans Ende; wer gar nicht antworten will: direkt auflösen und als falsch
    werten"). `QuestionAnswerView` hat `onSkip` (VoidCallback?) und `canGiveUp`
    (bool); `_skipRow` zeigt "Überspringen" (`question-skip`) und "Auflösen"
    (`question-give-up`) nur ohne `examMode` und vor dem Prüfen. `_skip` meldet nur
    `onSkip` (Doppeltipp-Sperre über `_submitted`), verbucht nichts. `_giveUp` setzt
    `_gaveUp/_checked/_showBack` und `_result = isCorrect:false` mit
    `answerSummary` (nie KI): Lücken `_blankHits`, Tabelle `_tableHits`, Bildstellen
    `_labelResults` (diagramLabelZones mit leeren Antworten, alle falsch) – damit
    zeigen die bestehenden Ansichten die Lösung; Auswahl/Zuordnen/Markieren
    zeigen sie ohnehin nach `_checked`. Feedback "Aufgelöst – zählt als falsch.",
    kein "Als richtig werten" (`_canAcceptAsCorrect` hat `!_gaveUp`). Karteikarten/
    Lernaufgaben: Rückseite + Knopf `question-gave-up-next` → `Grade.again`.
    Daily Quiz: `_QuizStage.skipped`, `_skipQueue` (nach Hauptrunde, vor
    `_wrongQueue`), `_handleSkip` (main → `_index+1` + `_skipQueue`; sonst ans Ende
    der jeweiligen Queue); Skip bei der letzten Hauptrundenkarte nur, wenn
    `_skipQueue` nicht leer (sonst käme sie sofort wieder), in den Queues nur bei
    > 1 Karte; `_sessionFinished`/Tab-Neuplanung berücksichtigen `_skipQueue`;
    nicht persistiert (unverbuchte Karten sind morgen/bei "Aktualisieren" ohnehin
    wieder fällig). Üben/Sprint: Karte in `_queue` ans Ende
    (`queue.add(queue.removeAt(_index))`), Knopf nicht bei der letzten. Probeklausur
    unverändert (eigenes Überspringen = sofort falsch). Tests: question_answer_view_test
    (Gruppe "Überspringen und Auflösen"), quiz_skip_test (Üben + Daily mit echter
    DB; am Ende `drain` gegen Timer-Reste). Der Sprint hat keinen eigenen Bildschirmtest.
51. Formelsammlung (Nutzer: "beim Hochladen von Vorlesungen eine Formelsammlung
    erstellen, Genauigkeit Grob/Mittel/Fein – Fein alles inkl. Bruch-/Potenzregeln und
    Ableitungsregeln, Mittel ohne Rechenregeln, Grob auch ohne Ableitung, solange es
    nichts Neues ist"). Kein neuer Speicher: `Summary.formulaSheet` (FormulaSheet?;
    `isFormulaSheet`; overview/keyPoints leer) – reist damit durch Sync/Merge/Export/
    Fach-Löschen ohne Zusatzcode (nur `module_export_service` fädelt es beim Neu-
    Anlegen durch; `SummaryDetailScreen._save` und `Summary.copyWith` ebenfalls).
    `lib/models/formula_sheet.dart`: `FormulaLevel` (kern/hilfsregel/rechenregel,
    `parse`: unbekannt → kern, damit nichts verloren geht), `FormulaDetail`
    (grob/mittel/fein; `includes(level)`: grob = kern, mittel = ≠ rechenregel, fein =
    alles), `FormulaEntry` (name, formula = reines LaTeX ohne Begrenzer,
    `stripMathDelimiters`, note, level, supplemented ← `source: ergaenzt`),
    `FormulaSection`, `FormulaSheet` (detail = nur die ANSICHT; gespeichert wird immer
    alles → `withDetail` ohne neue KI-Anfrage; `visibleSections/visibleCount`, `merged`
    für Folienabschnitte: Abschnitte gleichen Titels zusammen, Formeln über
    `dedupeKey` (ohne Leerzeichen/\left\right/\cdot) einmal, bei Doppelung höhere Stufe und
    "folien" vor "ergänzt"; `asText` = Markdown zum Kopieren). Die Zuordnung zu den
    Stufen macht die KI (`AiService._formulaSheetSystemPrompt`: kern = in den Folien
    neu/zentral, auch eine sonst frühere Regel, wenn die Folien sie neu einführen;
    hilfsregel = frühere Themen, die man für die Aufgaben braucht; rechenregel =
    Elementares; Ergänztes mit source "ergaenzt", nur sichere Standardregeln, NICHT
    erfinden); die App filtert deterministisch. `generateFormulaSheet(text, detail,
    granularity, rollingContext, onProgress)` → `({title, sheet})`: Chunking wie
    `generateSummary` (ab Abschnitt 2 "Bereits erfasste Formeln"), temperature 0.2,
    wirft bei null Formeln mit Rohantwort; LaTeX-Backslash-Reparatur über
    `_parseJsonObject`. UI: `PrepareScreen` `_Mode.formeln` (Karte `mode-formeln`;
    ReadyView: SegmentedButton `formula-detail-pick` + Erklärungstext; `_generateFormulas`;
    `PrepareScreen.aiFactory` für Tests; Vorschau `_FormulaPreviewView`, Speichern
    `prepare-save` legt Material + Summary mit `formulaSheet` an, Titel aus der KI),
    `lib/ui/prepare/formula_sheet_view.dart` (`FormulaSheetView`: SegmentedButton
    `formula-detail`, Zähler `formula-count` "n von m Formeln", Marken "Hilfsregel/
    Rechenregel/ergänzt – bitte prüfen"; Bearbeiten-Modus mit Stift/Papierkorb je Eintrag
    und `formula-add-<Abschnitt>`; Rückrufe bekommen die GLEICHE Eintrags-Instanz →
    `SummaryDetailScreen._replaceEntry` per `identical`; `showFormulaEntryDialog` mit
    Formelvorschau), `SummaryDetailScreen._buildSheet` (Umschalter speichert sofort;
    `formula-copy`), Fachliste: Icon `Icons.functions`, "Formelsammlung · Mittel · n
    Formeln". Test-Fallen: Dart-Strings mit `''` (Strich) – in `r'…'` beendet das den
    String; `find.text` findet auch den Inhalt von TextFields (Dialog beim Schließen) –
    auf Eintrags-Schlüssel (`formula-edit-<Name>`) warten und `pumpAndSettle`.
52. Zweite Code-Analyse (Nutzer: "Mach eine erneute codeanalyse"), siehe
    `CODE_ANALYSE.md` ab "Zweite Prüfung". Kein hoher Befund; Nr. 52–56: (52)
    `CalcException`-Texte kürzen den Ausdruck (`_shorten`, 80 Zeichen) – vorher
    stand ein 20.000-Zeichen-Ausdruck komplett in der Meldung; (53)
    `QuestionParsing.aiTypeName` mit `orElse` (flashcard), Test: jeder
    `QuestionType` rundet über `parseType`; (54) `LabPhotoReading.fromJson`: `cells`
    keine Liste → ignorieren statt Typfehler, `_resolvePart` mit leerem
    Vergleichsnamen trifft nichts; (55) `applySyncPayload` löscht am Ende Fotos
    (`labPhotos`) zu Versuchen, die es nicht mehr gibt (Fotos sind nur lokal;
    `Filter.not(Filter.inList('experimentId', ids))`, leere Liste = alle weg);
    (56) `CalcScreen._run`/`LabDraftScreen._create` fangen auch Nicht-
    `AiServiceException` ab und zeigen eine Meldung. Wächter-Test
    `test/models/flashcard_copy_integrity_test.dart`: jede `copyWith…`-Methode von
    `Flashcard` muss ALLE Felder behalten – bei einem NEUEN Feld dort mit ergänzen.
    Regressionstests: `test/services/analysis2_regression_test.dart`,
    `test/services/lab_photo_orphan_sync_test.dart`. Erkenntnis: Screens mit
    `SafeSetState` (Calc, LabDraft, LabPhotos, Prepare, Review, Chat, Import,
    Sokrates, Seitenfragen, Viewer) ignorieren `setState` nach `dispose` – dort
    keine zusätzlichen `mounted`-Prüfungen nötig; ein Test "Screen verlassen
    während die KI antwortet" lässt sich deshalb nicht als Regressionstest bauen
    (er ginge auch ohne Fix grün). Test-Falle: `MaterialApp(home: …)` austauschen
    ersetzt die Route NICHT (Screen bleibt gemountet) – zum Entfernen
    `pumpWidget(const SizedBox.shrink())`.
53. Kürzen (Nutzer: "eine hochgeladene Vorlesung wählen, Übungsaufgaben hochladen und einen
    Prompt eingeben wie 'alles um diese Übungsaufgaben zu lösen'; die Vorlesung wird (mit
    Rolling-Kontext) durchgegangen, mit oder ohne weitere Beispielaufgaben, alle Erklärungen
    bleiben, der Rest fällt weg; Ergebnis ein gekürztes Dokument, auf Wunsch mit Markierungen,
    wo auf der Seite der relevante Teil beginnt"). Grundprinzip: die KI WÄHLT NUR AUS, sie
    schreibt nichts um. `lib/models/condense.dart`: `CondenseBlock` (Kennung "Seite.Nr", z.B.
    "12.3"), `CondensePage` (label Seite/Folie/Abschnitt), `CondenseSection` (title, kind
    erklaerung|beispiel, why, blockIds, covers = Anforderungs-Kennungen n1…), `CondensePlan`
    (tasks, needs), `CondenseSelection` (sections, skipped, plan; `visible(includeExamples)`,
    `uncovered`), `CondenseStrictness` (knapp/ausgewogen/grosszuegig), `CondensedInfo`
    (am Material gespeichert: sourceMaterialId/Name, prompt, exerciseNames, pages = behaltene
    Original-Seiten, totalPages, label, includeExamples, markers, notFound, skipped;
    `condensePageRanges` → "Seiten 3, 5–9"). `lib/services/condense_service.dart` (rein):
    `blocksOfPage` (Zeilen bis ~240 Zeichen, Überschrift nach fertigem Satz beginnt Block),
    `pagesFromPageTexts` (PDF; leere Seiten behalten ihre Nummer), `pagesFromText` (PPTX-
    "--- Folie N ---"-Marken, sonst Pseudo-Abschnitte), `group` (Seiten zu KI-Abschnitten, eine
    große Seite bleibt allein), `render` ("[12.3] Text"), `parseBlockRefs` (Kennungen, Bereiche
    auch über Seitengrenzen "11.2-12.1", ganze Seiten "12"/"11-12"; nur Kennungen DIESES
    Aufrufs gelten; ohne Bindestrich sind mehrere Zahlen eine Aufzählung), `parseSection`,
    `keptBlocks` (Dokumentreihenfolge, erster Abschnitt gibt den Titel), `keptPageNumbers`,
    `runsByPage` (zusammenhängende behaltene Stücke je Seite = Stellen der Markierung; eine
    ganz behaltene Seite bekommt keine), `textDocument`, `mergeNeeds`. `condense_pdf.dart`
    (syncfusion): `CondensePdf.build` = `PdfService.extractPages` auf die behaltenen Seiten,
    dann je Lauf `HighlightMatcher.findLineRange` auf den ersten Zeilen des Blocks →
    `PdfTextMarkupAnnotation` (gelb, setAppearance, nur die ersten 2 Zeilen), dazu Stempel
    "Original: S. N" oben rechts (ASCII, die Standardschrift kann keine Umlaute; Text wird VOR
    dem Stempel gelesen). KI (`AiService`): `analyzeCondenseTasks` (Aufgaben → needs;
    Aufgabentext abschnittsweise mit Rolling-Kontext, wirft bei Aufgaben ohne needs),
    `condenseLecture` (Auswertung, dann je Abschnitt `_condenseSelectSystemPrompt`; Rolling-
    Kontext "Schon erklärt: n1 / Noch nicht gefunden: n2 / Bisher behaltene Abschnitte";
    unlesbare Antwort wird einmal wiederholt; ohne einen einzigen Abschnitt Fehler mit
    Rohantwort; unbekannte `covers` fallen weg; Chunkgröße über `TextChunker.chunkSizeFor`).
    Die KI markiert Beispielaufgaben mit kind "beispiel" – der Schalter in der Vorschau filtert
    lokal (kein neuer Aufruf). `PdfOcrService.recognizePages` (Text je Seite) für gescannte
    Vorlesungen. UI `lib/ui/condense/condense_screen.dart` (`CondenseScreen`, Hooks `aiFactory`
    und `pickFilesHook`; Schritte setup/running/preview; Keys `condense-lecture/-upload/
    -existing/-prompt/-strictness/-start/-cancel/-summary/-pages/-examples/-markers/
    -notfound/-section-<i>/-skipped/-save/-copy/-back/-error`; `DiscardGuard` in der Vorschau;
    hochgeladene Aufgaben werden als `MaterialKind.exercise` im Fach abgelegt; Abbrechen zählt
    `_run` hoch, ein Ergebnis eines alten Laufs wird verworfen). Speichern: neues
    `MaterialKind.condensed` (`MaterialItem.condensed`, in toMap/fromMap/copyWith, Export und
    Import – dort wird `sourceMaterialId` auf die neue Kennung des Originals umgebogen), Name
    "<Vorlesung> – gekürzt(.pdf)", `extractedText` = Textfassung, `unitId` des Originals. Das
    gekürzte Material zählt NICHT als Skript (`kind != slide`), fehlt im Frage-Chat
    (`ChatContextBuilder._excludingPracticeExam`) und bei den Einheiten-Vorschlägen. Einstiege:
    Knopf `module-condense` + Menü "Kürzen …" an Folien + "Text ansehen und kopieren" am
    gekürzten Dokument (`ModuleDetailScreen`), Karte `mode-kuerzen` im Vorbereiten (pushReplacement
    auf den Bildschirm). Tests: `condense_service_test`, `condense_pdf_test`, `condense_ai_test`,
    `condense_material_test`, `condense_screen_test`, `condense_entry_test`. Test-Fallen:
    `getApplicationDocumentsPath` im Fake-Pfadanbieter überschreiben (MaterialFileStore.store);
    im Test braucht der Start-Bildschirm ein `Scaffold`, sonst zeigt sich die SnackBar nach
    dem Pop nirgends; ausstehende `.timeout`-Timer nach einem Abbruch brauchen genug
    `runAsync`/`pump`-Runden, bis die laufenden Anfragen fertig sind; ein Test, der den
    Vorbereiten-Bildschirm nur mit `pump` öffnet, startet das Öffnen der echten Datenbank in der
    Test-Uhr und lässt es hängen – die Tests DAHINTER in derselben Datei blockieren dann ewig
    (`formula_sheet_ui_test`: so einen Test ans Ende stellen und mit `runAsync`-Wartezeit
    abschließen). Offene Grenzen:
    Markierungen setzen nur auf PDFs mit Textebene (gescannt: nur Stempel); die Auswahl ist so
    gut wie das gewählte Modell – die Vorschau zeigt Begründung und lässt Abschnitte abwählen.
54. Interaktive Aufgaben: Rechenweg (`QuestionType.steps`, Label "Rechenweg") und
    Terminierung (`QuestionType.gantt`, "Terminierung") (Nutzer: DGL-Aufgaben Schritt für
    Schritt bzw. nur Ergebnis, Papier-Rechnung per Foto prüfen; Vorwärts-/Rückwärts-
    terminierung im Gantt-Diagramm; beide aus Text/Foto übernehmen und bearbeiten).
    GRUNDPRINZIP: die KI liefert nur Struktur und erwartete Antworten, die App prüft ALLES
    selbst. Datenfeld: generisches `Flashcard.taskData` (Map, auch in `VariantSnapshot`, in
    jeder Kopie/`toMap`/`fromMap`/Export/Import/Review-Übernahme; `parseTaskData`), je Typ
    gelesen über `StepTask.fromMap` bzw. `GanttTask.fromMap` (beide tolerant, `toMap` mit
    `kind`). Formeln: `lib/services/math_input.dart` (`MathExpression.parse` mit Vorrang
    + − / * / implizite Multiplikation / unär / ^ rechtsassoziativ; `sin(x)^2` = (sin x)²;
    Funktionen sqrt/wurzel/cbrt/exp/ln/log(=log10)/lg/sin…/abs/betrag/sgn, Konstanten pi, e;
    `evaluate` → NaN bei ungebundenen Größen/Definitionslücken; `toLatex`; `latexToInput`;
    deutsche `formatNumber`). Modell `lib/models/step_task.dart`: `StepField` (label, kind
    formula|number, answer in Eingabe-Schreibweise, variables, constants = frei wählbare
    Konstanten wie C, tolerance, mistakes = typische Fehler mit Rückmeldung, domain je Größe),
    `TaskStep` (title, prompt, fields ODER options, hints ≤ 3, result, explanation), `StepProbe`
    (ode: y' = f(x,y) mit Anfangswerten, order 1–2 | antiderivative), `StepTask` (steps, probe,
    domainNote, finalLabel; `finalField` = letztes Feld). Prüfer `lib/services/step_checker.dart`
    (rein): `check(field, input)` setzt an festen Stichproben ein (Äquivalenz), Konstanten-
    Scharen per 1D-Lösen (C − 2x ≡ 2(K − x)), erkennt typische Fehler, fehlende Konstante,
    Vorzeichen, Faktor, zu grobe Rundung; `probe`/`runProbe` (numerische Ableitung, DGL an
    Stichproben + Anfangswerte, Zeilen "Anfangswert y(4) = 2" / "DGL an der Stelle x = …");
    `verify(task)` = Nachprüfung der Musterlösung (Probleme + Probe). Terminierung:
    `lib/models/gantt_task.dart` (`GanttDirection` vorwärts/rückwärts, `GanttCounting`
    inclusive = Ende Start+Dauer−1 | points = Start+Dauer, `GanttAsk` start/end/slack
    (Liegezeit)/buffer (Puffer), `GanttItem` mit operations und needs, `GanttQuestion.key` =
    "itemId.ask", `uncertain` = schlecht lesbar, `confirmed()`), Planer
    `lib/services/gantt_scheduler.dart` (rein, deterministisch: `plan` vorwärts bzw. rückwärts
    ab Liefertermin, Puffer = spätester − frühester Start; `judgeBars`/`judgeAnswers` mit
    Folgefehlern = passt zum EIGENEN Diagramm; `ownAnswer`, `hint`, `explain`, `solutionText`,
    `variant` = andere Zahlen; Zell-Rechnung: Arbeitsgang belegt Zellen s..s+d−1, `dueCell` =
    due − shift). KI (`AiService`): `buildInteractiveTasks({text, images, solution, kind})` →
    Liste von `InteractiveTaskDraft` (seit Punkt 55 mehrere Teilaufgaben; `lib/models/
    interactive_task.dart`, kind null = "none" mit `reason`/`needs`; wirft bei unbrauchbarem
    Ergebnis), `parseInteractiveTask` (Daten unter taskData
    oder flach, Art aus kind oder Struktur), `reviewPaperSolution` → `PaperReview`
    (`lib/models/paper_review.dart`: Zeilen ok/fehler/folgefehler/unklar mit comment/fix,
    finalAnswer, firstErrorStep, grade gut/schwer/nochmal; alle Zeilen ok → gut). Bei mehreren
    Aufgaben auf einem Foto nimmt die KI die im Text genannte, sonst alle (Punkt 55). UI `lib/ui/tasks/`:
    `StepTaskView` (Modus Schritt für Schritt | Nur Ergebnis; Auswahl- oder Formelschritte mit
    `MathInputField` (Hilfstasten, "So lese ich es"), Tipps, "Schritt zeigen", Probe-Karte;
    Bewertung beim Weiter: ohne Fehlversuch/Tipp = gewusst, sonst isCorrect + Grade.hard,
    aufgedeckt/aufgelöst = falsch; Probeklausur = nur Ergebnis, sofort abgegeben; Foto-Knopf
    nur mit API-Key), `PaperCheckScreen` (Fotos → Zeilen mit Status, App prüft das Endergebnis
    selbst (check + Probe), "Ab Schritt N Schritt für Schritt weiter" = `PaperCheckOutcome.
    continueAtStep`, sonst eigene Bewertung Nochmal/Schwer/Gut; Hooks `aiFactory`,
    `pickImagesHook`), `GanttTaskView` (Balken per Tippen in die Zeile setzen, ◀ ▶/Ziehen/
    Pfeiltasten, Entfernen; Rückmeldung Sofort | Erst am Ende; Antworttabelle mit "Start/Ende
    aus Diagramm"; Tipp, Lösung zeigen (gestrichelte richtige Lage, "So rechnet man"),
    Zurücksetzen, "Mit anderen Zahlen üben" (gewertet wird der erste Durchgang); ab 980 px
    breit: Aufgabe links, Diagramm rechts), Editoren `StepTaskEditor` (+ `StepTaskCheckCard`,
    Prüfung läuft bei jeder Änderung) und `GanttTaskEditor` (+ `GanttSolutionPreview` mit
    Live-Musterlösung, Verfahren, Zählweise, Termine, Gesucht), `TaskAnswerPreview`
    (Kartenliste), `TaskImportScreen` ("Aufgabe übernehmen": Art Automatisch/Rechenweg/
    Terminierung, Text, bis 4 Fotos (Vision-Modell, sonst Fragen-Modell), vorhandene Lösung;
    nicht geeignet → Begründung + "Als Rechenweg/Als Terminierung"; Vorschau mit Editor,
    "Ausprobieren" (ohne Speichern), Speichern mit Rückfrage bei Unstimmigkeiten bzw.
    unbestätigten Werten; gespeichert mit `priorityIntroduction`, Gewicht wie Übungsblatt,
    Herkunft; Terminierung: `back` = `GanttScheduler.solutionText`, `taskData` bestätigt;
    optional Foto an Rechenweg hängen; `replaceCard` aus dem Aufgaben-Ordner bleibt, außer
    "Aus dem Aufgaben-Ordner entfernen"; `DiscardGuard`). `QuestionAnswerView` leitet steps/
    gantt (wenn `AnswerChecker.isAnswerable`) an die eigenen Ansichten weiter, sonst
    Karteikarten-Ansicht. `StageGate.isTaskType` (learn/steps/gantt): keine Stufengruppe,
    Stufe schwer; nicht im Sprint; in der Probeklausur ja. `CardEditScreen` zeigt für steps/
    gantt die Editoren. `QuestionParsing`: Typ-Synonyme (rechenweg, schritte…, terminierung,
    vorwärtsterminierung…), `taskData` aus taskData/task_data/stepTask/ganttTask oder flachen
    steps/items. Einstiege: `module-task-import` (Fach), `task-folder-import` + "Interaktiv
    üben" je Aufgabe (`task-practice-<id>`, Text/Erklärung/Bild/Quelle vorbelegt) im
    Aufgaben-Ordner, `viewer-task-import` im PDF-Viewer bei Übungsblättern/Probeklausuren
    (Seitenbild + markierter Text). Tests: `math_input_test`, `step_checker_test`,
    `gantt_scheduler_test`, `step_task_view_test`, `gantt_task_view_test`,
    `task_import_screen_test` (auch Foto-Prüfung, Parsing), Ergänzungen in
    `card_edit_screen_test`, `task_folder_ui_test`, `flashcard_copy_integrity_test`.
    Test-Falle: im Test-Font (Ahem) sind Texte viel breiter – schmale Spalten mit
    `Flexible`/Ellipsis bauen, sonst Overflow. Kristallgitter: Punkt 55. Offene Grenze:
    Zeichnen auf Papier prüft nur die Foto-Prüfung (KI liest, App rechnet nach).
55. Kristallgitter (`QuestionType.crystal`, Label "Kristallgitter") + mehrere Teilaufgaben je
    Foto + Sammelliste "Noch nicht interaktiv" (Nutzer: Würfel-Editor nach Mockup, "bau beides
    ein, Live-Anzeige standardmäßig an"; Frage war, ob man für jeden neuen Aufgabentyp fragen
    muss → stattdessen sammelt die App automatisch, was fehlt). Modell
    `lib/models/crystal_task.dart`: `CrystalLattice` sc/bcc/fcc (short kubisch/krz/kfz),
    `CrystalPartKind` direction/readDirection/family/plane/readPlane/planeAtoms (tolerant
    deutsch über `crystalPartKindFrom`), `CrystalPart` (kind, indices [3 ints], optional
    lattice, uncertain, prompt), `CrystalTask` (parts, lattice; `confirmed()`, `describe()`,
    `toMap` mit kind 'crystal'), `millerText` (Strich über negativen Zahlen per U+0304),
    `parseMillerIndices` ("1 -1 0", "[1̄10]", "-110", Listen). Geometrie
    `lib/services/crystal_geometry.dart` (rein): Koordinaten im HALBRASTER (ints 0..2 =
    0, ½, 1); Richtung = reduce(Ziel − Start); Ebene `CrystalPlane` n·r = dNum/dDen (n gekürzt,
    Vorzeichen normiert), `millerFrom(origin)`, `interceptsFrom`, `equation`;
    `standardOrigin` (negativer Index → Ursprung auf der 1-Seite), `standardPlane`;
    `judgeDirection` (andersherum, Vorzeichen je Achse, verschobener Ursprung),
    `judgeReadDirection` (ungekürzt zählt mit Hinweis), `judgePlane` (jede Ecke als Ursprung,
    ±, parallel → "ergeben (2 2 0)", kollinear), `judgeReadPlane`, `atomsIn`/`judgeAtoms`,
    `familyMembers` (Permutationen × Vorzeichen, ≤ 12 zeichnen), `drawableDirection`
    (|k| ≤ 2 gekürzt), `drawablePlane` (drei Halbrasterpunkte), `hints`, `problems(task)`,
    `playable` (= `AnswerChecker.isAnswerable`), `solutionText` (Rückseite ohne eigene
    Erklärung). UI: `crystal_cube.dart` (`CrystalCube`: perspektivische Projektion θ 24°,
    φ 20°, Drehen per Ziehen/◀ ▶, ½-Raster-Schalter, Punkte als nach Tiefe sortierte
    Positioned-GestureDetector `crystal-pt-x-y-z`, CustomPainter für Kanten/Achsen/Pfeile/
    Polygone), `CrystalTaskView` (Teilaufgaben-Chips, Live-Anzeige `crystal-live`
    STANDARDMÄSSIG AN außer Prüfungsmodus, Ebene über Punkte oder Achsenabschnitte (1/½/∞,
    nur ohne negative Indizes), Familie mit Fortschritt, Tipps, Lösung zeigen (grün
    gestrichelt), Bewertung wie Rechenweg: sauber = gewusst, Fehlversuch/Tipp = isCorrect +
    Grade.hard, Lösung/Auflösen = falsch; Prüfungsmodus "Antwort abgeben" wertet alle Teile;
    ab 900 px Aufgabe links, Würfel rechts), `CrystalTaskEditor` (Gitter, Teilaufgaben mit
    Art + Indizes, "Stimmt so" für unsichere, Prüfkarte mit `problems`) + `CrystalSolutionPreview`.
    Durchgereicht wie steps/gantt: QuestionParsing (Synonyme kristall, miller, würfel …,
    `crystalTask` bzw. flache parts/lattice), `_inferType`, `StageGate.isTaskType`,
    QuestionAnswerView, Kartenliste (`TaskAnswerPreview`), Review-Vorschau, `CardEditScreen`
    (leere Erklärung → `solutionText`). Mehrere Teilaufgaben: `AiService.buildInteractiveTasks`
    (Antwort `{"tasks": [...]}`, höchstens 8; `parseInteractiveTasks` liest tasks/aufgaben/
    teilaufgaben oder ein einzelnes Objekt; Art genannt, Daten unbrauchbar → `incomplete`,
    NICHT auf die Sammelliste; wirft, wenn alles unvollständig ist). `TaskImportScreen`
    jetzt mit Entwurfsliste (`_Draft`: Editor je Art, Häkchen `task-import-include-i`,
    aufklappbar `task-import-draft-i`, Status, "Ausprobieren" `task-import-try-i`,
    "Als <Art>"/"Erneut versuchen" je Teilaufgabe `task-import-force-i-<kind>`/
    `task-import-retry-i`), Art-Auswahl Automatisch/Rechenweg/Terminierung/Kristall,
    "N Aufgaben speichern" (`task-import-save`, prüft jede, Rückfrage mit "Teilaufgabe:"-
    Präfix), Karten als Material statt Container (ListTiles in den Editoren). Sammelliste:
    Modell `lib/models/unsupported_task.dart` (`UnsupportedTask`: text, reason, needs =
    fehlende Bedienart, Quelle; `sameKey`, `group`, `grouped` (häufigste zuerst, Sonstiges
    zuletzt), `exportText` zum Kopieren), `UnsupportedTaskRepository` (Store
    `unsupported_tasks`, `add` ohne Doppelte je Fach, `removeText`, `delete`, `clear`;
    Provider in main.dart; nullable gelesen, damit Tests ohne ihn laufen). "none"-Entwürfe
    landen beim Import AUTOMATISCH dort (Text = Wortlaut der KI, sonst Eingabe bzw. "Aufgabe
    von Seite N"); wird so eine Aufgabe doch gespeichert, `removeText`. Bildschirm
    `lib/ui/tasks/unsupported_tasks_screen.dart` (gruppiert, "Liste kopieren" → Zwischenablage,
    Einträge löschen, "Alle löschen", "Interaktiv versuchen" öffnet den Import, "Frage
    erstellen" `unsupported-create-<id>` bzw. "Fragen dazu erstellen" `unsupported-create-all`:
    je Aufgabe `AiService.importQuestionsFromExercises(text)` → normalisiert →
    `PdfQuestionImportService.toFlashcards` (Quelle, priorityIntroduction) → gespeichert,
    `UnsupportedTask.cardIds` per `markCards` gemerkt; Eintrag bleibt auf der Liste;
    Hook `UnsupportedTasksScreen.aiFactory`), Zeile `module-unsupported-tasks` im Fach
    (IMMER sichtbar, auch leer) und Knopf `task-import-list` in der AppBar des Imports.
    StepChecker-Fix (Nutzer-Screenshot: „typischer Fehler ist in Wahrheit richtig“ bei
    8,63·10⁻⁹): `_close` hatte eine absolute Untergrenze (tol · max(1, |a|, |b|)), damit waren
    alle Werte < tol „gleich“. Zahlenfelder, typische Fehler, Vorzeichen-Check und Formeln
    ohne Größen vergleichen jetzt mit `_sameNumber` (rein relativ, 0 nur gegen ≤ 1e-12);
    "gerundet" erkennt auch a*10^b / aeb (Schrittweite 10^(b − Nachkommastellen)). Sync: replace in
    `applySyncedHistory`, im Payload, Merge per id (`sync_merge.dart`), Waisen per moduleId
    entfernt, Auto-Sync beobachtet den Store; `ModuleRepository.deleteCascade` löscht mit.
    Tests: `crystal_geometry_test`, `crystal_task_view_test` (Zeichnen, Ebene über Punkte/
    Achsenabschnitte, Atome, Familie, Ablesen, Prüfungsmodus, Auflösen, Editor),
    `unsupported_task_test`, `unsupported_task_repository_test`, Ergänzungen in
    `task_import_screen_test` (mehrere Teilaufgaben, Sammelliste, abwählen, Bildschirm),
    `card_edit_screen_test`, `cascade_delete_test`, `sync_merge_test`.
56. Aufräumen + Markieren + Bild (Nutzer: Fach-Seite zu voll; Aufgaben aus dem PDF
    nicht doppelt übernehmen; Bild ausschneiden; Bild groß ansehen). ModuleDetailScreen ohne
    "Aufgabe interaktiv übernehmen", "Noch nicht interaktiv" und Speedrun-Zeile;
    Speedrun = `review-speedrun` in der AppBar des ReviewScreen (Schritt pick);
    Sammelliste in den Einstellungen (`settings-unsupported-tasks`, Repository dort geladen),
    `UnsupportedTasksScreen` mit Fach-Filter (`unsupported-filter-<moduleId>`, Startwert
    `moduleId`). Interaktiv übernehmen: `PageQuestionCreationSheet.onInteractive` (Knopf
    `page-q-interactive`, schließt das Sheet) → `MaterialViewerScreen._taskFromPage` öffnet
    TaskImportScreen mit Seitenbild + Fokus-Text (der ƒ-Knopf ist weg). Markieren:
    `HighlightSource.question` (neu; HighlightContext ignoriert sie), nach dem Speichern
    (`onSaved(cards, focus)`) bzw. nach gespeichertem Import legt `_markCreated` eine
    HighlightAnnotation (Akzentfarbe) auf die ausgewählten Zeilen oder auf die per
    `TaskLabelLocator.find` (lib/services/task_label_locator.dart: "Aufgabe 1a"/"1 a)"/"2b" →
    Überschrift "Aufgabe N" bzw. "N." und darunter "a)"; sonst wörtlich über
    HighlightMatcher, auf die echten Zeilen gekürzt) gefundenen Zeilen, und speichert still
    (`_save(quiet: true)`). Viewer-Leiste `viewer-created-on-page` (Karten mit
    sourceMaterialId/sourcePage der aktuellen Seite), Sheet zeigt `existingCards`
    (`page-q-existing`) und warnt (`page-q-duplicate`), wenn der Fokus-Text zu einer
    Frage-erstellt-Markierung der Seite passt (gleiche Bezeichnung oder gleicher Text).
    Bild-Editor: Werkzeug Zuschneiden (`_Tool.crop`/`_Kind.crop`, Rahmen außen abgedunkelt,
    `editor-crop-frame`), beim Übernehmen erst Abdeckungen/Texte einrechnen, dann
    `cropImageRelative`; `ImageEditResult.cropped` (dann `edits` leer, `bytes` = neues
    Ausgangsbild), Ziele über `cropTargets` umgerechnet (außerhalb fallen weg); das
    Frage-erstellen-Sheet übernimmt bei `cropped` das Ergebnis als neues `imageBase`.
    Vollbild: `lib/ui/widgets/zoomable_image.dart` (`ZoomableImage` antippen →
    `showImageFullscreen`, InteractiveViewer bis 8×) in QuestionAnswerView, StepTaskView,
    CrystalTaskView; Bildfragen mit Knopf `image-question-zoom`. Tests:
    `task_label_locator_test`, `zoomable_image_test`, Ergänzungen in `image_editor_test`
    (Zuschneiden, cropTargets), `page_question_creation_test` (schon erstellt, Doppel-Warnung,
    interaktiv), `task_import_screen_test` (Fach-Filter).
57. Meldungen der Rechenweg-Nachprüfung verstehen (Nutzer: „typischer Fehler … in Wahrheit
    richtig“ unverständlich – ist die Aufgabe falsch? KI soll crosschecken und Korrektur
    anbieten). StepChecker.verify formuliert die Meldung jetzt mit Ursache („entweder ist
    diese Fehler-Rückmeldung überflüssig, oder die erwartete Antwort … stimmt nicht“).
    `AiService.reviewStepTask({taskText, task, problems, question, history})` →
    `StepTaskReview` (lib/models/step_task_review.dart: answer, verdict ok/feedbackWrong/
    solutionWrong/unclear, corrected = StepTask?), Hilfe-Modell (effectiveHelpModelId),
    Prompt erklärt Felder/typische Fehler/Toleranz. UI `lib/ui/tasks/step_task_review_sheet.dart`
    (`showStepTaskReview`, Gespräch mit Nachfragen `step-review-question`/`-send`, Urteil-Chip,
    Korrektur-Karte `step-review-fix` mit App-Nachrechnung über StepChecker.verify,
    `step-review-apply`; Hook `aiFactory`). `StepTaskCheckCard.onAskAi` (Knopf
    `step-verify-ask-ai` bei Unstimmigkeiten); `StepTaskEditor.taskText`, übernommene
    Korrektur ersetzt alle Schritte (Probe/finalLabel im State). Speichern-Dialog im Import
    weist darauf hin. Test: `step_task_review_test`.
58. Aufgaben, die als normale Frage passen, nicht mehr auf die Sammelliste (Nutzer schickte
    die Liste: Freitext-Fragen, Zuordnungstabellen, Werkstoffkennwert nachschlagen landeten
    dort). `buildInteractiveTasks`-Prompt kennt die Art `"question"` mit `questionType`
    (free_text, single_choice, drag_category, table, mark_image, diagram_label, fill_blank …),
    `"none"` nur noch für wirklich nicht übbare Aufgaben; fehlende Nachschlage-Werte
    (Streckgrenze o. Ä.) nimmt die KI an und schreibt „angenommen: …“ in die Aufgabe.
    `InteractiveTaskDraft.asQuestion/questionType`; `parseInteractiveTask` erkennt
    question/frage/normal/quiz. Neuer Dienst `lib/services/plain_question_service.dart`
    (`PlainQuestionService.build`, gemeinsam mit UnsupportedTasksScreen: importQuestionsFromExercises
    → normalizeGeneratedFlashcard → toFlashcards). TaskImportScreen: `_asQuestionBody`
    („Passt als normale Frage (Freitext)“, Knopf `task-import-as-question-i`, danach
    `task-import-as-question-done-i`), `_collectUnsupported` überspringt diese Entwürfe.
59. Neuer Aufgabentyp Stückliste (`QuestionType.bom`, Nutzer-Liste „Noch nicht interaktiv“:
    6 Stücklisten-Aufgaben). `lib/models/bom_task.dart`: `BomNode` (nr, name, quantity = Menge
    an der Linie je 1 Stück der Baugruppe darüber, unit, children, uncertain; `walk()`),
    `BomPart` (kind overview/structure/modular, includeAssemblies, totals, lists = vorgegebene
    Formulare), `BomTask` (root, parts, baseQuantity; toMap/fromMap mit KI-Feldnamen,
    Textform `outline`/`parseOutline` „Stufe; Sach-Nr.; Bezeichnung; Menge; Einheit“),
    `bomListKindFrom`, `parseBomQuantity`, `bomQuantityText` (deutsches Komma).
    `lib/services/bom_calculator.dart`: `BomCalculator` – mehrfach vorkommende Baugruppen werden
    über die eine aufgelöste Stelle expandiert (`childrenOf`), `occurrences()` mit Pfadmengen,
    `structure/overview/modular/assemblies/modularLists`, Prüfen `checkOverview/checkStructure`
    (LCS-Zuordnung, Reihenfolge zählt) `/checkModular` → `BomVerdict` (rows je Zeile null/Fehler,
    missing, listProblems) mit Diagnosen (nicht multipliziert, Vorkommen nicht addiert,
    Gesamt- statt Linienmenge, zu tief, AK, Erzeugnis selbst, doppelt), `hints`,
    `solutionText/fullSolution` (= Rückseite, schreibt immer die App), `problems()`.
    UI: `bom_tree.dart` (`BomTreeView` Stack + CustomPaint, Keys `bom-node-<walkIndex>`;
    `BomSolutionTables`), `bom_task_view.dart` (`BomTaskView`, Keys `bom-row-i-level/-qty/
    -number/-delete/-error`, Baukasten `bom-<liste>-row-i-…-ak-1/2`, `bom-add-list`,
    `bom-list-<nr>(-remove/-error)`, `bom-check/-hint-button/-reveal/-verdict/-solution/
    -finished/-next/-submit/-part-i`), `bom_task_editor.dart` (`BomTaskEditor` mit
    `bom-edit-outline/-kind-<name>/-assemblies/-totals/-lists/-uncertain/-confirm`,
    `BomTaskPreview`). Eingebunden wie crystal: InteractiveKind.bom, Prompt-Abschnitt „Bei
    "bom"“ (nur Baum ablesen), parseInteractiveTask (taskData.root → bom), QuestionParsing
    (Alias/Synonyme, `root` flach, Inferenz vor crystal), AnswerChecker.isAnswerable,
    StageGate (Aufgabentyp), QuestionAnswerView, TaskAnswerPreview, Kartenliste, Review-Icon,
    CardEditScreen (kein Rückseitenfeld), TaskImportScreen (Art „Stückliste“, Ausprobieren).
    Tests: `test/services/bom_calculator_test.dart`, `test/ui/bom_task_view_test.dart`,
    Ergänzungen in `task_import_screen_test`, `card_edit_screen_test`.
60. Neuer Aufgabentyp Diagramm skizzieren (`QuestionType.sketch`, Nutzer-Liste: Kurve
    zeichnen 3×, Potentialkurve 2×). `lib/models/sketch_task.dart`: `SketchAxis` (label, min,
    max, showNumbers, norm/denorm), `SketchFeature` (kind rising/falling/linear/jumpDown/jumpUp/
    max/min/startsAt/endsAt/approaches/steeperLeft/mark, x, x2, y, tol = Anteil der Achse,
    label, `SketchAnchor` max/min/end/start/beforeMax/curve/x/point, text = Bedeutung →
    Rückmeldung), `SketchTask` (xAxis, yAxis, reference = Linienzüge, features, uncertain;
    toMap/fromMap mit KI-Synonymen, `referenceText/parseReference` „x; y“, Leerzeile = neuer
    Strich). `lib/services/sketch_checker.dart`: `SketchCurve` (normiert 0..1, senkrechte
    Stücke zählen nicht, `vAt`, `samples`, `maxPoint/minPoint`, `steepestChange` über 2 % der
    Achse), `SketchChecker.check(task, strokes, marks)` → `SketchVerdict` (je Merkmal ok +
    Meldung), `referenceMarks`, `selfCheck` (Musterkurve muss eigene Merkmale erfüllen →
    Warnung beim Speichern/Vorschau), `hints`, `solutionText`. UI: `sketch_canvas.dart`
    (`SketchCanvas`: Achsen/Raster/Pfeile, Musterkurve grün gestrichelt, Markierungen;
    EagerGestureRecognizer + Listener, damit Zeichnen nicht scrollt; Ränder 46/14/14/36 px),
    `sketch_task_view.dart` (`SketchTaskView`: Zeichnen/Markieren `sketch-mode`,
    `sketch-label-i`, `sketch-undo/-clear/-check/-verdict/-result-i/-hint-button/-hint-i/
    -reveal/-solution/-finished/-next/-submit`), `sketch_task_editor.dart` (`SketchTaskEditor`
    mit `sketch-edit-<x|y>-label/-min/-max`, `-numbers`, `-reference`, `-<i>-<rev>-kind/-x/
    -x2/-y/-tol/-label/-anchor/-text`, `-remove-i`, `-add`; `SketchTaskPreview`). Prompt: Art
    „sketch“, Erklärungsteil als eigener "question"/free_text-Eintrag, "none" nur noch für
    Netz-/Schaltpläne. Eingebunden wie bom (InteractiveKind.sketch, Parsing `features` flach,
    Inferenz, AnswerChecker, StageGate, QuestionAnswerView, Vorschau, Kartenliste, Review-Icon
    `show_chart`, CardEditScreen, TaskImportScreen „Skizze“ + Warnungen aus selfCheck).
    Tests: `test/services/sketch_checker_test.dart` (Eisen 911 °C, Zugversuch, Potential),
    `test/ui/sketch_task_view_test.dart` (echte Zeichengesten), `task_import_screen_test`.
61. Unterschiedliche App-Versionen auf zwei Geräten (Nutzer: nach dem Update Sammelliste leer,
    neue Aufgaben im Fach nur als Karteikarte, „Ausprobieren“ ging). Ursache: ältere Version
    kennt bom/sketch nicht (questionTypeFromString → flashcard), zeigt/speichert sie als
    Karteikarte (taskData bleibt), und ihr Sync-Stand enthält ggf. Sammlungen gar nicht – der
    Dreiwege-Merge wertete eine fehlende Sammlung als „alles gelöscht“. Fixes: `sync_merge.dart`
    `syncDataVersion` (2, bei neuen Typen/Sammlungen erhöhen), `dataVersionOf`,
    `dataVersionNotice`, `SyncMergeResult.remoteDataVersion`, fehlende Sammlung auf einer Seite
    (`!containsKey`) löscht nichts mehr, `describeMerge` + AutoSync-Meldung nennen den Hinweis;
    `buildSyncPayload` schreibt `dataVersion`. `Flashcard.fromMap` → `_storedType`: Typ
    flashcard + taskData.kind ∈ {steps, gantt, crystal, bom, sketch} → wieder dieser Typ.
    QuestionAnswerView: flashcard mit unbekanntem taskData.kind → Hinweis
    `question-needs-update`. Tests: `test/models/flashcard_task_repair_test.dart`, Gruppe
    „ältere App-Version …“ in `sync_merge_test`.
62. „Passt als normale Frage“, aber die KI liefert keine Frage (Nutzer: Betriebstypen-Kriterien
    standen nur im Foto). TaskImportScreen `_createAsQuestion`: mit Foto zuerst
    `_questionFromImage` (Vision-Modell, `generateQuestionsFromPage` mit Fokus = Aufgabentext,
    eine Stufe mit dem vorgeschlagenen Typ, `buildPageQuestionCards` – jetzt nicht mehr
    @visibleForTesting), sonst/danach PlainQuestionService. Neu `_addToList` + `_listButton`
    (`task-import-to-list-i`, Dialog `_ListNeedsDialog` mit `task-import-to-list-needs`/
    `-confirm`, danach `task-import-listed-i`; Status „auf der Liste“) in der Normale-Frage-
    und der Unvollständig-Ansicht. Tests in `task_import_screen_test`.
63. Erzeugnisbaum nicht ganz sichtbar, sieht anders aus als das Blatt (Nutzer-Screenshot):
    `BomTreeView` jetzt StatefulWidget – breiter als Platz → `FittedBox` (`bom-tree-fit`),
    sofern Maßstab ≥ 0,55, sonst/mit `bom-tree-zoom` volle Größe in `Scrollbar` +
    horizontalem Scroll (`bom-tree-scroll`, ScrollConfiguration mit allen dragDevices = Maus
    ziehen). TaskImportScreen hängt das Foto jetzt auch bei bom an (`imageBase64`, Schalter
    `task-import-attach-image`, bei Stücklisten automatisch an) – BomTaskView zeigt es im
    Aufgabenkasten (ZoomableImage). Test in `bom_task_view_test`.
64. Interaktive Aufgaben aus ganzen Dokumenten, mit Wunsch („alle Mathe-Aufgaben als
    Rechenweg“). `AiService.buildInteractiveTasks` + `instruction`, `pages`, `contextPage`,
    `allowEmpty` (leere Liste statt Fehler); `parseInteractiveTask` liest `page`/`seite`,
    `InteractiveTaskDraft.page` + `withPage`. Neu `InteractiveTaskScanService`
    (`windowsFor`: je 2 neue Seiten + Seite davor als Kontext; `scan` rendert Seitenbilder,
    ordnet Seiten zu – fremde → erste neue Seite –, lässt leere Einträge weg, Fehler je
    Abschnitt, Abbruch) → `ScannedTaskDraft{draft, page, sourceName, pageImage, materialId}`.
    TaskImportScreen `initialDrafts` + `scanNotes`: `_Draft.page/image/materialId/sourceName`,
    `_documentCard` (`task-import-document`) statt Eingabe, Titel „S. n · “. Einstiege:
    PdfQuestionImportScreen `interactive`/`materials`/`interactiveServiceFactory`, Umschalter
    `import-mode`, `import-interactive-instruction`, `import-interactive-kind-*`,
    `import-interactive-start` (hochgeladene PDFs als Übung gespeichert, dann pushReplacement);
    Fach: Material-Menü `material-interactive-<id>`, nach Upload SnackBar-Aktion
    `upload-interactive`; ReviewScreen Import-Modus: Schalter `review-import-interactive`,
    `review-import-instruction`, `interactiveServiceFactory`. Tests:
    `interactive_task_scan_service_test`, `task_import_screen_test`,
    `pdf_question_import_screen_test`, `review_screen_import_test`.
65. Aufgaben von einer externen KI importieren (JSON). `AiService.externalTaskPrompt` (=
    `_interactiveTaskSystemPrompt` ohne Höchstzahl + `_externalTaskRules`: page, fertige Frage
    unter "card"), `AiService.parseImportedTasks(raw)` → `(drafts, dropped)`: "tasks" (Einträge
    ohne kind/taskData aber mit type = Frage) und "flashcards"/"questions"/Liste, Fragen über
    `normalizeGeneratedFlashcard` → `InteractiveTaskDraft.questionData` (+ `withQuestionData`).
    TaskImportScreen: `_Draft.questionData/ready/savable` (fertige Frage wird mitgespeichert,
    `_questionCard` via `PdfQuestionImportService.toFlashcards`, `_readyBody`), Knopf
    `task-import-json` (AppBar) / `task-import-json-input`, `startWithJsonImport`,
    `_JsonImportSheet` (`task-import-json-copy`/`-file`/`-text`/`-apply`, Test-Hook
    `pickJsonHook`). „Auf Richtigkeit prüfen“ (`task-import-verify`): `AiService.verifyTask`
    (Modell crosscheckModelId) → `TaskVerification` (models/task_verification.dart, Urteil
    ok/wrong/unclear, `corrected`), `_verificationNote` (`task-import-verdict-i`,
    `task-import-apply-fix-i` → `_applyFix`). „Vorlesung zuordnen“ (`task-import-lecture`,
    `SourceLocator.scriptPdfs`): unitId der Vorlesung, nach dem Speichern
    `matchCardsToLecture` (script_match_runner, `ScriptMatchContext.run(only: [...])`), sonst
    `matchNewCardsToScript`. Einstiege: Aufgaben-Ordner `task-folder-json-import`,
    PdfQuestionImportScreen `import-json`. Tests: `test/ui/task_json_import_test.dart`.
66. Skizze mit mehreren Kurven (Werkstoffkunde-Übungen 5–9: Abkühlkurven, Hall-Petch,
    Auslagerung, Rekristallisation). `SketchTask.curves` (`SketchNamedCurve{name, reference}`),
    `reference` = erste Kurve, `isMulti`, `resolve('')` = erste, `curveNamed`; toMap schreibt
    "curves" nur bei mehreren/benannten Kurven (+ immer "reference" für ältere Versionen).
    `SketchFeature.curve/other`, neue Arten `plateau` (y, optional x/x2), `kink` (y oder x),
    Vergleiche `above/below/parallel/steeper/maxEarlier/maxHigher` (`isComparison`).
    `SketchChecker.check(task, strokes, marks, byCurve:)`, SketchCurve `slope/flatRuns/
    crossings/kinkScore` (Knick ab Verhältnis 1,5, Haltepunkt ≥ 3,5 % der x-Achse), Meldungen
    mit Kurvenname. SketchCanvas `strokesByCurve`, `colorOf`, Namen an den Kurvenenden;
    SketchTaskView Kurven-Chips `sketch-curve-i`; Editor `sketch-edit-add-curve`,
    `sketch-edit-curve-i-name-*`/`-remove`, `sketch-edit-reference-i`, Merkmal `-curve`/`-other`.
    KI-Prompt: taskData.curves + "curve" je Merkmal. Tests: `sketch_multi_curve_test`,
    `sketch_task_view_test`.
67. Zustandsdiagramm (`QuestionType.phase`, `InteractiveKind.phase`, taskData kind 'phase').
    models/phase_task.dart: `PhaseSystem` (Eckdaten meltA, eutecticC/T, rightC/T, alphaMax/Low,
    betaMax/Low, Namen liquid/alpha/beta/eutecticName, `eutectoid`, optionale `lines` je
    `PhaseLine`, sonst Geraden), `PhaseRegion`, `PhasePart{kind, c, t, compositions, side,
    region, prompt}` (`PhasePartKind` phases/lever/structure/cooling/composition/solubility/
    eutecticLine/regions/pickRegion), `PhaseTask{system, parts, uncertain}`; fromMap mit
    deutschen Aliasen. services/phase_calculator.dart: `regionAt`, `phasesAt`, `lever`
    (`PhaseLever`), `structure`, `compositionsForLiquidus`, `coolingEvents`, `coolingSketch`
    (erzeugt mehrkurvige SketchTask mit kink/plateau), `regionLabels`, `check*` (Toleranz
    3 % Achse, Anteile 5 Punkte, Hebel-Folgefehler), `hints`, `solutionText`, `fullSolution`
    (= back), `problems`; `fmt` kürzt nur Nachkommanullen. UI: `PhaseDiagramCanvas`
    (Ränder 46/14/14/36, `phase-diagram-tap`), `PhaseTaskView` (`phase-part-i`,
    `phase-$i-<feld>`, `phase-choice-i`, `phase-region-i`, `phase-curve-i`,
    `phase-cooling-canvas`, `phase-check`/`-reveal`/`-next`/`-next-part`/`-submit`),
    `PhaseTaskEditor` (`phase-edit-*`) + `PhaseTaskPreview`. Eingebunden in
    QuestionAnswerView, Kartenliste, Review, Karte bearbeiten, TaskImportScreen
    (`_KindChoice.phase`), QuestionParsing (Aliase zustandsdiagramm/phasendiagramm/
    zweistoffsystem/hebelgesetz), KI-Prompt ("phase"). `syncDataVersion` = 3.
    Tests: `phase_calculator_test`, `phase_task_view_test`.
68. Freihand-Skizze (`QuestionType.drawing`, `InteractiveKind.drawing`, taskData kind 'drawing')
    und Bilder als Antwortoptionen. models/drawing_task.dart: `DrawingCriterion{text, panel,
    required}`, `DrawingTask{panels, criteria, solution, uncertain}` (`surfaces`, `criteriaFor`,
    `solutionText` = back), `DrawingMark`, `DrawingReview{marks, comments, feedback}` (`passes`:
    alle Pflicht-Kriterien met). `AiService.reviewDrawing` (Bild-Modell, je Fläche ein Bild,
    `_drawingReviewSystemPrompt`). UI: `drawing_canvas.dart` (Striche 0..1, weißes Papier,
    `renderDrawingPng`), `DrawingTaskView` (`drawing-panel-i`, `drawing-canvas`, `-undo`/`-clear`/
    `-photo`/`-photo-remove`, `drawing-check` KI, `drawing-self` + `drawing-tick-i` +
    `drawing-self-done`, `drawing-review`/`drawing-result-i`, `drawing-reveal`, `-next`,
    `-submit`; Test-Hooks `aiFactory`, `pickPhotoHook`, `renderHook`), `DrawingTaskEditor`
    (`drawing-edit-*`) + `DrawingTaskPreview`. Eingebunden wie phase (QuestionAnswerView,
    Kartenliste, Review, Karte bearbeiten, TaskImportScreen `_KindChoice.drawing`,
    QuestionParsing-Aliase freihand/zeichnung/gefüge_skizze, KI-Prompt "drawing").
    `QuizOption.imageBase64` (JSON "image", `hasImage`, `labelAt(i)` = "Bild a" bei leerem Text);
    QuestionAnswerView `_optionImage` (`question-option-image-i`, Lupe `question-option-zoom-i`);
    Import: Option "imageBox" → `PdfQuestionImportService.attachOptionImages` (in attachFigure);
    Karten-Editor `card-edit-option-image-i` (Hook `CardEditScreen.pickImageHook`).
    `syncDataVersion` = 4. Tests: `drawing_task_view_test`, `image_options_test`.
69. Zustandsdiagramm 1:1 (Blatt 6 Aufg. 1): `PhasePartKind.question` (prompt, `answer`, `options`
    + `correct`; Auswahl über `checkChoice`, Freitext: `phase-show-answer` → `phase-self-ok`/
    `phase-self-wrong`, in der Probeklausur nicht gewertet), `PhasePart.curveGiven`
    (composition: `PhaseCalculator.givenCurve` als `phase-given-curve`, Prompt ohne T),
    `PhasePart.labels` (Kurvennamen vom Blatt, `curveNames`; Standard "100 % Pb",
    "eutektisch (61,9 % Sn)"), `PhaseSystem.structureNames` (Canvas: Gefüge-Beschriftung unter
    der eutektischen Linie, gestrichelte Trennlinie). `PhaseCalculator.cAtT(line, t)` (Instanz,
    mit Randwert), statisch jetzt `cAtTOf`. KI-Prompt: Werte vom Blatt ablesen, Fragen als
    Teile. TaskImportScreen hängt die Abbildung an phase/drawing-Karten.
70. Lerneinheiten nach dem Daily Quiz: `DailySessionState.missedIds` (heute mind. einmal falsch,
    `outcome.wasWrong` in `_handleComplete`) und `lessonsDone`; `_SessionDoneView` zeigt
    `daily-lessons-offer` (`daily-lessons` / `daily-lessons-decline` → `_finishLessons`).
    `MissedLessonsScreen` (ui/daily/missed_lessons_screen.dart): Gruppen je Fach (alphabetisch),
    Phasen lesson → retryOffer → retry (QuestionAnswerView, ohne recordReview) → retryDone → done;
    Keys `lessons-next`/`-skip`/`-skip-module`/`-retry`/`-retry-wrong`/`-next-module`/`-end`/
    `-close`, `lessons-progress`, Test-Hook `aiFactory`. Lerneinheit-Inhalt jetzt
    `MiniLessonContent` (study_aids.dart, auch im `MiniLessonSheet`), lädt bei Kartenwechsel neu
    und verwirft veraltete KI-Antworten; `studyAidsAi(context, card)`. Tests:
    `missed_lessons_test`.
71. Visuell lernen: Modell `VisualLesson` (models/visual_lesson.dart: `VisualFunction`,
    `VisualStep`, `VisualShow` mit car/carSource/plot/tangent/area/transform, `TransformState`,
    Übung als `StepTask` + `ExerciseSimulation`; `fromMap` tolerant, unbekannte Bezüge fallen weg).
    `VisualMath` (services/visual_math.dart): Kurven nur in der Variablen, Ableitung numerisch,
    Integral per Trapez, Auto aus Weg oder Geschwindigkeit, `sanitize`, `fmt`. Store
    `visual_lessons` (`VisualLessonRepository`), in Sync/Merge/AutoSync/Löschkaskade,
    `syncDataVersion = 5`. UI ui/visual/: `VisualLearnScreen` (Thema, PDF aus Fach oder Upload,
    Seite/Bereich/ganz, Detailgrad, Liste; Hooks `aiFactory`/`pickPdfHook`/`renderPagesHook`),
    `VisualLessonScreen` (Seiten Schritte → Ergebnis → Übung, `VisualAskSheet` mit Modus
    visuell/schriftlich/beides, falsche Antwort simulieren/erklären), `VisualSceneView`
    (Auto + Graph, Play/Slider) und `EquationTransformView`. `StepTaskView.onWrongAnswer` neu.
    KI: `generateVisualLessons`, `explainVisual`. Karte `module-visual-learn` im Fach. Tests:
    `visual_math_test`, `visual_learn_test`.
72. Langsame KI: `AiService._awaitPatiently` statt hartem Timeout – nach
    `AiService.requestTimeout` (3 min, Tests kürzer) fragt `AiService.onSlowResponse(waited, done)`;
    true = dieselbe Anfrage weiter abwarten, false = `AiServiceException('Abgebrochen …')`, ohne
    Hook wie bisher „Keine Antwort …“. In `main()` gesetzt auf `SlowAiPrompt.ask`
    (ui/widgets/slow_ai_dialog.dart, `appNavigatorKey` in MaterialApp): ein geteilter Dialog
    `ai-slow-dialog` mit `ai-slow-wait`/`ai-slow-cancel`, schließt sich bei Antwort selbst.
    Test: `ai_slow_response_test`.
73. Visuell lernen sokratisch: `VisualStyle {explain, socratic}` an `VisualLesson.style`
    (nur socratic gespeichert), `VisualStep.guide` (Leitfrage, KI liefert sie immer mit).
    `generateVisualLessons(socratic:)`, neu `AiService.visualSocraticTurn(lesson, stepIndex,
    step, history, answer, hint)` → `{reply, reached, transform, functions, show}` (nicht
    verwechseln mit `socraticTurn` für Quizfragen). `VisualLessonScreen`: Umschalter
    `visual-style` (speichert die Wahl), je Schritt `_Socratic` (Dialog, reached/revealed):
    verdeckt mit `_thinkingShow` (Stand des vorigen Schritts), `socratic-turn-i`,
    `socratic-answer`/`-send`/`-hint`/`-reveal`, ohne guide eröffnet die KI; aufgedeckt mit
    Banner `socratic-reached`/`socratic-revealed` + normalem Schritt. Erstellen:
    `visual-create-style`.
74. Visuell lernen fachneutral: `VisualShow.scene` = `VisualDiagram` (models/visual_diagram.dart:
    width/height, y nach unten, `DiagramElement` circle/rect/line/arrow/polygon/path/text mit
    `keys` (`DiagramKey` at 0–1: Zahlen aus `diagramNumberProps`, fill/stroke, text, points; linear,
    Grundwert bei 0), `repeat` nx×ny/dx/dy, captions, param name/unit/from/to, seconds 2–30,
    `maxShapes` 600). Zeichnen: `VisualDiagramView` + `DiagramPainter`
    (ui/visual/visual_diagram_view.dart, `diagramColor`, Keys `visual-diagram`, `diagram-play`/
    `-restart`/`-time`/`-param`/`-caption`) in Schritt, Rückfrage (`visual-answer-diagram`) und
    sokratisch. Prompts teilen `_visualToolsSpec`; Auto nur bei Bewegung. Tests:
    `visual_diagram_test`, `visual_diagram_view_test`.
75. Visuell lernen Themenliste: bei mehr als einer gewählten Seite `_findTopics` →
    `AiService.findVisualTopics(topic, material, images, imagePages)` → `VisualTopicIdea`
    (title, summary, pages, how, visual, reason; Prompt `_visualTopicsSystemPrompt` mit
    `_visualToolsSpec`). Liste `visual-topic-i` (CheckboxListTile, visual vorausgewählt,
    `visual-topic-reason-i`), `visual-topics-create`/`-discard`; `_createFromTopics`: je Thema
    `_readPages(Seiten des Themas)` + `generateVisualLessons(topic: Thema/Idee/Wunsch)`, Fehler
    gesammelt (`visual-error`), mehrere → `visual-info`, eine → öffnen. Knopf heißt dann
    „Themen finden“.
76. Fragen markieren: `CardFlag` (models/card_flag.dart, id = Karten-ID, kind error/saved,
    note, front-Schnappschuss) im Store `card_flags`, `CardFlagRepository` (ChangeNotifier mit
    Zwischenspeicher, `load(reload:)` nach Abgleich in main.dart). Sync wie visualLessons
    (Payload `cardFlags`, `_keyed`/`_perModule`, Löschkaskade, AutoSync), `syncDataVersion = 6`.
    UI ui/flags/: `CardFlagButton` (`card-flag`, im Daily-Quiz-Kopf neben dem Fach) →
    `showCardFlagSheet` (`card-flag-kind`/`-note`/`-save`/`-remove`); `FlaggedQuestionsScreen`
    (`flags-filter-*`, `flag-i`, `flag-edit-/-visual-/-change-/-remove-i`), Eingang
    `module-flagged` im Fach. „Visuell erklären“: `openVisualForCard` /
    `VisualFromCardDialog` (ui/visual/visual_from_card.dart, `card-visual-*`, Hook `aiFactory`):
    Frage (`promptText`), `answerTextOf`, back und `findCardSource`-Seite →
    `generateVisualLessons`; `VisualLesson.cardId`, `VisualLessonRepository.forCard`. Knopf
    `aid-visual` in `StudyAidsBar` (nur mit Key und VisualLessonRepository). Tests:
    `card_flag_sync_test`, `card_flags_ui_test`.
77. Visuell lernen 3D: `VisualShow.scene3d` = `VisualScene3D` (models/visual_scene3d.dart: box
    (z oben), frame, axes, spin, captions/param/seconds wie 2D; `Scene3DObject` sphere/line/arrow/
    box/polygon/text mit `at`/`from`/`to`/`dims`-Vektoren, Zahlen r/opacity/width/draw/size,
    `keys` mit Zeit „t“ (`Scene3DKey`), `repeat` n/d je Richtung ≤ 8, `maxObjects` 400; Aliase
    pos/center, size als Vektor bei box). Zeichnen: `VisualScene3DView` + `Scene3DPainter`
    (ui/visual/visual_scene3d_view.dart, `CubeProjection` aus crystal_cube.dart, nach Tiefe
    sortiert; Keys `visual-scene3d`, `scene3d-play`/`-restart`/`-time`/`-param`/`-caption`/
    `-rot-left`/`-rot-right`/`-view`). Prompt `_visualToolsSpec` Punkt 1b: nur bei räumlichem
    Aufbau, sonst 2D. Tests: `visual_scene3d_test`, `visual_scene3d_view_test`.
78. Hintergrund-KI (Android): `AiService.backgroundTransport` (in main.dart nur für Android auf
    `BackgroundTransport.send` gesetzt, services/background_transport.dart: `DataTask` +
    `FileDownloader().transmit` aus background_downloader, `Config.requestTimeout` 15 min).
    `_complete` nutzt ihn, wenn `background` (Standard: kein eigener Client); scheitert die
    Übertragung selbst (keine HTTP-Antwort, `BackgroundTransportException`), normaler `http`-Weg;
    echte HTTP-Fehler kommen durch. Themensuche in Abschnitten:
    `VisualLearnScreen.topicWindows` (30.000 Zeichen/40 Seiten), `maxTopicsFor` (Seiten/2, 4–15),
    gleiche Titel zusammengelegt, Fehler je Abschnitt gesammelt. Test:
    `ai_background_transport_test`.
79. Lernpfad: `VisualCourse`/`CourseUnit` (models/visual_course.dart: units mit summary, how,
    bridge, needs (Unit-IDs, nur frühere), source, material (Seitentext ≤ 8000), lessonId, done;
    `nextIndex`, `basisOf` = needs + direkter Vorgänger). Store `visual_courses`
    (`VisualCourseRepository`, delete löscht Lektionen mit `courseId`), Sync `visualCourses`
    (`_resolve`: done/lessonId beider Seiten), `syncDataVersion = 7`. `VisualLesson` neu:
    `courseId`, `recap`, `shortVersion` (JSON "short", Prompt liefert sie IMMER; "recap" nur mit
    `generateVisualLessons(courseContext:)`). `VisualCourseService` (services/
    visual_course_service.dart): `collectTopics` (je PDF in Abschnitten `windowsOf`,
    `findVisualTopics`), `plan` → `AiService.planVisualCourse` → `courseFromPlan` (n/merge/needs),
    `contextFor` (Stellung, Übergang, Basis-Themen mit Kurzfassung), `lessonFor`. UI
    ui/visual/visual_course_screen.dart: `VisualCourseCreateScreen` (`course-pdf-i`, `course-upload`,
    `course-wish`/`-detail`/`-style`/`-plan`, Vorschau `course-preview-i`, `course-unit-remove-i`,
    `course-save` → pop(course)) und `VisualCourseScreen` (`course-progress`, `course-continue`,
    `course-prepare-all`/`-stop`, `course-unit-i`/`-open-i`/`-done-i`/`-short-i`, `course-delete`).
    `VisualLessonScreen(startShort, onFinished, finishLabel)`: `visual-length` (Ausführlich/
    Kurzfassung), `visual-short`, `visual-recap`, `visual-finish`, `visual-short-finish`.
    `VisualLearnScreen`: Abschnitt Lernpfade (`visual-course-new`, `visual-course-i`), Lektionen mit
    courseId ausgeblendet. Tests: `visual_course_test`, `visual_course_ui_test`.
80. JSON-Reparatur: `JsonRepair` (services/json_repair.dart: `decode` = `extractBlock` (Fences,
    Text, auch abgeschnitten) → `escapeLatexInJson` → `repairText` (Steuerzeichen und innere
    Anführungszeichen in Texten, überzählige Kommas außerhalb von Texten) → `closeTruncated`
    (offene Texte/Klammern schließen, bis zu 60 Schnitte am letzten Komma)). In AiService liest
    `_json(raw)` alle Antworten (vorher `_parseJsonObject`): lokal, sonst einmal
    `repairJson(raw, error:)` (Prompt `_jsonRepairSystemPrompt`, temperature 0); Liste oben →
    `items`/`flashcards`/`tasks`. Eingefügtes JSON: ReviewScreen (pasteJson) und
    TaskImportScreen `_importJson` reparieren per KI, wenn ein Key da ist. Test: `json_repair_test`.
81. Darstellung ändern: `AiService.reviseVisualLesson(lesson, request, stepIndex)` (null = ganze
    Lektion → `{"lesson"}`, Index/-1 Ergebnis/-2 Kurzfassung → `{"step", "functions"}`, Prompt
    `_visualReviseSystemPrompt` mit `_visualToolsSpec`); `VisualLesson.revisedWith(json,
    stepIndex:)` (ganze Lektion: Felder übernehmen, fehlende bleiben, neue Übung entfernt alte
    exerciseFront/simulate; Schritt: ersetzen + Funktionen nach key mischen). UI:
    `VisualReviseSheet` (`visual-revise-quick-i`, `-request`, `-scope`, `-send`, `-error`),
    Knöpfe `visual-revise` (Schritt/Ergebnis) und `visual-short-revise`; `VisualLessonScreen`
    hält `_lesson` veränderbar, speichert, SnackBar „Rückgängig“. Formeln in Szenen:
    `hasSceneFormula`/`SceneFormula`/`sceneFormula` (visual_diagram_view.dart); Painter sammeln
    Texte mit `$`/`\(` per Probezeichnen (`DiagramPainter.formulasOf` mit
    `canvas.getTransform()`, `Scene3DPainter.formulasOf`) und legen MathText darüber (Keys
    `diagram-formula-i`, `scene3d-formula-i`). Fahrzeug: `VisualShow.vehicle` +
    `VisualLesson.vehicle`, `vehicleLook` (visual_scene.dart: Emoji, Name, Drehung/Spiegelung),
    Ablesung „<Name>: Weg …“.
82. Visueller Chat: `VisualChat`/`VisualChatMessage` (models/visual_chat.dart: user, text, mode
    visual/text/both, `visual` = Lektionsformat variable/domain/functions/show/transform,
    `visualLesson` als Ein-Schritt-Lektion, `maxMessages` 80, Titel von der KI). Store
    `visual_chats` (`VisualChatRepository`), Sync `visualChats` (`_resolve`: längeres Gespräch),
    `syncDataVersion = 8`. `AiService.visualChat(question, history, mode, subject)` (Prompt
    `_visualChatSystemPrompt` mit `_visualToolsSpec`). UI ui/visual/visual_chat_screen.dart
    (`visual-chat-mode`, `-input`, `-send`, `-suggest-i`, `-msg-i`, `-visual-i`, `-lesson`
    (Gespräch → generateVisualLessons), `-new`, `-delete`, `-error`; Hook `aiFactory`) und
    `VisualShowView` (ui/visual/visual_show_view.dart: Umformung, 2D, 3D, Fahrzeug/Graph).
    `VisualLearnScreen`: `visual-chat-open`, letzte Gespräche `visual-chat-i`. Test:
    `visual_chat_test`.
83. Android-Absturz behoben: background_downloader legt den ganzen Task (inkl. Body) in
    WorkManager-`Data` (max. 10 KB, `Data.build()` ungefangen → App weg). Jetzt
    services/background_transport.dart (Export: `_base` + `_io`/`_stub` je nach dart:io):
    `BackgroundTransport.send(url, headers, body, label)` – bis `inlineLimit` (3000 B) `DataTask`,
    sonst `UploadTask` (post binary, mimeType application/json, `Content-Disposition: ''`, Datei
    in BaseDirectory.temporary, danach gelöscht). `AiService.backgroundTransport` bekommt
    `label` (erste Zeile des System-Prompts). `AiCrashGuard` (mark/clear/takePending, Dateien in
    support/ai_pending) – auch um das PDF-Lesen im Lernpfad. main.dart: gefundene Notizen →
    `AppErrorReporter.showAiCrash` (Code `aiCrashCode` KI-HG-01) und diese Sitzung ohne
    Hintergrund-Transport; `FlutterError.onError`/`PlatformDispatcher.onError` →
    `AppErrorReporter.report` (SnackBar „Fehler APP-XXXX“, Details-Dialog `app-error-dialog`,
    `app-error-copy`). Test: `app_error_reporter_test`.
84. Animationen robuster: `DiagramElement.normalize` (pos/position/center/at, size bzw.
    width/height nur bei rect, radius, from/start–to/end), Typ-Aliase (point, square, segment,
    triangle → polygon), `VisualDiagram.fromMap` nimmt `objects` und flacht `group` (mit
    Versatz) ab; `_num` überall nur endliche Werte. `VisualStep.fromMap` nimmt Darstellungs-Keys
    auch direkt am Schritt. `VisualShow.broken` (Gründe mit ' · ', auch fehlende Funktionen aus
    `restrictedTo`) → `visual-broken` mit `visual-broken-retry` (öffnet `VisualReviseSheet` mit
    `initialRequest`); Chat: lose Keys werden zur show, `visual-chat-broken-i`/`visual-chat-retry-i`.
    Painter (2D/3D) zeichnen jedes Element in try/catch mit Save-Count-Restore. Tests:
    `visual_diagram_test`, `visual_diagram_view_test`.
85. Web-App veröffentlicht: `.github/workflows/web-app.yml` (Push auf den App-Zweig → analyze,
    test, `flutter build web --base-href /Lernen/ --no-web-resources-cdn`, upload-pages-artifact,
    deploy-pages) → https://nphjfvp.github.io/Lernen/. CanvasKit liegt mit auf der Seite.
86. iPad-Feinschliff: web/index.html (apple-mobile-web-app-capable, Status-Leiste default,
    apple-touch-icon 180 px `icons/apple-touch-icon.png`, theme-color hell/dunkel, Ladeanzeige
    `#lernen-loading` bis `flutter-first-frame`, `navigator.storage.persist()`), Manifest-Farben
    #FAFAF7. `RootShell`: Inhalt samt Leiste/Plus-Knopf mittig, höchstens `rootMaxContentWidth`
    (1100). Test: `widget_test` (breiter Bildschirm).
87. Bildschirm wach während KI: services/screen_awake.dart (`ScreenAwake.hold()` → Freigabe-
    Funktion, Zähler `holds`; Web: Screen Wake Lock API über package:web, bei
    `visibilitychange` neu angefordert; sonst Stub). `AiService._complete` hält ihn um die Anfrage
    (finally). Test: `ai_slow_response_test`.
88. PDFs im Web: services/pdf_blob_store.dart (`PdfBlobStore(IdbFactory)`, eigene IndexedDB
    `lernen_pdfs`, Store `pdfs`, put/get/delete; `filePath` = `idb:<materialId>`, `pathFor`/
    `isBlobPath`/`idOf`). material_file_store_web.dart speichert dort (Fallback Base64, wenn
    IndexedDB nicht geht); Import jetzt `dart.library.js_interop`. `PdfBlobMigration.run` (main.dart
    vor `ModuleRepository.load`, über `MaterialFileStore.migrateLegacy`; IO/Stub: 0) zieht
    `fileBytesBase64` um (`FieldValue.delete`). Tests: `pdf_blob_store_test` (idb memory) und
    `pdf_blob_store_browser_test` (`@TestOn('browser')`, `flutter test --platform chrome`).
89. html-Fragetyp im Web: ui/daily/html_question_frame.dart (Export Stub/Web je
    `dart.library.js_interop`, `htmlQuestionFrameSupported`). Web: `HtmlQuestionFrame` =
    `HtmlElementView.fromTagName('iframe')`, `sandbox="allow-scripts"` (ohne same-origin),
    `srcdoc` = `withHtmlQuestionBridge(wrapHtmlQuestionPage(html), token)`; die Brücke
    (services/html_question_bridge.dart) stellt `window.FlutterAnswer.postMessage` bereit →
    `parent.postMessage({lernenHtmlAnswer: token, message})`; die App nimmt nur Nachrichten aus
    genau diesem iframe (`e.source`) mit passendem Token (`htmlQuestionBridgeMessage`).
    `QuestionAnswerView`: `_useHtmlFrame`, `_handleHtmlAnswer(String)`. Test:
    `html_question_bridge_test`; im Browser von Hand per Playwright geprüft.
90. Release-Pipeline: android-apk.yml/windows-app.yml bauen auf jedem Push, der Schritt
    „Aktuellen Stand als Release veröffentlichen“ läuft nur bei `github.ref ==
    refs/heads/$APP_BRANCH` (env `APP_BRANCH`); `concurrency` je Workflow+Ref, ohne Abbruch
    laufender Läufe.
91. KI-Client: services/openrouter_errors.dart (`transientCodes` 408/429/502/503/504 – 500 bewusst
    nicht; `codeOf` auch für `error` in 200-Antworten; `retryAfter` max. 30 s; `message` je Code
    deutsch, `detailOf` = error.message gekürzt). `AiService._complete`: `sendOnce` + Schleife mit
    `AiService.retryDelays` (3 s, 8 s; auch bei ClientException), Fehler →
    `AiServiceException(message, rawResponse: body)`. test/flutter_test_config.dart setzt
    `retryDelays = []` für alle Tests. Test: `ai_retry_test`.
92. Eigener Android-Schlüssel (vorbereitet): build.gradle.kts legt `release`-signingConfig an,
    wenn `ANDROID_KEYSTORE_PATH` gesetzt ist (sonst debug). android-apk.yml: Secret
    `ANDROID_KEYSTORE_BASE64` → Datei, `LERNEN_SIGNER` release/debug → `--dart-define` und
    `signer` in version.json. `appSigner` (String.fromEnvironment), `UpdateInfo.signer`/
    `needsReinstall` (`compare(localSigner:)`, fehlend = debug); `applyUpdate` zeigt bei
    Wechsel auf Android `showReinstallDialog` (`update-reinstall`, `update-reinstall-download`).
    Tests: `update_checker_service_test`, `update_reinstall_test`.
93. Lint `unawaited_futures` an (analysis_options.yaml); bewusst nicht abgewartete Futures stehen
    in `unawaited(...)` (Lade-Dialoge in material_opener/update_actions, `_finish` in der
    Probeklausur). Stille Fehler in Sync (Basisstand), Auto-Sync und PDF-Speicher-Löschen jetzt mit
    `debugPrint`.
94. Doku aufgeteilt: README nur noch Überblick (Installieren, Erste Schritte, Kurzliste, Links);
    alte README-Teile verlustfrei nach docs/FUNKTIONEN.md (Was die App macht, Bewusst nicht,
    Architektur, Design), docs/EINRICHTUNG.md (Setup 1–5, Ausführen, APK, Web-App,
    Signierschlüssel, Backup, Updates, Tests) und CHANGELOG.md (Abschnitte 5a … 6f, neueste oben).
    AI_CONTEXT Abschnitt 7 kurz, die Punkte 1–94 hier. Verweise in Code/Workflows angepasst.
95. Prompts ausgelagert: die 50 privaten `static const _…Prompt/_…Rule/_…Spec`-Konstanten aus
    `AiService` sind Top-Level-`const` in `part`-Dateien `lib/services/ai_prompts/` (material,
    import, check, tasks, visual; `part of '../ai_service.dart'`), Inhalt unverändert (per Skript
    verglichen). Neue feste Prompts dort anlegen; Prompts mit Parametern bleiben Methoden in
    AiService. ai_service.dart: 5.227 → 3.626 Zeilen.
96. Sichere Sync-Codes (AUDIT H10): services/sync_codes.dart (`SyncCodes.generate` 4×4 aus 31
    Zeichen ohne Verwechsler, Random.secure; `minLength` 16; `isStrong`). firestore.rules und
    `firestoreRulesText`: `code.size() >= 16`. Settings: `SyncCodeHint` (ui/settings/
    sync_code_hint.dart; `sync-code-generate`, `sync-code-weak`, `sync-code-move`),
    `_moveToStrongCode` (Upload unter neuem Code, Dialog `sync-code-moved` mit Kopieren; bei
    Fehlschlag bleibt der alte), `_acceptsNewCode` blockt Hochladen/Abgleichen mit neuen kurzen
    Codes (der gespeicherte bleibt nutzbar). Test: `sync_codes_test`.
97. Spiele + Boss-Kampf: ui/games/games_screen.dart (`GamesScreen`, Kacheln `game-boss`,
    `game-sprint`; Einstieg im Fortschritts-Tab statt direkt Sprint, Text „Spiele (Pause)“).
    services/boss_battle.dart (`BossBattle`: `maxHp` = Kartenzahl, `hearts` 5, `retryGap` 3 –
    falsche Karte wird 3 Plätze später wieder eingereiht, `answer(correct:)` → `BossHit`,
    `skip`, `combo`/`bestCombo`, `toReview`; `pickCards`: rot → gelb → grün, ohne `neu`, max. 10,
    min. 3). ui/games/boss_battle_screen.dart (`BossBattleScreen`, Keys `boss-module`, `boss-start`,
    `boss-hp`, `boss-hp-text`, `boss-result`, `boss-restart`; Antworten über `CardReviewMixin`,
    Lernaufgaben/Rechen-Schalter wie Sprint). `AppSettings.bossesDefeated` (Sync: max).
    Tests: `boss_battle_test`, `boss_battle_screen_test`.
98. Fehlerjagd: models/error_hunt.dart (`ErrorHuntStatement.listFrom` tolerant: statements/
    aussagen/items, true/isTrue/wahr/correct auch als Text, card/cardId/id nur aus knownIds).
    `AiService.generateErrorHunt(cards, count:)` mit `_errorHuntSystemPrompt` (ai_prompts/check.dart,
    temperature 0.5, leer → AiServiceException). ui/games/error_hunt_screen.dart (`ErrorHuntScreen`,
    `aiFactory`, `pickCards` = Fehlertagebuch zuerst, dann `BossBattle.pickCards`, max. 12, min. 3;
    Anzahl Aussagen `(Karten×2).clamp(6, 12)`; Keys `hunt-module`, `hunt-start`, `hunt-statement`,
    `hunt-true`, `hunt-false`, `hunt-feedback`, `hunt-next`, `hunt-result`, `hunt-practice`,
    `hunt-restart`, `hunt-error`). Zählt NICHT für FSRS; „Diese Karten üben“ →
    `PracticeScreen.cards`. Kachel `game-hunt` in GamesScreen. Tests: `error_hunt_test`,
    `error_hunt_screen_test`.
99. Echte 3D-Ansicht: assets/three/ (three.js r147 als klassische Skripte: three.min.js,
    OrbitControls.js, CSS2DRenderer.js, LICENSE.txt; in pubspec als Asset). services/scene3d_html.dart:
    `Scene3DHtml.build(scene, title, palette, libs, resolveColor)` → eigenständige Seite (Farben
    vorher per `diagramColor` zu Hex, Szene als JSON mit `<`→\u003c, Titel HTML-maskiert; JS bildet
    Scene3DObject.number/vector/pointsAt/colorAt/textAt nach, z oben, Raster-Kopien, Schatten,
    OrbitControls, `spin` = halbe Drehung je Durchlauf, `window.lernen3dReady`). `plainMath`
    wandelt $…$ in Text (√, Brüche, Hoch-/Tiefzahlen, griechisch, Operatoren mit Abstand, \%).
    ui/visual/scene3d_open.dart (`Scene3DOpener.open`, Bibliotheken per rootBundle, gecacht;
    `showsInApp` Web/Android/iOS → Seite mit `htmlPageView`, sonst `openHtmlExternally` = Datei in
    systemTemp/lernen-3d + launchUrl). scene3d_page/html_page_io.dart (WebView) bzw. _web.dart
    (iframe srcdoc, sandbox allow-scripts). Knopf `scene3d-open-3d` in `VisualScene3DView`
    (neuer Parameter `title`, im Lektionsschritt = Schritttitel). Tests: `scene3d_html_test`,
    `visual_scene3d_view_test`; im Browser per Playwright (WebGL/SwiftShader) geprüft.
100. Claude-Postfach: services/claude_inbox.dart (`InboxDelivery` id/title/payload/subject/note/
    createdAt, `taskCount` über `AiService.parseImportedTasks`; `InboxBackend` + `FirestoreInboxBackend`
    `inbox/{code}/items`; `ClaudeInbox.fetch` neueste zuerst, `remove`, `testBackend`, `isAvailable`).
    firestore.rules + `firestoreRulesText`: `inbox/{code}/items/{item}` get/list/create/delete bei
    `code.size() >= 16`. `AppSettings.inboxCode` (copyWith '' = entfernen; Sync per Konto und Sync-Code (seit 146),
    Pull lässt ihn stehen). ui/inbox/claude_inbox_screen.dart (`ClaudeInboxScreen`, Keys
    `inbox-item-i`, `inbox-take-i`, `inbox-discard-i`, `inbox-empty`, `inbox-refresh`, Fach-Dialog
    `inbox-module`/`inbox-module-ok`, `guessModule` = gleich/enthalten/≥6 gleiche Anfangsbuchstaben;
    öffnet `TaskImportScreen(initialJson:)`, löscht die Lieferung nur, wenn dort gespeichert wurde),
    ui/inbox/claude_inbox_settings.dart (`inbox-generate`, `inbox-code`, `inbox-copy`, `inbox-open`,
    `inbox-renew`; in den Einstellungen vor Cloud-Sync, nur mit Firebase). RootShell zeigt beim Start
    `inbox-snackbar`. Für Sitzungen: Skill .claude/skills/postfach/SKILL.md, tool/postfach.py
    (send/list/delete über Firestore-REST, Code nur auf der Kommandozeile), tool/postfach_check_test.dart
    (`POSTFACH_FILE` prüfen, `POSTFACH_PROMPT` Formatregeln schreiben). Test: `claude_inbox_test`.
101. Tests mit „in N Tagen“ rechnen in Kalendertagen (`DateTime(y, m, d + N, 12)`) statt
    `DateTime.now().add(Duration(days: N))` – kurz nach Mitternacht vor einer Zeitumstellung fehlte
    sonst ein Tag (task_folder_ui_test, lab_screens_test). Die App selbst rechnet richtig
    (`TaskFolderService.daysUntilExam` über UTC-Mitternachten).
102. Einführung: ui/guide/app_guide.dart (`GuideChapter`/`GuideItem` mit title, text, where;
    `appGuideChapters` – 12 Kapitel, bei neuen Funktionen mitpflegen, Wege = Beschriftungen in der App),
    ui/guide/app_guide_screen.dart (`AppGuideScreen`: PageView, Seite 0 Übersicht mit
    `guide-chapter-i`, Kapitel je Seite; `guide-prev`, `guide-next` (Los geht’s/Weiter/Fertig),
    `guide-toc`, `guide-position`). Einstieg nur über Einstellungen (Abschnitt „Einführung“ ganz oben,
    Knopf „Einführung in die App öffnen“), nie automatisch. Tests: `app_guide_test`,
    `settings_screen_sync_test`, `widget_test`.
103. Aufgaben visuell lösen: models/visual_task_type.dart (`VisualTaskType` id/title/description/cardIds,
    `fromMap(knownIds:, fallbackId:)` nimmt auch name/typ/cards/examples; `VisualTaskCatalog` je Fach mit
    cardCount/updatedAt; `VisualTaskLevel` easy/medium/hard mit label + meaning),
    repositories/visual_task_type_repository.dart (Store `visual_task_types`, nur lokal, beim Löschen des
    Fachs mit weg). `AiService.findTaskTypes` (Prompt `_taskTypesSystemPrompt`, erfundene Karten-IDs
    fallen weg) und `AiService.visualTaskTopic` (Wunsch „AUFGABE STELLEN UND VISUELL LÖSEN“ an
    `generateVisualLessons`: intro = neue Aufgabenstellung, steps = Lösungsweg, exercise = weitere
    Aufgabe). `_visualToolsSpec` Punkt 5 „FARBIG MARKIEREN“ (`\textcolor`, gleiche Größe = gleiche
    Farbe). ui/visual/visual_task_types_screen.dart (`VisualTaskTypesScreen`, `aiFactory`, `itemsFor`
    echte Aufgaben vor Karteikarten/Auswahl, max. 120; Keys `task-types-find`, `task-type-i`,
    `task-type-custom`, `task-custom-field`/`-ok`, `task-types-stale`, `task-types-empty`,
    `task-progress`, `task-error`; Sheet `task-level` (`task-level-easy|medium|hard`), `task-style`,
    `task-start`; Lektion mit source „Aufgabentyp: … · Stufe“). Fach-Einstieg `module-visual-tasks`.
    `VisualLesson.chatContext(focus:)`; Lektion: Knopf `visual-deepen` → `VisualChatScreen` mit
    `VisualChat.context` (gespeichert/synchronisiert, geht als „Worauf sich das Gespräch bezieht“ an
    `visualChat`); ohne Verlauf zeigt der Chat dann die Karte `visual-chat-context` und
    `VisualChatScreen.taskSuggestions` (`visual-chat-task-suggest-i`, füllen das Eingabefeld).
    Test: `visual_task_types_test`.
104. Live ändern: `VisualLiveEditBar` in ui/visual/visual_lesson_screen.dart unter jedem Schritt und dem
    Ergebnis (Keys `visual-live`, `visual-live-input`, `visual-live-send`, `visual-live-chip-i` aus
    `VisualLiveEditBar.suggestions` – Aufteilen-Vorschläge nur bei Schritten, `visual-live-busy`,
    `visual-live-error`); `_liveRevise` → `AiService.reviseVisualLesson(stepIndex:)`, dessen Antwort bei
    Schritten jetzt auch `{"steps": [2–5]}` sein darf; `VisualLesson.revisedWith` ersetzt den einen Schritt
    durch bis zu `VisualLesson.maxSplitSteps` (5) Schritte (beim Ergebnis nicht). Gemeinsames
    `_applyRevision` (speichern, Snackbar mit `visual-revise-undo`, Sprung zum ersten neuen Schritt) auch für
    „Darstellung ändern“. Tests in `visual_learn_test` („Aufteilen …“, „Live ändern …“).
105. Lernen vor dem Lösen: `VisualChat.learn` (gespeichert als `learn: true`), `VisualLesson.learnContext()`
    (nur Aufgabe/intro + Thema, kein Lösungsweg), `AiService.visualChat(learn:)` hängt `_visualLearnMode`
    an (LERNMODUS: von Grund auf erklären, Lösung/Lösungsweg/Zwischenergebnisse nicht verraten, keine
    Aufgaben stellen). Lektion: Karte `visual-learn-card` mit Knopf `visual-learn` unter dem intro und
    AppBar-Aktion `visual-learn-action`; `_learn` öffnet bzw. setzt den Chat `learn-<lessonId>` fort;
    Rückgabe true → Seite 0 + Snackbar. Chat im Lernmodus: `_emptyForLearn` („Erst verstehen, dann
    lösen“), `VisualChatScreen.learnSuggestions` (`visual-chat-learn-suggest-i`, fragen direkt), Leiste
    `visual-chat-solve` (pop(true)), kein `visual-chat-new`. Tests in `visual_task_types_test`.
106. Der Reihe nach: models/study_sequence.dart (`StudySequenceSource` kind unit/material + id + title,
    `key` = "unit:<id>"/"material:<id>"; `StudySequenceProgress` moduleId/key/status (Karten-ID →
    solved/skipped/failed)/nextId/updatedAt, `id` = "moduleId|key"), services/study_sequence.dart
    (`ordered`: Quelle filtern über unitId bzw. sourceMaterialId, sortiert nach Materialreihenfolge, Seite,
    createdAt; `round` = offene ab nextId, sonst offene von vorn; `record` setzt Stand und nextId = nächste
    offene dahinter; `restartAt` = davor erledigt (Gelöstes bleibt solved), ab dort offen; `setUnderstood`),
    repositories/study_sequence_repository.dart (Store `study_sequences`; synchronisiert als
    `studySequences`, Abgleich: neueres updatedAt gewinnt; beim Fach-Löschen weg).
    ui/practice/study_sequence_screen.dart (`StudySequenceScreen`, `openStudySequence`,
    `studySequenceSources`, `StudySequenceSourceList` oben im Üben-Picker; Keys `sequence-summary`,
    `sequence-continue`, `sequence-restart` (+ `sequence-restart-field`/`-ok`), `sequence-item-i` mit Sheet
    `sequence-item-start`/`sequence-item-toggle`, `sequence-position`, `sequence-understood`,
    `sequence-overview`, `sequence-round-summary`, `sequence-next-round`, `sequence-to-overview`,
    `sequence-source-i`). Einstiege: `material-tasks-<id>` in `_MaterialRow`, `unit-sequence-<id>` an
    `_MaterialGroupLabel`, `viewer-sequence` im MaterialViewer. Antworten über `CardReviewMixin.recordReview`
    (die Seite geht sofort weiter). Tests: `study_sequence_test`, `study_sequence_screen_test`.
107. Rechenweg „Selbst rechnen“: `StepTaskView` `_Mode.write` (Segment `step-mode-write`; Zeilen
    `step-line-i` mit `step-line-add`/`step-line-remove-i`, Tasten `step-line-key-<z>` in die zuletzt
    benutzte Zeile, Ergebnis `step-write-result` – leer = rechte Seite der letzten Zeile; `step-write-submit`
    prüft erst dann: `StepChecker.check` aufs Ergebnis, `_matchLine` ordnet Zeilen Schritten zu
    (`step-line-ok-i`, `step-write-matches`); `step-write-reveal`, `step-write-guided`; `step-write-ai` →
    `PaperCheckScreen(typedLines:)` → `AiService.reviewTypedSolution` (gleicher `_paperReviewSystemPrompt`,
    Fragen-Modell, startet sofort; `paper-retry`). Keine Live-Fehler mehr in `MathInputField` (nur Vorschau,
    wenn lesbar); Verdikte werden beim Weitertippen gelöscht (Schritt- und Ergebnisfeld). Aufgabenbild:
    `InteractiveTaskDraft.taskBox`/`solutionBoxes` (`boxOf`, aus "taskBox"/"solutionBoxes"/"solutionBox"),
    Prompt bei Dokument-Seiten mit Bildern, `PdfQuestionImportService.taskImage` (zuschneiden ≥ 15 %×5 %,
    Lösung per `CoverEdit` abdecken) im `InteractiveTaskScanService`; Fragen-Import-Prompt: Musterlösung nie
    in imageBox, sonst imageCovers. `StepTaskView.onImageEdited` (`step-image-edit`/`step-image-remove`, von
    `QuestionAnswerView` durchgereicht). Steps-Prompt: Rechenschritte bevorzugt als "fields". Tests:
    `step_task_view_test`, `step_write_review_test`, `pdf_question_import_service_test`.
108. Selbst rechnen – Zeile prüfen: `step-line-check-i` → `_checkLine` (erst `_matchLine` gegen die Felder der
    Musterlösung, sonst `AiService.checkTypedStep` mit `_typedStepSystemPrompt`, Antwort als `PaperLine`
    status/comment/fix, Fehler zählen in `_writeWrong`); Ergebnis `step-line-result-i` (`_lineCheckBox`),
    Korrektur hinter `step-line-fix-i`; Prüfungen hängen am Controller (`_lineChecks`, `_lineBusy`,
    `_lineShowFix`) und fallen beim Ändern weg. `_plainMath` (− · × ⇒) vor dem Nachrechnen.
    `StepTaskView.aiFactory` als Test-Hook. Tasten: services/math_keys.dart `MathKeys.forTask(task, text:)`
    (Grundtasten, Funktionen aus „y(x)“, Variablen/Konstanten, je nach Inhalt Ableitung, Integral, ∂, lim/→/∞,
    Σ, sin/cos/tan (Wortgrenzen), e^, ln/log, ≤ ≥ ≠, ±, |, Δ, π, _, griechische Buchstaben; ohne Doppelte).
    Tests: `math_keys_test`, `step_task_view_test`, `step_write_review_test`.
109. Rechenblatt + Schritt besprechen: ui/tasks/hand_math.dart (`HandMathParser` → `HandText`/`HandGroup`/
    `HandFrac`/`HandSup`/`HandSub`/`HandSqrt`, Brüche über die Nachbarn von „/“, Klammern um Zähler/Nenner/
    Exponent fallen weg, `{…}`-Gruppen, `_multi` (<= ≤, => ⇒ …), griechische Namen; `HandMath` rendert mit
    Font-Familie `Handwriting` = assets/fonts/PatrickHand-Regular.ttf (OFL), fehlende Zeichen aus KaTeX_Math
    (griechisch kursiv) bzw. KaTeX_Main (Pfeile, ∂, ′, großes Griechisch); `HandwrittenSheet` (`hand-sheet`,
    `hand-line-i`, `hand-mark-i` rote Icons, Ergebnis doppelt unterstrichen, `hand-sheet-expand` →
    `showHandwrittenSheet` zoombar)). `StepTaskView`: LayoutBuilder, ab `sideSheetWidth` 860 Blatt rechts
    neben der Aufgabe, sonst über den Zeilen; `_sheetData` (Ergebnisfeld als letzte Zeile „⇒ y(x) = …“).
    ui/tasks/step_line_chat.dart `StepLineChat` (Vorschläge `before`/`afterError`/`afterOk`, Keys
    `step-chat-suggest-i`, `step-chat-input`, `step-chat-send`, `step-chat-msg-i`, `step-chat-error`) über
    `step-line-chat-i`, Verlauf je Zeile in `_lineChats`; `AiService.discussStep` (`_discussStepSystemPrompt`,
    Antwort als Text, kennt Prüfergebnis oder „noch NICHT geprüft“). Tests: `hand_math_test`,
    `step_task_view_test`, `step_write_review_test`.
110. Durchsicht November 2026 (PROJEKTBERICHT.md). `AiService._complete`: `max_tokens` aus
    `AiService.outputLimitOf` (in main.dart an `ModelCatalogRepository.byId(...)?.requestMaxTokens` gebunden;
    `AiModelInfo.maxOutputTokens` aus `top_provider.max_completion_tokens`, `requestMaxTokens` = min(Limit,
    `requestCap` 32000, Kontext/2), null unter 1024); bei 400/404/422 einmal ohne Limit. Katalog gilt als
    veraltet, solange kein Modell ein Limit kennt. `finish_reason` length/max_tokens → `AiService.onTruncated`
    (`TruncatedAiNotice.show`, Snackbar `ai-truncated-notice`, höchstens alle 20 s). `judgeFreeTextAnswer`
    → `({correct, reason})`, Prompt verlangt erst "reason", dann "correct" (Zahl+Einheit, mehrteilige Fragen,
    Aufforderungen in der Antwort zählen nicht); `checkFreeTextAnswer` bleibt als bool-Hülle.
    scene3d: `Scene3DShape.cylinder` (from/to/r, `r2` = Radius am Ende; Aliase welle/achse/bolzen/rohr/cone/
    kegel, `radius`, `d`/`diameter`, at+axis+height), `Scene3DPainter._cylinder` (28 Segmente, schattiert,
    Rückseiten entfallen bei deckenden Körpern), three.js `CylinderGeometry`; `_fitZoom` bzw. `fit` rücken
    lang gestreckte Szenen näher (`CubeProjection.zoom`, höchstens 2,2, Würfel-Szenen = 1). Fach-Seite:
    `_MaterialRow` zweizeilig (Name bis 2 Zeilen, `material-tasks-<id>` + „Behandelt“ darunter, Löschen als
    `material-delete-<id>` im Menü, das jetzt immer da ist), Modus-Karten per IntrinsicHeight gleich hoch.
    `StepTaskView._checkValue`: Zahlenfelder akzeptieren angehängte Einheiten (`_unitTail`). Lektion löschen
    entfernt `learn-<id>`. `MathKeys`: „Δ“ aus dem Originaltext. Tests: `visual_scene3d_cylinder_test`
    (Fixture test/fixtures/achse_scene.dart), `ai_model_info_test`, `ai_service_check_freetext_test`,
    `module_detail_phone_layout_test` (412 px), `step_task_view_test`, `math_keys_test`.
111. Fach-Seite in Gruppen: `_GroupHeader` (`module-group-learn`/`-understand`/`-material`), Reihenfolge
    Üben (`module-practice`) · Probeklausur · Markierte Fragen | Vorbereiten/Nachbereiten · Visuell lernen
    (jetzt `_SoftRow`, Key `module-visual-learn` bleibt) · Aufgaben visuell lösen · Fragen stellen | Fragen aus
    PDF importieren, dann die bisherigen Abschnitte; kurze Untertitel. „Der Reihe nach“:
    `StudySequenceOrder` document/difficulty in `StudySequenceProgress.order` (gespeichert als `order`, nur
    wenn ≠ document), `StudySequence.ordered(order:)` sortiert stabil nach `StageGate.levelOf`;
    `sequence-order` (`sequence-order-document|difficulty`), `_setOrder` behält den Stand und setzt nextId
    zurück; Stufe steht bei „Leicht → Schwer“ in der Zeile. 3D: `AppSettings.scene3dModelId` (null = wie
    Fragen-Modell; `clearScene3dModel`; synchronisiert wie `helpModelId`), Einstellungen `model-scene3d`
    (+ `-reset`), `VisualLiveEditBar.onScene3d` → Chip `visual-live-3d` → `_make3d`: mit eigenem Modell erst
    Dialog `scene3d-confirm` (Kostenschätzung aus dem Katalog: Lektion/3,2 + 4500 Eingabe-, 5000
    Ausgabe-Tokens; `scene3d-confirm-ok` / `scene3d-confirm-default`), dann `_liveRevise(..., model:)` mit
    `scene3dRequest`. `AiService._complete`: bei 400/422 (und 404 mit Limit) einmal `encode(bare: true)` ohne
    `temperature` und `max_tokens`. Tests: `visual_learn_test` („3D-Modell erzeugen …“),
    `calc_tasks_schedule_test`, `ai_service_check_freetext_test`, `study_sequence_test`,
    `study_sequence_screen_test`.
112. KI-Kosten: `AiUsage` (`lib/models/ai_usage.dart`, `fromResponse` liest `usage.prompt_tokens`/
    `completion_tokens`/`cost`; `withEstimate` aus Katalogpreisen, `estimated`), `AiService.onUsage` (in
    `_complete` nach dem Dekodieren, `_reportUsage`, darf nie werfen), `AiUsageRepository` (Stores `ai_usage` =
    letzte `keepEntries` 200 Anfragen, `ai_usage_totals` = Summe je Tag|Modell; `record` über eine Warteschlange,
    `settled`, `today`/`thisMonth`/`sum`/`byModel`/`averageFor`/`clear`; nicht synchronisiert), in `main.dart`
    verdrahtet (`modelInfo: catalog.byId`). UI: `AiUsageTile` (`ai-usage-tile`, `ai-usage-summary`) in den
    Einstellungen, `AiUsageScreen` (`ai-usage-today|month|total`, `ai-usage-model-<id>`, `ai-usage-entry-<i>`,
    `ai-usage-reset`/`-ok`); `formatUsd`. 3D-Rückfrage nennt `averageFor(own)`, danach Snackbar `scene3d-cost`.
    Zwei Stufen: `VisualShow.idea`/`ideaKind`/`isPending` (gespeichert als `idea`/`kind`, nur solange offen),
    `VisualLesson.look`, `pendingScenes`, `stepAt`, `withScene`; `AiService.generateVisualLessons(staged:,
    drawScenes:, onSceneProgress:)` hängt `_visualStagedRule` an, `drawPendingScenes` (erste Szene allein, dann
    `parallel` 3, findet Schritte über den Bauplan wieder), `drawVisualScene` (`_visualSceneSystemPrompt`,
    Überblick ohne fertige Szenen, „Vorlage“ = letzte fertige Szene derselben Art bis 12000 Zeichen).
    `VisualLessonScreen._drawPending` (beim Öffnen; nimmt vorher den gespeicherten Stand über
    `VisualLessonRepository.byId`, speichert jede Szene), `_pendingScene` (`visual-scene-pending`,
    `visual-scene-draw`); `_drawingLessons` (statisch) + `_reloadWhileWatching`: ein zweiter Bildschirm
    derselben Lektion fragt nichts an, sondern übernimmt die Stände des ersten. Aufrufer: einzelne Lektion `drawScenes: false`, mehrere/„Alle vorbereiten“ `true`.
    `AppSettings.stagedLessons` (Standard an, synchronisiert), Schalter `staged-lessons`. Bausteine:
    `Scene3DBlocks` (`lib/models/visual_scene3d_blocks.dart`: `isBlock`, `expand`, `fmt`, `heightColor`) –
    `surface` (expr in x, y; `x`/`y`/`z`-Bereich, `n` ≤ 24, `points`, `tangent`, `gradient`, `curve`) und
    `shaft` (`segments` d/l, `axis`, `from`, `supports`, `forces`, `marks`); `VisualScene3D.blocks`,
    `Scene3DObject.fromBlock` (nicht gespeichert – `toMap` schreibt den Baustein) und `solid` (deckende Fläche,
    auch in `scene3d_html.dart`); Welle ohne `box`: Raum = Bauteil, ohne Rahmen/Achsen. Textgröße in 3D ist in
    Pixeln. Prompt: Bausteine in `_visualToolsSpec`. Handy: `Wrap` statt `Row` in `flashcard_list_screen`
    (`card-actions-<id>`), `_shortBody`, `claude_inbox_screen`, `card_flag_sheet`; `_nav` mit `Expanded`;
    Rechenweg-Zeile `minLines 1`/`maxLines 3` mit `TextInputType.text`. Tests: `ai_usage_repository_test`,
    `visual_staged_test`, `visual_scene3d_blocks_test`, `visual_lesson_phone_layout_test`,
    `flashcard_list_phone_layout_test`, `calc_tasks_schedule_test`. Vorgehen für den Handy-Lauf (nicht im
    Repo): alle `physicalSize` in den Tests vorübergehend auf 412 px, Roboto über `flutter_test_config`
    laden (mit der Test-Schrift Ahem melden sich viele Schein-Überläufe), Tests mit `devicePixelRatio = 3`
    ausnehmen.
113. Update aus der App: `downloadUpdateFile` lädt in `<name>.part`, prüft `received == contentLength`
    (sonst `HttpException`), `magic` und optional `validate`, benennt erst dann um und löscht bei jedem
    Fehler die Zwischendatei. `isCompleteApk` (ZIP-Abschluss „PK\x05\x06“ + Kommentarlänge genau am
    Dateiende, liest nur die letzten 64 KB) ersetzt bei der Wiederverwendung der geladenen APK
    (`Lernen-<Build>.apk` im Cache) die Prüfung nur auf den „PK“-Anfang – eine abgeschnittene Datei wurde
    vorher bei jedem Versuch erneut an den Installer gegeben („Problem mit der App-Datei“). Anlass: Build
    159 ließ sich auf dem Gerät nicht als Update installieren, die APK im Release war aber in Ordnung
    (vollständig, versionCode 159, Zertifikat = `android/app/debug.keystore`). Tests:
    `update_installer_test` („abgebrochener Download …“, „vollständige APK …“).
114. Bezahlte Antworten behalten: `VisualAskSheet.onKeep` + Knopf `visual-answer-keep` („Als Schritt
    behalten“) → `VisualLesson.withStepAfter(after, step, functions:)` fügt die Antwort (Titel = Frage, Text,
    `show` + `transform`, neue Funktionen) hinter dem gefragten Schritt ein (Ergebnis/Übung: ans Ende), über
    `_applyRevision` gespeichert und rückgängig zu machen. Visueller Chat: `VisualChat.toLessons(newId:, now:)`
    baut ohne KI Lektion(en) – je Antwort ein Schritt; Antworten mit anderer Variable/anderem Bereich kommen
    in eine eigene Lektion („… (Teil 2)“), gleich benannte Funktionen mit anderem Term werden umbenannt
    (`f_2`) samt Bezügen in `car`/`plot`/`tangent`/`area`. `VisualChatScreen._saveAsLesson`: Dialog
    `visual-chat-save` mit `visual-chat-save-direct` (kostenlos) und `visual-chat-save-ai` (wie bisher
    `_toLesson`). 3D-Standard: `Scene3dModel.auto` (`lib/services/scene3d_model.dart`, `candidates` =
    `google/gemini-3.8-flash`, `-3.7-flash`, `-3.6-flash`, `deepseek/deepseek-v4-pro`, `-0813`): erstes Modell,
    das der Katalog kennt; Fragen-Modell bleibt, wenn es kostenlos oder teurer ist oder nichts bekannt ist.
    `scene3dAutoModelOf(context)`; genutzt in `_make3d` (ohne eigene Wahl und als „Standard-Modell“ der
    Rückfrage), in `drawPendingScenes(spatial:)` für Baupläne mit `kind: scene3d`
    (`generateVisualLessons(spatialAi:)`, Lernpfad, mehrere Lektionen) und in der Anzeige der Einstellungen.
    Grundlage der Rangfolge: Vergleiche für 3D/CAD-Erzeugung (P3D-Bench, CAD-Blogs, Stand 11/2026) – ein
    Gemini-Flash-Modell lag bei kleinem Budget vorn; Kimi K3 kostet etwa das Vierfache. Nicht gegen echte
    Modelle getestet. Tests: `scene3d_model_test`, `visual_staged_test` („räumliche Szenen zeichnet das
    3D-Modell …“), `visual_chat_test`, `visual_learn_test` („Rückfrage behalten …“). Design-Vorschlag
    (nicht eingebaut): Artifact „Lernen – Design-Vorschlag“ – Start mit „Weiter lernen“, Fach mit drei
    Reitern, Lektion mit einer KI-Leiste.
115. Design-Vorschlag eingebaut. Start: `ContinueLearning.pick` (`lib/services/continue_learning.dart`) wählt
    das Ziel – jüngste `StudySequenceProgress` mit offenen Aufgaben (`StudySequenceRepository.all()`), sonst
    Üben im Fach mit der nächsten Klausur; `loadContinueTarget` + `ContinueLearningCard`
    (`lib/ui/widgets/continue_learning_card.dart`, Keys `continue-title/-detail/-go/-other`); `HomeScreen`
    (`home-continue`, Schnellzugriffe `home-daily` → Tab Daily Quiz über `onOpenDailyQuiz`, `home-weakness`
    → `WeaknessScreen`). Fach: `enum ModuleTab { learn, understand, material }`,
    `ModuleDetailScreen(initialTab:)`, Reiter `module-tabs`/`module-tab-<name>`, Liste `module-list-<tab>`,
    zuletzt gewählter Reiter je Fach in `_lastTab` (nur im Speicher); Lernen-Reiter mit `_PracticeHero`
    (`module-practice`, `-sequence`, `-mixed`, `-continue`), `module-sequence-sheet`, Lernstand
    `module-progress`; `_GroupHeader` entfällt. Lektion: `VisualAiBar` + `enum VisualAiMode { ask, change,
    learn }` in `visual_lesson_screen.dart` ersetzt `VisualLiveEditBar`, die Knöpfe je Schritt und
    `_learnCard`; Keys `visual-ai`, `visual-ai-mode-<name>`, `visual-ai-collapse`, `visual-ai-chips`
    (bewusst `SingleChildScrollView` + `Row`, kein träges `ListView`), Fragen `visual-ask-input`/`visual-ask`/
    `visual-deepen`, Ändern `visual-live-input`/`-send`/`-chip-<i>`/`visual-live-3d`/`visual-revise`, Erst
    verstehen `visual-learn-input`/`-send`/`visual-learn`; Art und eingeklappt in `VisualAiBar.mode`/
    `.collapsed` (static, Tests setzen sie in `setUp` zurück). `VisualAskSheet(initialQuestion:)` sendet eine
    mitgegebene Frage sofort. Oben `visual-step-count`, `visual-progress`. Tests: `continue_learning_test`,
    `module_detail_phone_layout_test`, `condense_entry_test` (`initialTab: ModuleTab.material`),
    `visual_learn_test`, `visual_task_types_test`, `visual_lesson_phone_layout_test`.
116. Modell-Tests: `ModelTestScreen(role:)` (`lib/ui/settings/model_test_screen.dart`), geöffnet über „Test“
    in `_ModelSelectorTile` (Keys `model-test-<rolle>`; Rollen `question`, `help`, `vision`, `crosscheck`,
    `scene3d`, gemeinsame Logik in `lib/ui/settings/model_roles.dart`: `modelForRole`, `setModelForRole`,
    `modelRoleLabel`). `ModelTestKind` (`lib/models/model_test_result.dart`): `questions`, `lesson`
    (Rolle question), `explain`, `vision`, `crosscheck`, `scene3d`. `ModelTestRunner.run`
    (`lib/services/model_test_runner.dart`) ruft die echten Methoden (`generateConceptsAndFlashcards` ohne
    Chunking, `generateVisualLessons(maxLessons: 1, staged: Einstellung)`, `explainAnswer`,
    `transcribePdfPages`, `crosscheckConceptsAndFlashcards`, `drawVisualScene` mit Ein-Schritt-Lektion und
    `kind: 3d`), misst Dauer und sammelt Verbrauch über das neue `AiService.usageListener` (je Instanz,
    zusätzlich zu `onUsage`; ohne gemeldete Kosten Schätzung aus dem Listenpreis). Fehler werden zum Ergebnis
    (`ModelTestResult.error`). Eingabe `ModelTestInput` (höchstens 12.000 Zeichen, `key` = Hash für „gleiche
    Eingabe“): PDF hochladen (`pickFileHook` für Tests), Seite aus Material (PDF-Bytes über
    `MaterialFileStore.load`, sonst `extractedText`), eigener Text; Seitenwahl, „Alle Seiten“ bis 6 Seiten;
    Vision bekommt die Seite(n) als PDF (`PdfService.extractPages`). Gegenprüfen nimmt die jüngsten
    „Fragen erstellen“-Ergebnisse mit gleichem `inputKey`, sonst erzeugt das Fragen-Modell sie zuerst.
    Ablage `ModelTestRepository` (Store `model_tests`, lokal, nicht im Sync): `all(kind:)` löscht
    Abgelaufenes (`ModelTestResult.keepFor` = 30 Min., `pinned` = dauerhaft), `setPinned`, `delete`,
    `clear`. Ergebnis-Karte: Kennzahlen `model-test-stats-<id>`, `model-test-pin-/-delete-/-use-<id>`,
    Lektion über `ModelTestLessonPreview`. `QuestionParsing.answerPreview` neu. Nicht gegen echte Modelle
    getestet. Tests: `model_test_runner_test`, `model_test_screen_test`,
    `settings_screen_theme_skin_test` („Neben jeder Modellauswahl …“).
117. 3D-Hilfen für günstige Modelle. Einstellungen `AppSettings.clarifyScene3d` (bool, Standard true),
    `scene3dBlocks` und `scene3dRepair` ('auto' | 'on' | 'off', Standard 'auto', unbekannt → 'auto';
    synchronisiert über `syncedSettingsOf`/`mergeAiSettings`). `Scene3dModel.isBudget(info)`
    (`budgetOutputPrice` = 5 $/Mio. Ausgabe-Tokens oder kostenlos; ohne Katalog-Eintrag false) und
    `Scene3dModel.helps(mode, info)`. Oberfläche `_Scene3dHelpSection` in `settings_screen.dart` (Keys
    `scene3d-help`, `scene3d-clarify` – in eigenem `Material`, sonst beanstandet Flutter den ListTile im
    farbigen Kasten –, `scene3d-blocks-<mode>`, `scene3d-repair-<mode>`). Vorab-Klärung:
    `AiService.clarifyScene3d(wish:, context:, previousPlan:, answer:)` mit `_scene3dClarifySystemPrompt`
    (Antwort `summary`, `points`, `plan`, `question`, `better2d`, `reason2d`); Fenster `showScene3dPlanSheet`
    (`lib/ui/visual/scene3d_plan_sheet.dart`, Keys `scene-plan`, `scene-plan-point-<i>`, `scene-plan-question`,
    `scene-plan-answer`, `scene-plan-refine`, `scene-plan-ok`, `scene-plan-skip`, `scene-plan-2d-hint`,
    `scene-plan-2d`; Ergebnis `Scene3dPlanChoice` build/skip/flat). `_make3d(stepIndex, wish:)` in
    `visual_lesson_screen.dart` nutzt das Hilfe-Modell (`effectiveHelpModelId`), hängt den Plan als „Bauplan –
    genau so umsetzen:“ an `scene3dRequest`; „2D“ geht als flache Zeichnung an `_liveRevise`. Die KI-Leiste gibt
    den Text des Eingabefelds als Wunsch mit (`onScene3d(String wish)`). Mechanik-Bausteine: `type: body`
    (`Scene3DBlocks._body`, Arten car/block/ball/roller/beam, `size`, `slope`, `cut`, `forces` mit `at`
    (Name, Zahl, Anteile) und `dir`/`angle`/`len`, Balken `supports`/`loads`/`moments`, `measures`; Auto
    zusätzlich `lifted`) mit `bodyKindOf`, `carGeometry`, `beamGeometry`, `isBody`, `sizesItself` (Raum
    richtet sich nach dem Körper; ein angegebener Raum wächst nur). Prompt: `_visualMechBlocksSpec` wird über
    `AiService._withMechBlocks` in `_complete` hinter `_visualMechBlocksAnchor` eingefügt – nur wenn
    `AiService.mechBlocksFor(model)` (main.dart: Einstellung + Katalog) oder `ai.mechBlocks` (Instanz, für den
    Modell-Test) es sagt. Prüfung: `Scene3DCheck.issues(scene, max:)` (`lib/services/scene3d_check.dart`),
    Nachbessern `Scene3DRepair.run(ai:, scene:, wish:, maxRounds: 2)` mit `AiService.repairScene3d`
    (`_scene3dRepairSystemPrompt`), übernimmt nur weniger Auffälligkeiten. Lektion: `_build3d` → Hinweis
    `scene3d-notice` (`-text`, `-first`, `-repair`, `-original`, `-model`, `-close`, `-busy`), `_repair3d`,
    `_restore3d`, `_retry3dWithOtherModel`. Modell-Test: Filter `model-test-opt-clarify/-blocks/-repair`,
    `ModelTestRunner.run(plan:, mechBlocks:, repairRounds:)`, Ergebnis mit `issues`, `issuesBefore`,
    `repairs`, `original` (Anzeige `model-test-scene-check-<id>`). Tests: `scene3d_help_test`,
    `scene3d_help_ui_test`, `model_test_screen_test` („3D mit Hilfen …“); `visual_learn_test` schaltet die
    Klärung in seinen Einstellungen ab.
118. Ausprobieren: `Scene3DLive` (`lib/services/scene3d_live.dart`) rechnet ohne KI an einem Körper-Baustein –
    `blockOf`, `kindOf` (car, block, beam; Balken nur mit genau zwei Lagern, ohne Einspannung, Streckenlast
    oder Moment), `initial`, `apply(scene, Scene3DLiveState)` → `Scene3DLiveResult(scene, status, warn)`.
    Auto: `wheelLoads(wheels, at)` verteilt die Last auf die aufliegenden Räder wie auf gleiche Federn
    (ebene Verteilung, Gleichgewicht der Kräfte und Momente); müsste ein Rad ziehen, wird es entlastet;
    drei Räder sind eindeutig, sonst kippt das Auto (null). Neigung versetzt den Lastpunkt um
    `cgz · tan(Neigung)`. Klotz: Normalkraft `cos`, Hangabtrieb `sin`, haftet bis `μ · cos`, sonst rutscht er
    (Beschleunigung `g(sin − μ cos)`). Balken: Lagerkräfte aus Momentengleichgewicht, auch mehrere Kräfte.
    Zahl und Einheit aus der Beschriftung (`quantityIn`, z.B. „F_G = 12 kN“), sonst Prozent. Ansicht
    `Scene3DLiveView` (`lib/ui/visual/scene3d_live_view.dart`) ersetzt `VisualScene3DView` in Lektion,
    Rückfrage-Antwort, `VisualShowView` und Modell-Test; ohne Baustein bzw. ausgeschaltet genau die alte
    Ansicht (Keys `scene3d-live`, `-toggle`, `-reset`, `-wheel-<fl|fr|rl|rr>`, `-cg`, `-slope`, `-mu`,
    `-force`, `-status`). Tests: `scene3d_live_test`.
119. Mathe im Rechenweg. services/math_input.dart: `MathExpression.parse(…, calculus: true, callables:)` liest
    zusätzlich `MathIntegral` (∫ f dx, ∫_a^b, `\int`, ∫ dx/x; Grenzen per `_Lexer._bounds`), `MathDifferential`
    (dx/du = „d“ + Buchstabe im selben Wort, `_Parser._differentialAt`), `MathDerivative` (d/dx, auch aus
    `\frac{d}{dx}`), `MathBoundsEval` ([F]_a^b), `MathApply` (u(1) für Definitionen); ohne `calculus` bleibt ∫
    ungültig. Auswerten über `evaluateIn(values, MathScope(definitions, differentialVariable, anchor,
    constantNames))` – `_Evaluator`: Gauß-Legendre 5 Punkte, 48/96 Teile mit Genauigkeitsprobe (sonst NaN),
    zentrale Differenzen; unbestimmtes Integral nur mit `anchor` (∫ vom Anker bis zum Wert). services/
    line_chain.dart `LineChain.check(List<ChainLine(text, side:)>, names:, constants:)` → `ChainVerdict`
    (`ok`/`wrong`/`definition`/`unknown`): Aussagen getrennt an ⇒ ; „, “ „und“, Seiten an = ≈; Definitionen
    `u = …`/`F(x) = …`; Bezeichnungen links (A, F(x), y') ohne Vergleich; Haupt- und Nebenrechnungs-Kette
    getrennt; Vergleich an 10 Stützstellen, mit unbestimmtem Integral oder Konstante über Ableitungen (Anker =
    Stützstelle); zwei Seiten ohne Kalkül = Gleichung → Differenz der Seiten proportional zur vorigen =
    äquivalent, sonst keine Aussage; „falsch“ nur bei Fortsetzung mit =, gleicher Bezeichnung, Kalkül, ≥3
    Seiten oder reinen Zahlen. StepTaskView: `_sideLines` (Key `step-line-add-side`, eingerückt, `_mainNumber`),
    `_checkLine` erst `_matchLine`, dann `_chainVerdicts`, dann KI (Nebenrechnungen als „Nebenrechnung: …“),
    Abgeben setzt Fehler-Boxen und `step-line-chain-ok-i`, Zusammenfassung `step-write-chain`;
    `HandwrittenSheet(sideLines:)`. Stift: `_inputToggle` (`step-input-type`/`step-input-ink`),
    ui/tasks/ink_sheet.dart `InkSheetController` (Striche in px, Zelle (row, side) aus der Strichmitte,
    `marginStart` 0,64, `rowHeight` 72, Versionen je Zelle, Rückgängig, Radieren, `penOnly` schaltet beim
    ersten Stift von selbst ein), `InkSheet` (Listener + `EagerGestureRecognizer(supportedDevices:)`, Keys
    `ink-sheet`, `ink-pen`, `ink-eraser`, `ink-undo`, `ink-clear`, `ink-pen-only`, `ink-check-sheet`; Marken
    ✓/✗ je Zelle), `renderInkPng`/`renderInkSheetPng`. Nach `StepTaskView.inkPause` (1,2 s) bzw. beim Ansetzen
    in einer anderen Zelle → `AiService.readInkLine` (Vision-Modell, `_inkLineSystemPrompt`: wörtlich, nichts
    korrigieren, JSON text/unsure/note) → Zeile in `_lines` an der Stelle der Zelle (`_inkLine`), veraltete
    Antworten per Version verworfen, `_inkUnsure` als helperText; Fehler/ohne Key `step-ink-error`.
    `PaperCheckScreen(initialImages:)` prüft das ganze Blatt sofort. Tests: `line_chain_test`, `step_ink_test`,
    `step_task_view_test`, `step_write_review_test`.
120. Vorrechnen. models/worked_solution.dart (`WorkDetail` coarse/normal/fine, `WorkStep` title/say/from/op/work/to/
    rule/calc, `WorkRule`, `WorkCalc` keys/input/expr/result/note, `WorkedSolution.fromAi`), Store
    `DatabaseService.workedSolutions` (nur lokal, kein Sync) + `WorkedSolutionRepository` (forModule, forCard, save,
    delete; Provider in main.dart). `AiService.solveWorked` (`_workedSystemPrompt`: Markierungen \add/\del/\focus,
    Tastennamen), `refineWorkedStep` (ein Schritt → 2–8 Teilschritte, letzter endet mit demselben "to"),
    `discussWorkedStep` (`_workedDiscussSystemPrompt`, Herleitung/Warum). ui/visual/worked_board.dart:
    `WorkMarkup.toTex` (farbig: \textcolor, rot mit \cancel; schlicht), `WorkMarkup.split` (erstes =/⇔/≈ außerhalb
    von Klammern), `WorkPlayback` (Takte je Schritt: 0 Ansatz + Umformung, 1 markiert, 2 neue Zeile; `board`,
    `at`, `startOf`), `WorkBoard` mit eigenem Layout `_AlignedRows` (Table geht nicht: Math.tex liefert keine
    Eigenbreite), Keys `work-board`, `board-<zeile>-<spalte>`. ui/visual/calculator_sim.dart: `CalcKeys`
    (Tastenfeld vereinfacht nach fx-991DE X, `normalize`), `CalcDisplay.after(keys, n)`, `CalcOutcome.of` (rechnet
    `expr` nach, `mismatch`), `CalculatorSim` (Keys `calc-sim`, `calc-display`, `calc-result`, `calc-key-<id>`,
    `calc-seq-i`, `calc-play`, `calc-step`, `calc-restart`). ui/visual/worked_solution_screen.dart
    `WorkedSolutionScreen(moduleId, problem, reference, image, cardId, solution)`: Start (`worked-problem`,
    `worked-detail-<name>`, `worked-calculator`, `worked-start`, `worked-saved-i`), Abspielen (`worked-next`,
    `worked-prev`, `worked-auto`, `worked-jump`, `worked-rule-i`, `worked-answer`, Pfeiltasten/Leertaste),
    `worked-ask`/`worked-derive` → `_StepChat`, `worked-refine`; ab 980 px Rechner rechts, sonst darunter
    (`worked-calc-toggle`). Einstiege: VisualLearnScreen `visual-worked-open`; StepTaskView `step-worked`
    (vor dem Lösen `_watched` → zählt als aufgedeckt) und `step-worked-finished`; zur Karte gespeicherte Lösung
    wird wieder geöffnet. Tests: `worked_solution_test`.
121. Taschenrechner rechnet wirklich. services/pocket_calculator.dart `PocketCalculator`: `press(id)` mit SHIFT/ALPHA,
    Token-Liste mit Cursor, Vorlagen `fracOpen/fracMid/fracClose`, `powOpen/powClose`, `sqrtOpen/sqrtClose` (Zahl vor
    FRAC wird Zähler, DOWN/UP zwischen Zähler und Nenner, DEL löst Vorlagen auf), `functionTokens` (sin( … d/dx(,
    mit „)“ geschlossen, offene Klammern schließt „=“). `toInput` → MathExpression (Grad: sin((pi/180)*(…)),
    asin → (180/pi)*asin, Ans/Fakultät als Zahl, ∫(f,a,b) und d/dx(f,a) vorab numerisch über den Rechenweg-Modus).
    Nach einem Ergebnis: Rechenzeichen rechnen mit Ans weiter, sonst neue Rechnung. SOLVE (`SHIFT CALC`: Newton,
    sonst Vorzeichenwechsel + Bisektion), CALC fragt x ab (`askingX`), M+/M−, ENG, S⇔D, SHIFT MENU = Grad/Bogenmaß.
    Anzeige `inputLatex` (Lücken \square, Cursor \vert), `resultLatex` (`exactLatex`: ganz, Kettenbruch-Bruch,
    a√k/b, aπ/b; sonst `formatDecimal`), `resultInput` zum Übernehmen. ui/visual/calculator_sim.dart neu gestaltet
    (Gehäuse, Solarzelle, LCD mit S/A/M/D-R, runde Wippe, `_Pressable`, gezeichnete Aufdrucke für a/b, √□, x□, x²,
    x⁻¹, ×10ˣ, S⇔D, sin⁻¹ …), `CalculatorSim(calc:, onUseResult:)`: vorführen und selbst tippen, PC-Tastatur
    (`CalcKeys.fromKeyboard`), Keys `calc-use`, `calc-error`, `calc-note`, `calc-input`. StepTaskView
    `_calculatorPanel` (`step-calc`, `step-calc-toggle`, Zustand `_StepTaskViewState.calculatorOpen`) in „Selbst
    rechnen“ (breit: unter dem Rechenblatt) und „Nur Ergebnis“; `_useCalcResult` → Zeile bzw. Ergebnisfeld. Prompt
    `_workedSystemPrompt` mit Komma/∫/d/dx/SOLVE-Tastenfolgen. Tests: `pocket_calculator_test`, `calculator_sim_test`.
122. Vorrechnen aus vorhandenen Aufgaben: `WorkedSolutionScreen` Knopf `worked-pick` → `_TaskPicker` (Karten aus
    `FlashcardRepository.loadModuleCards`, Rechenwege zuerst, `worked-pick-search`, `worked-pick-only-steps`,
    `worked-pick-i`, `worked-pick-empty`), übernimmt Text, Bild (`imageOf`), Musterlösung (`referenceFor`: Rückseite +
    Schritte) und `cardId` (Chip `worked-picked`, abwählbar); schon vorgerechnet → `forCard` öffnet direkt.
    `_load(openExisting: false)` beim „Neu vorrechnen“. Test: `worked_solution_test`.
123. „Der Reihe nach“ mit Vorrechnen und Taschenrechner: `StudySequenceScreen._question` Kopfzeile `sequence-worked`
    (→ `WorkedSolutionScreen` mit `referenceFor`/`imageOf`/`cardId`; danach `_watched` + Hinweis `sequence-watched`,
    `_answered` verbucht dann `Grade.again`/falsch → Status „noch nicht geschafft“, kommt in der nächsten Runde
    wieder) und `sequence-calc` (Zustand `calculatorOpen` für die Sitzung): ab 900 px Rechner rechts
    (`sequence-calc-panel`), sonst `DraggableScrollableSheet` über der Aufgabe mit `sequence-calc-close`;
    `onUseResult` kopiert in die Zwischenablage (SnackBar). Test: `study_sequence_screen_test`.
124. Vorrechnen für alles: `WorkKind` (math, focus, text, table) in `WorkStep` (`content`, `marks` = `WorkMark`
    text/role gegeben|gesucht|hinweis, `table` = `WorkTable` columns/rows/fresh), `WorkedSolution.general` (Rezept)
    und `copyWith(cardId:)`. worked_board.dart: `WorkPlayback.blocks(step, phase)` → `MathBlock`/`FocusBlock`/
    `TextBlock`/`TableBlock` (Tabelle ersetzt sich an derselben Stelle; Phase -1 = sokratisch: nur die
    Ausgangszeile ohne Umformung), `board()` = nur Rechenzeilen; Layout `_GridRows` (Spalten, Ausrichtung,
    Zeilen-/Zell-Hintergründe, Gitter, `maxCellWidth`); `LatexChunks.split` (antippbare Teile: Zeichen einzeln,
    Bausteine samt Hochzahl/Index/Strich, \frac, \sqrt, \left…\right, Funktion+Klammer). AiService:
    `solveWorked(general:)` (MODUS: ALLGEMEIN, kein Rechner), Prompt mit Schritt-Arten (focus immer zuerst),
    `checkWorkedIdea` (`_workedIdeaSystemPrompt`, richtig/teilweise/falsch + feedback/hint). WorkedSolutionScreen:
    `general`, `startSocratic`, `taskTypesLoader` (erkannte Aufgabentypen als `worked-type-i`), `worked-kind-concrete`/
    `-general`, `worked-socratic`, `worked-mode-watch`/`-socratic`, `_askStep` → `worked-ask-panel` (`worked-chunk-i`,
    `worked-chunk-all`, `worked-idea`, `worked-idea-check`, `worked-idea-skip`, `worked-idea-result`),
    `worked-praise`, `worked-socratic-summary` + `worked-practice-unknown`, `worked-save-card` (Flashcard front/back,
    Lösung bekommt `cardId`; Rezept-Karte öffnet sokratisch), PopScope gibt `selfSolved` zurück.
    ui/visual/task_help.dart `QuestionWithHelp` (Keys `help-worked`, `help-calc`, `help-calc-panel`,
    `help-calc-close`, `help-watched`; vorgerechnet → `Grade.again`, außer selfSolved; Rechenweg-Karten ohne
    eigene Knöpfe) in DailyQuizScreen, PracticeScreen, StudySequenceScreen (dort Kopfzeile `sequence-position` +
    `sequence-understood`). ModuleDetailScreen Reiter Lernen: `module-worked`. Tests: `worked_socratic_test`,
    `study_sequence_screen_test`, `worked_solution_test`.
125. Simulation erweitern: `AiService.extendScene3d(scene, wish, context)` (`_scene3dExtendSystemPrompt` in
    ai_prompts/visual.dart mit `_visualToolsSpec`: erweitern statt neu bauen, keys/captions, bei Körper-Baustein
    zusätzlich "timeline") → (scene, timeline, say, note). `Scene3DLive.timelineOf(block, base)` (Einträge at, lifted,
    cg, slope, mu, forceAt, caption; fehlende Werte vom Schritt davor) und `stateAt(timeline, p)` (Zahlen gleiten,
    Räder/Text wechseln am Schritt). `Scene3DLiveView(extendAi:, onSceneChanged:, extendContext:)`: Ablauf-Leiste
    `scene3d-timeline` (`-play`, `-slider`, `-caption`; 50-ms-Takt über `scene.seconds`, Kräfte je Moment über
    `Scene3DLive.apply`), Erweitern `scene3d-extend` (`-input`, `-go`, `-suggest-i`, `-say`, `-error`, `-undo`;
    Ablauf an den ersten Körper-Baustein gehängt, Verlauf fürs Rückgängig). VisualLessonScreen speichert über
    `withScene(isResult ? -1 : _page)` + `_applyRevision`. Tests: `scene3d_extend_test`.
126. Sokratisch flexibel: `checkWorkedIdea` liefert zusätzlich `partial` (covers „teil“) und `line` (Tafelzeile nach dem
    Vorschlag der Person); Prompt: andere Wege/Reihenfolgen/Teilschritte sind „richtig“, „teilweise“ nur bei zu vagen
    Vorschlägen. WorkedSolutionScreen: `_ownLines` (eigene Teilschritte, `_askBlocks` grün je Seite über `_green`,
    `_askChunks` aus der letzten eigenen Zeile, gehen als boardSoFar mit), grüne Rückmeldung „Richtig – und wie geht es
    weiter?“, aufgedeckt erst bei covers „ganz“. `LatexChunks`: Buchstabe + Klammer (f(x)) ist ein Teil. Zurück im
    Fragefeld als `IconButton.outlined`. Test: `worked_socratic_test`.
127. Tastenkürzel vs. Textfeld: `isEditingText()` (lib/ui/widgets/text_focus.dart: Primärfokus in einem
    `EditableText`). WorkedSolutionScreen: statt `CallbackShortcuts` ein `Focus(focusNode: _keysFocus, onKeyEvent:
    _onKey)` – Pfeile/Leertaste nur ohne Modifikator und nicht beim Schreiben (`KeyEventResult.ignored` lässt sie zum
    Feld durch); `Listener.onPointerUp` holt den Tastenfokus zurück, Ideenfeld `onTapOutside` → unfocus.
    GanttTaskView `_onKey`: Balken verschieben/löschen nicht beim Schreiben. Regel für neue Kürzel: immer
    `isEditingText()` prüfen. Test: `worked_socratic_test`.
128. Lernzeit-Sperre (Android): `LearnCreditRules`/`LearnCredit`/`LearnAllowance` (lib/models/learn_credit.dart;
    Lerntag `dayKey` ab `dayStartHour`, Thema gelernt bei `correctInRow` fehlerfreien Antworten in Folge – `isClean`:
    geprüft richtig ohne „Schwer“, selbst bewertet ≠ „Nochmal“ –, jedes Thema einmal, `mergedWith` vereint Geräte).
    `LearnCreditRepository` (settings `learn_credit` synct als `learnCredit` – sync_service/sync_merge/
    sync_merge_apply; Regeln `learn_credit_rules` synct als `learnCreditRules`, `LearnCreditRules.newer`/`mergeRulesIn`:
    zuletzt geänderte (`updatedAt`) gewinnen; `topicOf`: Konzept → Aufgabentyp aus `VisualTaskCatalog` →
    Einheit). Verbucht in `CardReviewMixin._creditAnswer` (alle Lernwege über `recordReview`), Daily Quiz fertig in
    `_creditDailyDone`. `ScreenGuard` (lib/services/screen_guard.dart, Kanal `lernen/screen_guard`) schiebt Regeln +
    Guthaben ans Handy: nach jeder Antwort, nach AutoSync (main.dart), beim Start/Fortsetzen (RootShell
    `AppLifecycleListener`). Kotlin `ScreenGuard.kt`: Prefs, `ScreenGuardService` (Vordergrunddienst specialUse, 1-s-Takt
    über `UsageEvents`, Overlay `TYPE_APPLICATION_OVERLAY`), `ScreenGuardBootReceiver`; MainActivity-Kanal (status,
    configure, Einstellungen öffnen, installedApps, usedMinutes); Manifest: PACKAGE_USAGE_STATS, SYSTEM_ALERT_WINDOW,
    FOREGROUND_SERVICE_SPECIAL_USE, `<queries>` Launcher. UI `ScreenGuardScreen` (Einstellungen → Lernzeit-Sperre).
    Tests: `learn_credit_test`, `learn_credit_repository_test`, `screen_guard_screen_test`.
129. Lernzeit-Sperre festlegen: `LearnCreditRules.lockedUntil` (synct mit), `isLocked`, `guard(next, now)` – solange
    festgelegt nur strenger (enabled bleibt, Apps nur dazu, Minuten nur weniger, Serie nur länger, Themen für
    unbegrenzt: 0 ist das Strengste, Daily-Pflicht und `dayStartHour` bleiben, Festlegung nur länger).
    Durchgesetzt in `LearnCreditRepository.saveRulesIn` (liefert die geltenden Regeln; damit auch `mergeRulesIn`)
    und `LearnCreditRules.newer` (Sync-Merge). ScreenGuardScreen: `_lock` (Bestätigung, 7 Tage,
    `lockDuration`), Schalter/Stepper (`canUp`/`canDown`), Chips und `_AppPicker.fixed` gesperrt, Hinweis
    `guard-locked`, „Wieder für eine Woche festlegen“ (`guard-relock`), `formatLockDate`. Tests: `learn_credit_test`
    (Festlegung), `learn_credit_repository_test`, `screen_guard_screen_test`.
130. Lernzeit-Sperre am PC: `LearnCreditRules.pcSites`/`pcExceptions`/`pcGames`/`weeklyGameMinutes`/
    `gameMinutesPerTopic` (guard: Listen nur dazu, Ausnahmen nur weg, Minuten nur weniger). `LearnCredit.used`
    (Gerät → `d:<Tag>`/`g:<Woche>` → Sekunden, Merge je Gerät Maximum, `withUsage` mit Aufräumen nach 21 Tagen,
    `usedSeconds(exceptDevice:)`), `weekKey`/`weekOfDay`/`topicsInWeek`, `GameAllowance`. Repository: `deviceIdIn`
    (lokal `learn_credit_device`), `recordUsageIn`, Notifier `localChanges` (AutoSync `_markDirty`) und
    `usageChanges` (`_markUsageDirty`, 5 min). Android: `ScreenGuard.push` bucht die Handy-Minuten und schickt
    `otherUsedMinutes` (Kotlin zählt sie mit). Windows: `WindowsGuard` (lib/services/windows_guard.dart, Kanal
    `lernen/windows_guard`): 1-s-Takt, `classifyPcWindow` (Webseiten nur in `pcBrowsers` am Titel, Spiele nur
    außerhalb, `.exe` = Programmname), Warnungen per `notify`, Sperre: `minimize` + `bringToFront` + `block`
    (`PcBlockLayer` im MaterialApp-builder), Spiele beim 3. Wiederöffnen `close`, minütlich speichern, alle 5 min
    `pullCloud` (AutoSync.checkCloud). C++ (windows/runner/flutter_window.cpp): Kanal-Methoden foreground/windows/
    minimize/close/bringToFront/hideSelf/setKeepRunning (WM_CLOSE blendet aus, Infobereich-Symbol, Autostart HKCU Run
    `--minimized`)/notify (Sprechblase); main.cpp: eine Instanz (Mutex), `--minimized` startet unsichtbar. UI:
    ScreenGuardScreen `_pcSection`/`_ListEditor`/`_pickWindow`, `formatHours`. Tests: `windows_guard_test`,
    `pc_block_layer_test`, `learn_credit_test`, `learn_credit_repository_test`, `screen_guard_screen_test`.
131. Vorlesung mit Aufgabe: `LectureWalk` (lib/models/lecture_walk.dart: `topics` (`LectureTopic.tidy`), `tasks` je
    Thema (`LectureTask` mit `LectureTaskStep` = WorkStep + `page` + `formulas`, Seiten nie fallend), `page`/`maxPage`,
    `revealedCount` (Schritte bis zur erreichten Seite), `withPage`/`withRevealedFormulas` (Formelsammlung ohne
    Doppelte), `attempts` (`LectureAttempt`: solved, feedback, explain, step)); `LectureWalkRepository` (Store
    `lecture_walks`, nur lokal). KI (lib/services/ai_prompts/lecture.dart, Extension `LectureWalkAi`): `lectureTopics`,
    `lectureTopicTask` (nutzt `_workedSystemPrompt` + page/formulas/problem), `askLectureWalk` (über
    `discussWorkedStep`), `checkLectureAttempt`. UI lib/ui/lecture/: `LectureBoardState` (serialisierbar) +
    `LectureBoardView` (WorkBoard, neue Schritte Takt für Takt, neue Formeln, Formelsammlung mit Fragen, Chat),
    `LectureWalkScreen` (SfPdfViewer bzw. Seitentext, `_onPage` → „Okay, lass uns mit unserer Aufgabe
    weitermachen“, neues Thema → `_ensureTask`, `_SelfSolveScreen` → `_showHook` springt zur Haken-Seite, Vorrechnen
    über WorkedSolutionScreen, „Visuell erklären“ über `openVisualForCard` mit Hilfskarte). Eigenes Tafel-Fenster:
    `LectureBoardWindow` (lib/services/lecture_board_window_io.dart: HttpServer auf 127.0.0.1 + WebSocket mit
    Zufallsschlüssel, zweiter App-Start `--lecture-board=Port:Schlüssel`; main.dart startet dann nur
    `LectureBoardApp`; main.cpp: kein Einzel-Instanz-Schutz, Titel „Lernen - Tafel“). Einstieg: PDF-Viewer
    (`viewer-lecture-walk`) und Material-Menü (`material-lecture-walk-…`). Tests: `lecture_walk_test` (Modell und UI).
132. Vorlesung mit Aufgabe umgebaut: `LectureConcept` (title, goal, `pages` auch verteilt, `pagesLabel`, `tidy`) statt
    Seitenblöcken; `LectureWalk.version` 2 (alte Stände werden neu vorbereitet), `current` (Konzept an der Tafel),
    `conceptsOn`, `prepared`, `withPage` wechselt zum Konzept, bei dem es weitergeht; `LectureTaskStep.snap` (Seite auf
    die des Konzepts), `LectureTask.toWorked`/`withRefined`. KI: `lectureConcepts` (ganze Vorlesung, Konzept = ganze
    Aufgabe lösen können) und `lectureConceptTask` (vollständige Aufgabe, keine aus der Vorlesung, mit "calc").
    `_prepare` bereitet beim Öffnen alles der Reihe nach vor (Lesen geht schon). WorkedSolutionScreen: `embedded`
    (kein Scaffold/PopScope, kein Speichern), `revealLimit` (ValueListenable: `_maxT`, `_onReveal` schreibt neue Schritte
    automatisch an, Platzhalter `worked-waiting`), `header`, `onRefined`. `LectureBoardView`: Konzept-Chips
    (`lecture-concept-i`), eingebettetes Vorrechnen (Key `worked-<Konzept>-<Fokus>`), Formelsammlung unten
    (`lecture-formulas`). Tafel-Fenster: bekommt KI-Einstellungen (`settings`-Nachricht, `_BoardSettings`), meldet
    `select`/`refined` zurück. Tests: `lecture_walk_test` (Modell und UI).
    Große Fenster: WorkedSolutionScreen `_buildPlayer` – Tafelhöhe = verfügbare Höhe − 560 (− 640, wenn der
    Taschenrechner darunter steht), mind. 380/260, höchstens 1000; Tafelschrift = Breite/50 (22–40). WorkBoard `_k`:
    Gesucht/Gegeben, Texte und Tabellen wachsen mit `fontSize`.
133. Entsperr-Blöcke: `UnlockBlock`/`UnlockTask`/`UnlockPractice` (lib/models/unlock_block.dart; `untouched`, `solved`,
    `withTask`, Übungseinheit mit `retry` und `finished`); Store `unlock_blocks`, Sync-Sammlung `unlockBlocks`
    (syncDataVersion 9, per Fach, AutoSync beobachtet, Fach löschen räumt auf). Zeitkonto: `LearnCredit.bonus`
    (Kennung → Tag/Minuten, je Kennung einmal, Union beim Merge), `withBonus`, `bonusOn`; `LearnAllowance` zählt sie
    zur Tageszeit; Regeln `blockMinutes` (30) und `practiceMinutes` (5), festgelegt nur weniger.
    `UnlockBlockRepository.reward` (Übung +practiceMinutes, gelöst +Rest bis blockMinutes). KI
    (ai_prompts/unlock.dart, Extension `UnlockBlockAi`): `planUnlockBlocks` (Fehler beim Üben → nicht gelernte
    Konzepte → neuer Stoff, `keep`), `checkUnlockAttempt`, `planUnlockPractice` (intro, exercises, retry).
    `UnlockBlockService` (markDirty mit Verzögerung: MaterialRepository.save 30 s, Fehler in `_creditAnswer` 3 min;
    `refresh` nur mit eingeschalteter Sperre oder `force`, höchstens alle 20 min je Fach, max 3 offene;
    `aiFactory` aus main.dart). UI lib/ui/unlock/unlock_blocks_screen.dart (`UnlockBlocksScreen`,
    `UnlockBlockScreen`: Prüfen, „Lösung ansehen“ = Hilfe, Übungseinheit über WorkedSolutionScreen
    `startSocratic` + neuem `onFinished`); Einstiege ScreenGuardScreen (`guard-unlock-blocks`) und PcBlockLayer
    (`pc-block-unlock`). Tests: `unlock_blocks_test`.
134. Stift-Blatt (lib/ui/tasks/ink_sheet.dart): `InkStroke.widths` (Stärke je Punkt aus `pressure` bzw. Tempo),
    `_LiveStroke` (laufender Strich, leicht geglättet) mit eigenem `_LivePainter(repaint:)`, Blatt und fertige Striche
    in `_SheetPainter` hinter `RepaintBoundary` (neu nur bei `revision`/Markierungen); `paintInk` (Catmull-Rom,
    Abschnitte mit wechselnder Stärke), `smoothInkPath` (auch fürs Bild an die KI). Blatt-Koordinaten fest
    (`InkSheetController.fixWidth`/`lastWidth`), Anzeige skaliert (`maxScale`); `showInkSheetFullscreen` (großes
    Blatt, 2,4×). Zeilen `max(12, rowsUsed + 6)`; Knöpfe `ink-expand`, `ink-read-now` (immer da – sonst springt
    das Blatt). StepTaskView: `inkPause` 10 s (Rückfall), gelesen wird beim Ansetzen in einer anderen Zelle
    (`_inkStrokeStart`) oder per `_readInkNow`; `_expandInk` mit `_inkRefresh` (setState-Override) für Live-Markierungen
    im Vollbild; Seitenblatt `(Breite·0,5).clamp(340, 760)`. Test: `step_ink_test`.
135. Entsperr-Blöcke lösen wie jede Aufgabe: `buildUnlockCard` (lib/services/unlock_task_card.dart) macht aus einer
    `UnlockTask` über `AiService.buildInteractiveTasks` (Musterlösung + „Ergebnis:“ als Abgleich, `allowEmpty`) eine
    Flashcard – Rechnen als `steps` (Stift-Blatt, Taschenrechner, Vorrechnen), sonst gantt/sketch/phase/…, „question“
    bzw. nichts Brauchbares als Freitext (KI bewertet). Gespeichert in `UnlockTask.card` (`withCard`, toMap/fromMap);
    `UnlockBlockService.prepareCards` gleich nach dem Anlegen in `refresh`. `UnlockBlockScreen._solve`: Karte bei
    Bedarf bauen (`unlock-solve-$i`, „Wird vorbereitet …“), dann `QuestionWithHelp` als eigene Seite (Test-Hook
    `solveHook`); `LearnCredit.isClean` und nicht `helped` → gelöst, sonst „Richtig – aber mit Hilfe“ (helped) bzw.
    „Noch nicht richtig.“. Textfeld (`unlock-answer-$i`/`unlock-check-$i`, KI-Prüfung) nur noch als Ausweg
    (`_plainAnswer`), wenn das Aufbereiten scheitert. Tests: `unlock_blocks_test` (Karte zur Aufgabe, Block lösen als
    Rechenweg).
136. Ideen aus LearnHarness (nur Ideen, kein Code – AGPL): Antwort-Signale `AnswerSignals`
    (lib/services/answer_signals.dart: `AnswerConfidence` guessed/unsure/sure, `dontKnow`, `hintLevel`, `variant`;
    `AnswerSignals.gradeFor` = EINE Bewertungsregel: dontKnow/falsch → again, Tipp ≥ 4 → again, Tipp 2–3 oder
    „geraten“ → höchstens hard; `isConfidentMiss`), `typedef AnswerCallback` (onComplete mit `signals`) durch
    QuestionAnswerView → QuestionWithHelp → alle Lernmodi → `CardReviewMixin.recordReview(signals:)` →
    `ReviewService.evaluate(signals:)` (`wasWrong` = Grade again). `HintLadder` (5 Stufen, `instructions`, `costOf`);
    `AiService.generateHint(level:, attempt:)`; QuestionAnswerView: `_manualHints` (je Klick eine Stufe,
    `hint-ladder-button`, `hint-cost`), Leiter-Hilfestellungen zählen als Stufe 2/3. Sicherheit per `ChoiceChip`
    (`confidence-*`, `AppSettings.askConfidence`), „Weiß ich nicht“ (`question-give-up`), `signal-note`.
    `QuizOption.why` (Denkfehler je falscher Option; parseOptions/canonicalize lesen why/misconception/denkfehler;
    Kartenbearbeitung behält es), Anzeige `option-why`; `_noGiveawayRule` um „falsche Optionen mit System“ und
    Asymmetrie-Verbot erweitert, Crosscheck prüft Erkennbarkeit ohne Fachwissen. Antwort-Protokoll
    `ReviewLogRepository` (Store `review_log`, nur Gerät, max. 20000, Löschkaskade) mit `ReviewLogEntry`
    (FSRS-Stand davor) und `ReviewLogAnalysis.calibration`/`confidentMissCards` → `_CalibrationCard` im Fortschritt,
    Fehlvorstellungen oben im Fehlertagebuch. Wiederholungsrunde in neuer Form: `RetryVariantService`
    (`AiService.generateRetryVariant`, `copyWithContent` → gleiche ID/Lernstand, nichts gespeichert), Daily Quiz
    `_prepareVariant`/`_variants`/`_shownPlain`, `QuestionAnswerView.isVariant`. Einstufung: `Flashcard.placedOut`
    (durch alle Rekonstruktionen, `copyWithPlacedOut`, `copyWithStageReopened` hebt auf), StageGate.activeLevel
    überspringt placedOut, MasteryService: kein Grün, nicht in der Aufschlüsselung; `PlacementService`
    (candidates/placeOutBelow), `PlacementScreen` (`module-placement`, falsche Antworten nicht verbucht).
    Prüffrage je Lektionsschritt: `StepCheck`/`StepCheckOption`, `VisualStep.check`, Prompt-Regel „check“,
    `StepCheckCard` (`step-check-*`, „Schritt anders erklären“ → `_ask`). Voraussetzungen:
    `Concept.prerequisiteIds` (+copyWith, Export übersetzt IDs), `AiService.assignPrerequisites`/`parsePrerequisites`,
    `PrerequisiteGate` (blockiert neue Karten, Kreise ignoriert, nur lernbare Karten), `DailySchedulerService`
    `concepts:` (buildPlan/buildExtraBatch/_eligible), `ConceptRepository.loadAll`, UI „Voraussetzungen per KI
    bestimmen“/`_editPrerequisites`, `AppSettings.respectPrerequisites`. Web-Recherche:
    `_complete(webSearch:, sourcesOut:)` (OpenRouter-Plugin „web“, max 3), `WebSource.fromAnnotations`,
    `AiService.explainWithWebResearch`, Knopf `web-research` nach „Einfacher erklären“
    (`AppSettings.webResearchEnabled`). Prompt-Caching: `AiService.buildMessages` markiert System-Prompts ab
    `cacheMinChars` bei anthropic/ und google/gemini mit `cache_control`. Laut denken: `ThinkAloudService`
    (pick: fällig → wackelig → neu, Fächer abwechselnd; `ThinkVerdict`/`ThinkError`),
    `AiService.assessThinking` (Prompt `_thinkAloudSystemPrompt`), `ThinkAloudScreen` (`home-think-aloud`,
    `module-think-aloud`; Spracheingabe über die Diktierfunktion der Tastatur, kein eigenes Plugin).
    Einstellungen „Lernen & Bewertung“ (askConfidence, retryVariants, respectPrerequisites, webResearchEnabled;
    gesynct). Tutor-Prompts ohne Pauschallob. Tests: answer_signals_test, answer_signals_view_test,
    retry_variant_service_test, placement_service_test, step_check_card_test, prerequisite_gate_test,
    ai_web_cache_test, think_aloud_service_test.
137. Stift-Blatt im Web und Analyse: Messseite `tool/ink_bench/main.dart` + Playwright-Skripte `tool/web_e2e/`
    (Stift per CDP `pointerType: "pen"`, Long Tasks; Start, Tabs, Fach anlegen → Einstufen/Laut denken auf 1280 und
    390 px). Befund: Flutter-Web rastert das Blatt bei jedem Bild neu (kein Raster-Cache), `paintInk` zeichnete je
    Punktabschnitt bis zu 6 `drawLine` → Bildzeit wuchs mit der Strichzahl (Container ohne GPU: leer ≈ 100 ms,
    64 Striche ≈ 820 ms). Jetzt: `paintInk` zeichnet Abschnitte ähnlicher Stärke als EINEN Catmull-Rom-Pfad
    (`inkChunkSegments` = 8, ≈ 390 ms) und `InkSheet.cacheStrokes` (= kIsWeb) legt fertige Striche nach
    `cacheDelay` (350 ms, nie bei aufliegendem Stift) als `ui.Image` ab (`_InkCache`, `fits` prüft den Anfang der
    Strichliste; neuere Striche vektoriell darüber; `debugCacheBuilds`) → volles Blatt ≈ leeres. StepTaskView liest
    beim Ansetzen in anderer Zelle nicht mehr sofort (`_inkReadNext`, gelesen 60 ms nach dem Absetzen bzw. beim
    Flush). Stift-Ansetzen im Web löst den Textfokus (iPad-Kritzeln/Tastatur). Web-Start: `browserOnline()`
    (lib/services/browser_online*.dart, `navigator.onLine`) – offline kein Firebase-Init (6,5 → 1,6 s).
    Probeklausur-/Import-Test stabil (Hintergrund-Schreibvorgänge, Content-Teile). Abdeckung (lcov): 80,7 % der
    Zeilen in den getesteten Dateien; schwach: ui/stats (jetzt getestet: `CalibrationCard`,
    `WeaknessScreen.misconceptionsFirst`), ui/modules (material_viewer_screen 0 %). Tests: ink_render_test,
    placement_screen_test, stats_learning_test, step_ink_test (Lesen erst nach dem Strich).
138. Windows-CI: GitHub-Runner mit neuerem MSVC meldet C4238 („class rvalue used as lvalue“) in
    firebase_auth_plugin.cpp; mit /WX aus `APPLY_STANDARD_SETTINGS` (windows/CMakeLists.txt) brach der Build ab
    (Run vom 25.11., Android/Web grün). Abhilfe: `/wd"4238"` in `APPLY_STANDARD_SETTINGS` (Plugins nutzen die
    Funktion, firebase_auth setzt kein eigenes /WX). Keine Abhängigkeit geändert.
139. Panik-Modus, Baustein B3 (Import): Format `panik-content` v1 (`lib/models/panik_content.dart`: `PanikContent.parse`
    prüft streng und wirft `FormatException` mit allen Fehlern; `looksLike` erkennt das Format; Arten `PanikItemKind`
    example/task/reserve/recognize/formula). `lib/services/panik_import.dart`: `PanikImport.build` → `ImportedModule`
    (Typ → `Concept` mit Rezept/Erkennen/Fehlern als Erklärung, Voraussetzungen als `prerequisiteIds`; Eintrag →
    `Flashcard` mit `conceptId`; KEINE neuen Felder – Panik-Angaben in `taskData['panik']`, gelesen über
    `PanikCardInfo.of`; bewusst ohne `kind` auf oberster Ebene, sonst „App aktualisieren“-Hinweis in
    QuestionAnswerView). Rechenwege = Karteikarten mit Lösungsweg hinten, Schritte in `panik.steps` (kein StepTask:
    `TaskStep.fromMap` verwirft Schritte ohne Felder). Erkennen = singleChoice mit Typ-Titeln. Reserve = Gewicht 0
    (`isMuted`, nie im Daily Quiz). Jede Karte `stageGroup: einzeln-<id>` (sonst StageGate-Gruppierung je Konzept).
    `PanikImport.save` speichert in EINER Transaktion über `ModuleExportService.saveImported`. Einstieg:
    Home „Fach importieren“ (erkennt das Format) und Claude-Postfach (`InboxDelivery.isPanik`, „Als neues Fach
    anlegen“, `_takePanik`). Inhalte nie im Repo; Prüfen vor dem Versand:
    `PANIK_FILE=… flutter test tool/panik_check_test.dart` (Leser der App + `TexParser` für jede Formel).
    Tests: panik_import_test.
140. Panik-Modus B4 (Papier-Ablauf): `lib/ui/panik/panik_paper_view.dart` (`PanikPaperView`, Phasen solving →
    checking → chooseCause → finished; Keys `panik-reveal`, `panik-ok`, `panik-wrong`, `panik-cause-<name>`,
    `panik-done`, `panik-easy`, `panik-hard`, `panik-stuck`, `panik-step-<i>`). Eingehängt in `QuestionAnswerView.build`
    vor dem Karteikarten-Zweig: Karten mit `PanikCardInfo.of(card).steps` → Papier-Ansicht, damit gilt sie in allen
    Lernmodi über die EINE Verbuchung (`CardReviewMixin.recordReview`). Ergebnis: alles gestimmt → `isCorrect: true`
    mit Sicherheit sure („ging leicht“, Wechselkriterium) bzw. unsure; Fehler → `isCorrect: false` +
    `AnswerSignals.errorCause` (`ErrorCause`: procedure, calculation, sign, formula, missingStep, other) +
    `errorStep` (1-basiert); „nicht weiter“ → dontKnow. `ReviewLogEntry` speichert `errorCause`/`errorStep`
    (Fehlerprotokoll, nur Gerät). Beispiele laufen bis B5 ebenfalls als Papier-Aufgabe. Tests: panik_paper_view_test.
141. Panik-Modus B5–B8. `PanikPaperView` erweitert: `given` (sichtbare Schritte; `defaultGiven`: Beispiel ganz bzw.
    n − fade), Prinzip-Frage je sichtbarem Schritt eines gefadeten Beispiels (3 Etiketten derselben Aufgabe,
    `panik-principle-<i>-…`), `procedures` („Welches Verfahren?“, Konzepte des Fachs, richtig = `card.conceptId`;
    falsch → `ErrorCause.procedure`, errorStep 0); QuestionAnswerView liefert die Verfahren aus
    `ConceptRepository.forModule` (gilt damit auch im Daily Quiz). `lib/services/panik_planner.dart`
    (`PanikPlanner.plan` rein, jeden Tag neu: neuer Stoff solange `daysLeft > ceil(total/2)`, Kapazität
    `floor(h·60·0,5/50)` Typen/Tag, Kern zuerst, Priorität Gewicht × (1+Folgetypen), Voraussetzungen vorgezogen;
    Überlauf → `dropped` (Ausbau zuerst); Wiederholung `reviewGaps` 2/5/10 ab letzter Übung, Schlussfenster
    d ≤ 4−i%3, Fehler nach 2 Tagen; Probeklausur bei d ≤ 5 bzw. ≤ 2; letzter Tag ≤ 120 min; Blöcke 50 min, Pause
    10/20; `typesFrom`, `progressFrom` (aus ReviewLog: Einführung, reviewDays, lastErrorOn, mastered = Aufgabe
    richtig + sure, `delayed` ab Tag 1 → `confidence` der letzten 5), `mixedSet` (fällige Typen, ≥1 Erkennen,
    ab Tag 7 ≤ ⅓ aus Typen < 7 Tage, keine gleichen Typen nebeneinander, ohne Reserve/Beispiel). UI in `lib/ui/panik/`:
    `PanikScreen` (Einrichtung `_PanikSetup` → Module.examDate + `PanikState`; Tagesplan vom Morgen: heute eingeführte
    Typen als erledigte Blöcke; Blöcke → `PanikLearnScreen` / `PracticeScreen.cards` (gemischt, Formeln) /
    `PanikMockScreen`; Eingangstest `_PanikPlacementScreen` misst ohne FSRS; Fortschritt; Klausurtag; beenden),
    `PanikLearnScreen` + `PanikLearnFlow` (Stufen example → faded → partial (1 Schritt) → free; Fehler bei free →
    partial; fertig bei free richtig + leicht oder 5 Aufgaben; Beispiele nicht verbucht), `PanikMockScreen` (`pick`:
    Reserve je Typ, ungesehen zuerst, Kern/Gewicht; Zeit 12 min/Aufgabe (30–120); schreiben → abgeben → abgleichen,
    `recordReview(showLevelFeedback: false)`; Ergebnis in `PanikState.mocks`). `lib/models/panik_state.dart`
    (Store settings `panik_<Fach>`, nur Gerät; in `ModuleRepository.deleteCascade` mitgelöscht). Einstieg
    `module-panik` in ModuleDetailScreen, Einführung „Panik-Modus“. Tests: panik_planner_test (Simulation 14/21/42 Tage,
    verpasste Tage), panik_flow_test, panik_paper_view_test (erweitert), panik_screen_test.


142. Panik-Modus einfacher bedienbar: Fach-Seite zeigt bei `PanikScreen.hasContent(flashcards)` keine Reiter
    (`module-tabs` weg), nur `PanikBigButton` (`module-panik`, „Panik-Modus starten“) plus kurzer Hinweis. Im
    `PanikScreen` oben genau ein großer Knopf: Eingangstest (`panik-placement`, darunter `panik-placement-skip`)
    solange nicht erledigt, sonst der erste offene Block (`panik-next`, „Jetzt: …“), sonst `panik-today-done`.
    Block-Liste nur noch Überblick (nicht tippbar, `panik-block-<i>` mit Haken/aktuellem Block); `_placementCard`
    entfernt, Texte je Block in `_blockText`. Tests: Panik-Fach am Handy (412 px, keine Reiter, Knopf > 80 px),
    Panik-Bildschirm über `panik-next`.
143. Panik-Rechenaufgabe mit eigenem Weg: `PanikPaperView` nimmt nur das Endergebnis (`_resultField`, StepChecker;
    Keys `panik-result`, `panik-result-check`), sonst Foto über `PaperCheckScreen` (`panik-photo`).
144. Panik-Lösungsbeispiel an der Tafel: `PanikPaperView._openBoard` → `WorkedSolutionScreen(autoStart: true)` mit
    Referenz aus den Schritten (`panik-board`).
145. Vorlesung: `WorkedSolutionScreen.lecture` (fein, `AiService.solveWorked(lecture:)` mit Idee vorweg und
    Zusammenfassung), `WorkedSolution.lecture`/`passes`, `WorkedSolutionRepository.forCard(lecture:)` getrennt;
    `lectureAsks(steps, pass)` = 0, ⅓, ⅔, alle Nicht-focus-Schritte; `_startPass`, `_checkEnd` zählt den
    Durchgang (auch nach `_reveal`), Keys `lecture-banner`, `lecture-end`, `lecture-again`. `checkWorkedIdea`
    benennt den Denkfehler. Panik-Beispiel öffnet die Vorlesung oben (`panik-board`).
146. Postfach-Code reist auch per Sync-Code mit (`syncedSettingsOf` immer, `syncedAiSettingsForPull` lässt ihn
    stehen); API-Key und PDF-Speicher weiter nur per Konto.
147. Panik neuer Typ, Vorlesung zuerst: `PanikLearnScreen` beginnt (außer `skipExamples`) mit `_lectureHub`
    (`panik-lecture-hub`, `panik-lecture` → `PanikPaperView.lectureFor(PanikLearnFlow.lectureCard)`,
    `panik-choices` → `PanikChoiceScreen`, `panik-to-paper` → Ablauf, nach geöffneter Vorlesung ohne volles
    Beispiel (`skipExample`), `panik-lecture-later`). `PanikPaperView.referenceOf`/`lectureFor` statisch.
    `models/panik_choice.dart` (`PanikChoice.fromMap`, `shuffled`, `mistakeOf`), `AiService.panikChoices`
    (4 MC, falsche Antworten = Denkfehler mit "mistake"). `ui/panik/panik_choice_screen.dart` (Keys `choice-i`,
    `choice-feedback`, `choice-next`, `choice-calc` mit CalculatorSim, `choice-more`, `choice-done`; zählt nicht
    für FSRS). `PanikScreen._openType` für Plan-Blöcke und antippbare Typen (`panik-type-<id>`).
