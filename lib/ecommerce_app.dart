import 'package:flutter/material.dart';
import 'main.dart'; // For AppTheme

// ─── Category list ───
const List<String> kCategories = [
  'Tech',
  'Cosmetics',
  'Fashion',
  'Groceries',
  'Sports',
  'Home & Kitchen',
  'Books',
  'Toys',
];

// ─── Sort options ───
enum SortOption {
  priceLowToHigh,
  priceHighToLow,
  newestFirst,
  oldestFirst,
}

// ─── Root widget ───
class EcommerceApp extends StatelessWidget {
  const EcommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);

    return MaterialApp(
      title: 'ShopEasy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: t.primary,
        brightness: Brightness.light,
        scaffoldBackgroundColor: t.surface,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          elevation: 3,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: t.inputFill,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: t.inputBorder, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ─── Home page (stateful) ───
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  // Each item is stored as a Map<String, dynamic>
  final List<Map<String, dynamic>> _items = [];
  SortOption _currentSort = SortOption.newestFirst;
  String? _filterCategory;

  late AnimationController _fabController;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  // ─── Sorting ───
  List<Map<String, dynamic>> get _sortedItems {
    List<Map<String, dynamic>> list = List.from(_items);

    // Apply category filter
    if (_filterCategory != null) {
      list = list
          .where((item) => item['category'] == _filterCategory)
          .toList();
    }

    switch (_currentSort) {
      case SortOption.priceLowToHigh:
        list.sort((a, b) =>
            (a['price'] as double).compareTo(b['price'] as double));
        break;
      case SortOption.priceHighToLow:
        list.sort((a, b) =>
            (b['price'] as double).compareTo(a['price'] as double));
        break;
      case SortOption.newestFirst:
        list.sort((a, b) => (b['addedAt'] as DateTime)
            .compareTo(a['addedAt'] as DateTime));
        break;
      case SortOption.oldestFirst:
        list.sort((a, b) => (a['addedAt'] as DateTime)
            .compareTo(b['addedAt'] as DateTime));
        break;
    }

    return list;
  }

  String _sortLabel(SortOption opt) {
    switch (opt) {
      case SortOption.priceLowToHigh:
        return 'Price: Low → High';
      case SortOption.priceHighToLow:
        return 'Price: High → Low';
      case SortOption.newestFirst:
        return 'Newest First';
      case SortOption.oldestFirst:
        return 'Oldest First';
    }
  }

  IconData _sortIcon(SortOption opt) {
    switch (opt) {
      case SortOption.priceLowToHigh:
        return Icons.arrow_upward_rounded;
      case SortOption.priceHighToLow:
        return Icons.arrow_downward_rounded;
      case SortOption.newestFirst:
        return Icons.schedule_rounded;
      case SortOption.oldestFirst:
        return Icons.history_rounded;
    }
  }

  // ─── Add item dialog ───
  void _showAddItemDialog() {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    String selectedCategory = kCategories.first;
    final t = AppTheme.of(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              decoration: BoxDecoration(
                color: t.sheetBg,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Handle bar
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: t.accent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Title
                    Text(
                      'Add New Product',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: t.primaryDark,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Name
                    TextField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        labelText: 'Product Name',
                        labelStyle: TextStyle(color: t.inputLabel),
                        prefixIcon: Icon(Icons.shopping_bag_outlined,
                            color: t.inputLabel),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Price
                    TextField(
                      controller: priceController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Price (\$)',
                        labelStyle: TextStyle(color: t.inputLabel),
                        prefixIcon: Icon(Icons.attach_money_rounded,
                            color: t.inputLabel),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Category dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 4),
                      decoration: BoxDecoration(
                        color: t.inputFill,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedCategory,
                          icon: Icon(Icons.keyboard_arrow_down_rounded,
                              color: t.primaryMuted),
                          dropdownColor: t.dropdownBg,
                          borderRadius: BorderRadius.circular(14),
                          items: kCategories
                              .map((c) => DropdownMenuItem(
                                    value: c,
                                    child: Row(
                                      children: [
                                        Icon(
                                          _categoryIcon(c),
                                          size: 20,
                                          color: t.primaryLight,
                                        ),
                                        const SizedBox(width: 10),
                                        Text(c),
                                      ],
                                    ),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setSheetState(() => selectedCategory = val);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Add button
                    FilledButton.icon(
                      onPressed: () {
                        final name = nameController.text.trim();
                        final priceText = priceController.text.trim();
                        if (name.isEmpty || priceText.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  const Text('Please fill in all fields'),
                              backgroundColor: t.snackbar,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                          return;
                        }
                        final price = double.tryParse(priceText);
                        if (price == null || price <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content:
                                  const Text('Please enter a valid price'),
                              backgroundColor: t.snackbar,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          );
                          return;
                        }

                        // Build the item map
                        final newItem = <String, dynamic>{
                          'name': name,
                          'price': price,
                          'category': selectedCategory,
                          'addedAt': DateTime.now(),
                        };

                        setState(() => _items.add(newItem));
                        Navigator.pop(ctx);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('"$name" added!'),
                            backgroundColor: t.snackbar,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add_rounded),
                      label: const Text(
                        'Add Product',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: t.primary,
                        foregroundColor: t.textOnPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // ─── Remove item with confirmation ───
  void _removeItem(Map<String, dynamic> item) {
    final t = AppTheme.of(context);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Remove Product?',
          style: TextStyle(
              fontWeight: FontWeight.w700, color: t.primaryDark),
        ),
        content: Text(
          'Are you sure you want to remove "${item['name']}"?',
          style: TextStyle(color: t.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: TextStyle(color: t.textMuted)),
          ),
          FilledButton(
            onPressed: () {
              setState(() => _items.remove(item));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"${item['name']}" removed'),
                  backgroundColor: t.snackbar,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: t.danger,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  // ─── Category icons ───
  IconData _categoryIcon(String category) {
    switch (category) {
      case 'Tech':
        return Icons.devices_rounded;
      case 'Cosmetics':
        return Icons.brush_rounded;
      case 'Fashion':
        return Icons.checkroom_rounded;
      case 'Groceries':
        return Icons.local_grocery_store_rounded;
      case 'Sports':
        return Icons.sports_soccer_rounded;
      case 'Home & Kitchen':
        return Icons.home_rounded;
      case 'Books':
        return Icons.menu_book_rounded;
      case 'Toys':
        return Icons.toys_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  // ─── Time-ago helper ───
  String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppTheme.of(context);
    final displayItems = _sortedItems;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: t.primary,
        foregroundColor: t.textOnPrimary,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.storefront_rounded, size: 26),
            const SizedBox(width: 8),
            const Text(
              'ShopEasy',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
            ),
          ],
        ),
        actions: [
          // Sort button
          PopupMenuButton<SortOption>(
            icon: Icon(Icons.sort_rounded, color: t.textOnPrimary),
            color: t.dropdownBg,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            onSelected: (opt) => setState(() => _currentSort = opt),
            itemBuilder: (_) => SortOption.values
                .map((opt) => PopupMenuItem(
                      value: opt,
                      child: Row(
                        children: [
                          Icon(
                            _sortIcon(opt),
                            size: 20,
                            color: _currentSort == opt
                                ? t.primary
                                : t.textMuted,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _sortLabel(opt),
                            style: TextStyle(
                              fontWeight: _currentSort == opt
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              color: _currentSort == opt
                                  ? t.primary
                                  : t.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
      body: Column(
        children: [
          // ─── Category filter chips ───
          Container(
            color: t.primary,
            padding: const EdgeInsets.only(bottom: 14, left: 12, right: 12),
            child: SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildFilterChip(null, 'All'),
                  ...kCategories.map((c) => _buildFilterChip(c, c)),
                ],
              ),
            ),
          ),

          // ─── Item count & sort info ───
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: t.badgeBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${displayItems.length} items',
                    style: TextStyle(
                      color: t.badgeText,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
                const Spacer(),
                Icon(Icons.sort_rounded,
                    size: 16, color: t.textMuted),
                const SizedBox(width: 4),
                Text(
                  _sortLabel(_currentSort),
                  style: TextStyle(
                    color: t.textMuted,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // ─── Item list ───
          Expanded(
            child: displayItems.isEmpty
                ? _buildEmptyState()
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    itemCount: displayItems.length,
                    itemBuilder: (ctx, idx) {
                      final item = displayItems[idx];
                      return _buildItemCard(item, idx);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: CurvedAnimation(
          parent: _fabController,
          curve: Curves.easeOutBack,
        ),
        child: FloatingActionButton.extended(
          onPressed: _showAddItemDialog,
          backgroundColor: t.primary,
          foregroundColor: t.textOnPrimary,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Add Item',
              style: TextStyle(fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  // ─── Filter chip ───
  Widget _buildFilterChip(String? category, String label) {
    final t = AppTheme.of(context);
    final isActive = _filterCategory == category;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        selected: isActive,
        label: Text(
          label,
          style: TextStyle(
            color: isActive ? t.primaryDark : t.textOnPrimary,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            fontSize: 13,
          ),
        ),
        backgroundColor: t.chipBg,
        selectedColor: t.chipSelected,
        checkmarkColor: t.primaryDark,
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onSelected: (_) {
          setState(() {
            _filterCategory = isActive ? null : category;
          });
        },
      ),
    );
  }

  // ─── Empty state ───
  Widget _buildEmptyState() {
    final t = AppTheme.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined,
              size: 80, color: t.accent),
          const SizedBox(height: 16),
          Text(
            'No products yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: t.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap "Add Item" to get started',
            style: TextStyle(fontSize: 14, color: t.textMuted),
          ),
        ],
      ),
    );
  }

  // ─── Product card ───
  Widget _buildItemCard(Map<String, dynamic> item, int index) {
    final t = AppTheme.of(context);
    final catColor = t.categoryColor(item['category'] as String);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: ValueKey(item),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 24),
          decoration: BoxDecoration(
            color: t.danger,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.delete_outline_rounded,
              color: Colors.white, size: 28),
        ),
        confirmDismiss: (_) async {
          _removeItem(item);
          return false; // dialog handles removal
        },
        child: Card(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: t.cardBorder, width: 1),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  // Category icon circle
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: catColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      _categoryIcon(item['category'] as String),
                      color: catColor,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 14),

                  // Name, category, time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['name'] as String,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: catColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item['category'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: catColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.access_time_rounded,
                                size: 12, color: t.textMuted),
                            const SizedBox(width: 3),
                            Text(
                              _timeAgo(item['addedAt'] as DateTime),
                              style: TextStyle(
                                fontSize: 11,
                                color: t.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Price
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${(item['price'] as double).toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: t.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Delete icon button
                      InkWell(
                        onTap: () => _removeItem(item),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: t.dangerLight,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.delete_outline_rounded,
                              size: 18, color: t.danger),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
