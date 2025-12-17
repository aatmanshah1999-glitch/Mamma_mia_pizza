## Architecture
- Feature-first architecture
- Riverpod AsyncNotifier for state management
- Repository pattern with mock JSON data

## State Management
- Riverpod used for predictable, testable state
- AsyncValue handles loading & error states

## Time Spent
- ~3.5 hours

## Trade-offs
- No persistent storage
- No pagination
- Basic animations only

## Setup
flutter pub get
flutter run

## Demo
apk link : https://drive.google.com/file/d/1xZnyWeLGJyMybxyOwRkrFgc1uROKCjE5/view?usp=sharing

Assumptions Made
Since this is a time-boxed prototype, I made a few reasonable assumptions to focus on core functionality and user experience.
* Orders move linearly through stages (Order Placed → Preparing → Out for Delivery → Delivered).
* Only forward progression is allowed; reverting stages is out of scope.
* A single user role (staff) manages order status updates.
* Data is mocked locally using JSON to simulate backend behavior.
* Real-time updates are simulated via state changes rather than network polling or sockets.

Navigation & User Flow Decisions
* A list-to-detail navigation pattern was chosen for simplicity and familiarity.
* Order details are shown on a dedicated screen to avoid overwhelming the list view.
* Status updates happen in-place on the detail screen without navigating away, preserving user context.
* Expandable status sections allow users to focus on relevant orders.

UI / UX Decisions
* Status-based color coding (orange, blue, green) provides immediate visual feedback.
* The active delivery stage is highlighted instead of marked complete, ensuring progress clarity.
* Subtle animations are used to reinforce state changes without being distracting.
* Material 3 components and theming are used for consistency and automatic dark mode support.

State Management Choices
* Riverpod was selected for predictable and testable state management.
* Business state (orders) is separated from UI-only state (expanded sections).
* The detail screen derives its data from shared state instead of navigation arguments, ensuring consistency.

Trade-offs Made
* Network layer and persistence were intentionally skipped to prioritize UI correctness and state flow.
* Animations were implemented using implicit widgets for simplicity and maintainability.
* Accessibility enhancements beyond Material defaults were deferred due to time constraints.

Future Improvements (If Extended)
* Integrate real backend APIs or WebSocket-based live updates.
* Add role-based permissions (e.g., driver vs kitchen staff).
* Persist order state and UI preferences locally.
* Improve accessibility with semantic labels and screen reader support.
* Add automated widget and state tests.