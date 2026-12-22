// TODO: have different icons depending on time (day/night etc)
// TODO: have seperate popup for additional information + forecast
pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    property string city
    property string loc
    property var cc
    property list<var> forecast
    property list<var> hourlyForecast

    property real lastLocFetch: 0

    readonly property string icon: cc ? getWeatherIcon(cc.weatherCode) : "󰖐"
    readonly property string description: cc?.weatherDesc ?? qsTr("No weather")
    readonly property string temp: formatTemp(cc?.tempC)
    readonly property string feelsLike: formatTemp(cc?.feelsLikeC)
    readonly property int humidity: cc?.humidity ?? 0
    readonly property real windSpeed: cc?.windSpeed ?? 0
    readonly property string sunrise: cc ? Qt.formatDateTime(new Date(cc.sunrise), "h:mm AP") : "--:--"
    readonly property string sunset: cc ? Qt.formatDateTime(new Date(cc.sunset), "h:mm AP") : "--:--"

    function formatTemp(temp: var): string {
        return `${temp !== undefined ? Math.round(temp) : "--"}°C`;
    }

    function httpGet(url: string, onSuccess: var, onError: var): void {
        const xhr = new XMLHttpRequest();
        xhr.onreadystatechange = () => {
            if (xhr.readyState === XMLHttpRequest.DONE) {
                if (xhr.status === 200) {
                    onSuccess(xhr.responseText);
                } else if (onError) {
                    onError();
                }
            }
        };
        xhr.open("GET", url);
        xhr.send();
    }

    function reload(): void {
        const now = Date.now() / 1000;
        if (!loc || (now - lastLocFetch) > 900) {
            httpGet("https://ipinfo.io/json", text => {
                const response = JSON.parse(text);
                if (response.loc) {
                    loc = response.loc;
                    city = response.city ?? "";
                    lastLocFetch = now;
                }
            });
        }
    }

    function fetchWeatherData(): void {
        const url = getWeatherUrl();
        if (url === "")
            return;

        httpGet(url, text => {
            const json = JSON.parse(text);
            if (!json.current || !json.daily)
                return;

            cc = {
                weatherCode: json.current.weather_code,
                weatherDesc: getWeatherCondition(json.current.weather_code),
                tempC: json.current.temperature_2m,
                feelsLikeC: json.current.apparent_temperature,
                humidity: json.current.relative_humidity_2m,
                windSpeed: json.current.wind_speed_10m,
                isDay: json.current.is_day,
                sunrise: json.daily.sunrise[0].replace("T", " "),
                sunset: json.daily.sunset[0].replace("T", " ")
            };

            const forecastList = [];
            for (let i = 0; i < json.daily.time.length; i++)
                forecastList.push({
                    date: json.daily.time[i].replace(/-/g, "/"),
                    maxTempC: json.daily.temperature_2m_max[i],
                    minTempC: json.daily.temperature_2m_min[i],
                    weatherCode: json.daily.weather_code[i],
                    icon: getWeatherIcon(json.daily.weather_code[i])
                });
            forecast = forecastList;

            const hourlyList = [];
            const now = new Date();
            for (let i = 0; i < json.hourly.time.length; i++) {
                const time = new Date(json.hourly.time[i].replace("T", " "));
                if (time < now)
                    continue;

                hourlyList.push({
                    timestamp: json.hourly.time[i],
                    hour: time.getHours(),
                    tempC: Math.round(json.hourly.temperature_2m[i]),
                    precipChance: json.hourly.precipitation_probability[i],
                    weatherCode: json.hourly.weather_code[i],
                    icon: getWeatherIcon(json.hourly.weather_code[i])
                });
            }
            hourlyForecast = hourlyList;
        });
    }

    function getWeatherUrl(): string {
        if (!loc || loc.indexOf(",") === -1)
            return "";

        const [lat, lon] = loc.split(",").map(s => s.trim());
        const baseUrl = "https://api.open-meteo.com/v1/forecast";
        const params = ["latitude=" + lat, "longitude=" + lon, "hourly=weather_code,temperature_2m,precipitation_probability", "daily=weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset", "current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,weather_code,wind_speed_10m", "timezone=auto", "forecast_days=7"];

        return baseUrl + "?" + params.join("&");
    }

    function getWeatherCondition(code: string): string {
        const conditions = {
            "0": "Clear", "1": "Clear", "2": "Partly cloudy", "3": "Overcast",
            "45": "Fog", "48": "Fog",
            "51": "Drizzle", "53": "Drizzle", "55": "Drizzle",
            "56": "Freezing drizzle", "57": "Freezing drizzle",
            "61": "Light rain", "63": "Rain", "65": "Heavy rain",
            "66": "Light rain", "67": "Heavy rain",
            "71": "Light snow", "73": "Snow", "75": "Heavy snow", "77": "Snow",
            "80": "Light rain", "81": "Rain", "82": "Heavy rain",
            "85": "Light snow showers", "86": "Heavy snow showers",
            "95": "Thunderstorm", "96": "Thunderstorm with hail", "99": "Thunderstorm with hail"
        };
        return conditions[code] || "Unknown";
    }

    function getWeatherIcon(code: string): string {
        const n = Number(code);
        if (n === 0 || n === 1) return "󰖙";
        if (n === 2) return "󰖕";
        if (n === 3) return "󰖐";
        if (n === 45 || n === 48) return "󰖑";
        if (n >= 51 && n <= 67) return "󰖖";
        if (n >= 71 && n <= 86) return "󰼶";
        if (n >= 95) return "󰙾";
        return "󰖐";
    }

    onLocChanged: fetchWeatherData()

    Timer {
        interval: 1800000 // 30 mins
        running: true
        repeat: true
        onTriggered: fetchWeatherData()
    }

    Component.onCompleted: reload()
}
