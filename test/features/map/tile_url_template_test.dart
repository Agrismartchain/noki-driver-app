import 'package:flutter_test/flutter_test.dart';
import 'package:noki_driver_app/features/map/map_view.dart';

/// Unified with noki-customer-app's `test/core/maps/tile_url_template_test.dart`:
/// same fail-closed contract, same resolver behaviour, now on both apps.
void main() {
  test('configured tile URL always wins', () {
    expect(
      resolveTileUrlTemplate(define: 'https://t.example/{z}/{x}/{y}.png', env: 'production'),
      'https://t.example/{z}/{x}/{y}.png',
    );
  });
  test('production and staging fail closed without a tile server', () {
    expect(resolveTileUrlTemplate(define: '', env: 'production'), isNull);
    expect(resolveTileUrlTemplate(define: '', env: 'Staging'), isNull);
  });
  test('development keeps the public default', () {
    expect(resolveTileUrlTemplate(define: '', env: 'development'), contains('tile.openstreetmap.org'));
  });
}
