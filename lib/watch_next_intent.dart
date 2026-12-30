final _packageName = RegExp(r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$');
final _intentPackage = RegExp(r'(?:^|[;:])package=([A-Za-z0-9._]+)');

/// Watch Next rows come from other apps through a content provider. Only
/// launch intent / android-app URIs that name a real package, never file,
/// content, or javascript targets.
bool isSafeWatchNextIntentUri(String intentUri, {String? expectedPackage}) {
  if (intentUri.isEmpty || intentUri.length > 2048) {
    return false;
  }

  final lower = intentUri.toLowerCase();
  if (lower.contains('file:') || lower.contains('content:') || lower.contains('javascript:')) {
    return false;
  }

  String? packageName;
  if (lower.startsWith('android-app:')) {
    packageName = Uri.tryParse(intentUri)?.host;
  } else if (lower.startsWith('intent:')) {
    packageName = _intentPackage.firstMatch(intentUri)?.group(1);
  } else {
    return false;
  }

  if (packageName == null || !_packageName.hasMatch(packageName)) {
    return false;
  }
  if (expectedPackage != null && expectedPackage.isNotEmpty && expectedPackage != packageName) {
    return false;
  }
  return true;
}
