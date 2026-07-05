import 'package:flutter/material.dart';

import '../models/turno.dart';
import '../utils/formatters.dart';

/// Bottom sheet mostrato al tocco di un giorno del calendario: permette di
/// scegliere nessun turno (riposo), un turno singolo (A, B, U, M, G, H, SM)
/// o un doppio turno tra le combinazioni ammesse.
class ShiftPickerSheet extends StatefulWidget {
  final List<TipoTurno> turniIniziali;

  const ShiftPickerSheet({super.key, required this.turniIniziali});

  static Future<List<TipoTurno>?> mostra(
      BuildContext context, List<TipoTurno> turniIniziali) {
    return showModalBottomSheet<List<TipoTurno>>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => ShiftPickerSheet(turniIniziali: turniIniziali),
    );
  }

  @override
  State<ShiftPickerSheet> createState() => _ShiftPickerSheetState();
}

class _ShiftPickerSheetState extends State<ShiftPickerSheet> {
  late List<TipoTurno> _selezione = List.of(widget.turniIniziali);

  @override
  Widget build(BuildContext context) {
    final oreAnteprima = oreNetteGiorno(_selezione);
    final pausaAnteprima = pausaMinutiGiorno(_selezione);

    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, 24 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Turno del giorno',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Text('Turno singolo', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: TipoTurno.values.map((t) {
                final selezionato =
                    _selezione.length == 1 && _selezione.first == t;
                return ChoiceChip(
                  label: Text('${t.sigla}  ${t.orarioLabel}'),
                  selected: selezionato,
                  onSelected: (_) => setState(() => _selezione = [t]),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Doppio turno', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: combinazioniDoppioAmmesse.map((combo) {
                final selezionato = _selezione.length == 2 &&
                    _selezione.toSet().difference(combo.insieme).isEmpty;
                return ChoiceChip(
                  label: Text('${combo.etichetta}  ·  pausa ${combo.pausaMinuti}′'),
                  selected: selezionato,
                  onSelected: (_) => setState(
                      () => _selezione = [combo.primo, combo.secondo]),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            if (_selezione.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.schedule),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Ore lavorate nette: ${formattaOre(oreAnteprima)} '
                        '(pausa $pausaAnteprima min. non retribuita, esclusa dal conteggio)',
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.event_busy),
                    label: const Text('Non lavorato'),
                    onPressed: () => Navigator.of(context).pop(<TipoTurno>[]),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text('Conferma'),
                    onPressed: _selezione.isEmpty
                        ? null
                        : () => Navigator.of(context).pop(_selezione),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
