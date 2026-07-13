# Food Delivery App

A small Flutter food-delivery app built from the [Food Delivery App (Community)](https://www.figma.com/design/wg1YaXg3IsYWY6BPTOUgdi/Food-Delivery-App--Community-) Figma design, using **BLoC** for state management.

Browse dishes, open a dish, pick a quantity, add it to the cart, edit the cart, and place an order. No backend — the menu is served from a local repository.

## Screenshots

| Onboarding | Home | Food details | Cart |
|---|---|---|---|
| <img src="docs/screenshots/onboarding.png" width="200"> | <img src="docs/screenshots/home.png" width="200"> | <img src="docs/screenshots/details.png" width="200"> | <img src="docs/screenshots/cart.png" width="200"> |

The onboarding illustration is a plain grey box because the Figma file itself uses a
placeholder rectangle there — there is no artwork to export.

## Architecture

Layers, with dependencies pointing in one direction only:

```
screens/  widgets/     UI — draws things, holds no business rules
     |  events down, states up
bloc/                  logic — decides what happens, and holds the menu
     |
models/                plain data shapes
```

`CartBloc` imports no widgets. The screens do no cart math. Either layer can be
replaced without touching the other.

```
lib/
  main.dart                     MultiBlocProvider
  core/app_theme.dart           colours, asset paths, theme
  models/
    food.dart                   a dish
    cart_item.dart              a dish + a quantity
  bloc/
    food/                       food_bloc + event + state
    cart/                       cart_bloc + event + state
  widgets/
    food_card.dart              the custom widget (full + compact)
    quantity_stepper.dart       the - / + control
    primary_button.dart         the orange button
  screens/
    splash / onboarding / home / food_details / cart
```

There is no repository layer: the menu is a local list inside `FoodBloc._fetchFoods()`,
which is the single method that would change if the dishes ever came from an API.

## Why BLoC — removing the prop drilling

The cart is touched by **three** screens: Home shows the item-count badge, Food Details
adds to it, and Cart edits it. Without shared state, one widget has to own the cart and
thread it down through constructors:

```dart
// without BLoC — Home owns the cart and everything gets passed down
FoodDetailsScreen(food: food, onAddToCart: _addToCart);
CartScreen(items: _items, onQuantityChanged: _changeQty, onClear: _clear);
```

That is **prop drilling**: `HomeScreen`, whose job is to list dishes, ends up owning the
cart logic and the subtotal maths, and every new screen means threading more callbacks
through more constructors.

With BLoC the state lives above `MaterialApp`, so any screen reaches it directly, at any
depth, with no constructor parameters and no callbacks:

```dart
context.read<CartBloc>().add(CartItemAdded(food, quantity: 2));
```

Other things this buys:

- **Narrow rebuilds.** The cart badge uses `context.select((CartBloc b) => b.state.itemCount)`,
  so it repaints when the count changes — the dish list does not repaint at all.
- **Testable logic.** A bloc is a plain Dart object, so the cart rules are tested with no
  UI and no emulator.
- **One source of truth.** The badge, the steppers and the subtotal all read the same
  `CartState`, so they cannot disagree.

## State management: what goes where

| State | Where it lives | Why |
|---|---|---|
| Cart contents | `CartBloc` | Shared by Home, Details and Cart |
| Menu + loading/error | `FoodBloc` | Fetched once, read by Home |
| Current onboarding slide | `setState` | Nothing outside that screen cares |
| Quantity being chosen on Details | `setState` | Not cart state until ADD TO CART is pressed |

The rule: *does anything outside this screen need to know?* If no, `setState`. If yes, a bloc.

## The custom widget

`FoodCard` is used in two visually different places through **named constructors**:

```dart
FoodCard(food: food, onTap: ...)                              // tall card on Home
FoodCard.compact(food: food, trailing: QuantityStepper(...))  // row in the Cart
```

One class, one file, two looks — restyle a dish once and both screens follow.

The `trailing` slot is composition: `FoodCard` does not know `QuantityStepper` exists, it
just accepts *some widget* for the right-hand side. The Cart passes a stepper, Home passes
nothing.

`QuantityStepper` works the same way — its `minimum` parameter is why one widget serves two
rules. Details passes the default `1` (you cannot order zero burgers); the Cart passes `0`,
so stepping below one **removes the row**.

## Events and functions

`CartBloc` handles four events:

| Event | What it does |
|---|---|
| `CartItemAdded` | Adds the dish, or bumps its quantity if it is already in the cart |
| `CartQuantityChanged` | Sets a quantity; hitting zero re-dispatches `CartItemRemoved` |
| `CartItemRemoved` | Drops the row |
| `CartCleared` | Empties the cart once an order is placed |

`FoodBloc` handles `FoodRequested`, which loads the menu and emits a `FoodState` whose
`status` is `loading`, `success` or `failure` — mutually exclusive by construction, so a
spinner and an error can never show at once.

Derived values are getters on `CartState`, not recalculated in widgets:

```dart
double get subtotal  => items.fold(0, (sum, item) => sum + item.total);
int    get itemCount => items.fold(0, (sum, item) => sum + item.quantity);
bool   get isEmpty   => items.isEmpty;
int    quantityOf(String foodId)
```

Every handler emits a **new** list rather than mutating `state.items` in place. Mutating it
would leave the new state `==` the old one, BLoC would skip the rebuild, and the UI would
silently show stale data.

## Navigation

```
Splash (2s) --pushReplacement--> Onboarding --pushReplacement--> Home
                                                                   | push
                                                             Food Details
                                                                   | push
                                                                 Cart
                                                                   | Place order
                                            popUntil(isFirst) ----> Home
```

Splash and onboarding use `pushReplacement`, so they are destroyed rather than stacked and
**Home becomes the root route**. That is what lets "Place order" call
`popUntil((route) => route.isFirst)` to tear down Cart and Details in one go and land back
on Home, while `CartCleared` empties the cart on the way.

## Assets

Exported from Figma through the Figma REST API into `assets/`:

- `assets/icons/` — 33 SVG icons, rendered with `flutter_svg`
- `assets/images/` — `logo.svg`, `login_bg.svg`, `burger.png`, `category_pizza.png`, `avatar.png`

Most of the community Figma file uses solid placeholder rectangles rather than real images,
so only a handful of genuine bitmaps exist to export.

## Packages

| Package | Used for |
|---|---|
| `flutter_bloc` | State management (`Bloc`, `BlocBuilder`, `BlocProvider`, `context.select`) |
| `equatable` | Value equality on models and states, so BLoC can tell a real change from a no-op |
| `flutter_svg` | Rendering the SVG icons exported from Figma |

## Running it

```bash
flutter pub get
flutter run
```

Tests:

```bash
flutter test
```

- `test/widget_test.dart` — `CartBloc` rules (re-adding bumps the quantity; zero removes the item)
- `test/flow_test.dart` — VIEW CART opens the cart; placing an order empties it and returns home

## Notes

`android/app/build.gradle.kts` pins `ndkVersion` to `30.0.15729638` instead of
`flutter.ndkVersion`, because the NDK Flutter defaults to (`28.2.13676358`) was a corrupted
local download missing its `source.properties`.
