# Product Requirements Document (PRD)
## Personality Test Mobile Application

### Project Overview

**Product Name:** Personality Test App (Working Title)  
**Platform:** iOS & Android (Flutter)  
**Version:** 1.0.0  
**Document Date:** November 2024  
**Author:** Senior Lead Developer

---

## 1. Executive Summary

We are developing a mobile personality test application featuring three engaging Korean-culture-based personality tests. The app will use a swipe-card interface, gamified elements, and strategic ad placements for monetization. The target audience is Korean users aged 20-40, with potential expansion to the Thai market.

### Core Features
- 3 unique personality tests (6 questions each)
- Tag-based scoring algorithm
- Social sharing capabilities  
- AdMob integration for monetization
- Cute and witty design aesthetic

---

## 2. Product Specifications

### 2.1 Test Content Structure

The app contains three personality tests:

#### Test 1: Ramen Persona (🍜)
- **Theme:** Discover personality through ramen cooking habits
- **Questions:** 6 multiple-choice questions
- **Result Types:** 5 personas (Scientist, Healer, Artist, Speedster, Party Host)

#### Test 2: KakaoTalk Relationship Type (💬)
- **Theme:** Communication style analysis through messaging habits
- **Questions:** 6 multiple-choice questions
- **Result Types:** 6 types (Golden Retriever, Cat, MC, Healer, Secretary, Owl)

#### Test 3: Office Animal Type (💼)
- **Theme:** Workplace personality as animals
- **Questions:** 6 multiple-choice questions
- **Result Types:** 6 animals (Lion, Fox, Dog, Owl, Sloth, Octopus)

### 2.2 Scoring Algorithm

```
Tag Point System:
1. Each answer contains multiple tags with point values
2. Questions have weight multipliers (1.0 - 2.0)
3. Final score = Σ(tag_points × question_weight)
4. Result = Highest scoring personality type
```

**Implementation Example:**
```dart
Map<String, double> calculateScores(List<Answer> answers) {
  // Tag accumulation with weighted scoring
  // Return personality type with highest score
}
```

---

## 3. Technical Architecture

### 3.1 Technology Stack
- **Framework:** Flutter (Latest stable version)
- **Language:** Dart
- **State Management:** Provider / Riverpod
- **Local Storage:** SharedPreferences
- **Analytics:** Firebase Analytics
- **Ads:** Google AdMob
- **Backend:** Firebase (optional for future features)

### 3.2 Data Structure

Tests are stored as JSON files in local assets:
```
assets/
  data/
    ramen_test.json
    kakaotalk_test.json
    office_test.json
  images/
    tests/
      [test-specific images]
```

### 3.3 JSON Schema

```json
{
  "version": "1.0.0",
  "testInfo": {
    "id": "string",
    "title": "string",
    "icon": "emoji",
    "questionCount": 6
  },
  "questions": [{
    "id": "string",
    "text": "string",
    "weight": "number",
    "answers": [{
      "id": "string",
      "text": "string",
      "tags": {
        "tagName": "points"
      }
    }]
  }],
  "resultTypes": [{
    "id": "string",
    "title": "string",
    "description": "string",
    "primaryTags": ["string"],
    "requiredScore": "number",
    "traits": ["string"],
    "shareMessage": "string"
  }]
}
```

---

## 4. User Interface Design

### 4.1 Design Principles
- **Style:** Cute, witty, and playful
- **Colors:** Vibrant gradients for each test theme
- **Typography:** Rounded, friendly fonts (Korean & English)
- **Animations:** Smooth transitions with physics-based animations

### 4.2 Screen Flow

```
Splash Screen (1s)
    ↓
Onboarding (First launch only - 3 screens)
    ↓
Main Home (Swipe cards)
    ↓
Test Selection → Question Flow → Result Screen
                      ↓
                  Share/Save/Retry
```

### 4.3 Main Screens

#### Home Screen
- **Layout:** Single card swipe interface (PageView)
- **Components:**
  - App title header
  - Large test cards with gradient backgrounds
  - Test icon (emoji)
  - Test title and description
  - "Start Test" CTA button
  - Page indicators (dots)
  - Optional: Daily test recommendation badge

#### Question Screen
- **Layout:** Stack-based card interface
- **Components:**
  - Progress indicator (top)
  - Question number (e.g., "3/6")
  - Question text (large, centered)
  - Answer options (2-4 buttons)
  - Swipe animation on selection

#### Result Screen
- **Layout:** Centered reveal animation
- **Components:**
  - Result title with emoji
  - Character illustration
  - Personality description
  - Trait list
  - Share buttons (KakaoTalk, Instagram, etc.)
  - "Try Another Test" CTA
  - "View Detailed Analysis" (Rewarded ad)

