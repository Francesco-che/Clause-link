# Project Specification: Relative Clause Connector (Flutter / Dart)

## 1. Project Overview & Goal
Build a standalone, offline-ready **Flutter** educational application in **English** called **"Relative Clause Connector"**.
- **Target Platform:** Flutter Web (`chrome`) and Desktop (`windows`/`linux`) so it can be demonstrated smoothly on any classroom computer without external backend dependencies.
- **Language:** 100% of the UI, instructions, questions, buttons, and feedback must be in **English**.
- **Privacy & Scope:** No login, no user accounts, no database, and no personal data collection. All learning content must be hardcoded cleanly in a local Dart data file.

---

## 2. Visual Design, Palette & Aesthetics
Follow a **clean, modern, minimalist UI** using Material 3, rounded cards, subtle gradients, and clear Material Icons (`Icons.*`).

### Exact Color Palette (Use these exact hex constants in `AppColors`)
- **Warm Sand / Accent (`Brandy`):** `Color(0xFFE2C6A2)` — Use for subtle highlights, grammar rule badges, or neutral accents.
- **Soft Mint (`Vista Blue`):** `Color(0xFF8CD9B1)` — Use for success states, correct answer highlights, and progress indicators.
- **Teal (`Puerto Rico`):** `Color(0xFF4BCEC1)` — Use as primary gradient start/end and active interactive elements.
- **Soft Sky (`Danube`):** `Color(0xFF6F9ED8)` — Use for secondary cards, sentence-combination badges, and subtle gradient transitions.
- **Deep Sky (`Havelock Blue`):** `Color(0xFF3D96D6)` — Use for primary action buttons, headers, and main gradient anchors.
- **Background & Text:** Use a clean off-white/slate background (`Color(0xFFF7F9FC)`), pure white (`Colors.white`) for main cards with soft elevation/shadows, and dark slate (`Color(0xFF1E293B)`) for high-contrast readable text.

### Visual & UI Guidelines
- **Gradients:** Apply smooth `LinearGradient` backgrounds on the top AppBar/Header banner and primary action buttons combining **Havelock Blue (`#3D96D6`)**, **Danube (`#6F9ED8`)**, and **Puerto Rico (`#4BCEC1`)**.
- **Icons:** Include meaningful Material Icons everywhere (e.g., `Icons.school_rounded`, `Icons.link_rounded`, `Icons.check_circle_rounded`, `Icons.cancel_rounded`, `Icons.refresh_rounded`, `Icons.lightbulb_outline_rounded`, `Icons.emoji_events_rounded`).
- **Minimalism:** Center the main content inside a responsive container (`ConstrainedBox(maxWidth: 720)`) so it looks like a polished app on wide desktop/browser screens without clutter.

---

## 3. Mandatory Functional & Pedagogical Requirements
The app must strictly satisfy all client requirements:

1. **Minimum 12 Exercises (Create 12 to 15 well-crafted items):**
   - Must cover all five relative pronouns: **`who`**, **`which`**, **`that`**, **`whose`**, and **`where`**.
2. **Required Exercise Types:**
   - **Standard Relative Pronoun Selection** (choose the right relative pronoun to complete a sentence).
   - **At least 5 Sentence-Combination Tasks:** Display two separate sentences (e.g., *"Sentence A: I met a woman. Sentence B: Her brother is a pilot."*) and ask the user to select the correct combined single sentence (*"I met a woman whose brother is a pilot."*). Visually tag these tasks with a `"Sentence Combination"` badge and icon.
   - **At least 2 Pronoun Omission Tasks:** Exercises where the relative pronoun acts as the object of the relative clause and **can be omitted** (e.g., *"The book ___ I bought yesterday is amazing."* -> Correct option explicitly shows omission such as `"Ø (no pronoun needed) / that"` or `"both 'which' and omitting the pronoun are correct"`). Clearly highlight `"Pronoun Omission"` in the grammar explanation.
3. **Immediate Full-Sentence Feedback:**
   - As soon as the user selects an answer, lock the options and display a clear feedback card:
     - Visual indicator (green/mint for correct, soft coral/red for incorrect).
     - **Full-Sentence Feedback:** Always display the **complete, grammatically correct sentence** in bold so the learner reads the full structure in context.
     - **Short Grammar Tip:** 1–2 concise sentences explaining *why* that pronoun or omission applies.
4. **Live Score & Progress Tracking:**
   - Always visible at the top of the quiz screen:
     - Text counter (e.g., `Question 3 of 12`) + animated `LinearProgressIndicator`.
     - Live score pill/badge (e.g., `Score: 2`).
5. **Restart Function:**
   - Include a **`Restart`** button with `Icons.refresh_rounded` accessible in the top bar during the quiz (with a quick confirmation or direct reset) AND a prominent **`Restart Practice`** button on the Final Results screen.
6. **Screens / User Flow:**
   - **Welcome Screen:** App title, brief explanation of what the student will practice (`who, which, that, whose, where`, sentence combination, pronoun omission), a quick color-coded grammar cheat-sheet card, and a `"Start Practice"` gradient button.
   - **Practice Screen:** Header with Progress & Score, Exercise Type Badge, Question Prompt (showing Sentence 1 & Sentence 2 clearly if it's a combination task), 3–4 multiple-choice option cards, Full-Sentence Feedback box, and `"Next Question"` / `"See Results"` button.
   - **Summary / Results Screen:** Trophy icon, final score and percentage, brief encouraging message based on score, breakdown of topics practiced, and `"Restart Practice"` button.

---

## 4. Architecture & Code Style Rules
Keep the codebase **simple, modular, and easy to understand and explain aloud** during a live presentation:

- **No External Packages:** Use only `package:flutter/material.dart`. Do not add third-party packages to `pubspec.yaml`.
- **Clean Folder Structure inside `lib/`:**
  - `lib/main.dart` — App entry point and `MaterialApp` theme setup.
  - `lib/theme/app_colors.dart` — The 5 custom palette colors, gradients, and text styles.
  - `lib/models/question_model.dart` — Simple Dart class (`Question`) with fields: `id`, `type` (enum: `fillBlank`, `sentenceCombination`, `pronounOmission`), `prompt`, `secondSentence` (nullable `String`), `options` (`List<String>`), `correctIndex` (`int`), `fullCorrectSentence` (`String`), and `explanation` (`String`).
  - `lib/data/questions_data.dart` — Static list of 12–14 varied exercises meeting all criteria (`who`, `which`, `that`, `whose`, `where`, >=5 sentence combinations, >=2 pronoun omissions).
  - `lib/screens/home_screen.dart` — Welcome screen.
  - `lib/screens/quiz_screen.dart` — Main interactive exercise screen using straightforward `StatefulWidget` and `setState`.
  - `lib/screens/result_screen.dart` — Final score and restart screen.
- **Coding Style:**
  - Prefer explicit, readable variable names and standard `if/else` or `for` structures over dense functional chains or complex state management.
  - Add brief, clear English comments explaining the main UI sections and scoring/feedback logic.
  - Ensure `flutter analyze` passes with zero errors or warnings.