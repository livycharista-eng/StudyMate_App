# StudyMate 

**A Smart Academic Task Management Application**

StudyMate is a mobile application designed to help university students manage their academic activities, organize schedules, track assignments, and maintain productive study habits in one place.

## Features

### 1. Home
- View today's class schedule.
- Check upcoming assignment deadlines.
- Monitor academic task progress.

### 2. Task Management
- Add, edit, and delete tasks.
- Set task descriptions, subjects, and due dates.
- Manage task priorities.
- Mark tasks as completed.

### 3. Schedule Management
- Organize weekly class schedules.
- Add course names, rooms, and class times.
- View scheduled activities.

### 4. Study Timer
- Pomodoro-style study timer.
- 25-minute study sessions.
- 5-minute short breaks.
- 15-minute long breaks.
- Pause, resume, stop, and reset timer sessions.

### 5. Study Statistics
- Track completed study sessions.
- View daily and weekly study activity.
- Monitor study progress.

### 6. Profile
- Manage personal profile information.
- Update profile picture.
- Sign out of your account.

## Tech Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Programming language |
| Provider | State management |
| Firebase Authentication | User authentication |
| Cloud Firestore | Cloud database |
| Hive | Local data storage |
| Image Picker | Profile image selection |
| Path Provider | Local file management |
| Poppins | Application typography |

## Architecture

StudyMate uses an MVVM-inspired architecture with the Repository Pattern to separate UI, business logic, and data management.

- **Model:** Represents application data.
- **View:** Displays the user interface.
- **ViewModel:** Handles application logic and UI state.
- **Repository:** Manages data access.
- **Services:** Handle integrations such as Firebase and local storage.

## Getting Started

### Prerequisites
- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Firebase project configuration

### Installation

1. Clone this repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/YOUR-REPOSITORY.git
   ```

2. Navigate to the project directory:

   ```bash
   cd studymate
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure Firebase for your environment if necessary.

5. Run the application:

   ```bash
   flutter run
   ```

##  Demo Account

You can use the following account to explore the application:

| Field | Credentials |
|---|---|
| Email | student@mail.com |
| Password | omahti2026 |

This account is provided for demonstration purposes.

## Download APK

The release APK can be downloaded here:

**[Download StudyMate APK](https://drive.google.com/file/d/1J9tf3LHsFdnpEmZzIh4rgApi9rExYQah/view?usp=drive_link)**

## Demo Video

**[Watch StudyMate Demo]()**

## Slicing UI Documentation

**[View Slicing UI Documentation]()**

## Limitations

- Automatic push notifications are not currently implemented.
- Profile pictures are stored locally on the device.
- Offline data synchronization is limited.
- Study statistics can be expanded with more detailed insights.

## Developer

Developed as part of the **OmahTI Recruitment 2026/2027**.

---

*Study smarter, stay organized, and make every study session count.*
