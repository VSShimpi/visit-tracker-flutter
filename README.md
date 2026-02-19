# VisitTracker

Flutter application for Visit Tracking & Questionnaire Module.  
Allows users to register, log in, fill MCQ-based questionnaires during site visits, and track submission history offline.

---

## Setup Instructions

1. **Clone the repository**

```bash
git clone https://github.com/VSShimpi/visit-tracker-flutter.git
cd visit-tracker-flutter
Install dependencies

flutter pub get
Run the app

flutter run
Make sure Flutter SDK is installed and a device/emulator is connected.

Libraries Used
get – State management & navigation

hive – Offline storage

hive_flutter – Hive integration with Flutter

geolocator – To get latitude/longitude for questionnaire submission

http – API calls (mock APIs only)

cupertino_icons – iOS icons

Assumptions & Limitations
APIs are mocked using mockapi.io; no real backend

Offline submissions are persisted using Hive and remain after app restart

Logout clears only session data; offline submissions remain

Profile screen shows submissions for the logged-in user only

Location permission is required to submit questionnaires

Project Structure
lib/
 ├── screens/
 ├── controllers/
 ├── models/
 ├── core/services/
 ├── routes/
 └── utils/