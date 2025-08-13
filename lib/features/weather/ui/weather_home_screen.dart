import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tm_task/core/helpers/extensions.dart';
import 'package:tm_task/core/routing/routes.dart';
import 'package:tm_task/features/weather/data/models/weather_models.dart';
import 'package:tm_task/features/weather/data/repos/weather_repo.dart';
import 'package:tm_task/features/weather/logic/weather_cubit.dart';

import '../../../core/di/dependency_injection.dart';

class WeatherHomeScreen extends StatelessWidget {
  const WeatherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final String? cityArg = args['city'] as String?;
    final double? lat = args['lat'] as double?;
    final double? lng = args['lng'] as double?;

    return BlocProvider(
      create: (_) =>
          WeatherCubit(getIt<WeatherRepo>())
            ..init(cityArg: cityArg, lat: lat, lng: lng),
      child: const _WeatherHomeView(),
    );
  }
}

class _WeatherHomeView extends StatelessWidget {
  const _WeatherHomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather'),
        actions: [
          IconButton(
            icon: const Icon(Icons.location_city),
            onPressed: () => context.pushNamed(Routes.cityPicker),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          final state = context.read<WeatherCubit>().state;
          state.maybeWhen(
            success: (data) => context.read<WeatherCubit>().refreshLast(data),
            orElse: () {},
          );
        },
        child: BlocBuilder<WeatherCubit, WeatherState>(
          builder: (context, state) {
            return state.when(
              idle: () => _buildIdle(context),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (msg) => _ErrorView(message: msg),
              success: (data) => _WeatherCard(data: data),
            );
          },
        ),
      ),
      floatingActionButton: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          return FloatingActionButton.small(
            onPressed: () {
              state.maybeWhen(
                success: (data) =>
                    context.read<WeatherCubit>().refreshLast(data),
                orElse: () {},
              );
            },
            child: const Icon(Icons.refresh),
          );
        },
      ),
    );
  }

  Widget _buildIdle(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('No data. Choose a city to start.'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => context.pushNamed(Routes.cityPicker),
            child: const Text('Choose City'),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MaterialBanner(
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                context.pushNamed(Routes.cityPicker);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ],
    );
  }
}

class _WeatherCard extends StatelessWidget {
  final WeatherData data;
  const _WeatherCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('EEE, MMM d • HH:mm').format(data.lastUpdatedAt);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (data.fromCache)
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('Offline'),
            ),
          ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.cityName,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(dateStr, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      '${data.temperatureC.toStringAsFixed(1)} C',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.conditionLabel),
                        Text('Wind: ${data.windSpeed.toStringAsFixed(1)} m/s'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Last updated: ${DateFormat('HH:mm').format(data.lastUpdatedAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
