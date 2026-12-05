import 'package:flutter/material.dart';

class DeviceCard extends StatelessWidget {
  final String name;
  final String type;
  final String room;
  final bool isOn;
  final ValueChanged<bool> onChanged;

  const DeviceCard({
    super.key,
    required this.name,
    required this.type,
    required this.room,
    required this.isOn,
    required this.onChanged,
  });

  static const Color blue = Color(0xFF0866F5);

  IconData get deviceIcon {
    switch (type) {
      case 'light':
        return Icons.lightbulb_rounded;

      case 'fan':
        return Icons.mode_fan_off_rounded;

      case 'ac':
        return Icons.ac_unit_rounded;

      case 'door':
        return Icons.door_front_door_rounded;

      case 'sensor':
        return Icons.sensors_rounded;

      default:
        return Icons.devices_rounded;
    }
  }

  String get statusText {
    if (type == 'door') {
      return isOn ? 'Đang mở' : 'Đang đóng';
    }

    return isOn ? 'Đang bật' : 'Đang tắt';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 45,
                height: 45,

                decoration: BoxDecoration(
                  color: isOn
                      ? blue.withValues(alpha: 0.12)
                      : const Color(0xFFF4F7FF),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(
                  deviceIcon,
                  color: isOn ? blue : Colors.blueGrey,
                  size: 26,
                ),
              ),

              Switch(
                value: isOn,
                activeThumbColor: blue,
                onChanged: onChanged,
              ),
            ],
          ),

          const Spacer(),

          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF10234F),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            room,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,

            style: const TextStyle(
              fontSize: 12,
              color: Colors.blueGrey,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            statusText,

            style: TextStyle(
              fontSize: 13,
              color: isOn ? blue : Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}