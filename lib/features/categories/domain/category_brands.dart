import 'category_rules.dart';

/// Бренды и точные фразы — проверяются раньше общих слов. Сети Казахстана:
/// АЗС, супермаркеты, аптеки, такси и доставка, маркетплейсы, связь,
/// коммуналка, подписки (`stage-16-auto-categories.md`).
const List<CategoryRule> brandRules = <CategoryRule>[
  CategoryRule('Кафе и рестораны', <String>[
    'yandex eda', 'yandex food', 'wolt', 'glovo', 'chocofood', 'kfc', //
    'burger king', 'hardee*', 'mcdonald*', 'starbucks', 'coffee boom', //
    'coffeeboom', 'salam bro', 'bahandi', 'del papa', 'dodo pizza', //
    'додо пицц*', 'papa john*', 'domino*', 'cinnabon', 'navat', //
  ]),
  CategoryRule('Продукты', <String>[
    'magnum', 'small', 'galmart', 'anvar', 'toimart', 'spar', 'metro cash', //
    'ramstore', 'interfood', 'arbuz', 'clever', 'yandex lavka', 'airba fresh',
  ]),
  CategoryRule('Транспорт', <String>[
    'yandex go', 'yandex taxi', 'yandextaxi', 'indrive*', 'uber', 'tarlan', //
    'onay', 'avtobys', 'air astana', 'airastana', 'fly arystan', //
    'flyarystan', 'scat', 'qazaq air', 'aviata', 'chocotravel', //
    'aviasales', 'temir zhol*', 'темір жол*', 'ktzh', 'қтж', 'tickets kz', //
    'whoosh', //
  ]),
  CategoryRule('Автомобиль', <String>[
    'helios', 'sinooil', 'qazaq oil', 'gazprom*', 'газпром*', 'lukoil', //
    'лукойл', 'gas energy', 'gasenergy', 'royal petrol', 'kmg', 'цодд', //
    'almaty parking', 'emex', //
  ]),
  CategoryRule('Здоровье', <String>[
    'europharma', 'еврофарма', 'sadykhan', 'садыхан', 'gippokrat', //
    'гиппократ', 'invitro', 'инвитро', 'kdl', //
  ]),
  CategoryRule('Связь', <String>[
    'beeline', 'kcell', 'activ', 'tele2', 'altel', 'izi', 'kazakhtelecom', //
    'казахтелеком', 'megaline', 'idnet', 'id net', 'transtelecom', 'almatv',
    'otau tv', //
  ]),
  CategoryRule('Жильё', <String>[
    'ерц', 'erc', 'alseco', 'алсеко', 'su arnasy', 'су арнасы', //
    'алматыэнергосбыт', 'almatyenergosbyt', //
  ]),
  CategoryRule('Подписки', <String>[
    'apple com', 'itunes', 'icloud', 'netflix', 'spotify', 'youtube*', //
    'yandex plus', 'яндекс плюс', 'kinopoisk', 'кинопоиск', 'ivi', 'okko', //
    'megogo', 'kartina', 'chatgpt', 'openai', 'anthropic', 'claude', //
    'google one', 'google play', 'microsoft', 'adobe', 'notion', 'figma', //
    'github', 'dropbox', 'canva', 'zoom us', 'telegram', //
  ]),
  CategoryRule('Развлечения', <String>[
    'ticketon', 'kinopark', 'kinoplexx', 'chaplin', 'kino kz', 'steam', //
    'steampowered', 'playstation', 'psn', 'xbox', 'nintendo', 'epic games',
  ]),
  CategoryRule('Образование', <String>[
    'udemy', 'coursera', 'skillbox', 'geekbrains', 'stepik', 'duolingo', //
  ]),
  CategoryRule('Дети', <String>[
    'детский мир', 'detskiy mir', 'mothercare', 'lego', //
  ]),
  CategoryRule('Одежда', <String>[
    'lc waikiki', 'zara', 'bershka', 'pull bear', 'stradivarius', //
    'massimo dutti', 'mango', 'koton', 'defacto', 'de facto', 'colins', //
    'colin s', 'adidas', 'nike', 'puma', 'reebok', 'new balance', //
    'sportmaster', 'спортмастер', 'ostin', 'gloria jeans', 'lamoda', //
    'shein', 'uniqlo', 'terranova', 'befree', 'incity', 'zolla', 'ecco', //
  ]),
  CategoryRule('Покупки', <String>[
    'pinduoduo', 'temu', 'aliexpress', 'wildberries', 'ozon', //
    'kaspi magazin*', 'kaspi магазин*', 'kaspi kz', 'halyk market', //
    'forte market', 'jusan market', 'satu', 'flip kz', 'amazon', 'ebay', //
    'taobao', 'trendyol', 'joom', 'sulpak', 'technodom', 'mechta', 'alser', //
    'white wind', 'fix price', 'fixprice', 'leroy merlin', 'ikea', //
    'meloman', 'marwin', 'miniso', //
  ]),
];
