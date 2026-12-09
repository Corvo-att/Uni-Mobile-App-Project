import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../../core/models/profile_orders_models.dart';
import '../widgets/vouchers_active_tab.dart';
import '../widgets/vouchers_expired_tab.dart';
import '../widgets/vouchers_used_tab.dart';

/// Pages 34, 35, and 36: Vouchers screen with Active, Used, and Expired tabs.
class VouchersScreen extends StatefulWidget {
  const VouchersScreen({
    super.key,
    this.initialTab = VouchersTab.active,
  });

  final VouchersTab initialTab;

  @override
  State<VouchersScreen> createState() => _VouchersScreenState();
}

class _VouchersScreenState extends State<VouchersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late List<VoucherItem> _activeVouchers;
  late final List<VoucherItem> _usedVouchers;
  late final List<VoucherItem> _expiredVouchers;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: VouchersTab.values.length,
      vsync: this,
      initialIndex: widget.initialTab.index,
    );
    _activeVouchers = List<VoucherItem>.from(defaultActiveVouchers);
    _usedVouchers = List<VoucherItem>.from(defaultUsedVouchers);
    _expiredVouchers = List<VoucherItem>.from(defaultExpiredVouchers);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Vouchers'),
      body: Column(
        children: <Widget>[
          Container(
            color: Tsl7tkColors.white,
            padding: const EdgeInsets.fromLTRB(
              Tsl7tkSpacing.lg,
              Tsl7tkSpacing.lg,
              Tsl7tkSpacing.lg,
              Tsl7tkSpacing.sm,
            ),
            child: _GotACodeCard(onTap: () => _openAddCodeSheet(context)),
          ),
          Container(
            color: Tsl7tkColors.white,
            child: Column(
              children: <Widget>[
                TabBar(
                  controller: _tabController,
                  tabs: const <Tab>[
                    Tab(text: 'Active'),
                    Tab(text: 'Used'),
                    Tab(text: 'Expired'),
                  ],
                ),
                const Divider(),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: <Widget>[
                VouchersActiveTab(
                  vouchers: _activeVouchers,
                  onUseVoucher: _handleUseVoucher,
                  onCopyCode: _handleCopyCode,
                ),
                VouchersUsedTab(vouchers: _usedVouchers),
                VouchersExpiredTab(vouchers: _expiredVouchers),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCopyCode(VoucherItem voucher) async {
    await Clipboard.setData(ClipboardData(text: voucher.code));
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Code ${voucher.code} copied to clipboard.')),
      );
  }

  void _handleUseVoucher(VoucherItem voucher) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Voucher ${voucher.code} (${voucher.headline}) selected for checkout.',
          ),
        ),
      );
  }

  void _openAddCodeSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Tsl7tkRadius.card),
        ),
      ),
      builder: (BuildContext sheetContext) {
        return _AddVoucherSheet(
          existingCodes: _activeVouchers
              .map((VoucherItem item) => item.code.toUpperCase())
              .toSet(),
          onApply: (String normalizedCode) {
            setState(() {
              _activeVouchers = <VoucherItem>[
                VoucherItem(
                  id: 'v-custom-${DateTime.now().millisecondsSinceEpoch}',
                  headline: 'EGP 50 off',
                  subtitle: 'Promo code reward',
                  terms: 'Minimum spend EGP 250 • One use per voucher',
                  dateLabel: 'Valid until 30 April 2027',
                  code: normalizedCode,
                  status: VouchersTab.active,
                ),
                ..._activeVouchers,
              ];
            });
            _tabController.animateTo(VouchersTab.active.index);
            Navigator.of(sheetContext).pop();
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(
                    'Voucher $normalizedCode added to Active vouchers.',
                  ),
                ),
              );
          },
        );
      },
    );
  }
}

class _AddVoucherSheet extends StatefulWidget {
  const _AddVoucherSheet({
    required this.existingCodes,
    required this.onApply,
  });

  final Set<String> existingCodes;
  final ValueChanged<String> onApply;

  @override
  State<_AddVoucherSheet> createState() => _AddVoucherSheetState();
}

class _AddVoucherSheetState extends State<_AddVoucherSheet> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final String normalized = _controller.text.trim().toUpperCase();
    if (normalized.isEmpty) {
      setState(() {
        _errorText = 'Please enter a voucher code.';
      });
      return;
    }
    if (widget.existingCodes.contains(normalized)) {
      setState(() {
        _errorText = 'This voucher code is already active.';
      });
      return;
    }
    widget.onApply(normalized);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          left: Tsl7tkSpacing.lg,
          right: Tsl7tkSpacing.lg,
          top: Tsl7tkSpacing.lg,
          bottom:
              MediaQuery.of(context).viewInsets.bottom + Tsl7tkSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Add voucher code',
              style: Tsl7tkTypography.headlineMedium,
            ),
            const SizedBox(height: Tsl7tkSpacing.sm),
            const Text(
              'Enter your promo or referral code to apply it to your next order.',
              style: Tsl7tkTypography.bodyMedium,
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkTextField(
              controller: _controller,
              label: 'Voucher code',
              hintText: 'Enter promo code e.g. SAVE50',
              leadingIcon: Icons.confirmation_number_outlined,
              errorText: _errorText,
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: Tsl7tkSpacing.lg),
            Tsl7tkButton(
              label: 'Apply voucher',
              variant: Tsl7tkButtonVariant.accent,
              isFullWidth: true,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}

class _GotACodeCard extends StatelessWidget {
  const _GotACodeCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Tsl7tkColors.lightGray,
      borderRadius: Tsl7tkRadius.cardBorder,
      child: InkWell(
        onTap: onTap,
        borderRadius: Tsl7tkRadius.cardBorder,
        child: Container(
          padding: Tsl7tkSpacing.cardPadding,
          decoration: BoxDecoration(
            borderRadius: Tsl7tkRadius.cardBorder,
            border: Border.all(color: Tsl7tkColors.chipBorder, width: 1),
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Tsl7tkColors.infoBackground,
                  borderRadius: Tsl7tkRadius.buttonBorder,
                ),
                child: const Icon(
                  Icons.confirmation_number_outlined,
                  color: Tsl7tkColors.navy,
                  size: Tsl7tkSizes.iconSize,
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text('Got a code?', style: Tsl7tkTypography.title),
                    const SizedBox(height: Tsl7tkSpacing.xs),
                    Text(
                      'Add your code and save',
                      style: Tsl7tkTypography.bodyMedium.copyWith(
                        color: Tsl7tkColors.charcoal.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Add',
                style: Tsl7tkTypography.labelLarge.copyWith(
                  color: Tsl7tkColors.darkRed,
                ),
              ),
              const SizedBox(width: Tsl7tkSpacing.xs),
              const Icon(
                Icons.chevron_right_rounded,
                color: Tsl7tkColors.darkRed,
                size: Tsl7tkSizes.iconSize,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
