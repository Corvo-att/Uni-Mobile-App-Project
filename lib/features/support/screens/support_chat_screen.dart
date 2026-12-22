import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Support chat: the support assistant conversation.
class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatState();
}

class _SupportChatState extends State<SupportChatScreen> {
  static const List<String> _quickReplies = [
    'Track my order', 'Reschedule a service', 'My voucher is not working', 'Talk to a person', //
  ];

  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();

  final List<_Msg> _messages = [
    const _Msg('Hi Mohamed, I am the Tsl7tk support assistant. What do you need '
        'help with today?'),
  ];
  bool _replying = false;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send(String value) {
    final String text = value.trim();
    if (text.isEmpty || _replying) return;
    setState(() {
      _messages.add(_Msg(text, mine: true));
      _replying = true;
    });
    _input.clear();
    _scrollDown();
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      setState(() {
        _messages.add(_Msg(_reply(text)));
        _replying = false;
      });
      _scrollDown();
    });
  }

  String _reply(String text) {
    final String lower = text.toLowerCase();
    if (lower.contains('person') || lower.contains('agent') || lower.contains('human')) {
      return 'I am passing this to a teammate now. A support agent will reply '
          'here within 15 minutes during working hours, 9 AM to 9 PM.';
    }
    if (lower.contains('order') || lower.contains('track')) {
      return 'Your latest order is the Bosch front brake pads from Cairo Parts. '
          'It is confirmed and expected within 2 days. I will send the delivery '
          'updates here.';
    }
    if (lower.contains('reschedule') || lower.contains('service')) {
      return 'You can reschedule up to 2 hours before the provider arrives. '
          'Open Requests, choose the request, then tap Reschedule. Do you want '
          'me to walk you through it?';
    }
    if (lower.contains('voucher') || lower.contains('promo') || lower.contains('code')) {
      return 'A voucher applies at checkout and only one can be used per order. '
          'If a code was rejected, check its expiry date and minimum order value '
          'in Vouchers. Send me the code and I will check it.';
    }
    if (lower.contains('refund') || lower.contains('paid')) {
      return 'Approved refunds go back to the original payment method. Cards '
          'take 5 to 10 working days, and Tsl7tk Pay refunds appear in your '
          'balance straight away.';
    }
    return 'Thanks, I noted that. Which part of the app did it happen in, or do '
        'you have the order or request number? That helps me find it faster.';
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
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Support chat'),
      body: Column(children: [
        Expanded(
          child: ListView(controller: _scroll, padding: Tsl7tkSpacing.screenAll, children: [
            const Tsl7tkAlert(
              message: 'You are chatting with the support assistant. It can '
                  'pass you to a teammate when needed.',
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            for (final _Msg m in _messages)
              Padding(
                padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.md),
                child: _bubble(m),
              ),
            if (_replying) _typing(),
          ]),
        ),
        _composer(context),
      ]),
    );
  }

  Widget _bubble(_Msg m) => Align(
        alignment: m.mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.78,
          ),
          padding: const EdgeInsets.symmetric(
              horizontal: Tsl7tkSpacing.lg, vertical: Tsl7tkSpacing.md),
          decoration: BoxDecoration(
            color: m.mine ? Tsl7tkColors.navy : Tsl7tkColors.white,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(Tsl7tkRadius.card),
              topRight: const Radius.circular(Tsl7tkRadius.card),
              bottomLeft: Radius.circular(m.mine ? Tsl7tkRadius.card : Tsl7tkRadius.sm),
              bottomRight: Radius.circular(m.mine ? Tsl7tkRadius.sm : Tsl7tkRadius.card),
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
              horizontal: Tsl7tkSpacing.lg, vertical: Tsl7tkSpacing.md),
          decoration: BoxDecoration(
            color: Tsl7tkColors.white,
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder),
          ),
          child: Text('Typing…', style: Tsl7tkTypography.bodySmall),
        ),
      );

  Widget _composer(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: Tsl7tkColors.white,
          border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(children: [
                  for (final String reply in _quickReplies)
                    Padding(
                      padding: const EdgeInsets.only(right: Tsl7tkSpacing.sm),
                      child: Tsl7tkFilterChip(
                        label: reply,
                        selected: false,
                        onSelected: (bool _) => _send(reply),
                      ),
                    ),
                ]),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Expanded(
                  child: Tsl7tkTextField(
                    controller: _input,
                    hintText: 'Write a message',
                    textInputAction: TextInputAction.send,
                    onSubmitted: _send,
                  ),
                ),
                const SizedBox(width: Tsl7tkSpacing.sm),
                Tsl7tkCircleIconButton(
                  icon: Icons.send_rounded,
                  tooltip: 'Send message',
                  variant: Tsl7tkCircleIconVariant.darkRed,
                  onPressed: () => _send(_input.text),
                ),
              ]),
            ]),
          ),
        ),
      );
}

/// One chat message. `mine` is true when the driver sent it.
class _Msg {
  const _Msg(this.text, {this.mine = false});

  final String text;
  final bool mine;
}
