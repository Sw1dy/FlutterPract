class DbmsItem {
  final int id;
  final String title;
  final String description;
  final String fullDescription;
  final String logoAsset; // путь к изображению в assets (требование задания)
  final String iconName; // имя иконки для UI-слоя

  const DbmsItem({
    required this.id,
    required this.title,
    required this.description,
    required this.fullDescription,
    required this.logoAsset,
    required this.iconName,
  });
}