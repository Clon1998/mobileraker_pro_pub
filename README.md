# mobileraker_pro (public stub)

Mobileraker's supporter features live in a closed source package. This is its public stand-in: it has the same API, so
you can build and work on [Mobileraker](https://github.com/Clon1998/mobileraker) without it.

## What is missing

| Feature | In the public build |
|---|---|
| WebRTC webcams | Placeholder, MJPEG webcams work |
| Spoolman, G-code preview, job queue | Empty lists or a placeholder, changes fail |
| Printer groups, custom themes, custom dashboard layouts | Can't be saved, the default layout is used |
| Ads | None |

Debug builds treat everyone as a supporter, so you can open these screens.

## Setup

1. Clone both repositories next to each other:

   ```
   .
   ├── mobileraker
   └── mobileraker_pro_pub
   ```

2. Create `mobileraker/pubspec_overrides.yaml`, so that you don't have to change `pubspec.yaml`:

   ```yaml
   dependency_overrides:
     mobileraker_pro:
       path: ../mobileraker_pro_pub
   ```

3. Fetch the dependencies and generate the code in `mobileraker/common`, `mobileraker_pro_pub` and `mobileraker`, in
   this order:

   ```bash
   flutter pub get
   dart run build_runner build
   ```

4. Run `flutterfire configure` in `mobileraker` with your own Firebase project, and replace
   `mobileraker_pro_pub/lib/firebase_options.dart` with the generated `firebase_options.dart`. The app does not start
   without it. Don't commit that file.

5. Run the app with `flutter run`. Release builds need your own signing config, on iOS also your own team and bundle
   IDs.

`test/widget/ui/components/bottomsheet/select_spoolman_sheet_test.dart` of the app tests the closed source package and
does not compile with this one.
