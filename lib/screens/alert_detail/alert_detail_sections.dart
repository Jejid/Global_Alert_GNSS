import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../models/alert_message_model.dart';
import '../../models/map_entry_source.dart';
import '../../providers/map_state_provider.dart';
import '../../utils/alert_ui_utils.dart';
import '../map/map_screen.dart';
import 'alert_detail_card.dart';
import 'alert_detail_header.dart';

class AlertDetailSections extends StatelessWidget {
  final AlertMessage alert;

  const AlertDetailSections({super.key, required this.alert});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final color = AlertUtils.getAlertColor(alert.type);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AlertDetailHeader(alert: alert),
            const SizedBox(height: 28),

            // Mensaje
            Text(
              loc.message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              alert.message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 28),

            // Botón de ver en mapa
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // 🔁 Establece el origen de navegación antes de abrir el mapa
                  Provider.of<MapStateProvider>(
                    context,
                    listen: false,
                  ).setEntrySource(MapEntrySource.fromDetail);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MapScreen(specificAlerts: [alert]),
                    ),
                  );
                },

                icon: const Icon(Icons.map_rounded, size: 20),
                label: Text(loc.lookInMap),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 3,
                  shadowColor: color.withOpacity(0.4),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Información adicional
            Text(
              loc.alertInformation,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),

            AlertDetailCard(
              label: loc.regions,
              value: alert.regions?.join(', ') ?? 'N/A',
            ),
            AlertDetailCard(
              label: loc.timestamp,
              value: AlertUtils.formatDate(alert.timestamp),
            ),
            AlertDetailCard(
              label: loc.alertPriority,
              value: alert.priority ?? 'N/A',
            ),
            if (alert.source == 'camf' && alert.raw?['camf_severity'] != null)
              AlertDetailCard(
                label: 'Severidad (CAMF)',
                value: alert.raw!['camf_severity'].toString(),
              ),
            AlertDetailCard(label: loc.source, value: alert.source ?? 'N/A'),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
