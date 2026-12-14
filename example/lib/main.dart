import 'package:flutter/material.dart';
import 'package:nawa_mobile_app_ui/nawa_mobile_app_ui.dart';

void main() {
  runApp(const NawaShowcaseApp());
}

class NawaShowcaseApp extends StatefulWidget {
  const NawaShowcaseApp({super.key});

  @override
  State<NawaShowcaseApp> createState() => _NawaShowcaseAppState();
}

class _NawaShowcaseAppState extends State<NawaShowcaseApp> {
  ThemeMode _themeMode = ThemeMode.light;
  bool _isRtl = false;
  bool _useCustomBrand = false;

  static final _customBrand = NawaBrandConfig(
    borderRadius: 14.0,
    lightColors: NawaBrandColors.light(
      primary: const Color(0xFF1B6B4A),
      secondary: const Color(0xFFF59E0B),
    ),
    darkColors: NawaBrandColors.dark(
      primary: const Color(0xFF34D399),
      secondary: const Color(0xFFFBBF24),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final brand = _useCustomBrand ? _customBrand : null;
    final labels = _isRtl
        ? const NawaLabels()
        : const NawaLabels(
            confirm: 'Confirm',
            cancel: 'Cancel',
            close: 'Close',
            retry: 'Retry',
            loading: 'Loading...',
          );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nawa UI Showcase',
      themeMode: _themeMode,
      theme: NawaTheme.light(brand: brand),
      darkTheme: NawaTheme.dark(brand: brand),
      builder: (context, child) {
        return Directionality(
          textDirection: _isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: ShowcaseScreen(
        themeMode: _themeMode,
        isRtl: _isRtl,
        useCustomBrand: _useCustomBrand,
        labels: labels,
        onToggleTheme: () => setState(() {
          _themeMode = _themeMode == ThemeMode.light
              ? ThemeMode.dark
              : ThemeMode.light;
        }),
        onToggleDirection: () => setState(() => _isRtl = !_isRtl),
        onToggleBrand: () => setState(() => _useCustomBrand = !_useCustomBrand),
      ),
    );
  }
}

class ShowcaseScreen extends StatelessWidget {
  final ThemeMode themeMode;
  final bool isRtl;
  final bool useCustomBrand;
  final NawaLabels labels;
  final VoidCallback onToggleTheme;
  final VoidCallback onToggleDirection;
  final VoidCallback onToggleBrand;

  const ShowcaseScreen({
    super.key,
    required this.themeMode,
    required this.isRtl,
    required this.useCustomBrand,
    required this.labels,
    required this.onToggleTheme,
    required this.onToggleDirection,
    required this.onToggleBrand,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isRtl ? 'معرض Nawa UI' : 'Nawa UI Showcase'),
        actions: [
          NawaIconButton(
            icon: themeMode == ThemeMode.light
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined,
            tooltip: isRtl ? 'تبديل الوضع' : 'Toggle Theme',
            onPressed: onToggleTheme,
          ),
          const NawaGap.xs(),
          NawaIconButton(
            icon: Icons.translate,
            tooltip: isRtl ? 'English (LTR)' : 'العربية (RTL)',
            onPressed: onToggleDirection,
          ),
          const NawaGap.xs(),
          NawaIconButton(
            icon: Icons.palette_outlined,
            tooltip: isRtl ? 'تبديل الهوية' : 'Toggle Brand',
            color: useCustomBrand ? context.nawaColors.primary : null,
            onPressed: onToggleBrand,
          ),
          const NawaGap.sm(),
        ],
      ),
      body: ListView(
        padding: NawaSpacing.pagePadding,
        children: [
          _SectionTitle(isRtl ? 'الأزرار (Buttons)' : 'Buttons'),
          const NawaGap.sm(),
          NawaCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: NawaSpacing.sm,
                  runSpacing: NawaSpacing.sm,
                  children: [
                    NawaButton.primary(
                      label: isRtl ? 'أساسي' : 'Primary',
                      onPressed: () {},
                    ),
                    NawaButton.secondary(
                      label: isRtl ? 'ثانوي' : 'Secondary',
                      onPressed: () {},
                    ),
                    NawaButton.outline(
                      label: isRtl ? 'محدد' : 'Outline',
                      onPressed: () {},
                    ),
                    NawaButton.ghost(
                      label: isRtl ? 'شفاف' : 'Ghost',
                      onPressed: () {},
                    ),
                    NawaButton.danger(
                      label: isRtl ? 'حذف' : 'Danger',
                      onPressed: () {},
                    ),
                  ],
                ),
                const NawaGap.md(),
                Wrap(
                  spacing: NawaSpacing.sm,
                  runSpacing: NawaSpacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    NawaButton.primary(
                      label: 'SM',
                      size: NawaSize.sm,
                      onPressed: () {},
                    ),
                    NawaButton.primary(
                      label: 'MD',
                      size: NawaSize.md,
                      onPressed: () {},
                    ),
                    NawaButton.primary(
                      label: 'LG',
                      size: NawaSize.lg,
                      onPressed: () {},
                    ),
                    const NawaButton.primary(
                      label: 'Loading',
                      isLoading: true,
                    ),
                    const NawaButton.outline(
                      label: 'Disabled',
                      onPressed: null,
                    ),
                    NawaIconButton(
                      icon: Icons.favorite_border,
                      tooltip: 'Icon Button',
                      onPressed: () {},
                    ),
                  ],
                ),
                const NawaGap.md(),
                NawaButton.primary(
                  label: isRtl ? 'عرض كامل (Column)' : 'Expanded in Column',
                  isExpanded: true,
                  onPressed: () {},
                ),
                const NawaGap.sm(),
                Row(
                  children: [
                    Expanded(
                      child: NawaButton.outline(
                        label: labels.cancel,
                        isExpanded: true,
                        onPressed: () {},
                      ),
                    ),
                    const NawaGap.sm(),
                    Expanded(
                      child: NawaButton.primary(
                        label: labels.confirm,
                        isExpanded: true,
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const NawaGap.lg(),
          _SectionTitle(isRtl ? 'حقول الإدخال (Inputs)' : 'Inputs'),
          const NawaGap.sm(),
          NawaCard(
            child: Column(
              children: [
                NawaTextField(
                  label: isRtl ? 'الاسم الكامل' : 'Full Name',
                  hint: isRtl ? 'أدخل الاسم' : 'Enter your name',
                ),
                const NawaGap.md(),
                NawaTextField(
                  label: isRtl ? 'البريد الإلكتروني' : 'Email',
                  hint: 'name@example.com',
                  prefixIcon: Icons.email_outlined,
                ),
                const NawaGap.md(),
                NawaTextField(
                  label: isRtl ? 'حقل معطل' : 'Disabled Field',
                  hint: isRtl ? 'غير متاح' : 'Unavailable',
                  enabled: false,
                ),
              ],
            ),
          ),
          const NawaGap.lg(),
          _SectionTitle(isRtl ? 'التغذية الراجعة (Feedback)' : 'Feedback'),
          const NawaGap.sm(),
          NawaCard(
            child: Wrap(
              spacing: NawaSpacing.sm,
              runSpacing: NawaSpacing.sm,
              children: [
                NawaButton.primary(
                  label: isRtl ? 'نجاح' : 'Success',
                  size: NawaSize.sm,
                  onPressed: () => context.showNawaSuccess(
                    isRtl ? 'تم الحفظ بنجاح!' : 'Saved successfully!',
                  ),
                ),
                NawaButton.danger(
                  label: isRtl ? 'خطأ' : 'Error',
                  size: NawaSize.sm,
                  onPressed: () => context.showNawaError(
                    isRtl ? 'حدث خطأ ما' : 'Something went wrong',
                  ),
                ),
                NawaButton.outline(
                  label: isRtl ? 'معلومة' : 'Info',
                  size: NawaSize.sm,
                  onPressed: () => context.showNawaInfo(
                    isRtl ? 'جاري المزامنة...' : 'Syncing data...',
                  ),
                ),
                NawaButton.secondary(
                  label: 'Dialog',
                  size: NawaSize.sm,
                  onPressed: () async {
                    final confirmed = await NawaDialog.confirm(
                      context,
                      title: isRtl ? 'تأكيد الإجراء' : 'Confirm Action',
                      message: isRtl
                          ? 'هل أنت متأكد من المتابعة؟'
                          : 'Are you sure you want to continue?',
                      labels: labels,
                    );
                    if (confirmed == true && context.mounted) {
                      context.showNawaSuccess(
                        isRtl ? 'تم التأكيد' : 'Confirmed',
                      );
                    }
                  },
                ),
                NawaButton.ghost(
                  label: 'BottomSheet',
                  size: NawaSize.sm,
                  onPressed: () {
                    NawaBottomSheet.show(
                      context,
                      title: isRtl ? 'إدخال سريع' : 'Quick Input',
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          NawaTextField(
                            label: isRtl ? 'ملاحظة' : 'Note',
                            hint: isRtl ? 'اكتب هنا...' : 'Type here...',
                          ),
                          const NawaGap.md(),
                          NawaButton.primary(
                            label: labels.confirm,
                            isExpanded: true,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const NawaGap.lg(),
          _SectionTitle(
            isRtl ? 'التخطيط والعرض (Layout & Display)' : 'Layout & Display',
          ),
          const NawaGap.sm(),
          NawaCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Wrap(
                  spacing: NawaSpacing.sm,
                  runSpacing: NawaSpacing.sm,
                  children: [
                    NawaBadge(label: 'Neutral'),
                    NawaBadge(label: 'Primary', tone: NawaBadgeTone.primary),
                    NawaBadge(label: 'Success', tone: NawaBadgeTone.success),
                    NawaBadge(label: 'Warning', tone: NawaBadgeTone.warning),
                    NawaBadge(label: 'Error', tone: NawaBadgeTone.error),
                    NawaBadge(label: 'Info', tone: NawaBadgeTone.info),
                  ],
                ),
                const NawaGap.lg(),
                NawaLoading(message: labels.loading),
                const NawaGap.lg(),
                NawaEmptyState(
                  icon: Icons.inbox_outlined,
                  title: isRtl ? 'لا توجد عناصر' : 'No Items Found',
                  subtitle: isRtl
                      ? 'ابدأ بإضافة عنصر جديد'
                      : 'Start by adding a new item',
                  actionLabel: labels.retry,
                  onAction: () => context.showNawaInfo(
                    isRtl ? 'تم التحديث' : 'Refreshed',
                  ),
                ),
              ],
            ),
          ),
          const NawaGap.xl(),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text, style: context.nawaText.titleLarge);
  }
}
