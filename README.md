# Dart Network Data Fetcher

This project contains Dart code to fetch network data asynchronously and save it to randomly named `.dart` files.

## Files

- `main.dart`: Contains the main implementation with two functions:
  - `fetchNetworkDataAndSave()`: Fetches data from a URL and saves to a Dart file
  - `fetchApiDataAndSave()`: General function for API responses with customizable class names

- `pubspec.yaml`: Configuration file with dependencies (http package)

## Features

- Asynchronous network data fetching
- Random filename generation
- Automatic Dart class generation with the fetched data
- Error handling for network requests

## Usage

1. Install Dart SDK
2. Run `dart pub get` to install dependencies
3. Run `dart main.dart` to execute the example

## Example

The code includes examples that fetch data from JSONPlaceholder API:
- Posts: `https://jsonplaceholder.typicode.com/posts/1`
- Users: `https://jsonplaceholder.typicode.com/users/1`

The functions will generate files like:
- `data_123456.dart`
- `userdata_data_789012.dart`

Each generated file contains a Dart class with the fetched data as a constant string and helper methods to access the data.