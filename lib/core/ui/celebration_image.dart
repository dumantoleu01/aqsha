/// Объёмные картинки Fluent Emoji 3D (Microsoft, MIT) для экрана
/// «Записано»: предмет меняет состояние — спокойный → радостный.
/// PNG 256×256 в `assets/images/celebration/`.
enum CelebrationImage {
  smile('smile'),
  heartEyes('heart_eyes'),
  starStruck('star_struck'),
  moneyBag('money_bag'),
  partyPopper('party_popper'),
  gift('gift'),
  christmasTree('christmas_tree');

  const CelebrationImage(this._file);

  final String _file;

  /// Путь к картинке в бандле приложения.
  String get asset => 'assets/images/celebration/$_file.png';
}
