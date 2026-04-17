import 'package:flutter/material.dart';

class InfoRow extends StatelessWidget {
  final String label;
  final String primary;
  final String? secondary;

  const InfoRow({
    super.key,
    required this.label,
    required this.primary,
    this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFFB0B0B5),
                fontSize: 17,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                primary,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (secondary != null) ...[
                const SizedBox(height: 2),
                Text(
                  secondary!,
                  style: const TextStyle(
                    color: Color(0xFFB0B0B5),
                    fontSize: 14,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
