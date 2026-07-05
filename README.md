# Busta Paga CIRFOOD

App Android (Flutter) per **analizzare, spiegare e verificare** la busta paga
CIRFOOD (CCNL Pubblici Esercizi, Ristorazione Collettiva, Turismo).

> Progetto indipendente, separato dal calcolatore straordinari del sindacato
> M.I.A. Patria.

## Funzioni

- **Import del cedolino da foto o PDF** con riconoscimento automatico del testo
  (OCR on-device, Google ML Kit) e form di revisione/correzione manuale.
- **Spiegazione delle voci**: ogni codice voce del cedolino (0250, 1000, 2312,
  4137, 8382, …) è corredato da una spiegazione in linguaggio semplice tratta
  dalla guida CIRFOOD.
- **Calendario turni** a caselle: tocca un giorno per segnarlo come lavorato e
  scegliere il turno; doppio tocco rapido per deselezionare.
  - Turni singoli: **A** 07:15-12:00, **B** 11:45-16:30, **U** 16:30-21:15
    (15′ di pausa inclusa), **M** 11:30-16:00, **G** 11:30-15:30,
    **H** 12:00-15:00, **SM** 11:00-15:30 (senza pausa).
  - Doppi turni ammessi con la relativa pausa non retribuita: **A+B** 45′,
    **B+U** 45′, **A+G** 30′, **A+H** 30′, **G+U** 75′, **H+U** 105′,
    **M+U** 45′, **SM+U** 75′.
  - Le ore nette del giorno = intervallo dall'inizio del primo turno alla fine
    dell'ultimo, meno la pausa (la pausa è compresa nell'orario e non è mai
    retribuita).
- **Verifica di correttezza**: confronta le ore segnate a calendario con quelle
  riportate in busta paga e mostra un **verdetto esplicito**; se non
  corrispondono, indica di quanto è la discrepanza in ore e in euro.
- **Storico** precaricato con 14 cedolini di esempio e grafico dell'andamento
  del netto.
- **Dati solo locali** (SQLite sul telefono), nessun cloud; backup esportabile.

## Come ottenere l'APK

Il progetto non versiona lo scaffold nativo Android: viene generato in
automatico dalla **GitHub Actions** `Build Android APK`, che poi compila
l'APK di release e lo pubblica come *artifact* scaricabile.

1. Vai nella scheda **Actions** del repository.
2. Apri l'ultima esecuzione del workflow *Build Android APK (Busta Paga
   CIRFOOD)* (o avviala manualmente con **Run workflow**).
3. Scarica l'artifact **busta-paga-cirfood-apk** e installa l'APK sul telefono
   (occorre abilitare l'installazione da *origini sconosciute*).

## Sviluppo locale

```bash
flutter pub get
flutter create --platforms=android .   # genera lo scaffold Android
flutter run                            # su dispositivo/emulatore
flutter test                           # esegue i test (calcolo turni)
```

## Nota

I calcoli di stima e verifica sono un supporto informativo e non sostituiscono
una verifica con l'ufficio paghe o le organizzazioni sindacali.
