import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Help center: searchable answers, then a way to reach a person.
class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterState();
}

class _HelpCenterState extends State<HelpCenterScreen> {
  static const List<String> _topics = [
    'All topics', 'Bookings', 'Orders', 'Payments', 'Account', 'Diagnostics', //
  ];

  /// Topic, then each question with its answer.
  static const Map<String, Map<String, String>> _help = {
    'Bookings': {
      'How do I reschedule a service request?':
          'Open Requests, choose the request you want to change, then tap '
              'Reschedule. You can pick a new time up to 2 hours before the '
              'provider is due to arrive. If the provider has already started, '
              'contact them from the request screen.',
      'Can I change my vehicle after booking?':
          'Yes, as long as the provider has not confirmed the parts. Open the '
              'request, tap Change vehicle and pick another car from your '
              'garage. The price may change if the new vehicle needs different parts.',
    },
    'Orders': {
      'When will my spare parts arrive?':
          'Delivery times depend on the seller and your address. Open Orders '
              'and tap the order to see its current status and the expected '
              'delivery window. You will get a notification when the seller '
              'hands the order to the courier.',
      'The part I received does not fit. What can I do?':
          'Report it from Orders within 3 days of delivery, before fitting the '
              'part. Add photos of the part and the packaging, and the seller '
              'will arrange a replacement or a refund once the return is approved.',
    },
    'Payments': {
      'Which payment methods can I use?':
          'You can pay cash on delivery, by card, or with Tsl7tk Pay if you '
              'have a balance. The amount is only captured after the provider '
              'confirms the work or the seller confirms the order.',
      'How do refunds work?':
          'Approved refunds go back to the original payment method. Card '
              'refunds usually appear within 5 to 10 working days, and Tsl7tk '
              'Pay refunds appear in your balance straight away.',
    },
    'Account': {
      'What does the Verified badge mean?':
          'A Verified provider has submitted its commercial registration and a '
              'national ID, and both were checked by our team. It does not '
              'replace the provider rating or the reviews from other drivers.',
      'How do I change my phone number?':
          'Go to Profile, Settings, Account info and update the phone number. '
              'You will receive a one-time code on the new number before the '
              'change is saved.',
    },
    'Diagnostics': {
      'Is the driver diagnostics result a repair quote?':
          'No. The assessment suggests the most likely cause and how urgent it '
              'is. A mechanic must inspect the car before any repair, and the '
              'provider confirms the final price.',
      'Can I book a mechanic from the assessment screen?':
          'Yes. After the assessment, tap Book a service and pick a nearby '
              'mechanic. Your selected symptoms and the assessment are sent '
              'with the request so the provider arrives prepared.',
    },
  };

  final TextEditingController _search = TextEditingController();

  String _topic = 'All topics';
  String _query = '';
  String? _open;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<MapEntry<String, String>> get _results {
    final List<MapEntry<String, String>> rows = [];
    _help.forEach((String topic, Map<String, String> items) {
      if (_topic != 'All topics' && topic != _topic) return;
      items.forEach((String question, String answer) {
        if (question.toLowerCase().contains(_query) ||
            answer.toLowerCase().contains(_query)) {
          rows.add(MapEntry(question, answer));
        }
      });
    });
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<String, String>> rows = _results;

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Help center'),
      body: Column(children: [
        Expanded(
          child: ListView(padding: Tsl7tkSpacing.screenAll, children: [
            Text('How can we help?', style: Tsl7tkTypography.headlineLarge),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'Search the answers drivers ask for most, or start a chat with '
              'our support assistant.',
              style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkSearchField(
              controller: _search,
              hintText: 'Search help topics',
              onChanged: (String value) => setState(() {
                _query = value.trim().toLowerCase();
                _open = null;
              }),
              onClear: () => setState(() {
                _search.clear();
                _query = '';
              }),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Wrap(spacing: Tsl7tkSpacing.sm, runSpacing: Tsl7tkSpacing.sm, children: [
              for (final String t in _topics)
                Tsl7tkFilterChip(
                  label: t,
                  selected: _topic == t,
                  onSelected: (bool on) => setState(() {
                    _topic = on ? t : 'All topics';
                    _open = null;
                  }),
                ),
            ]),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Row(children: [
              Expanded(child: Text('Answers', style: Tsl7tkTypography.headlineMedium)),
              Text('${rows.length} results', style: Tsl7tkTypography.bodySmall),
            ]),
            const SizedBox(height: Tsl7tkSpacing.md),
            if (rows.isEmpty)
              const Tsl7tkAlert(
                message: 'No help topics match your search. Start a chat and '
                    'the support assistant will help you directly.',
              )
            else
              for (final MapEntry<String, String> row in rows)
                Padding(
                  padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
                  child: _article(row.key, row.value),
                ),
            const SizedBox(height: Tsl7tkSpacing.xl),
            Text('Still need help?', style: Tsl7tkTypography.headlineMedium),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Text(
              'The support assistant answers right away. If it cannot solve '
              'your problem, it passes the conversation to a teammate.',
              style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
          ]),
        ),
        _bottomBar(context),
      ]),
    );
  }

  Widget _article(String question, String answer) {
    final bool open = _open == question;
    return Container(
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.inputBorder,
        border: Border.all(
          color: open ? Tsl7tkColors.navy : Tsl7tkColors.chipBorder,
        ),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        InkWell(
          onTap: () => setState(() => _open = open ? null : question),
          borderRadius: Tsl7tkRadius.inputBorder,
          child: Container(
            constraints: const BoxConstraints(minHeight: Tsl7tkSizes.minTouchTarget),
            padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.lg, vertical: Tsl7tkSpacing.md),
            child: Row(children: [
              Expanded(child: Text(question, style: Tsl7tkTypography.title)),
              const SizedBox(width: Tsl7tkSpacing.sm),
              AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: const Duration(milliseconds: 150),
                child: const Icon(Icons.keyboard_arrow_down_rounded,
                    color: Tsl7tkColors.navy, size: Tsl7tkSizes.iconSize),
              ),
            ]),
          ),
        ),
        if (open)
          Padding(
            padding: const EdgeInsets.fromLTRB(
                Tsl7tkSpacing.lg, 0, Tsl7tkSpacing.lg, Tsl7tkSpacing.lg),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Divider(),
              const SizedBox(height: Tsl7tkSpacing.md),
              Text(answer, style: Tsl7tkTypography.bodyMedium),
            ]),
          ),
      ]),
    );
  }

  Widget _bottomBar(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: Tsl7tkColors.white,
          border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Tsl7tkButton(
                  label: 'Chat with support',
                  variant: Tsl7tkButtonVariant.accent,
                  leadingIcon: Icons.chat_bubble_outline_rounded,
                  isFullWidth: true,
                  onPressed: () => Navigator.of(context).pushNamed(AppRoutes.supportChat),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Tsl7tkButton(
                  label: 'Call support',
                  variant: Tsl7tkButtonVariant.secondary,
                  leadingIcon: Icons.phone_outlined,
                  isFullWidth: true,
                  onPressed: () => ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(const SnackBar(
                      content: Text(
                          'The support line is open 9 AM to 9 PM, Saturday to Thursday.'),
                    )),
                ),
              ],
            ),
          ),
        ),
      );
}
