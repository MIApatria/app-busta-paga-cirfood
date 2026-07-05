import 'package:flutter/material.dart';

/// I turni fissi. Gli orari e le pause sono quelli comunicati dall'utente
/// e non derivano dal cedolino (che riporta solo i totali ore, non gli
/// orari di inizio/fine turno).
///
/// Turni singoli:
///   A  07:15-12:00   (15 min di pausa inclusi)
///   B  11:45-16:30   (15 min di pausa inclusi)
///   U  16:30-21:15   (15 min di pausa inclusi)
///   M  11:30-16:00   (nessuna pausa)
///   G  11:30-15:30   (nessuna pausa)
///   H  12:00-15:00   (nessuna pausa)
///   SM 11:00-15:30   (nessuna pausa)
///
/// La pausa è sempre compresa nell'orario di lavoro e NON è mai retribuita:
/// va quindi sottratta dalle ore lavorate.
enum TipoTurno { a, b, u, m, g, h, sm }

extension TipoTurnoInfo on TipoTurno {
  String get sigla {
    switch (this) {
      case TipoTurno.a:
        return 'A';
      case TipoTurno.b:
        return 'B';
      case TipoTurno.u:
        return 'U';
      case TipoTurno.m:
        return 'M';
      case TipoTurno.g:
        return 'G';
      case TipoTurno.h:
        return 'H';
      case TipoTurno.sm:
        return 'SM';
    }
  }

  /// Orario di inizio in minuti dalla mezzanotte.
  int get inizioMinuti {
    switch (this) {
      case TipoTurno.a:
        return 7 * 60 + 15; // 07:15
      case TipoTurno.b:
        return 11 * 60 + 45; // 11:45
      case TipoTurno.u:
        return 16 * 60 + 30; // 16:30
      case TipoTurno.m:
        return 11 * 60 + 30; // 11:30
      case TipoTurno.g:
        return 11 * 60 + 30; // 11:30
      case TipoTurno.h:
        return 12 * 60; // 12:00
      case TipoTurno.sm:
        return 11 * 60; // 11:00
    }
  }

  /// Orario di fine in minuti dalla mezzanotte.
  int get fineMinuti {
    switch (this) {
      case TipoTurno.a:
        return 12 * 60; // 12:00
      case TipoTurno.b:
        return 16 * 60 + 30; // 16:30
      case TipoTurno.u:
        return 21 * 60 + 15; // 21:15
      case TipoTurno.m:
        return 16 * 60; // 16:00
      case TipoTurno.g:
        return 15 * 60 + 30; // 15:30
      case TipoTurno.h:
        return 15 * 60; // 15:00
      case TipoTurno.sm:
        return 15 * 60 + 30; // 15:30
    }
  }

  /// Minuti di pausa (non retribuiti) inclusi quando il turno è svolto
  /// da solo. A/B/U hanno 15 minuti; M/G/H/SM nessuno.
  int get pausaSingoloMinuti {
    switch (this) {
      case TipoTurno.a:
      case TipoTurno.b:
      case TipoTurno.u:
        return 15;
      case TipoTurno.m:
      case TipoTurno.g:
      case TipoTurno.h:
      case TipoTurno.sm:
        return 0;
    }
  }

  String get orarioLabel {
    String fmt(int m) =>
        '${(m ~/ 60).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
    return '${fmt(inizioMinuti)}-${fmt(fineMinuti)}';
  }

  Color get colore {
    switch (this) {
      case TipoTurno.a:
        return const Color(0xFF2E7D32); // verde
      case TipoTurno.b:
        return const Color(0xFFEF6C00); // arancio
      case TipoTurno.u:
        return const Color(0xFF1565C0); // blu
      case TipoTurno.m:
        return const Color(0xFF6A1B9A); // viola
      case TipoTurno.g:
        return const Color(0xFF00838F); // teal
      case TipoTurno.h:
        return const Color(0xFFAD1457); // rosa scuro
      case TipoTurno.sm:
        return const Color(0xFF4E342E); // marrone
    }
  }

