# Smart Home Controller

A Flutter smart-home simulation app built around clean Object-Oriented Programming (OOP) principles in Dart, featuring a red and off-white Material UI and interactive controls for lights, thermostats, and smart speakers.

---

## Key Features

* **Interactive Device Cards:** Toggle switches for smart lights, temperature `+`/`-` controls for thermostats, and volume, track-switching, and play/pause controls for smart speakers.
* **Real-Time Device Counter:** Dynamically tracks and displays the total number of instantiated devices using a `static` counter on `SmartDevice`.
* **Red & Off-White Theme:** Responsive card layout with unified theme tokens.
* **Offline Simulation:** Self-contained in-memory simulation with widget smoke tests.

---

## OOP Architecture & Dart Concepts

| Concept | Implementation in Project |
| :--- | :--- |
| **Abstraction & Inheritance** | Abstract base class `SmartDevice` defines `getStatus()` and `performAction()`, extended by `SmartLight`, `Thermostat`, and `SmartSpeaker` under `lib/models/`. |
| **Constructors** | Both default and named constructors (e.g., `defaultLight()`, `defaultThermostat()`, `defaultSpeaker()`). |
| **Interfaces** | `Connectable` (`connectable.dart`) implemented by `SmartDevice` to manage `connect()` and `disconnect()` states. |
| **Mixins** | `Schedulable` (`schedulable.dart`) applied to `Thermostat` and `SmartSpeaker` for scheduling operations. |
| **Keywords** | `static` (`SmartDevice.deviceCount`), `super` (constructor chaining), and `this` (field scoping). |

---

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/lezki06/smart-home-controller.git
   cd smart-home-controller
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run tests & launch:**
   ```bash
   flutter test
   flutter run
   ```

---

## Screenshots

| 1. Smart Home Controller (Top) | 2. Smart Home Controller (Bottom) |
| :---: | :---: |
| ![Screen Top](./screenshots/screen_top.png) | ![Screen Bottom](./screenshots/screen_bottom.png) |

---

## Verification Checklist

- [x] **Class Hierarchy:** Abstract `SmartDevice` extended by `SmartLight`, `Thermostat`, and `SmartSpeaker`.
- [x] **Object Instantiation:** 5 distinct device instances covering every subclass.
- [x] **Interfaces & Mixins:** `Connectable` and `Schedulable` applied across appropriate device classes.
- [x] **Interactive Controls & Counter:** All card controls update state live and `SmartDevice.deviceCount` reflects total devices.
