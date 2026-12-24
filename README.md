# Daily Lingo — 每日實用會話英語學習 App

A cross-platform **Flutter** mobile app (iOS & Android) for daily practical English conversation (**實用會話**) at an everyday practical intermediate level—blending natural idioms/slang with polished business expressions.

## Key Features
- **Today (`今日學習`)**: Daily practical conversation cards with `中文意思`, `使用場景`, A/B `對話用例` (highlighted target phrase + Traditional Chinese translations), deterministic in-app dictionary links (**Cambridge Dictionary 繁體中文**, **Oxford Learner's**, **YouGlish**), bookmarking, and offline on-device **TTS playback**.
- **Built-in Starter Pack + Multi-Provider BYOK**: Ships with 15 curated practical conversation items spanning all 5 core categories so the app works immediately out of the box, plus Bring-Your-Own-Key support for **OpenAI**, **Google Gemini**, **Anthropic Claude**, and **Custom OpenAI-compatible** endpoints (stored securely in iOS Keychain / Android Keystore).
- **Personalization**:
  - **Daily push count**: Quick presets `5 / 10 / 15 / 20` + custom `1–30` with automatic chunking (`<= 10` per LLM call) and local history deduplication.
  - **Push schedule**: Configurable **Daily Digest (`每日彙整`)** or **Spaced Drip (`分散推送`)** local notifications.
  - **Suitable gender (`男性` / `女性`) + Independent TTS Voice**: Subtle, non-stereotyped dialogue framing with independent device TTS voice and speech-rate selection.
  - **情境 (`日常生活` / `職場溝通` / `旅遊出行` + mutually exclusive `Random`)** & **主題 (Free-text + `Random` toggle)**.
- **Revision (`複習`)**: Interactive flip flashcards with lightweight **SM-2 spaced repetition** (`不熟 / 普通 / 熟練`) and filtered queues (`今日到期` / `未掌握` / `已收藏` / `按情境`).
- **History & Archive (`歷史紀錄`)**: Local **Drift (SQLite + FTS5)** database with instant English & Traditional Chinese keyword search, multi-facet filters (`情境`, `主題`, `核心分類`, `推送日期` calendar/range, `掌握狀態`, `已收藏`), and sync-ready JSON export/import backup.

## Development & Build

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter build apk --release
```
