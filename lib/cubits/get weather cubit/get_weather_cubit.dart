import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get%20weather%20cubit/get_weater_states.dart';
import 'package:weather/models/weather_model.dart';
import 'package:weather/services/weather_service.dart';

class GetWeatherCubit extends Cubit<weatherStates> {
  GetWeatherCubit() : super(weatherInitial());
  WeatherModel? weatherModel;
  GetWeather({required String cityName}) async {
    try {
      weatherModel = await WeatherService().getWeather(city: cityName);
      emit(weatherLoaded(weatherModel: weatherModel!));
    } catch (e) {
      emit(weatherFailure(errorMessage: e.toString()));
    }
  }
}
