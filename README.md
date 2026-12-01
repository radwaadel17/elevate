# Elevate Flutter Task – Products App

A responsive and adaptive Flutter application that fetches and displays a catalog of products from the [Fake Store API](https://fakestoreapi.com/products), built using **Clean Architecture**, **Cubit (BLoC)** state management, **Repository Pattern**, and **Dependency Injection (`get_it`)**.

## Features

- **Product Listing:** Displays products in a structured grid view with product image, title, description, price (including discounted price styling), rating, and action buttons.
- **Adaptive & Responsive UI:** Dedicated layouts for **Mobile** and **Tablet** viewports via an `AdaptiveLayout` wrapper.
- **State Handling:** Handles loading, success, and error states cleanly, featuring skeleton loading placeholders using `Skeletonizer`.
- **Error Handling:** Centralized API error handling mapping `Dio` exceptions to structured failure messages.

## Architecture

The project follows **Clean Architecture** principles to ensure separation of concerns, scalability, and maintainability:

```text
lib/
├── core/
│   ├── errors/          # Failure & exception handling
│   ├── services/        # API service (Dio) & Service Locator (get_it)
│   └── utils/           # Constants, styles, assets, and adaptive layouts
└── home/
    ├── data/
    │   ├── data_sources/ # RemoteDataSource interface & implementation
    │   ├── models/       # ProductModel JSON serialization
    │   └── repos/        # RepoImplementation
    ├── domain/
    │   └── repos/        # Abstract Repo contract
    └── presentation/
        ├── manager/      # ProductCubit & ProductState
        └── views/        # HomeView & reusable UI widgets
```

### Architectural Patterns Used
- **Clean Architecture:** Strict separation between `Data`, `Domain`, and `Presentation` layers.
- **Repository Pattern:** Abstracts the remote data source behind a domain repository contract (`Repo` / `RepoImplementation`).
- **State Management (BLoC / Cubit):** Unidirectional state flow managed by `ProductCubit` and consumed via `BlocBuilder`.
- **Dependency Injection:** Managed through `get_it` with `LazySingleton` registrations for networking/data layers and `Factory` registration for `ProductCubit`.

## Tech Stack & Packages

- **Flutter & Dart**
- **`flutter_bloc`** – State management (Cubit)
- **`dio`** – HTTP client for REST API integration
- **`get_it`** – Dependency injection (Service Locator)
- **`skeletonizer`** – Loading state shimmer/skeleton UI

## API Endpoint

- **GET** `https://fakestoreapi.com/products`

## Getting Started

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd <your-repo-folder>
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the application:**
   ```bash
   flutter run
   ```