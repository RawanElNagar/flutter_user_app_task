# vc_task

A Flutter application that demonstrates Clean Architecture implementation with proper state management by fetching and displaying user data from API.

## How to Run
Install Flutter

Open terminal in project folder

Run:
flutter pub get
flutter run

## What It Does
Slide to pick user (1-10)

Tap "Get User" to fetch data

Shows: Loading, Success, or Error state

## Key Decisions
Clean Architecture: Still has 3 layers but organized by feature (user) instead of by layer

Dio: Used for HTTP requests 

Cubit: For state management (loading/success/error states)

Interactive: Fetch single user by ID with slider


