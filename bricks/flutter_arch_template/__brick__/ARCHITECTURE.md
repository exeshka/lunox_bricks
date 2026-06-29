# Flutter architecture guide

Проект использует feature-first архитектуру для Flutter: бизнес-фичи живут в
`features`, инфраструктура приложения живет в `core`, а экраны, которые
композируют несколько фич, живут в `screens`.

Стек, на который рассчитан шаблон: Bloc, RxDart, EventBus, `get_it`,
`injectable`, AutoRoute, Dio, Retrofit, Freezed и Theme Tailor.

## Общая структура

```text
lib/
  main.dart
  app.dart
  global_blocs.dart
  src/
    core/
      api/
      bloc/
      config/
      di/
      events/
      router/
      services/
      theme/
      widgets/
    features/
      user/
      client/
        catalog/
        cart/
        wishlist/
    screens/
      client/
        client_flow_screen.dart
        catalog/
        cart/
        wishlist/
```

## Когда создавать feature

Создавайте feature, если код представляет отдельную бизнес-возможность:

- каталог, корзина, избранное, профиль, заказы, авторизация;
- модуль внутри product area, например `client/catalog`;
- часть приложения со своими данными, состоянием, UI или публичным контрактом;
- бизнес-область, которая может развиваться отдельно.

Не создавайте feature для:

- одного переиспользуемого визуального виджета;
- extension, validator, formatter или helper;
- глобальной инфраструктуры: Dio, router, config, theme;
- композиционного экрана, который только соединяет существующие фичи;
- кода, который действительно является app-wide и должен жить в `core`.

Для новых feature-модулей используйте Mason brick `feature`:

```bash
mason make feature --feature_name catalog --output-dir lib/src/features/client
```

## Структура feature

```text
<feature>/
  data/
    di/
    repositories/
    source/
      api/
  domain/
    entities/
    repositories/
  presentation/
    blocs/
    widgets/
  <feature>.dart
```

Не каждая feature обязана использовать все папки. Шаблон дает безопасные
границы, но неиспользуемые слои можно удалить или оставить пустыми до момента,
когда они действительно понадобятся.

## Ответственность слоев

### `domain`

`domain` содержит бизнес-язык фичи.

Можно:

- entities и value objects;
- repository contracts;
- бизнес-правила без зависимости от Flutter, API или локального хранилища;
- feature-owned input models для передачи данных из других модулей.

Нельзя:

- Retrofit/Dio clients;
- DTO с транспортными деталями;
- Flutter widgets, `BuildContext`, `Color`, `TextStyle`;
- repository implementations;
- импорты из `data` или `presentation`.

Entities могут использовать `freezed` для immutability, equality и `copyWith`.
Не добавляйте JSON в domain entity только потому, что API возвращает похожую
структуру. Транспортные детали должны оставаться на границе `data/source`.

### `data`

`data` отвечает за получение, сохранение и адаптацию данных.

Можно:

- Retrofit API clients;
- request/response DTO;
- API/cache/database data sources;
- repository implementations;
- mappers между DTO и domain entities;
- feature-local DI modules.

Нельзя:

- Flutter UI;
- Bloc state для экрана;
- импорты из `presentation`;
- app-wide singleton setup, который должен жить в `core`.

`data` может импортировать `domain`, потому что реализует domain contracts.
`domain` не должен импортировать `data`.

### `presentation`

`presentation` содержит Flutter-facing код фичи.

Можно:

- Bloc/Cubit, events и states;
- feature widgets;
- feature-local pages, если экран почти полностью принадлежит одной фиче;
- UI-only models;
- adapter widgets, которые наружу принимают данные и callbacks.

Нельзя:

- Retrofit clients;
- database/cache implementations;
- app-wide navigation configuration;
- бизнес-логику другой фичи;
- скрытый доступ к Bloc другой фичи глубоко внутри widget tree.

Bloc хранит состояние экрана и обрабатывает user-driven flows. Для events и
states предпочтительно использовать `freezed`: sealed event variants, immutable
state, equality и надежный nullable `copyWith`.

Bloc не ходит в API, data source, storage или Dio напрямую. Единственная
data-зависимость Bloc - repository contract из `domain`. Repository уже внутри
своей implementation решает, откуда брать данные и как их маппить.

## Направление зависимостей

Разрешено:

```text
presentation -> domain repository contract
data         -> domain repository contract
feature      -> core
screens      -> features
```

Запрещено:

```text
domain -> data
domain -> presentation
data   -> presentation
core   -> feature
```

Feature-код может импортировать `core` для общей инфраструктуры. `core` не должен
импортировать фичи.

Другая feature может импортировать только публичный barrel фичи:

```dart
import 'package:app/src/features/client/cart/cart.dart';
```

Избегайте импортов внутренних файлов чужой фичи:

```dart
import 'package:app/src/features/client/cart/data/source/api/cart_api.dart';
```

## Публичный API feature

Файл `<feature>.dart` - публичная точка входа фичи.

Экспортируйте только стабильные контракты:

- публичные widgets;
- input models;
- repository contracts, если они действительно нужны другому модулю;
- Bloc/Cubit, только если внешний экран должен управлять им явно.

Не экспортируйте:

- DTO;
- API clients;
- data sources;
- repository implementations;
- feature DI internals;
- private widgets.

Внутренние barrel-файлы вроде `data.dart`, `domain.dart` и `presentation.dart`
нужны для аккуратных импортов внутри feature. Они не означают, что весь слой
становится публичным API приложения.

## Repository и data source

Repository обязателен для каждой feature, у которой есть данные или действия за
пределами локального UI state. Bloc общается только с repository contract из
`domain` и не знает про API, data source, DTO, cache, storage или Dio.

Repository нужен, чтобы:

