<div align="center">

# 🛍️ Elevate Products App

**A responsive, adaptive Flutter e-commerce catalog powered by Clean Architecture, Cubit, and Dependency Injection.**

[![Flutter](https://img.shields.io/badge/Flutter-Framework-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-Language-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean_Architecture-2EA44F?style=for-the-badge)]()
[![State Management](https://img.shields.io/badge/State_Management-Cubit-00B4D8?style=for-the-badge)]()
[![DI](https://img.shields.io/badge/DI-GetIt-6F42C1?style=for-the-badge)]()

</div>

---

## 📌 Overview

**Elevate Products App** is a Flutter application built as part of the Elevate technical assessment. It consumes the [Fake Store API](https://fakestoreapi.com/products) to display a clean, structured product catalog with a strong focus on **scalable architecture**, **UI fidelity**, **adaptive layouts across screen sizes**, and **resilient error handling**.

---

## ✨ Key Features

- **Structured Product Catalog:** Grid-based product cards displaying product imagery, title, description, active & discounted price formatting, ratings, and quick-action controls.
- **Multi-Breakpoint Adaptive UI:** Dedicated layouts for **Mobile**, **Tablet**, and **Large Tablet (e.g., iPad Pro 12.9")** using `LayoutBuilder`, `SizeConfig`, and dynamic typography scaling.
- **Smooth Loading Experience:** Skeleton placeholders powered by `Skeletonizer` during asynchronous API fetches.
- **Centralized Error Handling:** Maps `Dio` networking exceptions into structured `Failure` models to surface clear, user-friendly error states.
- **Decoupled & Testable Codebase:** Strict separation of layers following Clean Architecture, Repository Pattern, and Service Locator DI.

---

## 🏛️ Architecture & Data Flow

The application adheres to **Clean Architecture** combined with **MVVM / Cubit** to keep business logic independent from UI and networking details.

```text
┌─────────────────────────────────────────────────────────────────────────┐
│                             DATA FLOW                                   │
└─────────────────────────────────────────────────────────────────────────┘

  UI (HomeView) ──▶ ProductCubit ──▶ Repo (Domain Contract)
                                           │
                                           ▼
  Fake Store API ◀── ApiServices (Dio) ◀── RemoteDataSource ◀── RepoImpl
```

### 📂 Folder Structure

```text
lib/
├── core/
│   ├── errors/            # Failure models & DioException mapping
│   ├── services/          # ApiServices (Dio) & Service Locator (get_it)
│   └── utils/             # Constants, styles, assets, SizeConfig & AdaptiveLayout
└── home/
    ├── data/
    │   ├── data_sources/  # RemoteDataSource contract & implementation
    │   ├── models/        # ProductModel JSON serialization
    │   └── repos/         # RepoImplementation
    ├── domain/
    │   └── repos/         # Abstract Repo interface
    └── presentation/
        ├── manager/       # ProductCubit & ProductState
        └── views/         # HomeView, adaptive layouts & reusable widgets
```

### 🧩 Design Patterns Applied

| Pattern | Implementation Details |
| :--- | :--- |
| **Clean Architecture** | Separates the codebase into `Data`, `Domain`, and `Presentation` layers with clear dependency boundaries. |
| **Repository Pattern** | Abstracts remote API calls behind an abstract `Repo` contract implemented by `RepoImplementation`. |
| **BLoC / Cubit** | Unidirectional state flow via `ProductCubit` emitting explicit loading, success, and failure states. |
| **Dependency Injection** | Managed via `get_it` using `LazySingleton` for networking/data layers and `Factory` for `ProductCubit`. |

---

## 📱 Responsive & Adaptive Strategy

The UI adapts seamlessly across screen widths through a custom `AdaptiveLayout` wrapper paired with `SizeConfig` breakpoints and dynamic font scaling (`getScaleFactor`):

| Viewport | Breakpoint (`maxWidth`) | Layout Target |
| :--- | :--- | :--- |
| **Mobile** | `< 600px` | `mobileLayout` |
| **Tablet** | `600px – 899px` | `tabletLayout` |
| **Large Tablet / Wide** | `≥ 900px` | `bigTabletLayout` |

---

## 🛠️ Tech Stack & Packages

| Category | Package / Tool | Purpose |
| :--- | :--- | :--- |
| **Framework** | Flutter & Dart | Cross-platform UI & application logic |
| **State Management** | `flutter_bloc` | Predictable state handling via `Cubit` |
| **Networking** | `dio` | REST API client & interceptable error handling |
| **Dependency Injection** | `get_it` | Service locator for decoupled dependencies |
| **Loading UI** | `skeletonizer` | Shimmer/skeleton placeholders during data loading |

---

## 🌐 API Reference

| Method | Endpoint | Description |
| :--- | :--- | :--- |
| `GET` | `https://fakestoreapi.com/products` | Fetches the complete list of products |

---

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd <your-repo-folder>
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

---

<div align="center">
  Developed by <strong>Radwa Adel</strong>
</div>