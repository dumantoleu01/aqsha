import 'category_rules.dart';

/// Общие слова — после брендов. Порядок — от узкого к общему: «Детская
/// поликлиника» — здоровье, «Аптека магазин» — тоже; «магазин», «shop»,
/// «store» — последними.
const List<CategoryRule> wordRules = <CategoryRule>[
  CategoryRule('Кредит', <String>[
    'кредит*', 'credit*', 'несие*', 'погашени*', 'pogashen*', 'рассрочк*', //
    'rassrochk*', 'займ*', 'zaim*', 'микрозайм*', 'mikrozaim*', 'loan*', //
    'ипотек*', 'ipotek*', 'mortgage*', //
  ]),
  CategoryRule('Автомобиль', <String>[
    'azs', 'азс', 'oil', 'petrol*', 'бензин*', 'benzin*', 'заправк*', //
    'zapravk*', 'fuel*', 'топлив*', 'парков*', 'parking*', 'parkovk*', //
    'автомойк*', 'avtomoyk*', 'мойк*', 'moyk*', 'moika', 'car wash', //
    'carwash', 'шиномонтаж*', 'shinomontazh*', 'автосервис*', //
    'avtoservis*', 'автозапчаст*', 'zapchast*', 'autoparts', 'auto parts', //
    'техосмотр*', 'tehosmotr*', //
  ]),
  CategoryRule('Транспорт', <String>[
    'yandex', 'такси*', 'taxi*', 'проезд*', 'proezd*', 'автобус*', //
    'avtobus*', 'bus', 'авиа*', 'avia*', 'самокат*', //
  ]),
  CategoryRule('Здоровье', <String>[
    'аптек*', 'apteka*', 'pharm*', 'дәріхана*', 'darihana*', 'клиник*', //
    'clinic*', 'klinik*', 'поликлиник*', 'стоматолог*', 'stomatolog*', //
    'dental*', 'dentist*', 'медицин*', 'medical*', 'медцентр*', //
    'лаборатор*', 'laborator*', 'оптик*', 'optic*', 'optika*', 'больниц*', //
    'hospital*', 'госпитал*', 'fitness*', 'фитнес*', 'gym', 'спортзал*', //
    'бассейн*', 'yoga*', 'йога*', //
  ]),
  CategoryRule('Кафе и рестораны', <String>[
    'кафе*', 'cafe*', 'kafe*', 'coffee*', 'кофе*', 'kofe*', 'кофейн*', //
    'restaurant*', 'restoran*', 'restouran*', 'ресторан*', 'мейрамхана*', //
    'bar', 'бар', 'pub', 'паб', 'pizza*', 'пицц*', 'sushi*', 'суши*', //
    'burger*', 'бургер*', 'doner*', 'донер*', 'шаурм*', 'shaurm*', //
    'shawarma*', 'kebab*', 'кебаб*', 'lavash*', 'лаваш*', 'плов*', 'plov*',
    'чайхан*', 'chaihan*', 'chaykhan*', 'асхана*', 'ashana*', 'столов*', //
    'stolov*', 'catering*', 'кейтеринг*', 'пекарн*', 'pekarn*', 'bakery*', //
    'cake*', 'торт*', 'кондитер*', 'konditer*', 'grill*', 'гриль*', //
    'кальян*', 'hookah*', 'lounge*', 'food court', 'фудкорт*', //
  ]),
  CategoryRule('Продукты', <String>[
    'продукт*', 'produkt*', 'супермаркет*', 'supermarket*', 'гипермаркет*', //
    'hypermarket*', 'минимаркет*', 'minimarket*', 'mini market', //
    'гастроном*', 'gastronom*', 'азық*', 'azyk*', 'мяс*', 'myas*', 'овощ*', //
    'фрукт*', 'grocery*', 'хлеб*', //
  ]),
  CategoryRule('Связь', <String>['связ*', 'svyaz*', 'telecom*', 'телеком*']),
  CategoryRule('Жильё', <String>[
    'коммунал*', 'kommunal*', 'жкх', 'квартплат*', 'kvartplat*', 'аренд*', //
    'arend*', 'кск', 'ksk', 'ксж', 'энергосбыт*', 'energosbyt*', //
    'водоканал*', 'vodokanal*', 'теплоэнерг*', 'teploenerg*', 'домофон*', //
    'domofon*', 'электроэнерг*', //
  ]),
  CategoryRule('Подписки', <String>[
    'подписк*', 'podpisk*', 'subscription*', 'жазылым*', //
  ]),
  CategoryRule('Развлечения', <String>[
    'кино*', 'kino*', 'cinema*', 'театр*', 'teatr*', 'theat*', 'концерт*', //
    'concert*', 'музей*', 'museum*', 'боулинг*', 'bowling*', 'бильярд*', //
    'billiard*', 'karaoke*', 'караоке*', 'аквапарк*', 'aquapark*', //
    'зоопарк*', 'zoo', //
  ]),
  CategoryRule('Образование', <String>[
    'школ*', 'school*', 'университет*', 'university*', 'колледж*', //
    'college*', 'репетитор*', 'repetitor*', 'образован*', 'obrazovan*', //
    'білім*', 'книг*', 'knig*', 'кітап*', 'kitap*', //
  ]),
  CategoryRule('Дети', <String>[
    'детск*', 'detsk*', 'игрушк*', 'igrushk*', 'toys', 'toy', //
    'балабақша*', 'садик*', 'детсад*', //
  ]),
  CategoryRule('Одежда', <String>[
    'одежд*', 'odezhd*', 'обув*', 'obuv*', 'киім*', 'kiyim*', 'clothing', //
    'shoes', //
  ]),
  CategoryRule('Подарки', <String>[
    'подар*', 'podar*', 'gift*', 'сыйлық*', 'цветы', 'цветоч*', 'flower*', //
  ]),
  CategoryRule('Покупки', <String>[
    'магазин*', 'magazin*', 'дүкен*', 'duken*', 'shop*', 'store*', //
    'маркетплейс*', 'marketplace*', 'универмаг*', 'торгов*', //
  ]),
  CategoryRule('Зарплата', <String>[
    'зарплат*', 'zarplat*', 'заработн*', 'жалақы*', 'salary*', 'payroll*', //
  ]),
];

/// Слова перевода — после всех остальных: «Перевод в оплату кредита» —
/// кредит. Имя с инициалом («Айгүл Б.») узнаёт сам подбор, раньше словаря.
const CategoryRule transferRule = CategoryRule('Переводы', <String>[
  'перевод*', 'perevod*', 'аударым*', 'аудару*', 'transfer*', //
  'с карты на карту', 'картадан картаға', 'карты другого банка', //
  'басқа банк*', 'card to card', 'между своими', 'между картами', //
  'own funds', 'own account*', 'өз шот*', 'өз карта*', //
]);
