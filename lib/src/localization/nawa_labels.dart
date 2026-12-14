import 'package:flutter/foundation.dart';

/// Customizable default UI labels for Nawa components.
/// Host apps can override any label for localization or tone.
@immutable
class NawaLabels {
  final String confirm;
  final String cancel;
  final String close;
  final String retry;
  final String loading;

  const NawaLabels({
    this.confirm = 'تأكيد',
    this.cancel = 'إلغاء',
    this.close = 'إغلاق',
    this.retry = 'حاول مجدداً',
    this.loading = 'جاري التحميل...',
  });

  NawaLabels copyWith({
    String? confirm,
    String? cancel,
    String? close,
    String? retry,
    String? loading,
  }) {
    return NawaLabels(
      confirm: confirm ?? this.confirm,
      cancel: cancel ?? this.cancel,
      close: close ?? this.close,
      retry: retry ?? this.retry,
      loading: loading ?? this.loading,
    );
  }
}
