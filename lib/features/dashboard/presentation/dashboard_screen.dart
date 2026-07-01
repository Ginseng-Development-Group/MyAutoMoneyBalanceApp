import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<_UpcomingPayment> _payments = <_UpcomingPayment>[
    _UpcomingPayment(
      cardName: 'BBVA Azul',
      amount: r'$8,420.00',
      dueText: 'Vence en 3 dias',
      status: _PaymentStatus.warning,
    ),
    _UpcomingPayment(
      cardName: 'Nu',
      amount: r'$2,190.50',
      dueText: 'Corta en 6 dias',
      status: _PaymentStatus.ok,
    ),
  ];

  static const List<_CardSnapshot> _cards = <_CardSnapshot>[
    _CardSnapshot(
      name: 'BBVA Azul',
      cycleSpend: r'$6,830',
      available: r'$23,170',
      utilization: 0.23,
    ),
    _CardSnapshot(
      name: 'HSBC 2Now',
      cycleSpend: r'$4,120',
      available: r'$15,880',
      utilization: 0.21,
    ),
    _CardSnapshot(
      name: 'Nu',
      cycleSpend: r'$2,190',
      available: r'$7,810',
      utilization: 0.22,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Auto Money'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Agregar movimiento',
            onPressed: () {},
            icon: const Icon(Icons.add_circle_outline),
          ),
          IconButton(
            tooltip: 'Importar archivo',
            onPressed: () {},
            icon: const Icon(Icons.upload_file_outlined),
          ),
          IconButton(
            tooltip: 'Escanear estado de cuenta',
            onPressed: () {},
            icon: const Icon(Icons.document_scanner_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: <Widget>[
            _buildTodayBand(context),
            const SizedBox(height: 20),
            _buildSectionHeader(
              context,
              title: 'Proximo pago',
              actionLabel: 'Ver calendario',
            ),
            const SizedBox(height: 10),
            for (final _UpcomingPayment payment in _payments) ...<Widget>[
              _PaymentCard(payment: payment),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            _buildSectionHeader(
              context,
              title: 'Tarjetas',
              actionLabel: 'Administrar',
            ),
            const SizedBox(height: 10),
            for (final _CardSnapshot card in _cards) ...<Widget>[
              _CreditCardTile(card: card),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            _buildReviewInbox(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTodayBand(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Hoy',
            style: textTheme.labelLarge?.copyWith(
              color: colors.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tienes 2 pagos proximos y 5 movimientos por revisar.',
            style: textTheme.titleMedium?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _QuickActionChip(
                icon: Icons.credit_card_outlined,
                label: 'Pagar tarjeta',
                onPressed: () {},
              ),
              _QuickActionChip(
                icon: Icons.receipt_long_outlined,
                label: 'Revisar gastos',
                onPressed: () {},
              ),
              _QuickActionChip(
                icon: Icons.savings_outlined,
                label: 'Registrar ingreso',
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required String actionLabel,
  }) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(actionLabel),
        ),
      ],
    );
  }

  Widget _buildReviewInbox(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: <Widget>[
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: colors.secondaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.rule_folder_outlined,
                color: colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Bandeja de revision',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Notificaciones, CSV y OCR entran aqui antes de afectar saldos.',
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _QuickActionChip extends StatelessWidget {
  const _QuickActionChip({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      onPressed: onPressed,
    );
  }
}

class _PaymentCard extends StatelessWidget {
  const _PaymentCard({
    required this.payment,
  });

  final _UpcomingPayment payment;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final Color statusColor = payment.status.color(colors);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: <Widget>[
            Container(
              width: 10,
              height: 56,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    payment.cardName,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(payment.dueText),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  payment.amount,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                const Text('Para no intereses'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CreditCardTile extends StatelessWidget {
  const _CreditCardTile({
    required this.card,
  });

  final _CardSnapshot card;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    card.name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                Text(
                  '${(card.utilization * 100).round()}%',
                  style: TextStyle(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: card.utilization,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: _Metric(
                    label: 'Ciclo',
                    value: card.cycleSpend,
                  ),
                ),
                Expanded(
                  child: _Metric(
                    label: 'Disponible',
                    value: card.available,
                    alignEnd: true,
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

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}

class _UpcomingPayment {
  const _UpcomingPayment({
    required this.cardName,
    required this.amount,
    required this.dueText,
    required this.status,
  });

  final String cardName;
  final String amount;
  final String dueText;
  final _PaymentStatus status;
}

class _CardSnapshot {
  const _CardSnapshot({
    required this.name,
    required this.cycleSpend,
    required this.available,
    required this.utilization,
  });

  final String name;
  final String cycleSpend;
  final String available;
  final double utilization;
}

enum _PaymentStatus {
  ok,
  warning;

  Color color(ColorScheme colors) {
    return switch (this) {
      _PaymentStatus.ok => colors.primary,
      _PaymentStatus.warning => const Color(0xFFB7791F),
    };
  }
}
