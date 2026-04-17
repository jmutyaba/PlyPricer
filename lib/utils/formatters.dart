import 'package:intl/intl.dart';

final NumberFormat _ugxFmt = NumberFormat.decimalPattern('en_US');

String formatUgx(double v) {
  final sign = v < 0 ? '-' : '';
  return '${sign}UGX ${_ugxFmt.format(v.abs().round())}';
}

String formatUsd(double v, {int decimals = 0}) {
  final sign = v < 0 ? '-' : '';
  final abs = v.abs();
  final fmt = NumberFormat('#,##0${decimals > 0 ? '.${'0' * decimals}' : ''}',
      'en_US');
  return '$sign\$${fmt.format(abs)}';
}

String formatNumber(double v, {int decimals = 2}) {
  return v.toStringAsFixed(decimals);
}
