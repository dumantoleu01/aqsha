import '../../../../../core/enums.dart';
import '../../../../../core/theme/app_skin.dart';
import '../../../../../core/ui/celebration_image.dart';

/// Предмет на «Записано»: каким он был и каким стал.
typedef SavedCelebration = ({CelebrationImage from, CelebrationImage to});

/// Предмет для записи типа [type] в стиле [skin]: у «Жаңа жыл» — подарок,
/// ёлка и хлопушка, у остальных — улыбка и глаза-сердечки; доход — мешок
/// денег и звёзды в глазах.
SavedCelebration savedCelebrationOf(AppSkin skin, EntryType type) =>
    switch ((skin, type)) {
      (_, EntryType.income) => (
        from: CelebrationImage.moneyBag,
        to: CelebrationImage.starStruck,
      ),
      (AppSkin.janaJyl, EntryType.transfer) => (
        from: CelebrationImage.christmasTree,
        to: CelebrationImage.partyPopper,
      ),
      (AppSkin.janaJyl, _) => (
        from: CelebrationImage.gift,
        to: CelebrationImage.partyPopper,
      ),
      _ => (from: CelebrationImage.smile, to: CelebrationImage.heartEyes),
    };
