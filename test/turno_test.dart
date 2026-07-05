import 'package:busta_paga_cirfood/models/turno.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('oreNetteGiorno - turni singoli', () {
    test('A: 07:15-12:00 (4h45) meno 15 min pausa = 4h30', () {
      expect(oreNetteGiorno([TipoTurno.a]), closeTo(4.5, 0.001));
    });

    test('B: 11:45-16:30 (4h45) meno 15 min pausa = 4h30', () {
      expect(oreNetteGiorno([TipoTurno.b]), closeTo(4.5, 0.001));
    });

    test('U: 16:30-21:15 (4h45) meno 15 min pausa = 4h30', () {
      expect(oreNetteGiorno([TipoTurno.u]), closeTo(4.5, 0.001));
    });

    test('M: 11:30-16:00 (4h30) senza pausa = 4h30', () {
      expect(oreNetteGiorno([TipoTurno.m]), closeTo(4.5, 0.001));
    });

    test('G: 11:30-15:30 (4h00) senza pausa = 4h00', () {
      expect(oreNetteGiorno([TipoTurno.g]), closeTo(4.0, 0.001));
    });

    test('H: 12:00-15:00 (3h00) senza pausa = 3h00', () {
      expect(oreNetteGiorno([TipoTurno.h]), closeTo(3.0, 0.001));
    });

    test('SM: 11:00-15:30 (4h30) senza pausa = 4h30', () {
      expect(oreNetteGiorno([TipoTurno.sm]), closeTo(4.5, 0.001));
    });

    test('nessun turno = 0 ore', () {
      expect(oreNetteGiorno([]), 0);
    });
  });

  group('oreNetteGiorno - doppi turni (fascia oraria meno pausa)', () {
    test('A+B: 07:15-16:30 meno 45 min = 8h30', () {
      expect(oreNetteGiorno([TipoTurno.a, TipoTurno.b]), closeTo(8.5, 0.001));
    });

    test('B+U: 11:45-21:15 meno 45 min = 8h45', () {
      expect(oreNetteGiorno([TipoTurno.b, TipoTurno.u]), closeTo(8.75, 0.001));
    });

    test('A+G: 07:15-15:30 meno 30 min = 7h45', () {
      expect(oreNetteGiorno([TipoTurno.a, TipoTurno.g]), closeTo(7.75, 0.001));
    });

    test('A+H: 07:15-15:00 meno 30 min = 7h15', () {
      expect(oreNetteGiorno([TipoTurno.a, TipoTurno.h]), closeTo(7.25, 0.001));
    });

    test('G+U: 11:30-21:15 meno 75 min = 8h30', () {
      expect(oreNetteGiorno([TipoTurno.g, TipoTurno.u]), closeTo(8.5, 0.001));
    });

    test('H+U: 12:00-21:15 meno 105 min = 7h30', () {
      expect(oreNetteGiorno([TipoTurno.h, TipoTurno.u]), closeTo(7.5, 0.001));
    });

    test('M+U: 11:30-21:15 meno 45 min = 9h00', () {
      expect(oreNetteGiorno([TipoTurno.m, TipoTurno.u]), closeTo(9.0, 0.001));
    });

    test('SM+U: 11:00-21:15 meno 75 min = 9h00', () {
      expect(oreNetteGiorno([TipoTurno.sm, TipoTurno.u]), closeTo(9.0, 0.001));
    });

    test('ordine dei turni indifferente (U+M == M+U)', () {
      expect(
        oreNetteGiorno([TipoTurno.u, TipoTurno.m]),
        closeTo(oreNetteGiorno([TipoTurno.m, TipoTurno.u]), 0.001),
      );
    });
  });

  group('combinazioni ammesse', () {
    test('A+B, B+U, A+G, A+H, G+U, H+U, M+U, SM+U sono ammesse', () {
      expect(isCombinazioneDoppioAmmessa(TipoTurno.a, TipoTurno.b), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.b, TipoTurno.u), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.a, TipoTurno.g), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.a, TipoTurno.h), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.g, TipoTurno.u), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.h, TipoTurno.u), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.m, TipoTurno.u), isTrue);
      expect(isCombinazioneDoppioAmmessa(TipoTurno.sm, TipoTurno.u), isTrue);
    });

    test('A+U non è una combinazione ammessa', () {
      expect(isCombinazioneDoppioAmmessa(TipoTurno.a, TipoTurno.u), isFalse);
    });

    test('M+G non è una combinazione ammessa', () {
      expect(isCombinazioneDoppioAmmessa(TipoTurno.m, TipoTurno.g), isFalse);
    });

    test('pausaMinutiGiorno restituisce la pausa corretta per H+U', () {
      expect(pausaMinutiGiorno([TipoTurno.h, TipoTurno.u]), 105);
    });
  });
}
