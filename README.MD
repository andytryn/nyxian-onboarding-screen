# OnBoarding - iOS Onboarding Screen

A native iOS application that demonstrates a modern onboarding experience with swipeable pages, interactive navigation, and smooth animations. Built with Objective-C and UIKit, deployed using the Nyxian toolchain.

## Overview

This app provides a complete onboarding flow that introduces users to the application through three beautifully designed screens. Users can navigate through the onboarding using swipe gestures or navigation buttons, with the ability to skip the entire flow if desired.

The onboarding experience includes:

- **Welcome Screen** - Introduces the app with a star icon and welcoming message
- **Stay Connected Screen** - Highlights connectivity features with a notification bell icon
- **Ready to Go Screen** - Final screen with a checkmark icon and call-to-action

## Requirements

- iOS 17.0 or later
- Apple Developer Account (free or paid)
- Nyxian IDE installed on your iOS device
- Certificate for signing the app

## Features

- Three-screen onboarding flow with swipeable navigation
- Horizontal page transitions using UIPageViewController
- Page indicator showing current position
- Skip button to bypass the onboarding
- Next button that transforms to "Get Started" on the final screen
- SF Symbols icons for modern, native iOS design
- Automatic onboarding completion tracking using NSUserDefaults
- Smooth cross-dissolve transition to home screen after completion
- Safe area handling for all iOS device sizes
- Light and dark mode support using system colors
- Auto Layout constraints for responsive design

## Project Structure

```
.
├── AppDelegate.h                        # Application delegate header
├── AppDelegate.m                        # Application delegate implementation
├── Main.m                               # Application entry point
├── Config/
│   ├── Project.plist                    # Project configuration (bundle ID, version, frameworks, linker flags)
│   └── Editor.plist                     # Editor settings
├── Controllers/
│   ├── Onboarding/
│   │   ├── OnboardingViewController.h   # Main onboarding container controller header
│   │   ├── OnboardingViewController.m   # Main onboarding container controller implementation
│   │   ├── OnboardingPageViewController.h # Individual onboarding page controller header
│   │   └── OnboardingPageViewController.m # Individual onboarding page controller implementation
│   └── Home/
│       ├── HomeViewController.h         # Home screen controller header
│       └── HomeViewController.m         # Home screen controller implementation
├── Resources/                           # App resources (currently empty)
└── Screenshots/                         # App screenshots
```

## Frameworks

- **Foundation** - Basic Objective-C classes and utilities (NSUserDefaults, NSString, NSArray)
- **UIKit** - User interface components (UIPageViewController, UIButton, UILabel, UIImageView, UIPageControl)

## Deployment

This project uses [Nyxian](https://github.com/ProjectNyxian/Nyxian) for deployment. Nyxian is an iOS IDE that allows you to develop, compile, and run native iOS apps directly on unjailbroken iOS devices.

### Setup Instructions

1. Sign Nyxian using your Apple Developer certificate
2. Install Nyxian on your iOS device
3. Import the same certificate used for signing Nyxian
4. Open this project in Nyxian
5. Build and run the app

## Screenshots

![Screenshot 1](Screenshots/1.png)
![Screenshot 2](Screenshots/2.png)
![Screenshot 3](Screenshots/3.png)
![Screenshot 4](Screenshots/4.png)

## Usage

1. Launch the app to see the onboarding flow (first launch only)
2. Swipe left or right to navigate between onboarding screens
3. Tap the "Skip" button in the top-right corner to skip the onboarding
4. Tap "Next" to proceed to the next screen
5. On the final screen, tap "Get Started" to complete the onboarding
6. The app will transition to the home screen after completion
7. On subsequent launches, the app will skip the onboarding and go directly to the home screen

## Technical Details

- **Language**: Objective-C
- **Memory Management**: ARC (Automatic Reference Counting)
- **Architecture**: MVC (Model-View-Controller)
- **Navigation**: UIPageViewController with horizontal scroll transition
- **State Management**: NSUserDefaults for onboarding completion status
- **Bundle Identifier**: `com.example.onboarding`
- **Minimum iOS Version**: 17.0
- **Icon System**: SF Symbols (star.fill, bell.fill, checkmark.circle.fill)

## Notes

- Onboarding completion status is stored in NSUserDefaults with key "OnboardingCompleted"
- The onboarding flow only appears on the first app launch
- Users can skip the onboarding at any time using the Skip button
- Page transitions are animated using UIPageViewController's built-in scroll animation
- The final screen shows "Get Started" instead of "Next" button
- Home screen navigation uses UINavigationController for standard iOS navigation
- All UI elements respect safe area insets for notch and status bar compatibility
- The app supports both light and dark mode using system dynamic colors
