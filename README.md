# Real-Time Auction App

A Flutter application that simulates a real-time auction system using local state management with Provider.

## Features

### Create Auction

* Enter item name
* Set starting bid
* Set auction duration
* Create a new auction

### Live Auction Room

* Countdown timer starts automatically
* Add participants dynamically
* View all participants in real time
* Increase bid using **+ ₹100** button
* Highest bid updates instantly
* Highest bidder updates instantly

### Auction Completion

* Bidding automatically stops when the timer reaches zero
* Winner is selected automatically
* Final winning bid is displayed

## Screens

### Home Screen

* Create Auction Form

    * Item Name
    * Starting Bid
    * Duration

### Auction Room Screen

* Remaining Time
* Highest Bid
* Highest Bidder
* Add Participant
* Participant List
* Bid Controls

## Tech Stack

* Flutter
* Dart
* Provider

## Project Structure

```text
lib/
│
├── main.dart
│
├── models/
│   ├── auction.dart
│   └── participant.dart
│
├── providers/
│   └── auction_provider.dart
│
└── screens/
    ├── home_screen.dart
    └── auction_room_screen.dart
```

## State Management

Provider is used as the single source of truth.

### Responsibilities

* Create Auction
* Manage Participants
* Track Highest Bid
* Track Highest Bidder
* Handle Countdown Timer
* End Auction Automatically
* Reset Auction

## Auction Flow

```text
Create Auction
      ↓
Open Auction Room
      ↓
Add Participants
      ↓
Timer Starts Automatically
      ↓
Place Bids
      ↓
Highest Bid Updates
      ↓
Auction Ends
      ↓
Winner Announced
```

## Validation

* Empty participant names are not allowed
* Duplicate participant names are not allowed
* Starting bid must be greater than zero
* Duration must be greater than zero
* Bidding is disabled after auction completion

## Future Improvements

* Custom bid amounts
* Bid history
* Multiple auction rooms
* Pause and resume auction
* Firebase integration
* Real-time multi-device support
* User authentication

## Installation

### Clone Repository

```bash
git clone <https://github.com/nigamman/smart_auction_app>
```

### APK

A release APK is included for quick testing:

`[https://drive.google.com/file/d/1amtkTv0mFPppW387-Sgeamo23gk93kWD/view?usp=drive_link]`

### Install Dependencies

```bash
flutter pub get
```

### Run Application

```bash
flutter run
```

## Author

**Shivansh Nigam**

Built with Flutter and Provider to demonstrate state management, timers, and live UI updates in an auction system.
