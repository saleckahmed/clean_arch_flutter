//!data_connection_checker_tv
import 'package:data_connection_checker_tv/data_connection_checker.dart';

abstract class Connection {
  Future<bool>? get isConnected;
}

class ConnectionImpl implements Connection {
  final DataConnectionChecker connectionChecker;

  ConnectionImpl(this.connectionChecker);

  @override
  Future<bool> get isConnected => connectionChecker.hasConnection;
}