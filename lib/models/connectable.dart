abstract class Connectable {
  bool get isConnected;
  void connect();
  void disconnect();
  String get connectionStatus;
}
