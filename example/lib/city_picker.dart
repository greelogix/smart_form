import 'package:material_ui/material_ui.dart';
import 'package:smart_form_toolkit/smart_form_toolkit.dart';

void main() => runApp(const MaterialApp(home: CityPicker()));

class CityPicker extends StatefulWidget {
  const CityPicker({super.key});

  @override
  State<CityPicker> createState() => _CityPickerState();
}

class _CityPickerState extends State<CityPicker> {
  final _controller = SmartFormController();
  static const _cities = ['Karachi', 'Kyoto', 'Lahore', 'Lisbon', 'London'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a city')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: SmartForm(
          controller: _controller,
          fields: [
            SmartSearchableDropdown<String>(
              name: 'city',
              label: 'City',
              itemLabel: (city) => city,
              search: (query) async {
                final prefix = query.trim().toLowerCase();
                if (prefix.isEmpty) return [];
                return _cities
                    .where((city) => city.toLowerCase().startsWith(prefix))
                    .toList();
              },
              itemBuilder: (context, city, selected) =>
                  ListTile(title: Text(city), selected: selected),
            ),
          ],
          onSubmit: (values) {
            final city = values['city'];
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  city == null
                      ? 'Select a city from the list'
                      : 'Selected: $city',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
