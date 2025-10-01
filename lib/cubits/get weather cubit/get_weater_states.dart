import 'package:weather/models/weather_model.dart';

class weatherStates {}

class weatherInitial extends weatherStates {}

class weatherLoaded extends weatherStates {
  WeatherModel weatherModel;
  weatherLoaded({required this.weatherModel});
}

class weatherFailure extends weatherStates {
  final String errorMessage;
  weatherFailure({required this.errorMessage});
}
