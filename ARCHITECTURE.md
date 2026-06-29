# Flutter feature architecture

This project is a small reference for a larger Flutter codebase with
feature-first modules, Bloc, RxDart, EventBus, `get_it`, and `injectable`.

## Top-level shape

```text
lib/
  main.dart
  app.dart
  global_blocs.dart
  src/
    core/
      di/
      router/
      events/
      theme/
      widgets/
      network/
      storage/
    features/
      user/
        api/
        data/
        di/
        domain/
        presentation/
        user.dart
      client/
        catalog/
          api/
          di/
          domain/
          presentation/
          catalog.dart
        cart/
          api/
          data/
          di/
          domain/
          presentation/
          cart.dart
        wishlist/
          api/
          data/
          di/
          domain/
          presentation/
          wishlist.dart
    screens/
      client/
        client_flow_screen.dart
        catalog/
          catalog_screen.dart
        cart/
          cart_screen.dart
        wishlist/
          wishlist_screen.dart
```

## Feature rules

- `api` contains Retrofit clients and request/response DTOs for remote calls.
- `di` contains feature-local injectable modules, for example Retrofit API
  registration.
- `domain` contains app models and business contracts only when the feature
  actually needs them.
- `data` contains API clients, data sources, repository implementations, DTOs and
  mappers.
- `presentation` owns Flutter-facing state and feature UI: widgets, Bloc/Cubit,
  events, and UI state. Bloc talks only to repository contracts from `domain`,
  never directly to API clients, data sources, storage, Dio or DTOs.
- feature `presentation/pages` is only for screens that mostly belong to that
  feature.
- `screens` owns composition screens that connect several features.
- product areas can group features. For example, `client/catalog` and
  `client/cart` belong to the client product area.
- a screen may compose several features at the UI boundary. For example,
  `screens/client/catalog/catalog_screen.dart` can display catalog products,
  cart state, and wishlist state while feature domains stay independent.
- app-wide business state such as user still belongs to `features/user`, not
  `core`.
- A feature may import `core`, but `core` should not import a feature.
- Other features should depend on a feature barrel only when a public contract is
  intentionally exposed.
- Entities can use `freezed` for immutability and `copyWith`, but should stay
  free from transport details.
- DTOs can use `freezed` plus `fromJson/toJson`, because they belong to
  network/storage boundaries.
- Bloc events and states use `freezed` for sealed event variants, immutable
  state, equality, and reliable nullable `copyWith`.

## Repository and data source rule

Repository is mandatory for every feature that has data or actions outside local
UI state. Bloc talks only to a repository contract from `domain`.

Repository exists to:

- hide API/cache/storage details from `presentation`.
- keep API clients, data sources, DTOs, Dio and storage out of Bloc.
- give Bloc a stable business contract.
- keep mapping, retry, pagination, sync, merge, and offline logic outside Bloc.
- make Bloc easy to test with mock/fake repositories.

Data source is optional. Add it when repository implementation needs a separate
remote/local/cache boundary or when a source is reused inside `data`.

Even if a repository currently delegates to a single API method, it is still the
required boundary between Bloc and `data/source`.

## Where Bloc, RxDart, and EventBus fit

- Bloc owns screen state and user-driven flows.
- RxDart is useful at stream boundaries: debounced input, combined streams,
  cached subjects inside data sources, and cancellation with `switchMap`.
- EventBus is for rare cross-feature notifications, not for normal feature
  business flow. Prefer direct use cases and repositories first.
- EventBus logs subscriptions and fired events through Talker, so cross-feature
  messages stay visible while debugging.

## Example in this repo

`client/catalog` demonstrates:

- `CatalogApi` as a Retrofit API registered from `CatalogDiModule`.
- `CatalogBloc` calling `CatalogRepository`, while the repository implementation
  owns API access.
- `CatalogBloc` using RxDart to debounce search events.
- `AppEventBus` publishing `CatalogUpdated` after a refresh.
- `CatalogEvent` and `CatalogState` as `freezed` Bloc types.
- `Product` as a `freezed` entity without JSON.
- `ProductDto` as a `freezed` API DTO with JSON.

`client/cart` demonstrates:

- `CartApi` as a Retrofit API registered from `CartDiModule`.
- `CartBloc` calling `CartRepository`, while the repository implementation owns
  API access.
- `CartEvent` and `CartState` as `freezed` Bloc types.
- `CartItem` and `CartProduct` as entities that also support JSON while the API
  shape matches the app shape.
- a reusable cart widget that can be placed on composition screens.
- `CartProduct` as a cart-owned input model for adding products.
- cart domain staying free from catalog imports.

`client/wishlist` demonstrates:

- another feature that uses catalog products from the screen boundary.
- `WishlistApi` as a Retrofit API registered from `WishlistDiModule`.
- `WishlistProduct` as a wishlist-owned input model.
- wishlist domain staying free from catalog imports.

`user` demonstrates:

- app-wide business state as a feature, not as `core`.
- `UserApi` as a Retrofit API registered from `UserDiModule`.
- a place for `UserBloc`, user profile data, auth-adjacent user state, and
  widgets/pages that belong to the user domain.

The current example lets the catalog screen convert a catalog `Product` into
feature-owned input models: `CartProduct` for cart and `WishlistProduct` for
wishlist. This keeps catalog models out of other domains while avoiding an
abstract shared model layer.

`screens/client` demonstrates:

- `ClientFlowScreen` as a tab shell with shared client Bloc providers.
- `CatalogScreen`, `CartScreen`, and `WishlistScreen` as separate pages inside
  the same client flow.
- a place where `Product` is converted to `CartProduct` and `WishlistProduct`.
- the rule that feature widgets receive data and callbacks instead of reading
  every other feature Bloc directly.

In a real project, start with a thin repository for simple features. Add data
sources later when the feature grows enough to deserve an extra remote/local
boundary.
