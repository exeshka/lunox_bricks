# feature

Mason brick для генерации feature-first модуля во Flutter-проекте.

Brick создает базовую структуру фичи с разделением на `data`, `domain` и
`presentation`. Его задача - быстро дать правильные границы модуля, а не
заставить каждую фичу использовать все слои одинаково глубоко.

## Когда использовать

Используйте этот brick, когда добавляете самостоятельную бизнес-фичу:

- каталог, корзину, профиль, избранное, заказы, авторизацию;
- часть большого product area, например `client/catalog` или `admin/users`;
- модуль, у которого есть собственные данные, состояние, UI или публичный
  контракт для других экранов.

Не используйте этот brick для:

- одного общего виджета без бизнес-смысла;
- утилиты, extension, formatter, validator;
- глобального сервиса приложения;
- композиционного экрана, который только собирает несколько фич вместе;
- кода, который должен жить в `core`.

Если сомневаетесь, задайте вопрос: "У этой части есть собственная бизнес-роль и
она может развиваться отдельно?" Если да - это кандидат на feature.

## Usage

```bash
mason get
mason make feature --feature_name cart --output-dir lib/src/features/client
```

Для фичи верхнего уровня:

```bash
mason make feature --feature_name user --output-dir lib/src/features
```

Для фичи внутри product area:

```bash
mason make feature --feature_name catalog --output-dir lib/src/features/client
```

После генерации обычно нужно:

```bash
dart run build_runner build
```

Если проект использует `injectable`, также проверьте, что feature DI-модуль
попал в генерацию и зависимости зарегистрированы в `get_it`.

## Generated structure

```text
<feature>/
  data/
    di/
      di.dart
      <feature>_di_module.dart
    repositories/
      repositories.dart
      <feature>_repository_impl.dart
    source/
      source.dart
      api/
        api.dart
        <feature>_api.dart
    data.dart
  domain/
    entities/
      entities.dart
    repositories/
      repositories.dart
      <feature>_repository.dart
    domain.dart
  presentation/
    blocs/
      blocs.dart
    widgets/
      widgets.dart
    presentation.dart
  <feature>.dart
```

## Layer responsibilities

### `domain`

`domain` описывает бизнес-смысл фичи.

Здесь можно хранить:

- entities/value objects;
- repository contracts;
- бизнес-правила, которые не зависят от Flutter, API или локального хранилища;
- публичные input-модели фичи, если другой модуль должен передать данные в эту
  фичу.

Здесь нельзя хранить:

- Retrofit/Dio API clients;
- DTO с транспортными деталями, если форма API отличается от бизнес-модели;
- Flutter widgets, `BuildContext`, `Color`, `TextStyle`;
- имплементации repository, которые знают про сеть, БД или cache;
- импорты из `presentation` или `data`.

Entities могут использовать `freezed` для immutability, equality и `copyWith`.
Если entity не является транспортной моделью, не добавляйте ей JSON только
потому, что API возвращает похожий объект. Транспортные детали лучше держать на
границе `data/source`.

### `data`

`data` отвечает за получение, сохранение и адаптацию данных.

Здесь можно хранить:

- Retrofit API clients;
- request/response DTO;
- data sources для API, cache, database, secure storage;
- repository implementations;
- mappers между DTO и domain entities;
- feature-local DI registrations.

Здесь нельзя хранить:

- Flutter UI;
- Bloc state для экрана;
- бизнес-сценарии, которые не завязаны на источник данных;
- прямую зависимость от `presentation`;
- общие app-wide singleton сервисы, которые должны жить в `core`.

`data` может импортировать `domain`, потому что implementation выполняет
контракт из `domain`. Обратный импорт запрещен.

### `presentation`

`presentation` отвечает за Flutter-facing часть фичи.

Здесь можно хранить:

- Bloc/Cubit, events, states;
- feature widgets;
- feature-local pages, если экран почти полностью принадлежит одной фиче;
- UI models, если они нужны только для отображения;
- callbacks и adapter widgets для использования фичи на композиционных экранах.

Здесь нельзя хранить:

- Retrofit clients;
- SQL/cache implementation;
- app-wide navigation rules;
- прямую бизнес-логику другой фичи;
- скрытое чтение Bloc другой фичи из глубоко вложенного widget без явного
  контракта на уровне экрана.

Bloc owns screen state and user-driven flows. Для событий и состояний
предпочтительно использовать `freezed`: sealed event variants, immutable state,
equality и надежный nullable `copyWith`.

Bloc не ходит в API, data source, storage или Dio напрямую. Единственная
data-зависимость Bloc - repository contract из `domain`. Repository уже внутри
своей implementation решает, откуда брать данные и как их маппить.

## Dependency rules

Разрешенное направление зависимостей:

```text
presentation -> domain repository contract
data         -> domain repository contract
feature      -> core
```

Запрещено:

```text
domain -> data
domain -> presentation
data   -> presentation
core   -> feature
```

Фича может импортировать `core`: DI, router contracts, API base classes,
interceptors, common widgets, theme, events. `core` не должен импортировать фичи.

Другая фича должна импортировать только публичный barrel текущей фичи
(`<feature>.dart`) и только если этот контракт намеренно открыт. Не импортируйте
внутренние файлы чужой фичи напрямую.

## Public API and barrels

Главный файл `<feature>.dart` - публичная точка входа фичи.

Экспортируйте из него только то, что можно использовать снаружи:

- публичные widgets;
- input models;
- repository contracts, если они действительно нужны другим модулям;
- Bloc только если внешний экран должен управлять этим Bloc явно.

