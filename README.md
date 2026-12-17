# Assignment 2 — Integrated with Assignment 1

This project keeps the original Assignment 1 app and screens, then extends it for Assignment 2.

## Screens
- **Profile:** original profile screen, restyled to use the active theme.
- **Catalog:** original catalog list/grid view, restyled to use the active theme.
- **Registration:** complete form added as the third bottom-navigation destination.

## Assignment 2 requirements implemented
- Material 3 light and dark themes using `ColorScheme.fromSeed`.
- `ThemeMode.system` by default, with a manual theme toggle on the Profile and Catalog app bars.
- Custom `AppFont` font declared below in `pubspec.yaml` and applied through the theme text theme.
- Theme-based screen colors and text styles; no fixed `Colors.*` styling in the app screens.
- Registration fields: full name, email, password with visibility button, digits-only phone, required country dropdown, required terms checkbox, and experience slider with divisions/label.
- Submit validates with `_formKey.currentState!.validate()`. After a failed submit, `AutovalidateMode.onUserInteraction` revalidates as the user interacts.
- Successful submission calls `save()`, adds the registration to the list, displays a SnackBar, and shows an AlertDialog summary.
- Reset clears all form fields and restores defaults.
- Long-press a submitted registration to delete it (GestureDetector interaction).

## Run
1. Open this folder in Android Studio or VS Code.
2. Run `flutter pub get`.
3. Run `flutter run`.

## Screenshots

### Light Theme
![Profile light theme](screenshots/profile-light.png)

### Dark Theme
![Profile dark theme](screenshots/profile-dark.png)

### Registration Form with Validation Error
![Registration validation](screenshots/registration-validation.png)

## Note
The Assignment 1 screens and catalog data have been preserved from the supplied project. The profile information and catalog content remain the same as the original project.