# Campus Canteen App

A Flutter food-ordering application for a campus canteen, with a **customer app** and an **admin panel** in a single codebase. Built with GetX, Firebase, and Google Maps.

> Mobile Application Development (MAD) – 7th Semester project

---

## Features

### Customer
- Splash, Sign In and Sign Up (phone number + password)
- Home with categories and most popular items
- Category items with an "Add to cart" panel and quantity selector
- Cart with live quantity and price updates
- Checkout flow: Order Summary → Delivery Address → Payment Methods → Add Card → Payment Successful
- Profile with **Ongoing** and **History** orders, and a **Re-Order** option
- Edit Profile (name, email, address, profile photo)
- Settings: change password, delete account, log out
- Saved addresses (add, edit, delete)
- Order tracking screen with a Google Map and delivery progress

### Admin
- Role-based login (admins land on the Admin Dashboard)
- Dashboard with received/completed order counts and new orders
- Orders list with Day / Week / Month filter and status badges
- Order Summary with Accept, Mark Delivered and Cancel actions
- Category management (live from Firestore, with search)
- Menu management: add, edit, delete items per category
- Create Deals from selected menu items
- Navigation drawer and Sign Out

---

## Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter (Dart 3) |
| State management / routing / DI | GetX |
| Authentication | Firebase Authentication |
| Database | Cloud Firestore |
| Maps | Google Maps (`google_maps_flutter`) |
| Images | `image_picker` |
| Fonts | `google_fonts` (Poppins) |

---

## Architecture

The project follows an **MVC pattern** with GetX:

- **Model** – data classes in `data/models`
- **View** – `*_screen.dart` files and widgets
- **Controller** – `*_controller.dart` files holding state and logic
- **Binding** – each screen gets its controller through a GetX binding
- **Services** – Firebase access is kept in `data/services`

```
lib/
├── main.dart
├── firebase_options.dart
└── app/
    ├── core/        # colors, asset paths, validators, formatters
    ├── data/
    │   ├── models/      # user, order, cart, menu item, address, ...
    │   └── services/    # auth, order, address, category, menu services
    ├── routes/      # app_routes.dart, app_pages.dart
    ├── widgets/     # reusable widgets (custom button, text field, ...)
    └── modules/     # one folder per feature
        ├── splash, sign_in, sign_up, home
        ├── categories, category_items, cart
        ├── checkout, order_summary, delivery_address
        ├── payment_methods, add_card, payment_success
        ├── profile, edit_profile, settings, change_password
        ├── address, add_address, track_order
        └── admin/   # dashboard, orders, categories, menu, deals
```

---

## Getting Started

### Prerequisites
- Flutter SDK 3.x and Dart 3
- A Firebase project
- (Optional) A Google Maps API key for the Track Order screen

### 1. Clone and install
```bash
git clone https://github.com/Anousha-Ahmed/CampusCanteenApp.git
cd CampusCanteenApp
flutter pub get
```

### 2. Connect Firebase
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
This generates `lib/firebase_options.dart` and the platform config files.

In the Firebase Console:
1. **Authentication → Sign-in method →** enable **Email/Password**
2. **Firestore Database →** create a database
3. Set the Firestore rules (see [Security notes](#security-notes))

### 3. Add the Google Maps key (Android)
Add this line to `android/local.properties` (this file is git-ignored, so the key is not committed):
```
MAPS_API_KEY=your_google_maps_api_key
```
The key is read in `android/app/build.gradle.kts` and injected into `AndroidManifest.xml`.

For Flutter Web, add the Maps JavaScript script tag with your key to `web/index.html`. Do not commit a real key to a public repository.

### 4. Run
```bash
flutter run
```

---

## Creating an Admin

Admin access is controlled by a `role` field in Firestore.

1. Sign up normally in the app.
2. In Firebase Console open **Firestore → `users` →** your user document.
3. Add a field: `role` (string) = `admin`.
4. Log out and log in again. You will now land on the Admin Dashboard.

---

## Firestore Structure

| Collection | Purpose |
|---|---|
| `users/{uid}` | Profile data (name, phone, address, photo, `role`) |
| `users/{uid}/addresses/{id}` | Saved delivery addresses |
| `orders/{orderId}` | Orders and their status (`placed`, `preparing`, `delivered`, `cancelled`) |
| `categories/{id}` | Admin-created categories with item counts |
| `menu_items/{id}` | Menu items (price, discount, photo, category) |
| `deals/{id}` | Deals created from menu items |

---

## Security Notes

- **Card details:** the full card number, expiry and CVV are never stored. Only the last 4 digits are kept in memory, and orders record "Card ending XXXX".
- **Profile and menu photos** are stored in Firestore as compressed base64 strings (Firebase Storage was not used).
- **Development Firestore rules** used while building:
  ```
  rules_version = '2';
  service cloud.firestore {
    match /databases/{database}/documents {
      match /{document=**} {
        allow read, write: if request.auth != null;
      }
    }
  }
  ```
  These allow any logged-in user to read and write all data. Before a real deployment, restrict them (for example, only admins can write `categories`, `menu_items` and `deals`, and users can only change their own `users/{uid}`).
- Never commit API keys. Restrict your Maps key to your app's package name and SHA-1 in Google Cloud Console.

---

## Known Limitations

- **Phone login** is implemented through Firebase email/password: the phone number is converted to an email like `923001234567@foodapp.com`. It is not SMS OTP verification.
- **Forgot Password** is not available for phone-number accounts, because password reset needs a real email.
- **Payments are simulated.** No payment gateway (e.g. Stripe) is integrated. Orders are saved to Firestore and the confirmation screen is shown.
- **The customer app does not yet read admin-created categories, menu items and deals from Firestore.** Customer-side categories and items are currently fixed in code. Admin data is saved to Firestore.
- **Order tracking is simulated:** the delivery progress is based on elapsed time, and the courier and route are demo data. Real-time rider location is not implemented.
- **Riders, Feedbacks and Settings** in the admin drawer show "Coming soon".
- UI sizes and spacing were matched to the Figma design by eye and may differ slightly.

---

