import 'package:flutter/material.dart';

import '../models/pricing.dart';
import '../utils/formatters.dart';
import '../widgets/info_row.dart';
import '../widgets/input_field.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PricingInputs inputs = PricingInputs();

  void _update(VoidCallback mutation) {
    setState(mutation);
  }

  @override
  Widget build(BuildContext context) {
    final r = PricingResults(inputs);
    final rate = inputs.dollarRate;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Default'),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.file_download_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.folder_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          _buildInputsSection(),
          _buildContainerSection(r, rate),
          _buildPieceSection(r, rate),
          _buildMyCostingsSection(r, rate),
          _buildDestinationMarketSection(r, rate),
        ],
      ),
    );
  }

  Widget _buildInputsSection() {
    return SectionCard(
      title: 'Inputs',
      children: [
        LabeledInputField(
          label: 'Dollar Rate',
          value: inputs.dollarRate,
          onChanged: (v) => _update(() => inputs.dollarRate = v),
        ),
        LabeledInputField(
          label: 'Thickness (mm)',
          value: inputs.thicknessMm,
          onChanged: (v) => _update(() => inputs.thicknessMm = v),
        ),
        LabeledInputField(
          label: 'Factory Price (\$)',
          value: inputs.factoryPriceUsd,
          trailingText: formatUgx(inputs.factoryPriceUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.factoryPriceUsd = v),
        ),
        LabeledInputField(
          label: 'Factory Weight (Kg)',
          value: inputs.factoryWeightKg,
          onChanged: (v) => _update(() => inputs.factoryWeightKg = v),
        ),
        LabeledInputField(
          label: 'Profit (\$)',
          value: inputs.profitUsd,
          trailingText: formatUgx(inputs.profitUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.profitUsd = v),
        ),
        LabeledInputField(
          label: 'Market Price/Cubic (\$)',
          value: inputs.marketPricePerCubicUsd,
          trailingText:
              formatUgx(inputs.marketPricePerCubicUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.marketPricePerCubicUsd = v),
        ),
        LabeledInputField(
          label: 'Destination Market CIF (\$)',
          value: inputs.destinationCifUsd,
          trailingText: formatUgx(inputs.destinationCifUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.destinationCifUsd = v),
        ),
      ],
    );
  }

  Widget _buildContainerSection(PricingResults r, double rate) {
    return SectionCard(
      title: 'Container Constants',
      children: [
        const InfoRow(label: 'Empty Weight', primary: '3750 kg'),
        const InfoRow(label: 'Cargo Weight', primary: '26000 kg'),
        LabeledInputField(
          label: 'Inland Transport (\$)',
          value: inputs.inlandTransportUsd,
          trailingText:
              formatUgx(inputs.inlandTransportUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.inlandTransportUsd = v),
        ),
        LabeledInputField(
          label: 'Sea Freight (\$)',
          value: inputs.seaFreightUsd,
          trailingText: formatUgx(inputs.seaFreightUsd * inputs.dollarRate),
          onChanged: (v) => _update(() => inputs.seaFreightUsd = v),
        ),
        InfoRow(
          label: 'Total Freight',
          primary: formatUsd(r.totalFreightUsd),
          secondary: formatUgx(r.totalFreightUsd * rate),
        ),
      ],
    );
  }

  Widget _buildPieceSection(PricingResults r, double rate) {
    final thick = inputs.thicknessMm.toStringAsFixed(
        inputs.thicknessMm == inputs.thicknessMm.roundToDouble() ? 0 : 1);
    return SectionCard(
      title: 'Piece Parameters',
      children: [
        InfoRow(
          label: 'Dimensions',
          primary: '2440 x 1220 x $thick mm',
        ),
        InfoRow(
          label: 'Volume/pc',
          primary: '${r.volumePerPcM3.toStringAsFixed(6)} m\u00B3',
        ),
        InfoRow(
          label: 'pc/Cubic',
          primary: '${r.pcPerCubic.toStringAsFixed(2)} pcs',
        ),
        InfoRow(
          label: 'kg/cubic',
          primary: '${r.kgPerCubic.toStringAsFixed(2)} kg',
        ),
        InfoRow(
          label: 'pc/Container',
          primary: '${r.pcPerContainer.toStringAsFixed(2)} pcs',
        ),
        InfoRow(
          label: 'Freight/Pc',
          primary: formatUsd(r.freightPerPcUsd, decimals: 2),
          secondary: formatUgx(r.freightPerPcUsd * rate),
        ),
        InfoRow(
          label: 'Factory + Freight/Pc',
          primary: formatUsd(r.factoryPlusFreightPerPcUsd, decimals: 2),
          secondary: formatUgx(r.factoryPlusFreightPerPcUsd * rate),
        ),
        InfoRow(
          label: 'Material Cubics/Container',
          primary: '${r.materialCubicsPerContainer.toStringAsFixed(2)} m\u00B3',
        ),
      ],
    );
  }

  Widget _buildMyCostingsSection(PricingResults r, double rate) {
    return SectionCard(
      title: 'My Costings',
      children: [
        InfoRow(
          label: 'Total Profit',
          primary: formatUsd(r.totalProfitUsd),
          secondary: formatUgx(r.totalProfitUsd * rate),
        ),
        InfoRow(
          label: 'My CIF/Pc',
          primary: formatUsd(r.myCifPerPcUsd, decimals: 2),
          secondary: formatUgx(r.myCifPerPcUsd * rate),
        ),
        InfoRow(
          label: 'Total CIF',
          primary: formatUsd(r.totalCifUsd),
          secondary: formatUgx(r.totalCifUsd * rate),
        ),
      ],
    );
  }

  Widget _buildDestinationMarketSection(PricingResults r, double rate) {
    return SectionCard(
      title: 'Destination Market',
      children: [
        InfoRow(
          label: 'Market Price/Cubic (Ref)',
          primary: formatUsd(inputs.marketPricePerCubicUsd),
          secondary: formatUgx(inputs.marketPricePerCubicUsd * rate),
        ),
        InfoRow(
          label: 'Destination CIF (Ref)',
          primary: formatUsd(inputs.destinationCifUsd, decimals: 2),
          secondary: formatUgx(inputs.destinationCifUsd * rate),
        ),
        const Divider(color: Color(0xFF3A3A3C), height: 24),
        InfoRow(
          label: 'Price/Cubic',
          primary: formatUsd(r.myPricePerCubicUsd),
          secondary: formatUgx(r.myPricePerCubicUsd * rate),
        ),
        InfoRow(
          label: 'Difference Price/Cubic',
          primary: formatUsd(r.differencePricePerCubicUsd, decimals: 2),
          secondary: formatUgx(r.differencePricePerCubicUsd * rate),
        ),
        InfoRow(
          label: 'CIF Difference/Pc',
          primary: formatUsd(r.cifDifferencePerPcUsd, decimals: 2),
          secondary: formatUgx(r.cifDifferencePerPcUsd * rate),
        ),
        InfoRow(
          label: 'Total CIF Difference',
          primary: formatUsd(r.totalCifDifferenceUsd),
          secondary: formatUgx(r.totalCifDifferenceUsd * rate),
        ),
      ],
    );
  }
}
