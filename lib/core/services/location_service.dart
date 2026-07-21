class LocationService {
  Future<String> getCurrentCity() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return 'New Delhi';
  }
}
