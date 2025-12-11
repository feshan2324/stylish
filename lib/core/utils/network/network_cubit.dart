import 'package:stylish/core/constants/exports.dart';

part 'network_state.dart';

/// A [Cubit] that monitors device network connectivity and exposes a
/// [NetworkStatus] state.
///
/// This cubit listens to `Connectivity().onConnectivityChanged` and emits a
/// lightweight [NetworkStatus] representing whether the device is currently
/// connected or disconnected. It also performs an initial connectivity check
/// when constructed to populate the initial state.
class NetworkCubit extends Cubit<NetworkStatus> {
  /// Creates a [NetworkCubit] and starts listening to connectivity changes.
  NetworkCubit() : super(const NetworkStatus(ConnectivityStatus.connected)) {
    unawaited(_checkInitialConnection());
    _subscription = _connectivity.onConnectivityChanged.listen(_updateStatus);
  }

  final Connectivity _connectivity = Connectivity();

  // The connectivity stream shape may vary across platforms and package
  // versions: some emit a single ConnectivityResult per event while others
  // may emit a List<ConnectivityResult>. Use a dynamic subscription type to
  // avoid static type conflicts and normalize payloads in the handler.
  late StreamSubscription<dynamic> _subscription;

  /// Performs an initial connectivity check and emits the corresponding
  /// [NetworkStatus].
  Future<void> _checkInitialConnection() async {
    final dynamic results = await _connectivity.checkConnectivity();

    // Support both shapes returned by different package versions: a single
    // ConnectivityResult or a List<ConnectivityResult>.
    if (results is ConnectivityResult) {
      if (results == ConnectivityResult.none) {
        emit(const NetworkStatus(ConnectivityStatus.disconnected));
        return;
      }

      emit(const NetworkStatus(ConnectivityStatus.connected));
      return;
    }

    if (results is List<ConnectivityResult>) {
      if (results.contains(ConnectivityResult.none)) {
        emit(const NetworkStatus(ConnectivityStatus.disconnected));
      } else {
        emit(const NetworkStatus(ConnectivityStatus.connected));
      }
      return;
    }

    // Unknown shape: assume connected to avoid incorrectly blocking features.
    emit(const NetworkStatus(ConnectivityStatus.connected));
  }

  /// Handler for connectivity changes.
  ///
  /// The connectivity stream may emit either a single [ConnectivityResult]
  /// or a `List<ConnectivityResult>` depending on platform/version. This
  /// handler accepts a dynamic value and normalizes it before emitting a
  /// [NetworkStatus].
  void _updateStatus(dynamic result) {
    if (result is ConnectivityResult) {
      emit(
        result == ConnectivityResult.none
            ? const NetworkStatus(ConnectivityStatus.disconnected)
            : const NetworkStatus(ConnectivityStatus.connected),
      );
      return;
    }

    if (result is List<ConnectivityResult>) {
      emit(
        result.contains(ConnectivityResult.none)
            ? const NetworkStatus(ConnectivityStatus.disconnected)
            : const NetworkStatus(ConnectivityStatus.connected),
      );
      return;
    }

    emit(const NetworkStatus(ConnectivityStatus.connected));
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
