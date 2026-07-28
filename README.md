# Zen Mart Pro

## Project Overview
A multi-vendor e-commerce platform built in Flutter, simulating apps like
Daraz/Foodpanda. Four roles — Super Admin, Vendor, Customer, and Rider —
share one authentication system and are routed to role-specific dashboards
after login, with all data synced in real time via Firebase.

## Features
- Role-based authentication with automatic dashboard redirect
- Super Admin: create vendors/riders, create shops, assign shops to vendors,
  monitor all orders, handle complaints
- Vendor: manage assigned shop, add/edit products, manage categories,
  process orders, mark orders "Ready for Pickup"
- Customer: browse shops, search products, cart, checkout, live order tracking
- Rider: accept available deliveries, active delivery tracking, earnings
- Real-time sync across all roles via Firestore streams (no manual refresh)

## Packages Used
- flutter, get (GetX state management + routing)
- firebase_core, firebase_auth, cloud_firestore
- (add any others from your pubspec.yaml — e.g. image_picker, intl, etc.)

## Setup Instructions
1. Clone the repo: `git clone https://github.com/<your-username>/zen-mart-pro.git`
2. Run `flutter pub get`
3. Add your own `google-services.json` (Android) / `firebase_options.dart`
   (or run `flutterfire configure` with your own Firebase project)
4. Run `flutter run`

## Test Accounts
(optional but helpful for graders — list a super admin email/password here
if you want them to be able to log in without seeding one themselves)
