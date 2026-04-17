import 'package:flutter_test/flutter_test.dart';
import 'package:plypricer/models/pricing.dart';

void main() {
  group('PricingResults with default inputs', () {
    final r = PricingResults(PricingInputs());

    test('total freight sums inland and sea', () {
      expect(r.totalFreightUsd, 3900);
    });

    test('volume per piece', () {
      expect(r.volumePerPcM3, closeTo(0.053582, 0.0001));
    });

    test('pieces per cubic', () {
      expect(r.pcPerCubic, closeTo(18.66, 0.02));
    });

    test('pieces per container', () {
      expect(r.pcPerContainer, closeTo(764.71, 0.02));
    });

    test('freight per piece', () {
      expect(r.freightPerPcUsd, closeTo(5.10, 0.02));
    });

    test('my CIF per piece', () {
      expect(r.myCifPerPcUsd, closeTo(24.10, 0.02));
    });

    test('my price per cubic', () {
      expect(r.myPricePerCubicUsd, closeTo(449.77, 0.5));
    });

    test('cif difference per piece', () {
      expect(r.cifDifferencePerPcUsd, closeTo(0.90, 0.02));
    });
  });

  test('inland transport change affects total freight', () {
    final inputs = PricingInputs()..inlandTransportUsd = 2000;
    final r = PricingResults(inputs);
    expect(r.totalFreightUsd, 4150);
  });

  test('sea freight change affects total freight', () {
    final inputs = PricingInputs()..seaFreightUsd = 2500;
    final r = PricingResults(inputs);
    expect(r.totalFreightUsd, 4250);
  });
}
