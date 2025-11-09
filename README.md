# 🎯 Host Onboarding Questionnaire App

A Flutter application for onboarding hotspot hosts with experience selection and questionnaire features. Built with **Clean Architecture**, **BLoC state management**, and **SOLID principles**.

---

## 📋 Table of Contents

- [Features Implemented](#features-implemented)
- [Brownie Points](#brownie-points)
- [Additional Enhancements](#additional-enhancements)
- [Architecture & Logic](#architecture--logic)
- [Project Structure](#project-structure)
- [Technology Stack](#technology-stack)
- [Getting Started](#getting-started)
- [Design System](#design-system)

---

## ✨ Features Implemented

### 1. Experience Type Selection Screen

#### Core Features

**✅ API Integration**
- Fetches experiences from REST API using **Dio**
- Endpoint: `GET https://staging.chamberofsecrets.8club.co/v1/experiences?active=true`
- Proper error handling with user-friendly messages
- Loading states with circular progress indicator

**✅ Experience Cards Display**
- Displays experience cards in horizontal scrollable list
- Each card uses `image_url` as full background
- **Grayscale filter** applied to unselected cards using `ColorFilter.matrix`
- Selected cards show in full color
- Cards have rotation pattern: +3°, -3°, 0° (repeating)
- Postage stamp style design with proper aspect ratio

**✅ Multi-Selection Functionality**
- Users can select/deselect multiple experience cards
- Selection state stored in `Set<int>` for efficient lookups
- Visual feedback with color filter changes
- Selected cards maintain their state across rebuilds

**✅ Text Input**
- Multi-line text field with **250 character limit**
- Character counter (hidden as per design)
- Placeholder text: "/ Describe your perfect hotspot"
- Focus-based blue border (`#9196FF`) when active
- Dismisses keyboard on outside tap

**✅ State Management**
- Selected experience IDs stored in BLoC state
- Text input stored in BLoC state
- State persists during navigation
- Logs complete state on "Next" button click:
  ```dart
  Selected Experience IDs: [23, 21, 1]
  Text: "I want to host parties and music events"
  Total Selected: 3
  ```

**✅ Navigation**
- Navigates to onboarding question screen on "Next"
- Passes selected IDs and text as route parameters
- Uses **GoRouter** for declarative routing

#### Logic Flow

```
User Opens App
    ↓
LoadExperiences Event
    ↓
BLoC fetches from API
    ↓
ExperienceSelectionLoaded State
    ↓
Display Cards in ListView
    ↓
User Selects Card
    ↓
ToggleExperienceSelection Event
    ↓
Card moves to first index (if newly selected)
    ↓
Animated reordering with slide animation
    ↓
User types in text field
    ↓
UpdateText Event
    ↓
State updated with text
    ↓
User clicks Next
    ↓
Log state + Navigate to /onboarding
```

---

### 2. Onboarding Question Screen

#### Core Features

**✅ Question Display**
- Step number: "02"
- Question title: "Tell us about your intent..."
- Multi-line text field with **600 character limit**
- Same styling as experience screen text field

**✅ Audio Recording**
- Record audio using device microphone
- **Real-time waveform visualization** during recording
  - 50 animated bars showing audio amplitude
  - Full-width display during recording
- Recording timer showing duration (MM:SS format)
- Mic icon acts as stop button during recording
- Cancel functionality (stop recording without saving)
- Save recorded audio to local storage

**✅ Video Recording**
- Record video using device camera
- Opens native camera app via `image_picker`
- Full-screen video recording interface
- Front camera by default (no switching)
- Compressed quality for performance
- Save recorded video to local storage
- Video thumbnail preview after recording

**✅ Dynamic Layout**
- **Either/Or Logic**: Only audio OR video can be recorded
- Media recording buttons (mic + video) hide when either is recorded
- Next button expands to full width when buttons disappear
- Smooth animation (300ms) for layout changes

**✅ Media Management**
- Delete recorded audio (removes file and resets state)
- Delete recorded video (removes file and resets state)
- Playback controls for audio (play/pause)
- Playback controls for video (play/pause on thumbnail)
- Waveform visible only during audio playback (compact 60px, 15 bars)

**✅ Progress Indicator**
- Custom app bar with wavy progress bar
- Two-container progress design
- Blur effect with backdrop filter
- Progress shows ~60% completion

#### Logic Flow

```
User arrives from Experience Screen
    ↓
OnboardingQuestionBloc initialized
    ↓
Display question and text field
    ↓
User clicks Audio/Video button
    ↓
StartAudioRecording / StartVideoRecording Event
    ↓
Request permissions (mic/camera)
    ↓
Start recording
    ↓
Timer starts (1 second intervals)
    ↓
Waveform updates (audio only)
    ↓
User stops recording
    ↓
Save media file
    ↓
Update state with file path
    ↓
Hide media buttons
    ↓
Animate Next button width
    ↓
Display recorded media card
    ↓
User can play/delete media
```

---

## 🎁 Brownie Points

### UI/UX Enhancements

**✅ Pixel-Perfect Design**
- All design tokens extracted from Figma:
  - **Colors**: 20+ color constants matching Figma palette
  - **Text Styles**: All typography with exact font sizes, weights, line heights
  - **Spacing**: Consistent padding/margin values (xs, sm, md, lg, xl)
  - **Dimensions**: Button heights, card sizes, border radius
- **Space Grotesk** font family used throughout
- Exact spacing between elements
- Proper alignment and positioning

**✅ Responsive UI**
- Keyboard handling:
  - `resizeToAvoidBottomInset: true` on both screens
  - `SingleChildScrollView` for scrollable content
  - `LayoutBuilder` for dynamic constraints
  - `ConstrainedBox` and `IntrinsicHeight` for proper layout
- Viewport height adjustments when keyboard opens
- Content remains accessible and scrollable
- Dismiss keyboard on outside tap

**✅ Custom UI Components**
- **Wavy Progress Indicator**: Custom painter for progress bar
- **Cross-Hatch Background**: Wavy diagonal pattern background
- **Custom App Bars**: Different designs for each screen
- **Blur Effects**: Backdrop filter with proper clipping
- **Gradient Buttons**: Next button with gradient border and blur

### State Management

**✅ BLoC Pattern**
- Complete separation of business logic from UI
- Event-driven architecture
- Immutable states using `equatable`
- Proper error handling and loading states
- State persistence across navigation

**✅ Dio for API Calls**
- Configured Dio client with interceptors
- Request/response logging
- Error handling with custom exceptions
- Timeout configuration (30 seconds)
- Proper JSON serialization/deserialization

### Animations

**✅ Experience Screen: Card Reordering**
- When a card is selected, it **animates and slides to first index**
- Implementation:
  ```dart
  // In BLoC
  if (selectedIndex > 0) {
    final selectedExperience = reorderedExperiences.removeAt(selectedIndex);
    reorderedExperiences.insert(0, selectedExperience);
  }
  
  // In UI
  AnimatedSwitcher(
    duration: Duration(milliseconds: 400),
    transitionBuilder: (child, animation) {
      return SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0.3, 0.0),
          end: Offset.zero,
        ).animate(animation),
        child: FadeTransition(opacity: animation, child: child),
      );
    },
  )
  ```
- Auto-scrolls to show moved card
- Smooth 400ms animation with easeInOut curve

**✅ Question Screen: Next Button Width Animation**
- Next button expands when media buttons disappear
- Implementation:
  ```dart
  AnimatedSize(
    duration: Duration(milliseconds: 300),
    curve: Curves.easeInOut,
    key: ValueKey(showMediaButtons),
    child: Row(
      children: [
        if (showMediaButtons) ...[
          Expanded(flex: 1, child: MediaRecorderButton()),
          SizedBox(width: AppSpacing.md),
        ],
        Expanded(
          flex: showMediaButtons ? 2 : 1,
          child: NextButton(...),
        ),
      ],
    ),
  )
  ```
- Smooth width transition (300ms)
- Maintains button alignment

---

## 🚀 Additional Enhancements

### 1. Clean Architecture Implementation

**Layer Separation:**
```
Presentation Layer (UI)
    ↓ (depends on)
Domain Layer (Business Logic)
    ↓ (depends on)
Data Layer (Data Sources)
```

- **Presentation**: BLoC, Pages, Widgets
- **Domain**: Entities, Repository Interfaces, Use Cases
- **Data**: Models, Data Sources, Repository Implementations

**Dependency Rule**: Inner layers don't know about outer layers

### 2. SOLID Principles

- **Single Responsibility**: Each class has one reason to change
- **Open/Closed**: Extensible through interfaces
- **Liskov Substitution**: Repository implementations are interchangeable
- **Interface Segregation**: Focused interfaces (Repository, UseCase)
- **Dependency Inversion**: Depend on abstractions, not concretions

### 3. Error Handling

- Custom exceptions (`ServerException`, `NetworkException`)
- Custom failures (`ServerFailure`, `NetworkFailure`)
- Either type from `dartz` for functional error handling
- User-friendly error messages

### 4. Code Generation

- **Freezed**: Immutable classes with union types
- **Json Serializable**: Automatic JSON serialization
- Type-safe models with compile-time checks

### 5. Dependency Injection

- **GetIt** service locator
- Lazy singleton pattern for repositories
- Factory pattern for BLoCs
- Easy testing and mocking

### 6. Audio Waveform Visualization

- Real-time amplitude detection during recording
- Animated bars with varying heights
- Smooth transitions and animations
- Compact display during playback

### 7. Media Playback

- Audio playback with play/pause controls
- Video playback with thumbnail preview
- Duration display for both media types
- Proper cleanup on dispose

### 8. Custom Painters

- **WavyProgressIndicator**: Custom painter for wavy progress bar
- **CrossHatchBackground**: Wavy diagonal pattern background
- Efficient rendering with proper clipping

---

## 🏗️ Architecture & Logic

### Clean Architecture Layers

```
┌─────────────────────────────────────────┐
│      Presentation Layer (UI)            │
│  ┌──────────┐  ┌──────────┐            │
│  │  Pages   │  │ Widgets  │            │
│  └────┬─────┘  └────┬─────┘            │
│       │             │                   │
│  ┌────▼─────────────▼─────┐            │
│  │        BLoC            │            │
│  │  (Events → States)    │            │
│  └────┬───────────────────┘            │
└───────┼───────────────────────────────┘
        │ (depends on)
┌───────▼───────────────────────────────┐
│      Domain Layer (Business Logic)    │
│  ┌──────────┐  ┌──────────┐           │
│  │ Entities│  │Use Cases │           │
│  └────┬─────┘  └────┬─────┘           │
│       │             │                 │
│  ┌────▼─────────────▼─────┐           │
│  │  Repository Interface │           │
│  └────┬───────────────────┘           │
└───────┼──────────────────────────────┘
        │ (implemented by)
┌───────▼───────────────────────────────┐
│       Data Layer (Data Sources)       │
│  ┌──────────┐  ┌──────────┐          │
│  │  Models  │  │  Sources │          │
│  └────┬─────┘  └────┬─────┘          │
│       │             │                │
│  ┌────▼─────────────▼─────┐          │
│  │ Repository Implementation│        │
│  └─────────────────────────┘         │
└───────────────────────────────────────┘
```

### BLoC State Management Flow

```
User Action
    ↓
Event (e.g., ToggleExperienceSelection)
    ↓
BLoC Handler
    ↓
Use Case (Business Logic)
    ↓
Repository (Data Access)
    ↓
Data Source (API/Local)
    ↓
Response/Error
    ↓
State Update (e.g., ExperienceSelectionLoaded)
    ↓
UI Rebuild
```

### Data Flow Example: Selecting an Experience

```
1. User taps card
   ↓
2. ExperienceCard.onTap() called
   ↓
3. Dispatches ToggleExperienceSelection(event.experience)
   ↓
4. ExperienceSelectionBloc._onToggleExperienceSelection()
   ↓
5. Updates selectedExperienceIds Set
   ↓
6. If newly selected: Reorders list (moves to index 0)
   ↓
7. Emits ExperienceSelectionLoaded(new state)
   ↓
8. BlocBuilder rebuilds UI
   ↓
9. AnimatedSwitcher detects key change
   ↓
10. Animates card to first position
   ↓
11. Auto-scrolls list to show moved card
```

### Media Recording Flow

```
User clicks Audio/Video button
    ↓
MediaRecorderButton dispatches event
    ↓
OnboardingQuestionBloc handles event
    ↓
Request permissions (mic/camera)
    ↓
If granted:
    ↓
Start recording
    ↓
Initialize timer (Timer.periodic)
    ↓
For audio: Start amplitude stream
    ↓
Update state every second:
    - isRecordingAudio/isRecordingVideo = true
    - recordingDuration++
    - amplitude data (audio only)
    ↓
UI shows:
    - Recording card with timer
    - Waveform (audio only)
    - Stop button
    ↓
User stops recording
    ↓
Save file to local storage
    ↓
Update state:
    - audioPath/videoPath = file path
    - isRecording = false
    - recordingDuration = final duration
    ↓
Hide media buttons
    ↓
Animate Next button width
    ↓
Show recorded media card
```

---

## 📁 Project Structure

```
lib/
├── core/                           # Shared utilities
│   ├── constants/                  # Design tokens
│   │   ├── app_colors.dart        # All color constants
│   │   ├── app_text_styles.dart   # Typography styles
│   │   ├── app_spacing.dart       # Padding/margin values
│   │   └── app_dimensions.dart    # Sizes and dimensions
│   ├── di/                        # Dependency injection
│   │   └── service_locator.dart   # GetIt setup
│   ├── error/                     # Error handling
│   │   ├── exceptions.dart        # Custom exceptions
│   │   └── failures.dart          # Failure types
│   ├── network/                   # Network layer
│   │   ├── api_client.dart        # Dio configuration
│   │   └── api_endpoints.dart     # API endpoints
│   ├── theme/                     # App theme
│   │   └── app_theme.dart         # Material theme
│   ├── utils/                     # Utilities
│   │   ├── extensions.dart        # Extension methods
│   │   └── validators.dart        # Validation logic
│   └── widgets/                   # Reusable widgets
│       ├── custom_app_bar.dart    # Experience screen app bar
│       ├── onboarding_app_bar.dart # Question screen app bar
│       ├── wavy_progress_indicator.dart # Progress bar
│       └── cross_hatch_background.dart # Background pattern
│
├── features/
│   ├── experience_selection/       # Feature 1
│   │   ├── data/
│   │   │   ├── datasources/
│   │   │   │   └── experience_remote_data_source.dart
│   │   │   ├── models/
│   │   │   │   ├── experience_model.dart
│   │   │   │   ├── experience_model.freezed.dart
│   │   │   │   └── experience_model.g.dart
│   │   │   └── repositories/
│   │   │       └── experience_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/
│   │   │   │   └── experience_entity.dart
│   │   │   ├── repositories/
│   │   │   │   └── experience_repository.dart
│   │   │   └── usecases/
│   │   │       └── get_experiences_usecase.dart
│   │   └── presentation/
│   │       ├── bloc/
│   │       │   ├── experience_selection_bloc.dart
│   │       │   ├── experience_selection_event.dart
│   │       │   └── experience_selection_state.dart
│   │       ├── pages/
│   │       │   └── experience_selection_page.dart
│   │       └── widgets/
│   │           ├── experience_card.dart
│   │           ├── experience_text_field.dart
│   │           └── next_button.dart
│   │
│   └── onboarding_question/       # Feature 2
│       ├── data/
│       │   ├── datasources/
│       │   │   └── question_local_data_source.dart
│       │   ├── models/
│       │   │   ├── question_response_model.dart
│       │   │   ├── question_response_model.freezed.dart
│       │   │   └── question_response_model.g.dart
│       │   └── repositories/
│       │       └── question_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── question_response_entity.dart
│       │   ├── repositories/
│       │   │   └── question_repository.dart
│       │   └── usecases/
│       │       ├── save_question_response_usecase.dart
│       │       └── delete_media_usecase.dart
│       └── presentation/
│           ├── bloc/
│           │   ├── onboarding_question_bloc.dart
│           │   ├── onboarding_question_event.dart
│           │   └── onboarding_question_state.dart
│           ├── pages/
│           │   ├── onboarding_question_page.dart
│           │   └── video_recording_page.dart
│           └── widgets/
│               ├── audio_recorder_widget.dart
│               ├── video_recorder_widget.dart
│               ├── media_recorder_button.dart
│               ├── question_text_field.dart
│               └── waveform_widget.dart
│
├── routes/
│   └── app_router.dart             # GoRouter configuration
│
└── main.dart                       # App entry point
```

---

## 🛠️ Technology Stack

### Core
- **Flutter**: ^3.9.2
- **Dart**: ^3.9.2

### State Management
- **flutter_bloc**: ^8.1.6 - BLoC pattern implementation
- **equatable**: ^2.0.5 - Value equality for states

### Networking
- **dio**: ^5.4.0 - HTTP client with interceptors

### Navigation
- **go_router**: ^13.0.0 - Declarative routing

### Code Generation
- **freezed**: ^2.4.6 - Immutable classes and union types
- **json_serializable**: ^6.7.1 - JSON serialization
- **build_runner**: ^2.4.7 - Code generation tool

### Dependency Injection
- **get_it**: ^7.6.4 - Service locator

### Functional Programming
- **dartz**: ^0.10.1 - Either type for error handling

### Media
- **record**: ^5.0.4 - Audio recording
- **audioplayers**: ^5.2.1 - Audio playback
- **image_picker**: ^1.0.7 - Video recording (native camera)
- **video_player**: ^2.8.1 - Video playback
- **permission_handler**: ^11.1.0 - Runtime permissions
- **path_provider**: ^2.1.1 - File system paths

### UI
- **cached_network_image**: ^3.3.1 - Image caching
- **flutter_svg**: ^2.0.9 - SVG rendering

### Utilities
- **path**: ^1.8.3 - Path manipulation

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.9.2 or higher
- Dart SDK 3.9.2 or higher
- Android Studio / VS Code with Flutter extensions
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd host_onboarding_assignment
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Add fonts:**
   - Download **Space Grotesk** font files (Regular 400, Bold 700)
   - Place them in `fonts/` directory:
     - `fonts/SpaceGrotesk-Regular.ttf`
     - `fonts/SpaceGrotesk-Bold.ttf`

4. **Generate code:**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
   This generates:
   - `*.freezed.dart` files (immutable classes)
   - `*.g.dart` files (JSON serialization)

5. **Run the app:**
   ```bash
   flutter run
   ```

### Android Setup

The app requires the following permissions (already configured in `AndroidManifest.xml`):
- `CAMERA` - For video recording
- `RECORD_AUDIO` - For audio recording
- `READ_EXTERNAL_STORAGE` - For reading media files
- `WRITE_EXTERNAL_STORAGE` - For saving media files (Android 9 and below)
- `READ_MEDIA_VIDEOS` - For reading video files (Android 13+)

### iOS Setup

Add the following to `ios/Runner/Info.plist`:
```xml
<key>NSCameraUsageDescription</key>
<string>We need camera access to record video answers</string>
<key>NSMicrophoneUsageDescription</key>
<string>We need microphone access to record audio answers</string>
```

---

## 🎨 Design System

### Colors

All colors extracted from Figma design:

```dart
// Text Colors
text1: #FFFFFF        // Primary text
text2: #CCCCCC        // Secondary text
text3: #999999        // Tertiary text
text4: #666666        // Quaternary text
text5: #333333        // Quinary text

// Base Colors
base1: #000000        // Background
base2: #1A1A1A        // Surface

// Accent Colors
primaryAccent: #9196FF // Primary accent (blue)
secondaryAccent: #FF6B6B // Secondary accent

// Surface Colors
surfaceWhite1: #FFFFFF
surfaceWhite2: #F5F5F5

// Border Colors
border1: #333333
```

### Typography

**Font Family**: Space Grotesk

**Text Styles**:
- `heading1Bold`: 32px, Bold, Line height: 40px
- `heading2Bold`: 24px, Bold, Line height: 32px
- `heading3Regular`: 20px, Regular, Line height: 28px
- `body1Regular`: 16px, Regular, Line height: 24px
- `body2Regular`: 14px, Regular, Line height: 20px
- `buttonText`: 16px, Bold
- `cardText`: 14px, Regular

### Spacing

Consistent spacing values:
- `xs`: 4px
- `sm`: 8px
- `md`: 16px
- `lg`: 24px
- `xl`: 32px
- `screenPadding`: 20px
- `cardSpacing`: 12px
- `buttonSpacing`: 32px
- `sectionSpacing`: 40px

### Dimensions

- Card height: 100px
- Card width: 100px
- Button height: 56px
- Border radius: 8px, 12px
- Progress bar height: 4px

---

## 📱 Screenshots & Features

### Experience Selection Screen
- Horizontal scrollable experience cards
- Grayscale unselected cards
- Multi-line text input (250 chars)
- Animated card reordering on selection
- Progress indicator (20%)

### Onboarding Question Screen
- Question display with text input (600 chars)
- Audio recording with waveform
- Video recording with native camera
- Dynamic layout (buttons hide when media recorded)
- Animated Next button width
- Progress indicator (60%)

---

## 🧪 Testing

To run tests:
```bash
flutter test
```
