<img src="assets/images/logo.png" width="88" align="right" alt="Travello logo" />

# Travello

[Download the demo APK](https://travolta-demo.surge.sh/). It is a debug-signed sideload build, not a store release.

[Watch the 25-second demo](https://travolta-demo.surge.sh/travello-demo.mp4). Silent screen recording of the app.

A travel app UI built in Flutter as part of the NTI Flutter course. It follows the flow of a typical booking app: splash screen, sign in, sign up, then a home feed with destinations and experiences.

This is a front-end prototype. Cities, prices and ratings are hardcoded in the home screen, and there is no backend, database or authentication behind the forms.

## Screens

| Screen | File | What it does |
|---|---|---|
| Splash | `lib/Screens/splash_screen.dart` | Brand screen, opens sign in after 3 seconds |
| Sign in | `lib/auth/login_page.dart` | Email and password fields, forgot password and create account links |
| Sign up | `lib/auth/register_page.dart` | Name, phone, email and password fields |
| Home | `lib/Screens/home_page.dart` | Search field, destination cards, top experiences, bottom navigation |

Home lists three destinations (Cairo, Lisbon, Kyoto) and three experiences with a rating and a price (Red Sea diving, Luxor balloon ride, Siwa salt lakes). The bottom bar has Home, Cart, Favorites and Profile tabs.

## Tech stack

- Flutter with Material widgets (Dart SDK ^3.13.7)
- `cupertino_icons`
- No state management package, no HTTP client, no local storage

## Project structure

```
lib/
  main.dart                 app entry, opens the splash screen
  Screens/                  splash and home
  auth/                     sign in and sign up
  widget/custom_item.dart   shared text field, button and card widgets
assets/
  icons/                    navigation and form icons
  images/                   logo, cover and destination photos
```

## Run it

```bash
flutter pub get
flutter run
```

The repo has Android, iOS, macOS and Linux runners. There is no `windows/` folder, so `flutter run -d windows` will not work as it stands.

`codemagic.yaml` holds a CI workflow that builds an unsigned iOS IPA on a Mac.

## Status

Course project, UI only. The buttons on the sign in and sign up screens move between pages but do not authenticate anyone, and the home feed reads from a list defined inside the widget. Useful as a Flutter layout reference, not a finished product.

## Author

Built by [Mohamed Elrefaey](https://github.com/Mohamed-Elrefaey), Flutter developer.
[LinkedIn](https://www.linkedin.com/in/mohamed-elrefaey-flutter/) · [Portfolio](https://mohamedelrefaey.surge.sh)
