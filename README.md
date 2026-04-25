# CRM Employee

A small Flutter project I built to practice clean structure, authentication flow, and employee CRUD operations.

This app is focused on practical usage:
- login/signup flow
- employee list
- add, edit, delete employee
- search by name/email
- light/dark mode toggle
- local persistence with Hive

## Features

- Authentication
  - Login screen
  - Signup screen with form validation
  - Session token stored locally

- Employee Management
  - Fetch employee list
  - Add employee
  - Edit employee
  - Delete employee with confirmation
  - Search employees in real time

- UI/UX
  - Clean layout
  - Loading and error states
  - Theme switch (light/dark)

- Architecture
  - Feature-based folder structure
  - BLoC for state management
  - Repository pattern
  - Service locator for dependency wiring

## Tech Stack

- Flutter
- Dart
- flutter_bloc
- dio
- hive / hive_flutter

## Download And Run

### 1. Clone

```bash
git clone https://github.com/NanuHarshu/crmemp.git
cd crmemp
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Run app

```bash
flutter run
```

## Demo Login

- Email: eve.holt@reqres.in
- Password: cityslicka

You can also create a new account from Signup and login with that account.

## Project Structure (Short)

```text
lib/
  core/
  features/
    auth/
    employees/
  main.dart
```

## Notes

- This project is for assignment purposes.
- Local auth persistence is implemented to keep the app usable during public API auth failures.

## Author

Harshada

# crmempoyee
