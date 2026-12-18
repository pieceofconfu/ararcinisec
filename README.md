# ararcinisec

**Araçını Seç** is a **Flutter / Dart** mobile application that helps users in the Turkish automotive market find the right **car or motorcycle** through guided multi-step preference questionnaires, **Google Gemini (`gemini-2.5-flash`)** structured JSON recommendations, and AI-generated vehicle imagery.

---

## Features

- **Startup Connectivity Check:** Verifies internet access on launch (`ConnectivityCheckScreen`) before entering the app.
- **Guided Car & Motorcycle Flows:**
  - **Cars:** Body/car type (`car_type.dart`), budget (`budget_questions_screen_car.dart`), fuel type (`fuel_type_questions_screen_car.dart`), transmission (`shift_type_questions_screen.dart`), usage type (`usage_type_questions_screen_car.dart`), and personal preferences (`personel_opinion_questions_car.dart`).
  - **Motorcycles:** Motorcycle type (`motocycle_type.dart`), license class (`licence_type_questions_screen_motocycle.dart`), budget (`budget_questions_screen_motocycle.dart`), and personal preferences (`personel_opinion_questions_motocycle.dart`).
- **Structured AI Recommendations (`GeminiService`):** Calls Google Gemini `gemini-2.5-flash` with `response_mime_type: "application/json"` to return exactly 3 Turkish vehicle recommendations containing `modelName`, `priceRange` (TRY), `description`, `reason`, and `imageQuery`.
- **Visual Generation & Offline Caching (`ImagineService` & `ResultScreen`):** Generates 16:9 realistic vehicle previews via Vyro/Imagine Art API (`https://api.vyro.ai/v2/image/generations`), saves PNGs to local app documents (`path_provider`), and caches the last recommendation summary in `SharedPreferences` for instant recall from the home screen. (An `UnsplashService` fallback client is also included.)
- **Rich UI & Automotive Blog:** Lottie animations, custom `MontserratAlternates` typography, splash/launcher icons (`flutter_native_splash`, `flutter_launcher_icons`), expandable image accordions, and blog list/detail screens.

---

## Repository Structure

| Path | Responsibility |
| :--- | :--- |
| `lib/main.dart` | App entry point loading `.env` via `flutter_dotenv` and starting `ConnectivityCheckScreen`. |
| `lib/screens/` | Multi-step car/motorcycle wizard screens, `HomeAndSelectionScreen`, `ResultScreen`, `LoginScreen`, `BlogScreen`, `BlogDetailScreen`, and `ExpandedImageAccordion`. |
| `lib/services/gemini_service.dart` | Google Gemini `gemini-2.5-flash` REST client returning structured Turkish JSON recommendations. |
| `lib/services/imagine_service.dart` | Multipart client for Vyro/Imagine Art v2 image generation. |
| `lib/services/unsplash_service.dart` | Unsplash photo search client (`UNSPLASH_API_KEY`). |
| `lib/services/connectivity_service.dart` | Network connectivity helper. |
| `lib/widgets/global_button.dart` | Reusable styled primary button widget. |
| `assets/` | Lottie JSON animations, sample car photos, logos, and `MontserratAlternates-Bold.otf`. |
| `pubspec.yaml` | Flutter package dependencies (`lottie`, `http`, `flutter_dotenv`, `shared_preferences`, `path_provider`, etc.) and asset declarations. |

---

## Requirements & Setup

- **Flutter SDK** (Dart `>=3.2.3 <4.0.0`)
- Create a `.env` file in the project root with your API keys (referenced in `pubspec.yaml`):
  ```env
  GEMINI_API_KEY=your_google_gemini_api_key
  IMAGINE_ART_API_KEY=your_imagine_art_api_key
  UNSPLASH_API_KEY=your_unsplash_access_key
  ```
- Install packages and run:
  ```bash
  flutter pub get
  flutter run
  ```