  static TipoTurno? fromSigla(String s) {
    switch (s.trim().toUpperCase()) {
      case 'A':
        return TipoTurno.a;
      case 'B':
        return TipoTurno.b;
      case 'U':
        return TipoTurno.u;
      case 'M':
        return TipoTurno.m;
      case 'G':
        return TipoTurno.g;
      case 'H':
        return TipoTurno.h;
      case 'SM':
        return TipoTurno.sm;
    }
    return null;
  }
}

/// Una combinazione di doppio turno ammessa, con la relativa pausa
/// (non retribuita) comunicata dall'utente.
class CombinazioneDoppio {
  final TipoTurno primo;
  final TipoTurno secondo;
  final int pausaMinuti;

  const CombinazioneDoppio(this.primo, this.secondo, this.pausaMinuti);

  Set<TipoTurno> get insieme => {primo, secondo};

  String get etichetta => '${primo.sigla}+${secondo.sigla}';
}

/// Le uniche combinazioni di doppio turno possibili, ciascuna con la sua
/// pausa specifica (in minuti). Ordinate per comodità di visualizzazione.
const List<CombinazioneDoppio> combinazioniDoppioAmmesse = [
  CombinazioneDoppio(TipoTurno.a, TipoTurno.b, 45),
  CombinazioneDoppio(TipoTurno.b, TipoTurno.u, 45),
  CombinazioneDoppio(TipoTurno.a, TipoTurno.g, 30),
  CombinazioneDoppio(TipoTurno.a, TipoTurno.h, 30),
  CombinazioneDoppio(TipoTurno.g, TipoTurno.u, 75),
  CombinazioneDoppio(TipoTurno.h, TipoTurno.u, 105),
  CombinazioneDoppio(TipoTurno.m, TipoTurno.u, 45),
  CombinazioneDoppio(TipoTurno.sm, TipoTurno.u, 75),
];

/// Restituisce la combinazione di doppio turno che corrisponde ai due turni
/// indicati (in qualsiasi ordine), oppure null se non è una coppia ammessa.
CombinazioneDoppio? combinazioneDoppioPer(TipoTurno t1, TipoTurno t2) {
  final set = {t1, t2};
  if (set.length != 2) return null;
  for (final c in combinazioniDoppioAmmesse) {
    if (c.insieme.difference(set).isEmpty && set.difference(c.insieme).isEmpty) {
      return c;
    }
  }
  return null;
}

bool isCombinazioneDoppioAmmessa(TipoTurno t1, TipoTurno t2) =>
    combinazioneDoppioPer(t1, t2) != null;

/// Minuti di pausa non retribuita usati per l'insieme di turni indicato.
int pausaMinutiGiorno(List<TipoTurno> turni) {
  if (turni.length == 1) return turni.first.pausaSingoloMinuti;
  if (turni.length == 2) {
    return combinazioneDoppioPer(turni[0], turni[1])?.pausaMinuti ?? 0;
  }
  return 0;
}

/// Calcola le ore nette lavorate (in ore decimali) per un giorno.
///
/// Modello "a fascia oraria": si considera l'intervallo dall'inizio del
/// primo turno alla fine dell'ultimo e si sottrae la pausa non retribuita.
/// Per un turno singolo l'intervallo coincide con la durata del turno.
double oreNetteGiorno(List<TipoTurno> turni) {
  if (turni.isEmpty) return 0;
  if (turni.length == 1) {
    final t = turni.first;
    final minutiNetti = (t.fineMinuti - t.inizioMinuti) - t.pausaSingoloMinuti;
    return minutiNetti / 60.0;
  }
  // Doppio turno: intervallo (fine più tarda - inizio più precoce) - pausa.
  final combo = combinazioneDoppioPer(turni[0], turni[1]);
  final inizio =
      turni.map((t) => t.inizioMinuti).reduce((a, b) => a < b ? a : b);
  final fine = turni.map((t) => t.fineMinuti).reduce((a, b) => a > b ? a : b);
  final pausa = combo?.pausaMinuti ?? 0;
  return (fine - inizio - pausa) / 60.0;
}
