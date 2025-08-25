class MovieModel {
  final int id;
  final String title;
  final String overview;
  final String imageUrl;
  final String releaseDate;
  final String embedding;

  MovieModel(
      {required this.id,
      required this.title,
      required this.overview,
      required this.imageUrl,
      required this.releaseDate,
      required this.embedding});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'overview': overview,
      'imageUrl': imageUrl,
      'releaseDate': releaseDate,
      'embedding': embedding,
    };
  }

  factory MovieModel.fromMap(Map<String, dynamic> map) => MovieModel(
        id: map['id'],
        title: map['title'] as String,
        overview: map['overview'] as String,
        imageUrl: 'https://image.tmdb.org/t/p/w500${map['backdrop_path']}',
        releaseDate: map['release_date'] as String,
        embedding: map['embedding'] == null ? "" : "embedding",
      );
}
