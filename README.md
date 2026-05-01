# api_integration

A mobile application built with Flutter that fetches and displays data from a public API using modern state management and clean architecture principles.
## Getting Started

Features:

- API Integration: Fetching posts from JSONPlaceholder.

- State Management: Implemented using Cubit (Bloc) for predictable state transitions.

- Networking: Utilized Dio for robust HTTP requests and custom error handling.

- Navigation: Managed via Named Routes with centralized route constants.

UI/UX:

- Loading indicators during data fetching.

- Graceful error handling with "Retry" functionality.

- Responsive list view and detailed post view.



Project Structure:

- The project follows a simplified Clean Architecture to ensure separation of concerns:

   data/: Contains the PostModel and PostService (Data source).

   cubit/: Contains the PostCubit and PostState (Business logic).

   presentation/: Contains the UI screens (HomeScreen, DetailsScreen).

   core/: Contains constants like AppRoutes and ApiConstants and colorConstants.


Libraries Used
 - flutter_bloc: For state management.
 - dio: For network requests.

Install dependencies:
 - flutter pub get

Run the app:
 - flutter run

