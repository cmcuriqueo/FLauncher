import 'package:flauncher/watch_next_intent.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("accepts intent and android-app URIs that name a package", () {
    expect(
      isSafeWatchNextIntentUri("intent://watch/4#Intent;package=com.netflix.ninja;end"),
      isTrue,
    );
    expect(
      isSafeWatchNextIntentUri("android-app://com.google.android.youtube.tv/watch/1"),
      isTrue,
    );
  });

  test("rejects missing package, mismatched package and dangerous schemes", () {
    expect(isSafeWatchNextIntentUri("intent://watch/4#Intent;end"), isFalse);
    expect(isSafeWatchNextIntentUri("https://example.com/watch"), isFalse);
    expect(isSafeWatchNextIntentUri("file:///sdcard/movie.mp4"), isFalse);
    expect(
      isSafeWatchNextIntentUri(
        "intent://watch/4#Intent;package=com.evil.app;end",
        expectedPackage: "com.netflix.ninja",
      ),
      isFalse,
    );
  });
}
