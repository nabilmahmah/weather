import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weather/models/weather_model.dart';

class WeatherService {
  Dio dio = Dio();
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apikey = '16f830343c954fabba7144951250705';

  Future<WeatherModel> getWeather({required String city}) async {
    Response response = await dio.get(
      '$baseUrl/forecast.json?key=$apikey&q=$city&days=1',
    );
    try {
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);

      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ??
          'oops there was an error,try again later';
      throw Exception(errorMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('oops there was an error,try again later');
    }
  }
}
