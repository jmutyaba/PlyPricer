class PricingInputs {
  double dollarRate;
  double thicknessMm;
  double factoryPriceUsd;
  double factoryWeightKg;
  double profitUsd;
  double marketPricePerCubicUsd;
  double destinationCifUsd;
  double inlandTransportUsd;
  double seaFreightUsd;

  PricingInputs({
    this.dollarRate = 3750.0,
    this.thicknessMm = 18.0,
    this.factoryPriceUsd = 12.0,
    this.factoryWeightKg = 34.0,
    this.profitUsd = 7.0,
    this.marketPricePerCubicUsd = 422.0,
    this.destinationCifUsd = 25.0,
    this.inlandTransportUsd = 1750.0,
    this.seaFreightUsd = 2150.0,
  });
}

class ContainerConstants {
  static const double emptyWeightKg = 3750;
  static const double cargoWeightKg = 26000;
  static const double sheetLengthMm = 2440;
  static const double sheetWidthMm = 1220;
}

class PricingResults {
  final PricingInputs i;
  PricingResults(this.i);

  double get totalFreightUsd => i.inlandTransportUsd + i.seaFreightUsd;

  double get volumePerPcM3 =>
      (ContainerConstants.sheetLengthMm / 1000) *
      (ContainerConstants.sheetWidthMm / 1000) *
      (i.thicknessMm / 1000);

  double get pcPerCubic => volumePerPcM3 == 0 ? 0 : 1 / volumePerPcM3;

  double get kgPerCubic =>
      volumePerPcM3 == 0 ? 0 : i.factoryWeightKg / volumePerPcM3;

  double get pcPerContainer => i.factoryWeightKg == 0
      ? 0
      : ContainerConstants.cargoWeightKg / i.factoryWeightKg;

  double get freightPerPcUsd =>
      pcPerContainer == 0 ? 0 : totalFreightUsd / pcPerContainer;

  double get factoryPlusFreightPerPcUsd =>
      i.factoryPriceUsd + freightPerPcUsd;

  double get materialCubicsPerContainer => pcPerContainer * volumePerPcM3;

  double get totalProfitUsd => i.profitUsd * pcPerContainer;

  double get myCifPerPcUsd => factoryPlusFreightPerPcUsd + i.profitUsd;

  double get totalCifUsd => myCifPerPcUsd * pcPerContainer;

  double get myPricePerCubicUsd => myCifPerPcUsd * pcPerCubic;

  double get differencePricePerCubicUsd =>
      i.marketPricePerCubicUsd - myPricePerCubicUsd;

  double get cifDifferencePerPcUsd => i.destinationCifUsd - myCifPerPcUsd;

  double get totalCifDifferenceUsd => cifDifferencePerPcUsd * pcPerContainer;
}
