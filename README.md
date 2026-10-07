# swift_bite

Flutter food delivery app with role-based restaurant, customer, flows — built with Clean Architecture, BLoC, and Firebase.

## Features
### Customer
- Email/password and Google Sign-In
- Role-based onboarding (role picker for new users)
- Browse restaurants and menus
- Light/dark theme with persisted preference

### Restaurant
- 3-step registration flow:
  1. **Basic info**: photo, name, cuisine type, description, phone
  2. **Location & hours**: map pin, address, delivery radius, opening/closing time, minimum order
  3. **Delivery setup**: delivery fee, average prep time, payment methods, payout details
- Restaurant photo upload via Cloudinary
- Menu and order management *(in progress)*

