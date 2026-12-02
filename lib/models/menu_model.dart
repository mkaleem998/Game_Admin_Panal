class MenuSection {
  final String section;
  final List<MenuItem> items;

  MenuSection({required this.section, required this.items});

  factory MenuSection.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['items'] as List? ?? [])
        .map((e) => MenuItem.fromJson(e))
        .toList();
    return MenuSection(
      section: json['section'] ?? '',
      items: itemsList,
    );
  }
}

class MenuItem {
  final String key;
  final String label;
  final String icon;
  final String? file;

  MenuItem({
    required this.key,
    required this.label,
    required this.icon,
    this.file,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      key: json['key'] ?? '',
      label: json['label'] ?? '',
      icon: json['icon'] ?? 'fa-circle',
      file: json['file'],
    );
  }
}
