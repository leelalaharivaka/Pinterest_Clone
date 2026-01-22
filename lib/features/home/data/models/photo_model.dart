class Photo {
  final int id;
  final String url;
  final String photographer;
  final String description;
  final PhotoSrc src;
  final int height;
  final int width;

  Photo({
    required this.id,
    required this.url,
    required this.photographer,
    required this.description,
    required this.src,
    required this.height,
    required this.width,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      url: json['url'],
      photographer: json['photographer'],
      description: json['alt'] ?? '',
      src: PhotoSrc.fromJson(json['src']),
      height: json['height'],
      width: json['width'],
    );
  }
}

class PhotoSrc {
  final String original;
  final String large2x;
  final String large;
  final String medium;
  final String small;
  final String portrait;
  final String landscape;
  final String tiny;

  PhotoSrc({
    required this.original,
    required this.large2x,
    required this.large,
    required this.medium,
    required this.small,
    required this.portrait,
    required this.landscape,
    required this.tiny,
  });

  factory PhotoSrc.fromJson(Map<String, dynamic> json) {
    return PhotoSrc(
      original: json['original'],
      large2x: json['large2x'],
      large: json['large'],
      medium: json['medium'],
      small: json['small'],
      portrait: json['portrait'],
      landscape: json['landscape'],
      tiny: json['tiny'],
    );
  }
}
