class Category {
  final String id;
  final String name;
  final String icon;

  Category({required this.id, required this.name, required this.icon});
}

class ServiceProvider {
  final String id;
  final String name;
  final String category;
  final double rating;
  final int reviews;
  final double pricePerHour;
  final String imageUrl;
  final String experience; // String representation like "10+ Years"
  final int experienceYears; // Integer for sorting/filtering
  final String location;
  final bool isVerified;

  ServiceProvider({
    required this.id,
    required this.name,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.pricePerHour,
    required this.imageUrl,
    required this.experience,
    required this.experienceYears,
    required this.location,
    required this.isVerified,
  });
}
