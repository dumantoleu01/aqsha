import 'app_skin.dart';

/// Формы и шрифты стиля (из макета: `r`, `icr`, `tiler`, `display`);
/// `text` — шрифт всего текста, `pill` — кнопки-«таблетки».
typedef SkinShape = ({
  double card,
  double? icon,
  double? tile,
  double control,
  double elevation,
  String? font,
  List<String>? fallback,
  bool headings,
  String? text,
  bool solid,
  bool pill,
});

const SkinShape tunShape = (
  card: 18,
  icon: 11,
  tile: 14,
  control: 14,
  elevation: 1,
  font: null,
  fallback: null,
  headings: false,
  text: null,
  solid: false,
  pill: false,
);

/// Антиква для крупных цифр и заголовков: Georgia есть на iOS, на Android
/// её заменит системный serif.
const SkinShape dalaShape = (
  card: 16,
  icon: null,
  tile: null,
  control: 12,
  elevation: 1,
  font: 'Georgia',
  fallback: <String>['serif'],
  headings: true,
  text: null,
  solid: false,
  pill: false,
);

/// Округлые жирные цифры: Arial Rounded MT Bold есть на iOS; где его нет —
/// системный шрифт.
const SkinShape popShape = (
  card: 24,
  icon: 14,
  tile: 16,
  control: 18,
  elevation: 3,
  font: 'Arial Rounded MT Bold',
  fallback: <String>['sans-serif'],
  headings: false,
  text: null,
  solid: true,
  pill: false,
);

/// «Қара»: гротеск Inter для всего текста, крупные цифры и заголовки им же;
/// кнопки-«таблетки». Inter лежит в приложении (assets/fonts).
const SkinShape qaraShape = (
  card: 20,
  icon: 12,
  tile: 14,
  control: 14,
  elevation: 0,
  font: 'Inter',
  fallback: null,
  headings: true,
  text: 'Inter',
  solid: false,
  pill: true,
);

/// «Жаңа жыл»: категории — круглые залитые «ёлочные шары».
const SkinShape janaJylShape = (
  card: 20,
  icon: null,
  tile: null,
  control: 14,
  elevation: 0,
  font: null,
  fallback: null,
  headings: false,
  text: null,
  solid: true,
  pill: false,
);

/// Формы и шрифты стиля [skin]. У «Классики» своих форм нет — её токены
/// собираются из схемы (`classicSkinTokens`); «Тәуелсіздік» — в формах «Түн».
SkinShape skinShapeOf(AppSkin skin) => switch (skin) {
  AppSkin.dala => dalaShape,
  AppSkin.pop => popShape,
  AppSkin.qara => qaraShape,
  AppSkin.janaJyl => janaJylShape,
  AppSkin.tun || AppSkin.tauelsizdik || AppSkin.classic => tunShape,
};
