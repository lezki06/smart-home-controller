import 'connectable.dart';

abstract class SmartDevice implements Connectable {
  String name;
  String location;
  bool _isConnected;

  static int deviceCount = 0;

  static String getDeviceCountInfo() {
    return 'Total devices created: $deviceCount';
  }

  SmartDevice(this.name, this.location) : _isConnected = false {
    deviceCount++;
  }

  SmartDevice.unnamed()
      : name = 'Unknown Device',
        location = 'Unknown',
        _isConnected = false {
    deviceCount++;
  }

  String getStatus();
  void performAction();

  @override
  bool get isConnected => _isConnected;

  @override
  void connect() {
    _isConnected = true;
  }

  @override
  void disconnect() {
    _isConnected = false;
  }

  @override
  String get connectionStatus =>
      _isConnected ? 'Connected' : 'Disconnected';
}
