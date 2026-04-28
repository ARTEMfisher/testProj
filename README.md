## Архитектура

Проект построен по **feature-based архитектуре** с разделением на слои:

- `presentation` — экраны, виджеты, Bloc, состояния и события.
- `domain` — бизнес-логика, usecase и абстракции репозиториев.
- `data` — работа с локальными источниками данных и реализация репозиториев.
- `core` — общие части проекта, например обертка над `SharedPreferences`.

Для управления состоянием используется `flutter_bloc`.

Подписка сохраняется локально через `shared_preferences`.  
Реальный billing не подключался, покупка подписки эмулируется нажатием на кнопку `Продолжить`.

## Структура проекта

```text
lib/
├── main.dart
│
├── core/
│   └── storage/
│       ├── local_storage.dart
│       └── shared_prefs_storage.dart
│
└── features/
    ├── onboarding/
    │   └── presentation/
    │       └── pages/
    │           └── onboarding_screen.dart
    │
    ├── paywall/
    │   ├── data/
    │   │   ├── datasource/
    │   │   │   └── paywall_datasource_impl.dart
    │   │   └── repositories/
    │   │       └── paywall_repository_impl.dart
    │   │
    │   ├── domain/
    │   │   ├── datasources/
    │   │   │   └── paywall_datasource.dart
    │   │   ├── repositories/
    │   │   │   └── paywall_repository.dart
    │   │   └── usecases/
    │   │       ├── buy_subscription_usecase.dart
    │   │       └── check_subscription_usecase.dart
    │   │
    │   └── presentation/
    │       ├── bloc/
    │       │   ├── paywall_bloc.dart
    │       │   ├── paywall_event.dart
    │       │   └── paywall_state.dart
    │       └── pages/
    │           └── paywall_screen.dart
    │
    └── main_page/
        └── presentation/
            └── pages/
                └── main_screen.dart
```


## Что можно улучшить при большем времени

При большем количестве времени я бы улучшил проект в следующих направлениях:

- Добавил бы больше анимаций между экранами и внутри интерфейса.
- Сделал бы полноценную локализацию приложения.
- Улучшил бы UI, особенно если была бы готовая Figma от дизайнера.
- Добавил бы dependency injection через `get_it` или другой удобный инструмент.
- Добавил бы обработку ошибок и отдельные состояния загрузки.
- Разделил бы виджеты на более мелкие компоненты.
- Добавил бы тесты для Bloc, usecase и datasource.
- Добавил бы splash screen и нормальную проверку подписки при старте приложения.
- Улучшил бы навигацию, например через `go_router` или его аналоги.
- Добавил бы поддержку темной темы.
