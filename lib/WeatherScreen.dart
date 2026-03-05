import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod03/FutureProvider.dart';

final weatherProvider = FutureProvider<String>((ref) => fetchWeatherReport());

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text("Today Weather")),
      body: ref.watch(weatherProvider).when(data: (data) {
        return  Center(child: Text(data),);
      }, error: (error, stackTrace) {
        return Text(error.toString());
      }, loading: () {
        return  Center(child: const CircularProgressIndicator());
      },),
    );
  }
}
