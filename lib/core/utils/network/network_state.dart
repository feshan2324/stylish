part of 'network_cubit.dart';

/// Immutable value object representing the network connectivity state.
///
/// `NetworkStatus` is a small, serializable-friendly container used by
/// [NetworkCubit] to expose whether the device currently has an active
/// network connection. The class is intentionally lightweight — it simply
/// wraps a [ConnectivityStatus] enum value and provides a clear, typed
/// representation of connectivity for consumers (UI, services, and tests).
///
/// Example usage:
/// ```dart
/// final status = NetworkStatus(ConnectivityStatus.connected);
/// if (status.isConnected) {
///   // perform network operations
/// }
/// ```
final class NetworkStatus {
  /// Creates a new [NetworkStatus] wrapping the provided [ConnectivityStatus].
  const NetworkStatus(this.status);

  /// The underlying connectivity status value.
  ///
  /// Use this when you need the raw enum (for serialization, comparisons,
  /// or passing into APIs). For convenience use the boolean getters
  /// `isConnected` and `isDisconnected`.
  final ConnectivityStatus status;

  /// True when the device is considered online (WiFi or mobile data).
  bool get isConnected => status == ConnectivityStatus.connected;

  /// True when the device is considered offline.
  bool get isDisconnected => status == ConnectivityStatus.disconnected;

  @override
  String toString() => 'NetworkStatus(status: $status)';
}
