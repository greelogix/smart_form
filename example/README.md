# Smart Form Toolkit example

Run the demo with Flutter 3.44 or newer and Dart 3.12 or newer. From the repository root, run

```sh
cd example
flutter pub get
flutter run
```

The example uses the local package through a path dependency. Both tabs validate on the device and display feedback. The submit callbacks do not store data or send it to a server.

## Compare the two approaches

- **Standard API** builds the username, password and gender fields in Dart. Use **Submit Form** to try the validation rules with sample data.
- **Dynamic JSON** builds fields from a list of maps. Choose **Load Schema 1** for a full name and email address, or **Load Schema 2** for a password, account type, experience and notification preferences.

## Check a schema change

1. Load Schema 1, enter a sample name and leave the email blank. Press **Submit Dynamic Form** to see the required-field feedback.
2. Load Schema 2. The name and email fields disappear. Reload the same schema to start again with fresh field state.
3. Press **Clear Form** to return to the schema picker.

To customize the demo, edit the schema lists in [lib/main.dart](lib/main.dart). Use a distinct `name` for each field in a schema. The controller uses it as the key for both the field value and its validation error.

## Searchable dropdown

From the `example` directory, run `flutter run -t lib/city_picker.dart`. This standalone example uses a local list, so it needs no backend.

Enter `L` to see Lahore, Lisbon and London. Choose a suggestion and press **Submit** to read the selected value from the form. The search text filters suggestions. Only selecting an item sets the form value.

See [city_picker.dart](lib/city_picker.dart) for the asynchronous search callback, item label and controller lifecycle.
