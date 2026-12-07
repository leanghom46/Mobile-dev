Future<String> getWeatherForecast(){
  return Future.delayed(
            Duration(seconds: 5),
            () => "partly cloudy"
  );
}

void fetchWeatherForecast() async {
  print("start: fetchWeatherForecast");
  final forecast = await getWeatherForecast();
  print("fetchWeatherForecast: $forecast");
  // forecast.then(
  //   (value){
  //     print("fetchWeatherForecast: $value");
  //   }
  // );
  print("end: fetchWeatherForecast");
}

void main() async{
  print("start: main");
  fetchWeatherForecast();
  print("end: main");
}