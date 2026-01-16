# Profile UI App

Flutter Profile UI App (Learning / Demo Project, 2025)

## Features

- **Mobile-friendly UI**: Designed with Flutter for responsive mobile experience
- **Form Inputs**: Add and edit user profiles with validated form inputs
- **List Rendering**: Display profiles using dummy data in an interactive list
- **Search Functionality**: Search profiles by name or profession
- **Profile Details**: View detailed profile information with contact details
- **Edit Capability**: Edit profile information inline or through a dedicated form

## Project Structure

```
lib/
├── main.dart                 # Main app entry point with profile list page
├── models/
│   └── user_profile.dart    # UserProfile data model
├── data/
│   └── dummy_data.dart      # Sample profile data
├── pages/
│   ├── profile_detail_page.dart  # Detailed profile view
│   └── profile_form_page.dart    # Form for adding/editing profiles
└── widgets/
    └── profile_card.dart    # Profile list item widget
```

## Getting Started

1. Navigate to the project directory:
   ```bash
   cd profile_ui_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Key Components

### ProfileListPage
- Displays a list of all profiles with search functionality
- Users can tap on any profile to view detailed information
- Add button to create new profiles

### ProfileDetailPage
- Shows complete profile information
- Edit button to modify profile data
- Contact information cards with icons

### ProfileFormPage
- Form for adding new or editing existing profiles
- Input validation for all fields
- Email validation included

### ProfileCard Widget
- Reusable component for displaying profile in list
- Shows avatar, name, profession, and location
- Tap to navigate to detail view

## Features Implemented

✅ Mobile-friendly responsive design
✅ Form inputs with validation
✅ List rendering with dummy data
✅ Search/filter functionality
✅ Profile detail view
✅ Edit profile capability
✅ Add new profile capability
✅ Clean and modern UI

## Dummy Data

The app comes with 5 sample profiles:
- Sarah Johnson (UI/UX Designer)
- Michael Chen (Software Engineer)
- Emily Rodriguez (Product Manager)
- David Kim (Mobile Developer)
- Jessica Martinez (Data Scientist)

## Customization

You can easily customize:
- Colors: Modify the theme in `main.dart`
- Profile fields: Edit the `UserProfile` model
- Sample data: Update `dummy_data.dart`
- UI styling: Modify widgets in `pages/` and `widgets/` directories

## Technologies Used

- **Framework**: Flutter
- **Language**: Dart
- **State Management**: StatefulWidget
- **UI Components**: Material Design
