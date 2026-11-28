import 'package:country_picker/country_picker.dart';
import 'package:drop_volley/core/design_system/app_font_size.dart';
import 'package:material_ui/material_ui.dart';

class DynamicCountryFlag extends StatelessWidget {
  const DynamicCountryFlag({super.key, required this.countryName});

  final String countryName;

  @override
  Widget build(BuildContext context) {
    final Country? country;
    if (countryName.contains('USA')) {
      country = CountryService().findByCode('US');
    } else {
      country = CountryService().findByName(countryName);
    }

    if (country == null) {
      return const Text('🏳️');
    }

    return Text(country.flagEmoji, style: TextStyle(fontSize: AppFontSize.lg));
  }
}
