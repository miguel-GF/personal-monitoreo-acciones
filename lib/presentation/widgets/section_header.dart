import 'package:flutter/material.dart';

import '../text_utils.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {this.description, this.action, super.key});

  final String title;
  final String? description;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 20, 4, 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                repairMojibake(title),
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              if (description != null) ...[
                const SizedBox(height: 3),
                Text(
                  repairMojibake(description!),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
        ?action,
      ],
    ),
  );
}
