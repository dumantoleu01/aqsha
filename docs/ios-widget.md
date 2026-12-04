# Виджет на iPhone — как включить

Код виджетов WidgetKit готов и лежит в `ios/AqshaWidget/` **вне проекта Xcode**. Сейчас он
не подключён намеренно: телефон подписывается бесплатным профилем разработчика, а виджету
нужны App Group и отдельный target-расширение — с ними бесплатная подпись и установка
ломаются. Android-виджеты работают уже сейчас. Контракт данных — [home-widget.md](home-widget.md).

Что внутри `ios/AqshaWidget/`:

- `AqshaWidget.swift` — `WidgetBundle`, таймлайн (запись сейчас и в полночь), виджеты
  `AqshaTodayWidget` (малый) и `AqshaMonthWidget` (средний);
- `AqshaWidgetViews.swift` — вёрстка по макету E3 (знак ₸, суммы, полоса с риской темпа);
- `WidgetSnapshot.swift` — чтение снимка из App Group, выбор светлой/тёмной палитры, «Сегодня»
  обнуляется на следующий день.

Проверка, что код собирается (без проекта):

```bash
cd ios/AqshaWidget
xcrun -sdk iphonesimulator swiftc -typecheck -target arm64-apple-ios16.0-simulator \
  -parse-as-library WidgetSnapshot.swift AqshaWidgetViews.swift AqshaWidget.swift
```

## Шаги после перехода на платный аккаунт (Apple Developer Program)

1. **App Group.** В Xcode откройте `ios/Runner.xcworkspace` → target **Runner** → *Signing &
   Capabilities* → *+ Capability* → **App Groups** → добавьте `group.kz.aqsha.aqsha`. Xcode
   создаст `Runner.entitlements` и зарегистрирует группу в аккаунте.
2. **Target расширения.** *File → New → Target… → Widget Extension*. Имя — `AqshaWidget`,
   bundle id — `kz.aqsha.aqsha.AqshaWidget`, «Include Configuration App Intent» — **выключить**,
   «Include Live Activity» — выключить. На вопрос «Activate scheme?» — *Activate*.
3. **Код.** Xcode создаст папку `ios/AqshaWidget/` со своими файлами-заготовками
   (`AqshaWidget.swift`, `AqshaWidgetBundle.swift` и т. п.). Удалите заготовки, а наши три
   файла (`AqshaWidget.swift`, `AqshaWidgetViews.swift`, `WidgetSnapshot.swift`) добавьте в
   target **AqshaWidget** (*Target Membership*). `@main` — только в нашем `AqshaWidget.swift`.
4. **App Group у расширения.** Target **AqshaWidget** → *Signing & Capabilities* → **App
   Groups** → та же `group.kz.aqsha.aqsha`. Team — та же, что у Runner.
5. **Минимальная iOS расширения** — 16.0 (как у приложения): *General → Minimum Deployments*.
6. **Встраивание.** Target **Runner** → *Build Phases*: в «Embed Foundation Extensions» (или
   «Embed App Extensions») должен быть `AqshaWidget.appex`; фаза встраивания должна стоять
   **выше** «Thin Binary» / «Run Script» Flutter, иначе сборка ругается на цикл зависимостей.
7. **Dart.** В `lib/features/home_widget/data/plugin_home_widget_gateway.dart` поставьте
   `iosEnabled = true`. Шлюз сам вызовет `HomeWidget.setAppGroupId('group.kz.aqsha.aqsha')`,
   запишет снимок и попросит WidgetKit перерисовать `AqshaTodayWidget` и `AqshaMonthWidget`.
8. **Проверка.** `cd ios && pod install`, `flutter build ios`, установка на телефон →
   открыть Aqsha (запишется снимок) → долгий тап по рабочему столу → «+» → Aqsha → малый и
   средний виджеты. Тап по виджету открывает приложение.

Если App Group называется иначе — поменяйте его в двух местах: `AqshaWidgetConfig.appGroup`
(`WidgetSnapshot.swift`) и `iosAppGroupId` (Dart).
