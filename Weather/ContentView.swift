import SwiftUI

struct ContentView: View {
    
    @State var cityWeather: CityWeather = .tokyo
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.blue, .white], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            ScrollView{
                VStack{
                    Text(cityWeather.cityName)
                        .font(.system(size: 48, weight: .thin))
                    Text("\(cityWeather.dailyForecast.hourlyWeather.first!.temperature)°")
                        .font(.system(size: 96, weight: .thin))
                    HStack{
                        Text("最高")
                        Text("\(cityWeather.dailyForecast.highestTemperature)°")
                        Text("最低")
                        Text("\(cityWeather.dailyForecast.lowestTemperature)°")
                    }
                    .font(.system(size: 24, weight: .light))
                }
                VStack(spacing: 8){
                    Text(cityWeather.dailyForecast.description)
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Divider()
                    ScrollView(.horizontal) {
                        LazyHStack() {
                            ForEach(cityWeather.dailyForecast.hourlyWeather) { tenki in
                                VStack(spacing: 8) {
                                    Text("\(tenki.hour):00")
                                        .font(.system(size: 16))
                                    Image(systemName: tenki.condition.symbolName)
                                        .font(.system(size: 26))
                                        .frame(height: 28)
                                        .symbolRenderingMode(.multicolor)
                                    Text("\(tenki.temperature)°")
                                        .font(.system(size: 16))
                                }
                                .frame(width: 60)
                            }
                        }
                    }
                }
                .padding(10)
                .background(Color.black.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal, 24)
                
                LazyVStack(spacing: 20){
                    Text("7日間の天気予報")
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 5)
                        .padding(.top, 5)
                    Divider()
                    ForEach(cityWeather.weeklyForecast){ forecast in
                        HStack(spacing: 10){
                            Text(forecast.day)
                                .frame(width: 40, alignment: .leading)
                            Image(systemName: forecast.hourlyWeather.first!.condition.symbolName)
                                .font(.system(size: 24))
                                .symbolRenderingMode(.multicolor)
                            VStack() {
                                Text("最低 最高")
                                Text("\(forecast.lowestTemperature)° \(forecast.highestTemperature)°")
                            }
                            VStack() {
                                Text("最高気温ゲージ")
                                    .font(.system(size: 16))
                                    .frame(maxWidth: .infinity)
                                Gauge(value: Double(forecast.highestTemperature), in: 25...35) {
                                }
                                .gaugeStyle(.accessoryLinear)
                                .tint(Gradient(colors: [.yellow, .orange]))
                                .frame(width: 120)
//                                .font(.system(size: 20))
//                                .foregroundColor(.white)
                            }
                        }
                        .font(.system(size: 18))
                        .padding(.horizontal, 5)
                        Divider()
                    }
                }
                .padding(10)
                .background(Color.black.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal, 24)
            }

            
        }
        .foregroundColor(.white)
        .shadow(radius: 3)

    }
}

#Preview {
    ContentView()
}