Не экспортируйте:

- DTO;
- API clients;
- repository implementations;
- data sources;
- DI module internals;
- внутренние widgets, которые не являются контрактом фичи.

Barrel-файлы внутри слоев (`data.dart`, `domain.dart`, `presentation.dart`) нужны
для аккуратных импортов внутри самой фичи. Они не означают, что весь слой
становится публичным для остального приложения.

## Repository and data source rule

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

## Screens and feature composition

Композиционные экраны, которые соединяют несколько фич, должны жить в
`lib/src/screens`, а не внутри одной из фич.

Пример:

```text
lib/src/features/client/catalog/
lib/src/features/client/cart/
lib/src/features/client/wishlist/
lib/src/screens/client/catalog/catalog_screen.dart
```

`CatalogScreen` может показывать товары, состояние корзины и избранное, но
домены `catalog`, `cart` и `wishlist` не должны напрямую зависеть друг от друга.

Правильный паттерн:

- screen читает нужные Bloc/use cases на границе композиции;
- screen конвертирует `CatalogProduct` в `CartProduct` или `WishlistProduct`;
- feature widgets получают данные и callbacks;
- каждая фича сохраняет собственные модели и правила.

Неправильный паттерн:

- `cart/domain` импортирует `catalog/domain`;
- widget из `catalog` сам достает `CartBloc`;
- общая модель создается только для того, чтобы две фичи не писать adapter.

Shared model имеет смысл только если это настоящий общий бизнес-язык. Если модель
нужна только для передачи данных между двумя фичами, чаще лучше сделать
feature-owned input model и конвертацию на уровне screen.

## Bloc, RxDart and EventBus

Bloc:

- хранит состояние экрана или фичи;
- обрабатывает user-driven actions;
- вызывает только repository contract из `domain`;
- публикует понятные UI states.
- не импортирует API clients, data sources, DTO, storage или Dio.

RxDart:

- подходит для debounce search input;
- combineLatest для нескольких stream источников;
- switchMap для отмены старых запросов;
- cached subjects внутри data source;
- stream boundaries, где обычного Bloc transformer недостаточно.

EventBus:

- только для редких cross-feature notifications;
- не заменяет нормальный вызов repository/use case;
- не должен быть основным способом бизнес-коммуникации;
- полезен для событий вроде "catalog refreshed", "auth expired", "profile
  changed".

Если можно передать callback, вызвать use case или явно прочитать Bloc на уровне
screen, обычно это лучше, чем EventBus.

## DI rules

Feature DI должен регистрировать зависимости, которые принадлежат этой фиче:

- API client;
- data source;
- repository implementation;
- feature-specific factory/service.

Не регистрируйте в feature DI:

- глобальный `Dio`;
- app config;
- shared preferences singleton;
- router;
- event bus;
- theme;
- зависимости другой фичи.

Глобальные зависимости живут в `core/di` или app module. Feature module может их
получать как входные зависимости.

## What is allowed

Можно:

- удалять сгенерированные папки, если слой пока не нужен;
- держать repository тонким, если фича пока простая;
- удалять data source, если repository implementation может напрямую работать с
  API client;
- держать feature-local widgets внутри `presentation/widgets`;
- держать feature-local pages внутри `presentation/pages`, если экран не
  композирует несколько фич;
- группировать фичи по product area: `features/client/catalog`;
- экспортировать наружу только стабильный публичный контракт.

## What is not allowed

Нельзя:

- складывать всю бизнес-логику в `core`;
- импортировать одну фичу глубоко из другой через внутренние файлы;
- заставлять domain знать про API, DTO, Flutter или storage;
- использовать EventBus для обычного request/response flow;
- обращаться из Bloc напрямую к API client, data source, storage или Dio;
- удалять repository только потому, что он пока тонкий;
- делать `common`/`shared` слой для всего подряд;
- протаскивать чужой Bloc в глубину feature widget tree без явного контракта;
- экспортировать весь `data` слой как публичный API фичи.

## Naming conventions

Для feature name используйте `snake_case`:

```bash
mason make feature --feature_name menu_catalog
```

Ожидаемые имена после генерации:

```text
menu_catalog/
  menu_catalog.dart
  data/source/api/menu_catalog_api.dart
  data/repositories/menu_catalog_repository_impl.dart
  domain/repositories/menu_catalog_repository.dart
```

Классы внутри Dart-кода должны быть в `PascalCase`:

```dart
MenuCatalogApi
MenuCatalogRepository
MenuCatalogRepositoryImpl
MenuCatalogBloc
MenuCatalogState
```

## Checklist after generation

1. Удалите слои/файлы, которые пока не нужны.
2. Опишите public exports в `<feature>.dart`.
3. Добавьте repository contract в `domain` под реальные use cases.
4. Зарегистрируйте feature dependencies в DI.
5. Добавьте Bloc/Cubit и state model под конкретный UI flow.
6. Проверьте, что `domain` не импортирует `data` или `presentation`.
7. Проверьте, что другие фичи не импортируют внутренние файлы этой фичи.
8. Запустите code generation, format и analyzer.

Рекомендуемые команды:

```bash
dart run build_runner build --delete-conflicting-outputs
dart format lib test
flutter analyze
flutter test
```

## Practical rule

Начинайте проще, но держите границы.

Фича может быть маленькой: API + repository + Bloc + widgets. Это нормально.
Архитектура нужна не для количества папок, а для того, чтобы фичи не слипались
между собой и их можно было развивать без каскадных изменений по всему
приложению.
