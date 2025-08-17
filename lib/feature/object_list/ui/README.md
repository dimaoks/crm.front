# Object List Skeleton Widgets

Цей модуль містить skeleton віджети для анімації завантаження елементів таблиці об'єктів з використанням бібліотеки **shimmer**.

## Залежності

```yaml
dependencies:
  shimmer: ^3.0.0
```

## Компоненти

### 1. ObjectItemSkeleton
Базовий skeleton віджет для одного рядка таблиці. Відтворює структуру `ObjectItem` з анімованими placeholder елементами.

**Параметри:**
- `nameWidth` - ширина колонки назви
- `apiNameWidth` - ширина колонки API назви
- `typeWidth` - ширина колонки типу
- `descriptionWidth` - ширина колонки опису

### 2. ObjectListSkeleton
Віджет для відображення кількох skeleton рядків з розділювачами.

**Параметри:**
- `nameWidth`, `apiNameWidth`, `typeWidth`, `descriptionWidth` - ширини колонок
- `itemCount` - кількість skeleton рядків (за замовчуванням 5)

### 3. ObjectListHeaderSkeleton
Skeleton для заголовка таблиці з анімованими placeholder елементами.

**Параметри:**
- `headers` - список заголовків з їх ширинами
- `scrollPosition` - позиція прокрутки

### 4. ObjectListTableSkeleton
Повний skeleton для всієї таблиці, включає заголовок та рядки.

**Параметри:**
- `nameWidth`, `apiNameWidth`, `typeWidth`, `descriptionWidth` - ширини колонок
- `itemCount` - кількість skeleton рядків (за замовчуванням 8)

### 5. ObjectListErrorSkeleton
Skeleton для відображення стану помилки з анімованою іконкою та текстом.

**Параметри:**
- `message` - повідомлення про помилку

## Використання

### Базове використання в BlocBuilder:
```dart
BlocBuilder<ObjectListBloc, ObjectListState>(
  builder: (context, state) => switch (state) {
    LoadingObjectListState() => ObjectListTableSkeleton(
      nameWidth: calculatedColumnWidth,
      apiNameWidth: calculatedColumnWidth,
      typeWidth: typeWidth,
      descriptionWidth: calculatedColumnWidth,
      itemCount: 15,
    ),
    ErrorObjectListState() => const ObjectListErrorSkeleton(),
    LoadedObjectListState(:final objects) => // ваш список об'єктів
  },
)
```

### Окремі skeleton елементи:
```dart
// Для одного рядка
ObjectItemSkeleton(
  nameWidth: 200,
  apiNameWidth: 200,
  typeWidth: 120,
  descriptionWidth: 300,
)

// Для заголовка
ObjectListHeaderSkeleton(
  headers: [
    ('Name', 200),
    ('API name', 200),
    ('Type', 120),
    ('Description', 300),
  ],
  scrollPosition: scrollController,
)
```

## Shimmer анімація

Всі skeleton віджети використовують бібліотеку **shimmer** для створення плавної анімації завантаження.

### Налаштування кольорів:
```dart
Shimmer.fromColors(
  baseColor: AppColorLight.gray3,      // основний колір
  highlightColor: AppColorLight.gray5, // колір підсвітки
  child: YourSkeletonWidget(),
)
```

### Переваги shimmer:
- ✅ **Простота** - замість 30+ рядків коду анімації - всього 3 рядки
- ✅ **Продуктивність** - оптимізована анімація з кращою продуктивністю
- ✅ **Гнучкість** - легке налаштування кольорів та напрямку
- ✅ **Професійний вигляд** - градієнтна анімація замість простого fade
- ✅ **Підтримка** - велика спільнота та документація

## Стилізація

Skeleton елементи використовують кольори з `AppColorLight`:
- `gray3` для основних placeholder елементів
- `gray5` для фону заголовка та підсвітки
- `pxAlert` для елементів помилки

Всі placeholder елементи мають заокруглені кути для кращого візуального сприйняття.

## Налаштування анімації

Shimmer автоматично налаштовує:
- **Швидкість** - оптимальна швидкість для skeleton анімації
- **Напрямок** - за замовчуванням зліва направо
- **Крива** - плавна анімація з природним ефектом

Для кастомізації можна використовувати додаткові параметри:
```dart
Shimmer.fromColors(
  baseColor: Colors.grey[300]!,
  highlightColor: Colors.grey[100]!,
  period: const Duration(milliseconds: 2000), // швидкість
  direction: ShimmerDirection.rtl,           // напрямок
  child: YourWidget(),
)
```
