class AppModel {
  final String name;
  final String description;
  final String icon;
  final String downloadUrl;
  final List<String> features;
  final String version;
  final String releaseDate;

  AppModel({
    required this.name,
    required this.description,
    required this.icon,
    required this.downloadUrl,
    required this.features,
    required this.version,
    required this.releaseDate,
  });
}