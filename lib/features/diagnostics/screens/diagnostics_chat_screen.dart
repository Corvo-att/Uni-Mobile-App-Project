import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';

/// Driver diagnostics, step 2: three questions that narrow the cause down.
class DiagnosticsChatScreen extends StatefulWidget {
  const DiagnosticsChatScreen({super.key, this.selectedSymptoms = const []});

  final List<String> selectedSymptoms;

  @override
  State<DiagnosticsChatScreen> createState() => _DiagnosticsChatState();
}

class _DiagnosticsChatState extends State<DiagnosticsChatScreen> {
  /// Each follow-up question with its answers, in order.
  static const Map<String, List<String>> _questions = {
    'When does it happen most?': [
      'When braking',
      'When turning',
      'At high speed',
      'All the time',
    ],
    'How long has it been happening?': [
      'Today',
      'A few days',
      'Weeks',
      'Months',
    ],
    'Is a warning light on the dashboard?': [
      'Yes, a red light', 'Yes, an amber light', 'No light', 'Not sure', //
    ],
  };

  final ScrollController _scroll = ScrollController();
  final List<_Msg> _messages = [];

  int _index = 0;
  bool _replying = false;

  @override
  void initState() {
    super.initState();
    final String intro = widget.selectedSymptoms.isEmpty
        ? 'I do not have any symptoms yet.'
        : 'You told me: ${widget.selectedSymptoms.join(', ')}.';
    _messages.add(
      _Msg('$intro I will ask three short questions to narrow it down.'),
    );
    _messages.add(_Msg(_questions.keys.first));
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _answer(String answer) {
    if (_replying) return;
    setState(() {
      _messages.add(_Msg(answer, mine: true));
      _replying = true;
    });
    _scrollDown();
    Future<void>.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      final int next = _index + 1;
      setState(() {
        _index = next;
        _replying = false;
        _messages.add(
          next < _questions.length
              ? _Msg(_questions.keys.elementAt(next))
              : const _Msg(
                  'That is everything I need. I prepared an assessment '
                  'from your symptoms and answers.',
                ),
        );
      });
      _scrollDown();
    });
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool finished = _index >= _questions.length;

    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Narrowing it down'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              controller: _scroll,
              padding: Tsl7tkSpacing.screenAll,
              children: [
                _stepHeader(
                  2,
                  'A few more details',
                  'Answer three questions so the assessment matches your car and '
                      'how you drive.',
                ),
                if (widget.selectedSymptoms.isNotEmpty) ...[
                  const SizedBox(height: Tsl7tkSpacing.lg),
                  Wrap(
                    spacing: Tsl7tkSpacing.sm,
                    runSpacing: Tsl7tkSpacing.sm,
                    children: [
                      for (final String symptom in widget.selectedSymptoms)
                        _badge(symptom),
                    ],
                  ),
                ],
                const SizedBox(height: Tsl7tkSpacing.xl),
                for (final _Msg m in _messages)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                    child: _bubble(m),
                  ),
                if (_replying) _typing(),
              ],
            ),
          ),
          _bottomBar(context, finished),
        ],
      ),
    );
  }

  Widget _badge(String label) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: Tsl7tkSpacing.md,
      vertical: Tsl7tkSpacing.xs,
    ),
    decoration: const BoxDecoration(
      color: Tsl7tkColors.infoBackground,
      borderRadius: Tsl7tkRadius.pillBorder,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 16,
          color: Tsl7tkColors.navy,
        ),
        const SizedBox(width: Tsl7tkSpacing.xs),
        Text(
          label,
          style: Tsl7tkTypography.labelSmall.copyWith(color: Tsl7tkColors.navy),
        ),
      ],
    ),
  );

  Widget _bubble(_Msg m) => Align(
    alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.78,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Tsl7tkSpacing.lg,
        vertical: Tsl7tkSpacing.md,
      ),
      decoration: BoxDecoration(
        color: m.mine ? Tsl7tkColors.navy : Tsl7tkColors.white,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(Tsl7tkRadius.card),
          topRight: const Radius.circular(Tsl7tkRadius.card),
          bottomLeft: Radius.circular(
            m.mine ? Tsl7tkRadius.card : Tsl7tkRadius.sm,
          ),
          bottomRight: Radius.circular(
            m.mine ? Tsl7tkRadius.sm : Tsl7tkRadius.card,
          ),
        ),
        border: m.mine ? null : Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Text(
        m.text,
        style: Tsl7tkTypography.bodyMedium.copyWith(
          color: m.mine ? Tsl7tkColors.white : Tsl7tkColors.charcoal,
        ),
      ),
    ),
  );

  Widget _typing() => Align(
    alignment: Alignment.centerLeft,
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Tsl7tkSpacing.lg,
        vertical: Tsl7tkSpacing.md,
      ),
      decoration: BoxDecoration(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.cardBorder,
        border: Border.all(color: Tsl7tkColors.chipBorder),
      ),
      child: Text('Typing…', style: Tsl7tkTypography.bodySmall),
    ),
  );

  Widget _bottomBar(BuildContext context, bool finished) => Container(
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
            if (!finished)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final String answer in _questions.values.elementAt(
                      _index,
                    ))
                      Padding(
                        padding: const EdgeInsets.only(right: Tsl7tkSpacing.sm),
                        child: Tsl7tkFilterChip(
                          label: answer,
                          selected: false,
                          onSelected: (bool _) => _answer(answer),
                        ),
                      ),
                  ],
                ),
              )
            else
              Tsl7tkButton(
                label: 'See assessment',
                isFullWidth: true,
                onPressed: () => Navigator.of(context).pushNamed(
                  AppRoutes.diagnosticsAssessment,
                  arguments: widget.selectedSymptoms,
                ),
              ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            Tsl7tkButton(
              label: 'Start a new check',
              variant: Tsl7tkButtonVariant.textLink,
              onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.diagnosticsSymptoms,
                (Route<dynamic> route) => route.isFirst,
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _stepHeader(int step, String title, String description) {
    const int total = 3;
    final bool done = step >= total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Step $step of $total',
                style: Tsl7tkTypography.labelSmall,
              ),
            ),
            Text(
              done ? 'Complete' : '${(step / total * 100).round()}% complete',
              style: Tsl7tkTypography.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Tsl7tkProgressBar(
          value: step / total,
          variant: done
              ? Tsl7tkProgressVariant.healthy
              : Tsl7tkProgressVariant.navy,
        ),
        const SizedBox(height: Tsl7tkSpacing.lg),
        Text(title, style: Tsl7tkTypography.headlineLarge),
        const SizedBox(height: Tsl7tkSpacing.sm),
        Text(
          description,
          style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
        ),
      ],
    );
  }
}

/// One chat message. `mine` is true when the driver sent it.
class _Msg {
  const _Msg(this.text, {this.mine = false});

  final String text;
  final bool mine;
}
