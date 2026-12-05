mixin Schedulable {
  String? _scheduledTime;

  String? get scheduledTime => _scheduledTime;

  bool get isScheduled => _scheduledTime != null;

  void scheduleAt(String time) {
    _scheduledTime = time;
  }

  void cancelSchedule() {
    _scheduledTime = null;
  }

  String get scheduleStatus =>
      isScheduled ? 'Scheduled at $_scheduledTime' : 'Not scheduled';
}
