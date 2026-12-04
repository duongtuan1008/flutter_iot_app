import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

class AppBottomBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const AppBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  static const Color _primaryColor = Color(0xFF0866E9);

  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.bar_chart_rounded,
    Icons.notifications_rounded,
    Icons.settings_rounded,
  ];

  static const List<String> _labels = [
    'Trang chủ',
    'Thống kê',
    'Thông báo',
    'Cài đặt',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 14,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          children: List.generate(_icons.length, (index) {
            final bool isSelected = selectedIndex == index;

            return Expanded(
              child: Semantics(
                button: true,
                selected: isSelected,
                label: _labels[index],
                child: InkWell(
                  onTap: () => onTap(index),
                  borderRadius: BorderRadius.circular(16),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.easeInOutCubic,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? _primaryColor.withOpacity(0.09)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedScale(
                          scale: isSelected ? 1.08 : 1.0,
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeOutCubic,
                          child: Icon(
                            _icons[index],
                            size: 24,
                            color: isSelected
                                ? _primaryColor
                                : Colors.blueGrey,
                          ),
                        ),

                        const SizedBox(height: 4),

                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeInOut,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? _primaryColor
                                : Colors.blueGrey,
                          ),
                          child: Text(
                            _labels[index],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        const SizedBox(height: 4),

                        AnimatedContainer(
                          duration: const Duration(milliseconds: 280),
                          curve: Curves.easeInOutCubic,
                          height: 3,
                          width: isSelected ? 22 : 0,
                          decoration: BoxDecoration(
                            color: _primaryColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

/// Preview riêng để xem taskbar trong Flutter Widget Preview.
@Preview(name: 'App Bottom Bar')
Widget appBottomBarPreview() {
  return const MaterialApp(
    home: Scaffold(
      body: Center(
        child: Text('Nội dung trang'),
      ),
      bottomNavigationBar: AppBottomBar(
        selectedIndex: 0,
        onTap: _previewOnTap,
      ),
    ),
  );
}

void _previewOnTap(int index) {}