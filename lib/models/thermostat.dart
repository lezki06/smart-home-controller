import 'smart_device.dart';
import 'schedulable.dart';

class Thermostat extends SmartDevice with Schedulable {
  double currentTemperature;
  double targetTemperature;

  Thermostat(
    super.name,
    super.location, {
    this.currentTemperature = 22.0,
    this.targetTemperature = 24.0,
  });

  Thermostat.defaultThermostat()
      : currentTemperature = 20.0,
        targetTemperature = 22.0,
        super.unnamed() {
    name = 'Living Room Thermostat';
    location = 'Living Room';
  }

  @override
  String getStatus() {
    return '${currentTemperature.toStringAsFixed(1)}°C → ${targetTemperature.toStringAsFixed(1)}°C';
  }

  @override
  void performAction() {
    currentTemperature = targetTemperature;
  }

  void increaseTarget() {
    if (targetTemperature < 35) {
      targetTemperature += 0.5;
    }
  }

  void decreaseTarget() {
    if (targetTemperature > 10) {
      targetTemperature -= 0.5;
    }
  }
}
