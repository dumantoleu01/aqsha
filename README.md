# Aqsha

Local-first кошелёк для учёта личных финансов в Казахстане: казахский и русский
языки, данные только на устройстве, импорт выписки Kaspi и автозахват трат:
на Android — из пуш-уведомлений, на iPhone — через автоматизацию «Команд».

## Что умеет

- Счета (наличные/карта/накопления) с автоматическим пересчётом баланса
- Операции: быстрый ввод, лента по дням, свайп-удаление
- Дашборд: баланс, доходы/расходы за день/неделю/месяц, диаграмма по категориям
- Бюджеты по категориям на неделю или месяц с прогрессом
- 16 дефолтных KZ-категорий (kk + ru) + свои с иконками и цветами
- Импорт PDF-выписки Kaspi с дедупликацией по `importHash`
- Автозахват трат из уведомлений банков (Android, по желанию)
- Автозапись на iPhone (iOS 26+): автоматизация «Команд» «Кошелёк» (Apple Pay) или
  «Уведомление» (iOS 27, пуши Kaspi/Freedom/Halyk) → действие «Записать в Aqsha» → окошко
  выбора категории; знакомые места записываются сами. Контракт Swift ↔ Flutter —
  [`docs/ios-autocapture.md`](docs/ios-autocapture.md), Swift-код — `ios/Runner/Capture/`
- Обязательные платежи: рассрочки, кредиты, подписки, коммуналка — статусы
  («просрочено», «через 3 дня», «6 из 12»), «Оплатить» создаёт операцию,
  «Это она?» связывает платёж с уже записанной тратой, точки в календаре,
  локальные напоминания (`flutter_local_notifications`, в 10:00, на 60 дней
  вперёд) и «Свободно до зарплаты» на главной
- Блокировка приложения: Face ID / Touch ID / отпечаток или код телефона (`local_auth`,
  своего PIN нет), при запуске и после минуты в фоне; в переключателе приложений суммы
  закрыты заглушкой
- «Настройки → Данные»: экспорт операций в CSV для Excel (UTF-8 с BOM, `;`, период —
  год / прошлый год / всё время / свой), импорт CSV из Aqsha, Monefy и других приложений с
  сопоставлением колонок, предпросмотром и защитой от дублей (`importHash`); UTF-8 или
  Windows-1251
- Виджеты на рабочем столе Android: «Сегодня: потрачено / из ≈» и «Месяц: потрачено /
  осталось, ≈ в день» в цветах выбранного стиля (`home_widget`); код WidgetKit для iPhone
  готов в `ios/AqshaWidget/`, включение — [`docs/ios-widget.md`](docs/ios-widget.md),
  контракт данных — [`docs/home-widget.md`](docs/home-widget.md)
- Резервная копия: экспорт/восстановление всех данных в JSON
- Локализация kk/ru, 4 стиля (Түн, Дала, Pop, Классика) × светлая и тёмная тема

## Стек

Flutter · BLoC/Cubit · freezed · go_router · get_it + injectable · Drift (SQLite) ·
fl_chart · intl (ARB) · syncfusion_flutter_pdf · flutter_local_notifications · local_auth ·
home_widget · file_picker. CSV читается и пишется своим небольшим парсером (RFC 4180).

Архитектура — feature-first, слои `data / domain / presentation`.

```
lib/
  core/       # di, router, theme, database, money, l10n-хелперы
  features/   # accounts, categories, transactions, dashboard, budgets, reports,
              # payments, import, capture, backup, data_transfer (CSV), app_lock,
              # home_widget, merchant_rules, sync, onboarding, settings
```

## Разработка

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / drift / injectable
flutter test
flutter analyze
flutter run
```

Локализация: строки живут в `lib/l10n/app_ru.arb` (шаблон) и `app_kk.arb`,
генерация — `flutter gen-l10n` (или автоматически при сборке).

## Релизная сборка (Android)

Подпись берётся из `android/key.properties` (файл в `.gitignore`, keystore лежит
вне репозитория). Если файла нет — release собирается debug-ключом, и такой
билд стор не примет.

```bash
flutter build appbundle --release
# → build/app/outputs/bundle/release/app-release.aab
```

Материалы для публикации — в [`docs/play-console.md`](docs/play-console.md),
политика конфиденциальности — [`docs/index.html`](docs/index.html) (ru + kk).

## Приватность

Приложение не имеет серверов, аккаунтов, аналитики и рекламы. Данные хранятся в
локальной SQLite-базе; автоматический бэкап Android отключён намеренно.
Доступ к уведомлениям опционален, обрабатывается на устройстве и запрашивается
только после явного объяснения пользователю.
