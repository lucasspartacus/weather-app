# weather_app

:test_tube: Technical Challenge: Olly olly test weather app

:desktop_computer: Lucas Spartacus

### Project Structure:

- Technologies (Mobile) - Flutter
- Styling - Material
- Lottie (flutter_lottie) - For displaying animated weather icons.
- intl - For formatting dates/times (DateFormat).
- API available at https://openweathermap.org/api/one-call-3

### Run Project:

First, run the following command to clone the GitHub repository.

```
git clone https://github.com/lucasspartacus/weather-app.git
```
After that, run the command below to download all project dependencies.

```
flutter pub get
```

After that, use the command below to run the project.
```
flutter run
```
Go to your mobile simulator or mobile device.

You can also run the command below to run the project in Chrome, so you don't need any simulator.
```
flutter run -d chrome
```

First, go to the registration screen and register your user name using: name, email (must be in a valid email format), password, and confirm password (must contain at least one uppercase character, special character, number, and at least 8 characters). A toast confirming user registration is triggered.

Go to the login screen and log in using the registered username (or use the username test. email: email, password: Password@123). The user names are saved in-memory DB.

On the main screen, you will see the temperature of your location, your current location, the minimum and maximum temperatures for the day, and the temperatures for the next few days. You can also switch between Celsius and Fahrenheit. The background and animation change according to the main weather, in addition the text with the temperature changes color depending on the current temperature value.

<div align="center"> 
<img width="305" height="627" alt="Image" src="https://github.com/user-attachments/assets/9108251c-8522-4f28-bf75-4ed710524912" />
</div>