- скрыть источник данных от `presentation`;
- держать API/cache/storage детали внутри `data`;
- дать Bloc стабильный бизнес-контракт;
- держать mapping, retry, pagination, sync и merge logic вне Bloc;
- не размазывать data access по UI-слою;
- упростить тестирование Bloc через mock/fake repository.

Data source остается необязательным. Его стоит добавлять, когда нужно отделить
конкретный источник данных от repository implementation:

- есть несколько источников: API + cache/database;
- есть отдельная логика remote/local access;
- API client нельзя или неудобно использовать напрямую из repository;
- нужно переиспользовать источник данных внутри `data`.

Даже если repository пока просто вызывает один API method, он все равно остается
обязательной границей между Bloc и `data/source`. Это осознанная цена за
стабильную архитектуру: UI слой не должен знать, откуда и как приходят данные.

## Screens и композиция фич

Композиционные экраны живут в `lib/src/screens`.

Используйте `screens`, когда страница соединяет несколько фич:

```text
features/client/catalog/
features/client/cart/
features/client/wishlist/
screens/client/catalog/catalog_screen.dart
```

Композиционный экран может читать несколько Bloc и конвертировать модели на
границе. Например, он может преобразовать `CatalogProduct` в `CartProduct` перед
вызовом действия корзины.

Хорошо:

- screen координирует фичи;
- feature widgets получают данные и callbacks;
- каждая feature владеет своими моделями;
- конвертация происходит на границе композиции.

Плохо:

- `cart/domain` импортирует `catalog/domain`;
- catalog widget сам достает `CartBloc`;
- создается искусственная shared model только ради отказа от небольшого adapter.

Shared model имеет смысл только тогда, когда это настоящий общий бизнес-концепт.

## Правила `core`

`core` хранит инфраструктуру приложения и cross-cutting primitives.

Можно в `core`:

- Dio setup и interceptors;
- token storage abstractions;
- app config;
- DI setup;
- router setup;
- event bus;
- locale service;
- theme;
- base Bloc helpers;
- действительно переиспользуемые app widgets.

Нельзя в `core`:

- feature-specific business logic;
- user profile rules только потому, что они используются глобально;
- catalog/cart/order models;
- импорты из `features`;
- превращать `core` в папку для всего, что некуда положить.

App-wide business state все равно остается feature. Например, `user` должен жить
в `features/user`, а не в `core`.

## Bloc, RxDart и EventBus

Используйте Bloc для:

- состояния экрана;
- user actions;
- loading/error/success flows;
- соединения UI только с repository contract из `domain`.

Bloc не должен импортировать API clients, data sources, DTO, storage или Dio.

Используйте RxDart для:

- debounced search;
- combineLatest для нескольких stream sources;
- отмены старой async-работы через `switchMap`;
- cached subjects внутри data sources;
- stream boundaries, где обычных Bloc transformers недостаточно.

Используйте EventBus только для редких cross-feature notifications:

- auth expired;
- profile changed;
- catalog refreshed;
- global app events, которые важно видеть в debug/logs.

Не используйте EventBus как замену обычному request/response flow. Сначала
предпочитайте callbacks, repositories, use cases или явный доступ к Bloc на
границе screen.

## DI rules

Feature DI modules регистрируют зависимости, которыми владеет feature:

- API client;
- data source;
- repository implementation;
- feature-specific factory/service.

Глобальные зависимости живут в app/core DI:

- global `Dio`;
- `AppConfig`;
- shared preferences;
- router;
- event bus;
- theme;
- global interceptors.

Feature modules могут зависеть от глобальных зависимостей, но не должны создавать
или владеть ими.

## Code generation

Архитектура рассчитана на generated code для:

- `injectable` / `get_it` для DI;
- `auto_route` для routing;
- `retrofit` / `json_serializable` для API clients и DTO;
- `freezed` для immutable models, sealed events и states;
- `theme_tailor` для theme classes.

После изменения generated models, routes, API или DI modules запускайте:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Перед завершением изменения проверьте:

```bash
dart format lib test
flutter analyze
flutter test
```

## Что можно

- Начинать с простого набора API + repository + Bloc + widgets.
- Удалять generated folders, которые пока не нужны.
- Держать repository тонким, если feature пока простая.
- Удалять data source, если repository implementation может напрямую работать с
  API client.
- Группировать фичи по product area.
- Держать feature-local pages внутри feature, если они не композируют другие
  фичи.
- Использовать `screens` для страниц, которые координируют несколько фич.
- Экспортировать только намеренные публичные контракты.

## Что нельзя

- Складывать всю бизнес-логику в `core`.
- Импортировать внутренние файлы другой feature напрямую.
- Заставлять `domain` зависеть от API, DTO, Flutter или storage.
- Использовать EventBus для обычного business flow.
- Обращаться из Bloc напрямую к API client, data source, storage или Dio.
- Удалять repository только потому, что он пока тонкий.
- Создавать широкий `shared` слой для несвязанных вещей.
- Позволять одной feature скрыто управлять Bloc другой feature глубоко в widget
  tree.
- Экспортировать весь `data` слой как публичный API.

## Decision checklist

Перед добавлением кода спросите:

1. Это бизнес-специфичный код? Если да, скорее всего он принадлежит feature.
2. Это инфраструктура приложения? Если да, скорее всего она принадлежит `core`.
3. Этот экран композирует несколько фич? Если да, он принадлежит `screens`.
4. Зависимость направлена внутрь к domain или наружу к infrastructure?
5. Эта абстракция убирает реальную сложность или только добавляет ceremony?
6. Публичный API feature намеренный и маленький?

Цель архитектуры - не максимальное количество слоев. Цель - ясные границы между
фичами, чтобы приложение росло без каскадных изменений по несвязанным модулям.