### 4.4 UI Components Library

```dart
// Custom widgets needed:
- SwipeableCard
- GradientButton  
- ProgressIndicator
- AnimatedResultCard
- ShareBottomSheet
```

---

## 5. Features & Functionality

### 5.1 Core Features (MVP)

| Feature | Priority | Description |
|---------|----------|-------------|
| Test Taking | P0 | Complete 6-question flow with swipe interactions |
| Result Calculation | P0 | Tag-based scoring algorithm |
| Result Display | P0 | Show personality type with description |
| Share Function | P0 | Generate shareable image with result |
| Ad Integration | P0 | Display ads at strategic points |

### 5.2 Ad Placement Strategy

1. **Interstitial Ad:** After question 3 (optional)
2. **Rewarded Ad:** For detailed result analysis
3. **Native Ad:** Bottom of home screen
4. **App Open Ad:** On app launch (after splash)

### 5.3 Future Features (v2.0)
- User profiles with test history
- Comparison with friends
- Weekly new tests
- Premium ad-free version
- Multi-language support (Thai, English)

---

## 6. Development Guidelines

### 6.1 Code Organization

```
lib/
  models/
    test_model.dart
    question_model.dart
    result_model.dart
  screens/
    home_screen.dart
    test_screen.dart
    result_screen.dart
  widgets/
    custom_card.dart
    answer_button.dart
  services/
    test_service.dart
    ad_service.dart
    share_service.dart
  utils/
    constants.dart
    helpers.dart
```

### 6.2 Best Practices

1. **State Management:** Use Provider for test state
2. **Animations:** Flutter Animate package for smooth transitions
3. **Responsive Design:** Support various screen sizes
4. **Error Handling:** Graceful fallbacks for ad loading failures
5. **Performance:** Lazy load images, optimize JSON parsing

### 6.3 Testing Requirements

- Unit tests for scoring algorithm
- Widget tests for UI components
- Integration tests for complete test flow
- Device testing: iOS 13+, Android 6.0+

---

## 7. Deployment & Analytics

### 7.1 Analytics Events

Track these key events:
- `test_started` (test_id)
- `question_answered` (test_id, question_id, answer)
- `test_completed` (test_id, result_type)
- `result_shared` (test_id, platform)
- `ad_impression` (ad_type, placement)

### 7.2 Success Metrics

- **Engagement:** Test completion rate > 80%
- **Retention:** D1 retention > 40%  
- **Monetization:** Average 2-3 ad views per session
- **Virality:** Share rate > 20%

---

## 8. Localization

### 8.1 Initial Languages
- Korean (Primary)
- Thai (Secondary)

### 8.2 Localization Files
```
assets/
  i18n/
    ko.json
    th.json
```

---

## 9. Risk Mitigation

| Risk | Impact | Mitigation |
|------|--------|------------|
| Low ad revenue | High | Implement multiple ad networks |
| Poor retention | High | A/B test questions and results |
| Technical bugs | Medium | Comprehensive testing + soft launch |
| Content sensitivity | Low | Review all content for appropriateness |

---

## 10. Timeline

### Phase 1: MVP (Week 1-2)
- Basic UI implementation
- Core test functionality
- AdMob integration

### Phase 2: Polish (Week 3)
- Animations and transitions
- Share functionality
- Analytics integration

### Phase 3: Launch Prep (Week 4)
- Testing and bug fixes
- Store listings preparation
- Soft launch in test market

---

## Appendix

### A. Design References
- Reference apps: MBTI Test, Forest, Duolingo (for gamification)
- Color schemes: Bright, gradient-based per test theme
- Animation style: Smooth, playful, physics-based

### B. Technical Dependencies

```yaml
dependencies:
  flutter: sdk
  provider: ^6.0.0
  shared_preferences: ^2.0.0
  google_mobile_ads: ^3.0.0
  share_plus: ^7.0.0
  flutter_animate: ^4.0.0
  cached_network_image: ^3.0.0
  screenshot: ^2.0.0
  carousel_slider: ^4.0.0
```

### C. JSON Data Files
*[Full JSON structures provided separately for each test]*

---

**Document Version Control**
- v1.0.0 - Initial PRD
- Last Updated: November 2024
- Next Review: Post-MVP launch

**Contact**
- Product Owner: [Name]
- Lead Developer: [Name]
- Design Lead: [Name]

---

*This PRD serves as the single source of truth for the development team. Any clarifications or changes should be documented and communicated to all stakeholders.*