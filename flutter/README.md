# daily — Flutter version

```
cd flutter
flutter create --project-name daily_widgets --platforms android,ios .
flutter pub get
flutter run
```

`flutter create .` generates the missing `android/` and `ios/` folders; it does
not overwrite the existing `lib/main.dart`.
