/// Model data untuk satu entri festival atau tradisi budaya Nusantara.
class Festival {
  final String id;
  final String name;
  final String location;
  final String time;
  final String category;
  final String description;
  final String imageAsset;
  final List<String> imageUrls;
  final String imageCredit;
  bool isFavorite;

  Festival({
    required this.id,
    required this.name,
    required this.location,
    required this.time,
    required this.category,
    required this.description,
    required this.imageAsset,
    required this.imageUrls,
    required this.imageCredit,
    this.isFavorite = false,
  });
}
