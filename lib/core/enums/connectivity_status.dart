/// An enumeration representing the network connectivity status of the device.
///
/// This enum defines the possible connectivity states that the application
/// can experience. It is used to determine whether the device has an active
/// network connection and to control app behavior accordingly.
///
/// Connectivity states:
/// - connected: Device has an active internet connection (WiFi or mobile data)
/// - disconnected: Device has no active internet connection
///
/// The ConnectivityStatus enum is typically used with connectivity monitoring
/// services to track network state changes and implement offline-first features
/// such as:
/// - Showing/hiding connection indicators
/// - Enabling/disabling network-dependent features
/// - Queuing requests for later execution
/// - Displaying offline mode UI
///
/// Usage example:
/// ```dart
/// // Check connectivity status
/// if (connectivityStatus == ConnectivityStatus.connected) {
///   // Perform network operations
///   await fetchDataFromServer();
/// } else {
///   // Use cached data or show offline message
///   showOfflineMessage();
/// }
///
/// // Listen to connectivity changes
/// connectivityStream.listen((status) {
///   if (status == ConnectivityStatus.connected) {
///     syncPendingData();
///   }
/// });
/// ```
enum ConnectivityStatus {
  /// Device has an active internet connection.
  ///
  /// This state indicates that the device can communicate with remote servers.
  /// Network requests can be safely initiated and API calls can be made.
  /// This is the normal operating state for online features.
  connected,

  /// Device has no active internet connection.
  ///
  /// This state indicates that the device cannot reach remote servers.
  /// Network-dependent features should be disabled or show cached data.
  /// Implement offline-first functionality to queue operations for later.
  disconnected,
}
