class Article {
  final String title;
  final String description;
  final String urlToImage;
  final String url;

  Article({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.url,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? 'Tanpa Judul',
      description: json['description'] ?? 'Tidak ada deskripsi',
      urlToImage:
          json['urlToImage'] ??
          'https://upload.wikimedia.org/wikipedia/commons/1/14/No_Image_Available.jpg',
      url: json['url'] ?? '',
    );
  }
}
