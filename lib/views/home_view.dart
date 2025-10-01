import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/cubits/get%20weather%20cubit/get_weater_states.dart';
import 'package:weather/cubits/get%20weather%20cubit/get_weather_cubit.dart';
import 'package:weather/main.dart';
import 'package:weather/views/search_view.dart';
import 'package:weather/widgets/no_weather_body.dart';
import 'package:weather/widgets/weather_info_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: getWeatherColor(
          BlocProvider.of<GetWeatherCubit>(context).weatherModel?.weatherState,
        ),
        title: Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const SearchView();
                  },
                ),
              );
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, weatherStates>(
        builder: (context, state) {
          if (state is weatherLoaded) {
            return WeatherInfoBody();
          } else if (state is weatherInitial) {
            return NoWeatherBody();
          } else {
            return Center(
              child: Text(
                'Something went wrong',
                style: TextStyle(fontSize: 24),
              ),
            );
          }
        },
      ),
    );
  }
}
