# SwiftBite refactor: multi-restaurant -> single restaurant

## Context
Flutter app, clean architecture (features/*/data|domain|presentation, shared core/),
BLoC/Cubit, GetIt + injectable, Firebase Auth + Firestore, Cloudinary for images.
Currently: many restaurants can register. Target: ONE restaurant owned by an admin.

## Target roles
- admin: manages the restaurant details, menu, orders, and delivery-man accounts
- customer: browses menu, cart, places orders, sees order status
- delivery: sees assigned orders, marks picked up / delivered
- Remove the "rider" and "restaurant owner" roles and the role picker on signup.
  Public signup always creates role = customer.
- The first admin is created manually (I will set role = admin in Firestore).
- Only admin can create/edit/delete delivery accounts (create them with a secondary
  FirebaseApp instance so the admin is not signed out).

## Data model (Firestore)
- users/{uid}: name, email, phone, role (admin|customer|delivery), createdAt
- restaurant/main: single document (name, cuisine, description, phone, photoUrl,
  address, lat, lng, deliveryRadius, openTime, closeTime, minOrder, deliveryFee,
  avgPrepTime). Replaces the restaurants collection and the restaurant-ID-equals-UID idea.
- menu_items/{id}: name, description, price, category, imageUrl, isAvailable
- orders/{id}: customerId, items[], total, status
  (placed|accepted|preparing|out_for_delivery|delivered|cancelled),
  deliveryManId (nullable), address, createdAt

## Rules for every step
1. Do NOT delete anything; move or rename code, and comment out only what is obsolete.
2. Run `flutter analyze` after each step and fix errors before continuing.
3. Keep the existing clean-architecture layers and GetIt/injectable setup.
4. Do not add features beyond the step. No payments, no live tracking, no notifications.
5. List every file you changed at the end of the step.

## Steps
Step 1 (analysis only, no edits): List all files that depend on multi-restaurant
logic (registration flow, restaurant feature, role picker, rider role, routes, cubits).
Propose the new folder structure for features: auth, admin (restaurant setup, menu,
orders, delivery staff), customer, delivery. Wait for my approval.


Step 2: Roles. Update the user model/enum to admin|customer|delivery, remove the
role picker, make signup create customers, and add role-based routing after login.

Step 3: Convert the 3-step restaurant registration into an admin-only
"Restaurant setup / edit" screen that reads and writes the single document
restaurant/main. Reuse the existing steps, cubits and Cloudinary upload.

Step 4: Menu. Admin menu CRUD and customer menu display from menu_items,
replacing the "list of restaurants" home screen.

Step 5: Cart and order placement (cash on delivery) writing to orders.

Step 6: in cart pages item card also show the image of the item

step 7: now create orders screen with list of my order items cards with status, and past orders with filter by date(from last 7 days, last month etc, dont show or fetch orders that are older than one month), order status add by yourself how many staus can be there like placed, preparing etc, the status should be live(depends on admin side also when admin accept the order it shows preparing to the customer side and when admin marks ready the it will show ready to the customer side too and so on)

Step 8: Admin screen to create/edit/delete delivery accounts.