
# AdStack

AdStack is a modern Flutter dashboard application for managing projects and creators, visualizing data, and providing a beautiful, responsive UI.

## Features

- Sidebar and topbar navigation
- Project and creator overview boxes
- Integrated chart/graph display
- Responsive layout for desktop and mobile
- Custom widgets for modular design
- Uses [table_calendar](https://pub.dev/packages/table_calendar) for calendar features

## Getting Started

1. **Clone the repository:**
	```sh
	git clone <your-repo-url>
	cd adstack
	```
2. **Install dependencies:**
	```sh
	flutter pub get
	```
3. **Run the app:**
	```sh
	flutter run
	```

## Project Structure

- `lib/screen/` – Main screens (dashboard, etc.)
- `lib/widgets/` – Reusable UI components (sidebar, topbar, project box, creator box, etc.)
- `lib/data/` – Static or dynamic data sources

## Assets

- Images and other assets are stored in `asset/image/` and referenced in `pubspec.yaml`.

## Dependencies

- `table_calendar` for calendar features
- `cupertino_icons` for iOS-style icons

## Customization

- Add new widgets in `lib/widgets/`
- Update project and creator data in `lib/data/`
- Change theme and layout in `lib/screen/dashboard_screen.dart`

## License

MIT
