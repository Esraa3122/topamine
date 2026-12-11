# test

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Local service configuration

For a local development run, supply restricted test credentials through the
`PAYMOB_API_KEY` and `GEMINI_API_KEY` Dart defines. For example, set them in
a file outside the repository and run
`flutter run --dart-define-from-file=/path/to/local-development.json`.
The rest of the app can start with both settings omitted.

Build-time values are included in the application binary. For a published app,
keep the merchant credential on a trusted backend, verify Paymob's payment
notification there before granting course access, and route Gemini requests
through a service that protects its credentials. Revoke any previously committed
keys at the provider.
