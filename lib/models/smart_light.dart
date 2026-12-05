import 'smart_device.dart';

class SmartLight extends SmartDevice {
  bool isOn;
  int brightness;

  SmartLight(super.name, super.location, {this.isOn = false, this.brightness = 50});

  SmartLight.defaultLight()
      : isOn = false,
        brightness = 70,
        super.unnamed() {
    name = 'Kitchen Light';
    location = 'Kitchen';
  }

  @override
  String getStatus() {
    if (isOn) {
      return 'On • Brightness: $brightness%';
    }
    return 'Off';
  }

  @override
  void performAction() {
    isOn = !isOn;
  }
}
