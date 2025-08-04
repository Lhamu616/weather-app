import 'package:flutter/material.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  final _weatherService = WeatherService();

  Weather? _weather;
  String? _error;

  void _getWeather() async {
    final city = _controller.text.trim();
    try {
      final weather = await _weatherService.fetchWeather(city);
      setState(() {
        _weather = weather;
        _error = null;
      });
    } catch (e) {
      setState(() {
        _weather = null;
        _error = 'City not found or network error.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter city name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _getWeather,
              child: const Text('Get Weather'),
            ),
            const SizedBox(height: 20),
            if (_weather != null)
              Column(
                children: [
                  Text(
                    _weather!.cityName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Image.network(
                    'http://openweathermap.org/img/wn/${_weather!.icon}@2x.png',
                    width: 100,
                    height: 100,
                  ),
                  Text(
                    '${_weather!.temperature}°C',
                    style: const TextStyle(fontSize: 40),
                  ),
                  Text(
                    _weather!.description,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              )
            else if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
