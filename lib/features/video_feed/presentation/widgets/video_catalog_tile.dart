import 'package:flutter/material.dart';
import 'package:iframe_video_app/features/video_feed/domain/video_item.dart';

/// One row in the video catalog.
final class VideoCatalogTile extends StatelessWidget {
  const VideoCatalogTile({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final VideoItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: t.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: t.colorScheme.outlineVariant, width: 0.5),
            boxShadow: [
              BoxShadow(
                color: t.colorScheme.shadow.withValues(alpha: 0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title,
                      style: t.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: t.colorScheme.onSurface,
                      ),
                    ),
                    if (item.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.textTheme.bodySmall?.copyWith(
                          color: t.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: t.colorScheme.outlineVariant,
                  ),
                  color: t.colorScheme.surfaceContainerHigh,
                ),
                child: Icon(
                  selected ? Icons.pause : Icons.play_arrow,
                  size: 26,
                  color: t.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
