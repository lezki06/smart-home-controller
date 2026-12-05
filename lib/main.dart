import 'package:flutter/material.dart';
import 'models/smart_device.dart';
import 'models/smart_light.dart';
import 'models/thermostat.dart';
import 'models/smart_speaker.dart';

class AppColors {
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color darkRed = Color(0xFFB71C1C);
  static const Color lightRed = Color(0xFFEF5350);
  static const Color accentRed = Color(0xFFFF8A80);
  static const Color offWhite = Color(0xFFFAF6F3);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color warmGrey = Color(0xFF5D4E46);
  static const Color lightGrey = Color(0xFFBDB3AD);
  static const Color lightAccent = Color(0xFFFFF3E0);
  static const Color thermoAccent = Color(0xFFE3F2FD);
  static const Color speakerAccent = Color(0xFFF3E5F5);
}

void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Home Controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: AppColors.primaryRed,
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.offWhite,
        sliderTheme: SliderThemeData(
          activeTrackColor: AppColors.primaryRed,
          thumbColor: AppColors.primaryRed,
          overlayColor: AppColors.primaryRed.withOpacity(0.15),
          inactiveTrackColor: AppColors.lightGrey.withOpacity(0.4),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primaryRed;
            }
            return AppColors.lightGrey;
          }),
          trackColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.accentRed.withOpacity(0.5);
            }
            return AppColors.lightGrey.withOpacity(0.3);
          }),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final SmartLight livingRoomLight;
  late final Thermostat hallThermostat;
  late final SmartSpeaker bedroomSpeaker;
  late final SmartLight kitchenLight;
  late final Thermostat livingRoomThermostat;

  @override
  void initState() {
    super.initState();

    SmartDevice.deviceCount = 0;

    livingRoomLight = SmartLight('Living Room Light', 'Living Room',
        isOn: true, brightness: 75);
    livingRoomLight.connect();

    hallThermostat = Thermostat('Hall Thermostat', 'Hallway',
        currentTemperature: 21.5, targetTemperature: 24.0);
    hallThermostat.connect();
    hallThermostat.scheduleAt('08:00');

    bedroomSpeaker = SmartSpeaker('Bedroom Speaker', 'Bedroom',
        volume: 40, currentTrack: 'Lofi Hip Hop Radio');
    bedroomSpeaker.connect();
    bedroomSpeaker.scheduleAt('22:00');

    kitchenLight = SmartLight.defaultLight();
    kitchenLight.connect();

    livingRoomThermostat = Thermostat.defaultThermostat();
    livingRoomThermostat.connect();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildGradientAppBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                _buildDashboardSummary(),
                const SizedBox(height: 20),
                _buildSectionHeader('Smart Lights', Icons.lightbulb_rounded,
                    Colors.amber[700]!),
                const SizedBox(height: 10),
                _buildSmartLightCard(livingRoomLight),
                const SizedBox(height: 12),
                _buildSmartLightCard(kitchenLight),
                const SizedBox(height: 24),
                _buildSectionHeader(
                    'Thermostats', Icons.thermostat_rounded, Colors.blue[600]!),
                const SizedBox(height: 10),
                _buildThermostatCard(hallThermostat),
                const SizedBox(height: 12),
                _buildThermostatCard(livingRoomThermostat),
                const SizedBox(height: 24),
                _buildSectionHeader('Smart Speakers',
                    Icons.speaker_group_rounded, Colors.deepPurple),
                const SizedBox(height: 10),
                _buildSmartSpeakerCard(bedroomSpeaker),
                const SizedBox(height: 16),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildGradientAppBar() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        bottom: 16,
        left: 20,
        right: 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkRed, AppColors.primaryRed, AppColors.lightRed],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x40B71C1C),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.home_rounded, color: Colors.white, size: 30),
          SizedBox(width: 12),
          Text(
            'Smart Home Controller',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardSummary() {
    final allDevices = [
      livingRoomLight,
      kitchenLight,
      hallThermostat,
      livingRoomThermostat,
      bedroomSpeaker,
    ];
    final connectedCount = allDevices.where((d) => d.isConnected).length;
    final activeCount = [
      if (livingRoomLight.isOn) livingRoomLight,
      if (kitchenLight.isOn) kitchenLight,
      if (bedroomSpeaker.isPlaying) bedroomSpeaker,
    ].length;

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildSummaryItem(
            Icons.devices_rounded,
            '${SmartDevice.deviceCount}',
            'Total',
            AppColors.primaryRed,
          ),
          _buildSummaryDivider(),
          _buildSummaryItem(
            Icons.wifi_rounded,
            '$connectedCount',
            'Connected',
            Colors.green[600]!,
          ),
          _buildSummaryDivider(),
          _buildSummaryItem(
            Icons.power_settings_new_rounded,
            '$activeCount',
            'Active',
            Colors.orange[700]!,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(
      IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.warmGrey,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.lightGrey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryDivider() {
    return Container(
      height: 50,
      width: 1,
      color: AppColors.lightGrey.withOpacity(0.4),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.warmGrey,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 1.5,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.4), Colors.transparent],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSmartLightCard(SmartLight light) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          color: AppColors.cardWhite,
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  width: 5,
                  decoration: BoxDecoration(
                    color: light.isOn ? Colors.amber[700] : AppColors.lightGrey,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: light.isOn
                                    ? AppColors.lightAccent
                                    : Colors.grey[100],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                light.isOn
                                    ? Icons.lightbulb_rounded
                                    : Icons.lightbulb_outline_rounded,
                                color:
                                    light.isOn ? Colors.amber[700] : Colors.grey,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    light.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.warmGrey,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined,
                                          size: 13, color: AppColors.lightGrey),
                                      const SizedBox(width: 3),
                                      Text(
                                        light.location,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.lightGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            _buildConnectionChip(light),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatusRow(light.getStatus()),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Power',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AppColors.warmGrey,
                              ),
                            ),
                            Switch(
                              value: light.isOn,
                              onChanged: (value) {
                                setState(() {
                                  light.performAction();
                                });
                              },
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            const Icon(Icons.brightness_low_rounded,
                                size: 18, color: AppColors.lightGrey),
                            Expanded(
                              child: Slider(
                                value: light.brightness.toDouble(),
                                min: 0,
                                max: 100,
                                divisions: 20,
                                label: '${light.brightness}%',
                                onChanged: light.isOn
                                    ? (value) {
                                        setState(() {
                                          light.brightness = value.toInt();
                                        });
                                      }
                                    : null,
                              ),
                            ),
                            const Icon(Icons.brightness_high_rounded,
                                size: 18, color: AppColors.lightGrey),
                            const SizedBox(width: 4),
                            Text(
                              '${light.brightness}%',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.warmGrey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThermostatCard(Thermostat thermostat) {
    final isHeating =
        thermostat.currentTemperature < thermostat.targetTemperature;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          color: AppColors.cardWhite,
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  width: 5,
                  color: isHeating ? Colors.orange[400] : Colors.blue[400],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.thermoAccent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.thermostat_rounded,
                                color: isHeating
                                    ? Colors.orange[600]
                                    : Colors.blue[600],
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    thermostat.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.warmGrey,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined,
                                          size: 13, color: AppColors.lightGrey),
                                      const SizedBox(width: 3),
                                      Text(
                                        thermostat.location,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.lightGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            _buildConnectionChip(thermostat),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatusRow(thermostat.getStatus()),
                        const SizedBox(height: 4),
                        _buildScheduleRow(thermostat),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 8),
                          decoration: BoxDecoration(
                            color: AppColors.offWhite,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTempButton(
                                Icons.remove_rounded,
                                () =>
                                    setState(() => thermostat.decreaseTarget()),
                              ),
                              const SizedBox(width: 20),
                              Column(
                                children: [
                                  Text(
                                    'Target',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.lightGrey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '${thermostat.targetTemperature.toStringAsFixed(1)}°C',
                                    style: const TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.warmGrey,
                                    ),
                                  ),
                                  Text(
                                    'Current: ${thermostat.currentTemperature.toStringAsFixed(1)}°C',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.lightGrey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 20),
                              _buildTempButton(
                                Icons.add_rounded,
                                () =>
                                    setState(() => thermostat.increaseTarget()),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                thermostat.performAction();
                              });
                            },
                            icon: const Icon(Icons.check_rounded, size: 18),
                            label: const Text('Apply Temperature'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryRed,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTempButton(IconData icon, VoidCallback onPressed) {
    return Material(
      color: AppColors.cardWhite,
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, color: AppColors.primaryRed, size: 24),
        ),
      ),
    );
  }

  Widget _buildSmartSpeakerCard(SmartSpeaker speaker) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Container(
          color: AppColors.cardWhite,
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  width: 5,
                  color: speaker.isPlaying
                      ? Colors.deepPurple
                      : AppColors.lightGrey,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.speakerAccent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                speaker.isPlaying
                                    ? Icons.speaker_group_rounded
                                    : Icons.speaker_group_outlined,
                                color: speaker.isPlaying
                                    ? Colors.deepPurple
                                    : Colors.grey,
                                size: 26,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    speaker.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.warmGrey,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined,
                                          size: 13, color: AppColors.lightGrey),
                                      const SizedBox(width: 3),
                                      Text(
                                        speaker.location,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.lightGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            _buildConnectionChip(speaker),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildStatusRow(speaker.getStatus()),
                        const SizedBox(height: 4),
                        _buildScheduleRow(speaker),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 12),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: AppColors.speakerAccent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                speaker.isPlaying ? 'NOW PLAYING' : 'TRACK',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.deepPurple[300],
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        speaker.previousTrack();
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurple
                                            .withOpacity(0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.skip_previous_rounded,
                                        size: 20,
                                        color: Colors.deepPurple[700],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          speaker.currentTrack,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.deepPurple[800],
                                          ),
                                          textAlign: TextAlign.center,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '${speaker.currentTrackIndex + 1} / ${speaker.trackList.length}',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Colors.deepPurple[300],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        speaker.nextTrack();
                                      });
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurple
                                            .withOpacity(0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.skip_next_rounded,
                                        size: 20,
                                        color: Colors.deepPurple[700],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Center(
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                if (speaker.isPlaying)
                                  BoxShadow(
                                    color: Colors.deepPurple
                                        .withOpacity(0.3),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                              ],
                            ),
                            child: FloatingActionButton(
                              onPressed: () {
                                setState(() {
                                  speaker.performAction();
                                });
                              },
                              backgroundColor: speaker.isPlaying
                                  ? Colors.deepPurple
                                  : AppColors.lightGrey,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              child: Icon(
                                speaker.isPlaying
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                size: 32,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            const Icon(Icons.volume_down_rounded,
                                size: 20, color: AppColors.lightGrey),
                            Expanded(
                              child: Slider(
                                value: speaker.volume.toDouble(),
                                min: 0,
                                max: 100,
                                divisions: 20,
                                label: '${speaker.volume}%',
                                onChanged: (value) {
                                  setState(() {
                                    speaker.volume = value.toInt();
                                  });
                                },
                              ),
                            ),
                            const Icon(Icons.volume_up_rounded,
                                size: 20, color: AppColors.lightGrey),
                            const SizedBox(width: 4),
                            Text(
                              '${speaker.volume}%',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.warmGrey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConnectionChip(SmartDevice device) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (device.isConnected) {
            device.disconnect();
          } else {
            device.connect();
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: device.isConnected
              ? Colors.green.withOpacity(0.1)
              : Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: device.isConnected
                ? Colors.green.withOpacity(0.3)
                : Colors.red.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              device.isConnected ? Icons.wifi_rounded : Icons.wifi_off_rounded,
              size: 13,
              color: device.isConnected ? Colors.green[700] : Colors.red[700],
            ),
            const SizedBox(width: 4),
            Text(
              device.connectionStatus,
              style: TextStyle(
                fontSize: 10,
                color:
                    device.isConnected ? Colors.green[800] : Colors.red[800],
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String status) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: status.toLowerCase().contains('off') ||
                    status.toLowerCase().contains('paused')
                ? AppColors.lightGrey
                : Colors.green[500],
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          status,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.warmGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleRow(dynamic device) {
    final isScheduled = device.isScheduled as bool;
    final scheduleStatus = device.scheduleStatus as String;

    return Row(
      children: [
        Icon(
          isScheduled ? Icons.alarm_on_rounded : Icons.alarm_off_rounded,
          size: 14,
          color: isScheduled ? AppColors.primaryRed : AppColors.lightGrey,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            scheduleStatus,
            style: TextStyle(
              fontSize: 12,
              color: isScheduled ? AppColors.warmGrey : AppColors.lightGrey,
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              if (isScheduled) {
                device.cancelSchedule();
              } else {
                device.scheduleAt('08:00');
              }
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: isScheduled
                  ? AppColors.primaryRed.withOpacity(0.1)
                  : AppColors.offWhite,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isScheduled ? 'Cancel' : 'Schedule',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryRed,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.darkRed, AppColors.primaryRed],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Color(0x30B71C1C),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.devices_rounded, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Text(
            SmartDevice.getDeviceCountInfo(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
