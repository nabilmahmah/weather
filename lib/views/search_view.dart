import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather/main.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search City'),
        centerTitle: true,
        backgroundColor: getWeatherColor(
          BlocProvider.of<GetWeatherCubit>(context).weatherModel?.weatherState,
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              getWeatherColor(
                BlocProvider.of<GetWeatherCubit>(
                  context,
                ).weatherModel?.weatherState,
              ),
              getWeatherColor(
                BlocProvider.of<GetWeatherCubit>(
                  context,
                ).weatherModel?.weatherState,
              )[300]!,
              getWeatherColor(
                BlocProvider.of<GetWeatherCubit>(
                  context,
                ).weatherModel?.weatherState,
              )[50]!,
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onSubmitted: (value) async {
                GetWeatherCubit getweathercubit =
                    BlocProvider.of<GetWeatherCubit>(context);
                getweathercubit.GetWeather(cityName: value);
                Navigator.pop(context);
              },
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                border: OutlineInputBorder(),
                labelText: 'search',
                hint: Text('Enter City Name'),
                suffixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
