# Flutter BLoC API App

A simple Flutter app using BLoC to fetch and display data from a REST API with integration testing.

## API

https://jsonplaceholder.typicode.com/posts

## Setup

Clone the repo:
git clone https://github.com/mohdfaisal77/assign.git
cd assign

Install dependencies:
flutter pub get

Run the app:
flutter run

## Architecture

UI → Event → BLoC → Repository → API → State → UI

## BLoC States

* PostInitial
* PostLoading
* PostLoaded
* PostError

## Integration Test

File location:
integration_test/app_test.dart

Run test:
flutter test integration_test/app_test.dart

## Notes

* Uses real API (internet required)
* Demonstrates clean BLoC architecture

## Author

Mohd Faisal
https://github.com/mohdfaisal77
