# Pinterest Clone (Flutter)

A high-fidelity, pixel-perfect clone of the Pinterest mobile application built using **Flutter**. This project demonstrates advanced Flutter UI concepts, Clean Architecture, and modern state management principles to replicate the smooth user experience of the original app.

## 📱 Features

-   **Home Feed**: Staggered dual-column masonry grid layout (Waterfall flow) typical of Pinterest.
-   **Pin Details**: Immersive detail view with hero animations, related pins, and action buttons.
-   **Search**: Full search functionality with category exploration.
-   **Create**: UI flow for creating new pins.
-   **Profile**: User profile screen displaying saved boards and pins.
-   **Responsive Design**: Optimized for mobile touch interfaces.

## 🛠 Tech Stack

-   **Framework**: [Flutter](https://flutter.dev/) (Framework)
-   **Language**: [Dart](https://dart.dev/)
-   **State Management**: [Riverpod](https://riverpod.dev/) (ProviderScope, ConsumerWidget)
-   **Navigation**: [GoRouter](https://pub.dev/packages/go_router) (Declarative routing)
-   **Networking**: [Dio](https://pub.dev/packages/dio) (HTTP client)
-   **Architecture**: Clean Architecture (Presentation, Domain, Data layers)

## 📂 Project Structure

This project follows a feature-first Clean Architecture to ensure scalability and maintainability:

```
lib/
├── core/               # App-wide configurations
│   ├── constants/      # API endpoints, assets strings
│   └── theme/          # App colors, text styles
│
├── features/           # Feature modules
│   ├── home/           # Home feed logic & UI
│   ├── search/         # Search functionality
│   ├── create/         # Create Pin flow
│   ├── pin_detail/     # Pin viewing logic
│   └── profile/        # User profile
│       ├── data/       # Repositories, Models, Data Sources
│       ├── domain/     # Entities, Use Cases (Business Logic)
│       └── presentation/ # Widgets, Screens, Providers
│
├── shared/             # Reusable UI components
│   └── widgets/        # MasonryGrid, CustomButtons, etc.
│
└── main.dart           # Application Entry Point
```

## 🚀 Getting Started

Follow these steps to set up the project locally.

### Prerequisites

-   [Flutter SDK](https://docs.flutter.dev/get-started/install) (Latest Stable)
-   [Dart SDK](https://dart.dev/get-dart)
-   Android Studio or VS Code with Flutter extensions.

### Installation

1.  **Clone the repository**
    ```bash
    git clone https://github.com/your-username/pinterest_clone.git
    cd pinterest_clone
    ```

2.  **Install Dependencies**
    ```bash
    flutter pub get
    ```

3.  **Run the App**
    Connect your device or start an emulator/simulator:
    ```bash
    flutter run
    ```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
