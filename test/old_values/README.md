# Regression check for old() snapshots

This fixture consumes the local generator from the parent repository. Run these commands from test/old_values with Dart 3.12.0.

```text
dart pub get
dart run build_runner build --build-filter=lib/probe.g.dart --delete-conflicting-outputs
dart --enable-asserts bin/check.dart on
dart bin/check.dart off
```

The driver uses explicit failures that also work when Dart removes assertions. It checks that repeated references read the getter once per checked call, that the snapshot survives list mutation, and that an asynchronous method reports the expected failing postcondition. A rejected precondition must prevent snapshot reads. With assertions disabled, the getter read count must be zero and the underlying methods must still execute.
