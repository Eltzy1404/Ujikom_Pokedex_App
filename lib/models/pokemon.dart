class Pokemon {
  final int id;
  final String name;
  final String type;
  final String typeIcon;
  final String description;
  final String role;
  final String partner;
  final String imageUrl;
  final String weakness;
  final String evolution;
  final String imagePath;

  Pokemon({
    required this.id,
    required this.name,
    required this.type,
    required this.typeIcon,
    required this.description,
    required this.role,
    required this.partner,
    this.imageUrl = '',
    this.weakness = '',
    this.evolution = '',
    this.imagePath = '', // Make it optional with default empty string
  });
}