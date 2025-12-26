import 'package:clima_flutter/services/location.dart';
import 'package:clima_flutter/services/networking.dart';

const apiKey = '98d34afd5f368b1269fcf6f12b9fbffc';
const openWeatherMapURL = 'https://api.openweathermap.org/data/2.5/weather';

class WeatherModel {
  Future<dynamic> getCityWeather(String cityName) async {
    NetworkHelper networkHelper = NetworkHelper(
        '$openWeatherMapURL?q=$cityName&appid=$apiKey&units=metric');

    var weatherData = await networkHelper.getData();
    return weatherData;
  }

  Future<dynamic> getLocationWeather() async {
    try {
      Location location = Location();
      
      try {
        // On attend seulement 3 secondes le GPS pour ne pas bloquer l'utilisateur
        await Future.any([
          location.getCurrentLocation(),
          Future.delayed(const Duration(seconds: 3), () => throw 'GPS trop lent')
        ]);
      } catch (e) {
        print('GPS non disponible (Maroc), utilisation de Casablanca : $e');
        // Coordonnées de Casablanca, Maroc
        location.latitude = 33.5731;
        location.longitude = -7.5898;
      }

      print('Requête météo pour : lat ${location.latitude}, lon ${location.longitude}');

      NetworkHelper networkHelper = NetworkHelper(
          '$openWeatherMapURL?lat=${location.latitude}&lon=${location.longitude}&appid=$apiKey&units=metric');

      var weatherData = await networkHelper.getData();
      return weatherData;
    } catch (e) {
      print('Erreur critique météo : $e');
      return null;
    }
  }

  String getWeatherIcon(int condition) {
    if (condition < 300.0) {
      return '🌩';
    } else if (condition < 400) {
      return '🌧';
    } else if (condition < 600) {
      return '☔️';
    } else if (condition < 700) {
      return '☃️';
    } else if (condition < 800) {
      return '🌫';
    } else if (condition == 800) {
      return '☀️';
    } else if (condition <= 804) {
      return '☁️';
    } else {
      return '🤷‍';
    }
  }

  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }
}
