
# Truth or Dare Game Blueprint

## Overview

This document outlines the plan for creating a "Truth or Dare" game in Flutter. The application will be a simple, fun, and engaging game for multiple players.

## Features

*   **Splash Screen:** A simple splash screen with the game's title.
*   **Player Management:** An interface to add and remove players.
*   **Game Screen:** The main screen with a spinning bottle to select a player.
*   **Truth and Dare Questions:** A predefined list of truth and dare questions.
*   **Local Storage:** The game will use local storage to persist player data.

## Project Structure

```
.
├── lib
│   ├── main.dart
│   ├── screens
│   │   ├── splash_screen.dart
│   │   ├── add_players_screen.dart
│   │   └── game_screen.dart
│   ├── models
│   │   └── player_model.dart
│   ├── providers
│   │   ├── game_provider.dart
│   │   └── theme_provider.dart
│   ├── data
│   │   └── questions.dart
│   └── widgets
│       └── spinning_bottle.dart
├── assets
│   └── images
│       └── bottle.svg
└── pubspec.yaml
```

## Implementation Plan

1.  **Add Dependencies:** Add `flutter_svg`, `provider`, `go_router`, and `shared_preferences` to `pubspec.yaml`.
2.  **Create Assets:** Create the `assets/images` directory and add the `bottle.svg` file.
3.  **Update `pubspec.yaml`:** Add the assets folder to `pubspec.yaml`.
4.  **Create `main.dart`:** Set up the main application widget, including the router and provider.
5.  **Create `splash_screen.dart`:** Implement the splash screen.
6.  **Create `add_players_screen.dart`:** Implement the player addition screen.
7.  **Create `game_screen.dart`:** Implement the main game screen with the spinning bottle.
8.  **Create `questions.dart`:** Add the truth and dare questions.
9.  **Create `player_model.dart`:** Create the data model for a player.
10. **Create `game_provider.dart`:** Implement the state management for the game.
11. **Create `spinning_bottle.dart`:** Create a widget for the spinning bottle animation.

## New Features and Bug Fixes (v2)

*   **Increased Splash Screen Time:** The splash screen display time will be increased to 5 seconds.
*   **Interactive Player Avatars:** Player names in the "Add Players" screen will be displayed as interactive chips with avatars, making the UI more engaging.
*   **Dynamic Spinning Bottle:** Player names will be dynamically placed in a circle around the spinning bottle. The bottle's rotation will be randomized to select a player.
*   **Improved UI/UX:** The truth/dare selection buttons and the question display will be redesigned for a better user experience.
*   **Bottle Rotation Fix:** The issue where the bottle does not spin on subsequent turns will be resolved.

## New Features and Bug Fixes (v3)

*   **Theming:** Implement a theme with a theme toggle icon in the app bar.
*   **Improved Spinning Bottle Logic:** The bottle will now point directly at the selected player's avatar.
*   **Suspenseful Delay:** Add a two-second delay after the bottle stops spinning before revealing the selected player's name.

## New Features and Bug Fixes (v4)

*   **Improved Randomness:** The spinning bottle now uses a single `Random` instance to ensure a different player is selected each time, preventing predictable outcomes.

