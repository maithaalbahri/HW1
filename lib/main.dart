import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Complete Form Example',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.green,
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor:
          MaterialStatePropertyAll<Color>(Colors.white),
          trackColor:
          const MaterialStatePropertyAll<Color>(Colors.green),
        ),
        checkboxTheme: const CheckboxThemeData(
          fillColor: MaterialStatePropertyAll<Color>(Colors.green),
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: Colors.green,
          thumbColor: Colors.green,
        ),
      ),
      home: const CompleteFormScreen(),
    );
  }
}

class CompleteFormScreen extends StatefulWidget {
  const CompleteFormScreen({super.key});

  @override
  State<CompleteFormScreen> createState() => _CompleteFormScreenState();
}

class _CompleteFormScreenState extends State<CompleteFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // TextFields
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();

  // Dropdowns
  String? _selectedGender;
  String? _selectedCountry;

  // Date & Time
  DateTime? _birthDate;
  TimeOfDay? _preferredTime;

  // Sliders
  double _satisfaction = 3.0;
  double _progress = 0.5;
  RangeValues _budgetRange = const RangeValues(20, 80);

  // Preferences
  bool _subscribeNewsletter = false;
  bool _acceptTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20),
      firstDate: DateTime(1950),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) {
      setState(() {
        _preferredTime = picked;
      });
    }
  }

  void _submitForm() {
    if (!_acceptTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You must agree to the terms first')),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form Submitted ✅')),
      );
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _phoneController.clear();
    _ageController.clear();

    setState(() {
      _selectedGender = null;
      _selectedCountry = null;
      _birthDate = null;
      _preferredTime = null;
      _satisfaction = 3.0;
      _progress = 0.5;
      _budgetRange = const RangeValues(20, 80);
      _subscribeNewsletter = false;
      _acceptTerms = false;
    });
  }

  InputDecoration _inputDecoration(String label, {IconData? icon}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: icon != null ? Icon(icon) : null,
      border: const OutlineInputBorder(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Complete Form Example'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ===== Personal Information =====
                const Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _nameController,
                  decoration:
                  _inputDecoration('Full Name *', icon: Icons.person),
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter your name' : null,
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _emailController,
                  decoration:
                  _inputDecoration('Email Address *', icon: Icons.email),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Invalid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _passwordController,
                  decoration:
                  _inputDecoration('Password *', icon: Icons.lock),
                  obscureText: true,
                  validator: (value) =>
                  (value == null || value.length < 6)
                      ? 'At least 6 characters'
                      : null,
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _phoneController,
                  decoration:
                  _inputDecoration('Phone Number *', icon: Icons.phone),
                  keyboardType: TextInputType.phone,
                  validator: (value) =>
                  value == null || value.isEmpty ? 'Enter phone number' : null,
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _ageController,
                  decoration: _inputDecoration('Age', icon: Icons.cake),
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 24),

                // ===== Demographics =====
                const Text(
                  'Demographics',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: _inputDecoration('Gender'),
                        value: _selectedGender,
                        items: const [
                          DropdownMenuItem(
                              value: 'male', child: Text('Male')),
                          DropdownMenuItem(
                              value: 'female', child: Text('Female')),
                          DropdownMenuItem(
                              value: 'other', child: Text('Other')),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedGender = value);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        decoration: _inputDecoration('Country'),
                        value: _selectedCountry,
                        items: const [
                          DropdownMenuItem(
                              value: 'yemen', child: Text('Yemen')),
                          DropdownMenuItem(
                              value: 'ksa', child: Text('Saudi Arabia')),
                          DropdownMenuItem(
                              value: 'uae', child: Text('UAE')),
                          DropdownMenuItem(
                              value: 'other', child: Text('Other')),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedCountry = value);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ===== Date & Time =====
                const Text(
                  'Date & Time',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(Icons.date_range),
                        label: Text(
                          _birthDate == null
                              ? 'Birth Date'
                              : '${_birthDate!.day}/${_birthDate!.month}/${_birthDate!.year}',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickTime,
                        icon: const Icon(Icons.access_time),
                        label: Text(
                          _preferredTime == null
                              ? 'Preferred Time'
                              : _preferredTime!.format(context),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ===== Ratings & Preferences (sliders) =====
                const Text(
                  'Ratings & Preferences',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                    'Satisfaction Rating: ${_satisfaction.toStringAsFixed(1)}'),
                Slider(
                  value: _satisfaction,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _satisfaction.toStringAsFixed(1),
                  onChanged: (value) {
                    setState(() => _satisfaction = value);
                  },
                ),
                const SizedBox(height: 8),

                Text('Progress Level: ${( _progress * 100 ).round()}%'),
                Slider(
                  value: _progress,
                  min: 0,
                  max: 1,
                  onChanged: (value) {
                    setState(() => _progress = value);
                  },
                ),
                const SizedBox(height: 8),

                Text(
                    'Budget Range: \$${_budgetRange.start.round()} - \$${_budgetRange.end.round()}'),
                RangeSlider(
                  values: _budgetRange,
                  min: 0,
                  max: 100,
                  divisions: 10,
                  onChanged: (values) {
                    setState(() => _budgetRange = values);
                  },
                ),

                const SizedBox(height: 24),

                // ===== Preferences (Switch + Checkbox) =====
                const Text(
                  'Preferences',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                SwitchListTile(
                  title: const Text('Subscribe to Newsletter'),
                  subtitle:
                  const Text('Receive updates and promotions'),
                  value: _subscribeNewsletter,
                  onChanged: (value) {
                    setState(() => _subscribeNewsletter = value);
                  },
                ),

                CheckboxListTile(
                  title: const Text('I agree to the Terms and Conditions'),
                  subtitle: const Text('You must agree to proceed'),
                  value: _acceptTerms,
                  onChanged: (value) {
                    setState(() => _acceptTerms = value ?? false);
                  },
                ),

                const SizedBox(height: 16),

                // ===== Buttons =====
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        child: const Text('Submit Form'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Center(
                  child: TextButton(
                    onPressed: _resetForm,
                    child: const Text('Reset Form'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
