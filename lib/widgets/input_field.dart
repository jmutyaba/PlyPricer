import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LabeledInputField extends StatefulWidget {
  final String label;
  final double value;
  final String? trailingText;
  final ValueChanged<double> onChanged;

  const LabeledInputField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.trailingText,
  });

  @override
  State<LabeledInputField> createState() => _LabeledInputFieldState();
}

class _LabeledInputFieldState extends State<LabeledInputField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatValue(widget.value));
  }

  @override
  void didUpdateWidget(covariant LabeledInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final formatted = _formatValue(widget.value);
    if (_controller.text != formatted &&
        (double.tryParse(_controller.text) ?? double.nan) != widget.value) {
      _controller.text = formatted;
    }
  }

  String _formatValue(double v) {
    if (v == v.roundToDouble()) return v.toStringAsFixed(1);
    return v.toString();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(
          color: const Color(0xFF2C2C2E),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              style: const TextStyle(
                color: Color(0xFFB0B0B5),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                    ),
                    decoration: const InputDecoration(
                      isDense: true,
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onChanged: (text) {
                      final parsed = double.tryParse(text);
                      if (parsed != null) widget.onChanged(parsed);
                    },
                  ),
                ),
                if (widget.trailingText != null)
                  Text(
                    widget.trailingText!,
                    style: const TextStyle(
                      color: Color(0xFFB0B0B5),
                      fontSize: 16,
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
