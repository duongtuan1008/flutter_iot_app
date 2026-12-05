class DeviceModel {
  final String id;
  final String name;
  final String type;
  final String deviceId;
  final String room;

  bool isOn;

  DeviceModel({
    required this.id,
    required this.name,
    required this.type,
    required this.deviceId,
    required this.room,
    this.isOn = false,
  });
}