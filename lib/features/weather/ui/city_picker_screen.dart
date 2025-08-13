import 'package:flutter/material.dart';
import 'package:tm_task/core/helpers/extensions.dart';
import 'package:tm_task/core/routing/routes.dart';

class CityPickerScreen extends StatefulWidget {
  const CityPickerScreen({super.key});

  @override
  State<CityPickerScreen> createState() => _CityPickerScreenState();
}

class _CityPickerScreenState extends State<CityPickerScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _cities = const ['Cairo', 'Amman', 'Kuwait City', 'Dubai'];

  void _submit(String city) {
    if (city.trim().isEmpty) return;
    context.pushReplacementNamed(Routes.weatherHome, arguments: {'city': city});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose City')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'City name',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.check),
                  onPressed: () => _submit(_controller.text),
                ),
              ),
              onSubmitted: _submit,
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Popular',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: _cities
                  .map(
                    (c) =>
                        ActionChip(label: Text(c), onPressed: () => _submit(c)),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
