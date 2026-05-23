 import 'package:flutter/material.dart';
import 'package:my_new_app/main.dart';
import 'package:provider/provider.dart';
import 'package:my_new_app/providers/postprovider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_new_app/other/Locals.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileForm(),
    );
  }
}

class ProfileForm extends StatefulWidget {
  const ProfileForm({super.key});

  @override
  State<ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<ProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _yourincomeController = TextEditingController();
  final _numberOfCardController = TextEditingController();
  String _selectedIncomeType = "Salary"; // القيمة الافتراضية
  String _storevalue = "";

  final List<String> incomeTypes = [
    "Salary",
    "Selling",
    "Freelancing",
    "Other",
  ];

  @override
  void initState() {
    super.initState();
    _loadvalue();
    _loadAllValues();
  }

  Future<void> _loadvalue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String cardtype = prefs.getString("cardtype") ?? "no value stored";
    _storevalue = cardtype;
  }

  Future<void> _savedvalue(String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("cardtype", value);
  }

  Future<void> _loadAllValues() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nameController.text = prefs.getString("name") ?? "";
      _emailController.text = prefs.getString("email") ?? "";
      _passwordController.text = prefs.getString("password") ?? "";
      _yourincomeController.text = prefs.getString("income") ?? "";
      _numberOfCardController.text = prefs.getString("numberOfCard") ?? "";
      _selectedIncomeType = prefs.getString("incomeType") ?? "Salary";
    });
  }

  Future<void> _saveAllValues() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", _nameController.text);
    await prefs.setString("email", _emailController.text);
    await prefs.setString("password", _passwordController.text);
    await prefs.setString("income", _yourincomeController.text);
    await prefs.setString("numberOfCard", _numberOfCardController.text);
    await prefs.setString("incomeType", _selectedIncomeType);
  }

  @override
  Widget build(BuildContext context) {
    final locals = Locals.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.black
          : Colors.white,
      appBar: AppBar(
        title: Text(locals?.profileformTransleted ?? "Profile Form"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  validator: (value) =>
                      value!.isEmpty ? "Enter your name" : null,
                  decoration: const InputDecoration(
                    labelText: "Name",
                    icon: Icon(Icons.person),
                  ),
                ),
                TextFormField(
                  controller: _emailController,
                  validator: (value) => value!.contains("@gmail.com")
                      ? null
                      : "Enter a valid email",
                  decoration: const InputDecoration(
                    labelText: "Email",
                    icon: Icon(Icons.email),
                  ),
                ),
                TextFormField(
                  controller: _passwordController,
                  validator: (value) =>
                      value!.isEmpty ? "Enter your password" : null,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    icon: Icon(Icons.lock),
                  ),
                  obscureText: true,
                ),

                //  Dropdown لاختيار نوع الدخل
                DropdownButtonFormField<String>(
                  value: _selectedIncomeType,
                  items: incomeTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  decoration: const InputDecoration(
                    labelText: "Income Type",
                     
                    icon: Icon(Icons.category),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _selectedIncomeType = value!;
                    });
                  },
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _yourincomeController,
                  decoration: const InputDecoration(
                    labelText: "Your Income",
                    icon: Icon(Icons.money),
                  ),
                  keyboardType: TextInputType.number,
                ),
                TextFormField(
                  controller: _numberOfCardController,
                  decoration: const InputDecoration(
                    labelText: "Number Of Card",
                    icon: Icon(Icons.add_card),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (val) {
                    _savedvalue(val.isEmpty ? "no value" : val);
                  },
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final income =
                          double.tryParse(_yourincomeController.text) ?? 0.0;

                      context.read<PostProvider>().setpost(
                            _nameController.text,
                            _emailController.text,
                            _passwordController.text,
                            _numberOfCardController.text,
                            income,
                          );

                      await _saveAllValues();

                      ScaffoldMessenger.of(context).clearMaterialBanners();
                      ScaffoldMessenger.of(context).showMaterialBanner(
                        const MaterialBanner(
                          content: Text("Profile updated successfully"),
                          backgroundColor: Colors.green,
                          actions: [SizedBox()],
                        ),
                      );
                      Future.delayed(const Duration(seconds: 1), () {
                        ScaffoldMessenger.of(context).clearMaterialBanners();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const BudgetTracker()),
                        );
                      });
                    }
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
