import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const AssignmentApp());

class AssignmentApp extends StatefulWidget {
  const AssignmentApp({super.key});

  @override
  State<AssignmentApp> createState() => _AssignmentAppState();
}

class _AssignmentAppState extends State<AssignmentApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  ThemeData _theme(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF008577),
      brightness: brightness,
    );
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: 'AppFont',
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(fontFamily: 'AppFont'),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
        filled: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 1 + 2',
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: _themeMode,
      home: HomeShell(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      ProfileScreen(
        themeMode: widget.themeMode,
        onToggleTheme: widget.onToggleTheme,
      ),
      CatalogScreen(
        themeMode: widget.themeMode,
        onToggleTheme: widget.onToggleTheme,
      ),
      const RegistrationScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Catalog',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_add_alt_1_outlined),
            selectedIcon: Icon(Icons.person_add_alt_1),
            label: 'Register',
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: onToggleTheme,
            icon: Icon(themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Card(
            margin: const EdgeInsets.only(top: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: colors.outline),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/200?img=12',
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.check,
                            color: colors.onPrimary,
                            size: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Abdullah Balhareth',
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Mobile Developer',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _contactRow(context, Icons.email, 'abdullah@example.com'),
                  _contactRow(context, Icons.phone, '+966 555 123 456'),
                  _contactRow(
                    context,
                    Icons.location_on,
                    'Najran, Saudi Arabia',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _contactRow(BuildContext context, IconData icon, String value) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: colors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class CatalogItem {
  final String title;
  final String subtitle;
  final double price;
  final IconData icon;

  const CatalogItem({
    required this.title,
    required this.subtitle,
    required this.price,
    required this.icon,
  });
}

const List<CatalogItem> sampleItems = [
  CatalogItem(title: 'Espresso', subtitle: 'Strong and small', price: 8, icon: Icons.coffee),
  CatalogItem(title: 'Latte', subtitle: 'Milky coffee', price: 12, icon: Icons.local_cafe),
  CatalogItem(title: 'Karak Tea', subtitle: 'Spiced milk tea', price: 5, icon: Icons.emoji_food_beverage),
  CatalogItem(title: 'Chicken Sandwich', subtitle: 'Grilled, with salad', price: 18, icon: Icons.lunch_dining),
  CatalogItem(title: 'Croissant', subtitle: 'Fresh and buttery', price: 9, icon: Icons.bakery_dining),
  CatalogItem(title: 'Chocolate Cake', subtitle: 'One slice', price: 14, icon: Icons.cake),
  CatalogItem(title: 'Ice Cream', subtitle: 'Two scoops', price: 10, icon: Icons.icecream),
  CatalogItem(title: 'Noodle Bowl', subtitle: 'Hot and spicy', price: 22, icon: Icons.ramen_dining),
  CatalogItem(title: 'Pizza Slice', subtitle: 'Margherita', price: 11, icon: Icons.local_pizza),
  CatalogItem(title: 'Fish Plate', subtitle: 'With rice', price: 28, icon: Icons.set_meal),
];

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  bool _showGrid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
          ),
          IconButton(
            tooltip: _showGrid ? 'Show list' : 'Show grid',
            icon: Icon(_showGrid ? Icons.list : Icons.grid_view),
            onPressed: () => setState(() => _showGrid = !_showGrid),
          ),
        ],
      ),
      body: SafeArea(child: _showGrid ? _buildGrid() : _buildList()),
    );
  }

  Widget _buildList() {
    final colors = Theme.of(context).colorScheme;
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: sampleItems.length,
      itemBuilder: (context, index) {
        final item = sampleItems[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: Icon(item.icon, color: colors.primary, size: 32),
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            trailing: Text(
              '\$${item.price.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: colors.primary,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGrid() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return GridView.count(
      crossAxisCount: 2,
      padding: const EdgeInsets.all(12),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 0.9,
      children: sampleItems.map((item) {
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 40, color: colors.primary),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  item.subtitle,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  '\$${item.price.toStringAsFixed(0)}',
                  style: TextStyle(color: colors.primary),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class RegistrationData {
  const RegistrationData({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.country,
    required this.experience,
  });

  final String name;
  final String email;
  final String password;
  final String phone;
  final String country;
  final double experience;
}

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();

  bool _passwordVisible = false;
  bool _acceptedTerms = false;
  bool _attemptedSubmit = false;
  String? _country;
  double _experience = 3;
  final List<RegistrationData> _registrations = [];

  static const _countries = [
    'Saudi Arabia',
    'United Arab Emirates',
    'Kuwait',
    'Qatar',
    'Bahrain',
    'Oman',
    'Egypt',
    'Jordan',
  ];

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Please enter your full name.';
    if (name.length < 3) return 'Name must be at least 3 characters.';
    return null;
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Please enter your email.';
    if (!RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(email)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a password.';
    if (value.length < 8) return 'Password must be at least 8 characters.';
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your phone number.';
    if (value.length < 8) return 'Enter at least 8 digits.';
    return null;
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _name.clear();
    _email.clear();
    _password.clear();
    _phone.clear();
    setState(() {
      _country = null;
      _acceptedTerms = false;
      _experience = 3;
      _passwordVisible = false;
      _attemptedSubmit = false;
    });
  }

  void _submit() {
    setState(() => _attemptedSubmit = true);
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();
    final registration = RegistrationData(
      name: _name.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      phone: _phone.text,
      country: _country!,
      experience: _experience,
    );
    setState(() => _registrations.insert(0, registration));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration submitted successfully.')),
    );
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Registration summary'),
        content: Text(
          'Name: ${registration.name}\n'
          'Email: ${registration.email}\n'
          'Password: ${'•' * registration.password.length}\n'
          'Phone: ${registration.phone}\n'
          'Country: ${registration.country}\n'
          'Experience: ${registration.experience.round()} / 5',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Registration Form')),
      body: Form(
        key: _formKey,
        autovalidateMode: _attemptedSubmit
            ? AutovalidateMode.onUserInteraction
            : AutovalidateMode.disabled,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('Create your account', style: textTheme.headlineSmall),
            const SizedBox(height: 6),
            Text(
              'Complete all required fields to register.',
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Full name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: _validateName,
              onSaved: (_) {},
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: _validateEmail,
              onSaved: (_) {},
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _password,
              obscureText: !_passwordVisible,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  tooltip: _passwordVisible ? 'Hide password' : 'Show password',
                  onPressed: () => setState(
                    () => _passwordVisible = !_passwordVisible,
                  ),
                  icon: Icon(_passwordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                ),
              ),
              validator: _validatePassword,
              onSaved: (_) {},
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Phone number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: _validatePhone,
              onSaved: (_) {},
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _country,
              decoration: const InputDecoration(
                labelText: 'Country',
                prefixIcon: Icon(Icons.public),
              ),
              items: _countries
                  .map((country) => DropdownMenuItem(
                        value: country,
                        child: Text(country),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => _country = value),
              validator: (value) =>
                  value == null ? 'Please select your country.' : null,
              onSaved: (value) => _country = value,
            ),
            const SizedBox(height: 14),
            FormField<bool>(
              initialValue: false,
              validator: (value) => value == true
                  ? null
                  : 'You must accept the terms to continue.',
              builder: (field) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: const Text('I agree to the terms and conditions'),
                    value: field.value ?? false,
                    onChanged: (value) {
                      field.didChange(value ?? false);
                      setState(() => _acceptedTerms = value ?? false);
                    },
                  ),
                  if (field.errorText != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        field.errorText!,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.error,
                        ),
                      ),
                    ),
                ],
              ),
              onSaved: (value) => _acceptedTerms = value ?? false,
            ),
            const SizedBox(height: 12),
            FormField<double>(
              initialValue: _experience,
              builder: (field) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Experience level: ${_experience.round()} / 5',
                    style: textTheme.titleMedium,
                  ),
                  Slider(
                    value: _experience,
                    min: 1,
                    max: 5,
                    divisions: 4,
                    label: _experience.round().toString(),
                    onChanged: (value) {
                      setState(() => _experience = value);
                      field.didChange(value);
                    },
                  ),
                ],
              ),
              onSaved: (value) => _experience = value ?? _experience,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Submit'),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _resetForm,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset form'),
            ),
            const SizedBox(height: 24),
            if (_registrations.isNotEmpty) ...[
              Text('Submitted registrations', style: textTheme.titleLarge),
              Text(
                'Long-press an item to remove it.',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              ..._registrations.map(
                (registration) => GestureDetector(
                  onLongPress: () {
                    setState(() => _registrations.remove(registration));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Registration removed.')),
                    );
                  },
                  child: Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: colors.primaryContainer,
                        child: Icon(
                          Icons.person,
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      title: Text(registration.name),
                      subtitle: Text(
                        '${registration.email} • ${registration.country}',
                      ),
                      trailing: const Icon(Icons.touch_app_outlined),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
