import 'package:flutter/material.dart';
 import 'package:shared_preferences/shared_preferences.dart';

 
class PostProvider with ChangeNotifier {
    
  String _name="";
  String _email="";
  String _password="";
  String _numberofcard= "";
  double _yourBalance = 345.34;
  double _yourincome=0.0;
    double _yourexpense=0.0;
 Color _cardColor = const Color.fromARGB(255, 33, 28, 28);
 Color _textColor=Colors.white;
  Color get cardColor => _cardColor;
  Color get textColor =>_textColor;
  String get name => _name; 
  String get email => _email; 
  String get password => _password; 
  String get numberofcard => _numberofcard; 
    double get yourBalance => _yourBalance;
    double get    maxValue => _yourincome;
        double get yourexpense => _yourexpense;
       
    void setpost (String name , String email,String password,
    String numberofcard ,double newincome ){
      
   _name=name;
   _email=email;
   _password= password;   
   _numberofcard = numberofcard ; 
    _yourincome = newincome;
    notifyListeners();
    }
    void updateBalance(double newBalance) {
    _yourBalance = newBalance;
   notifyListeners();
   }
   void updateexpense(double expense) {
        _yourexpense=expense;

     notifyListeners();
 }
   
   // نخزن البيانات كـ Map: اسم الـ Category → {amount, date}
  final Map<String, Map<String, dynamic>> _data = {};
   // إرجاع المبالغ
  double getAmount(String category) {
    return _data[category]?['amount'] ?? 0.0;
  }

  // إرجاع التاريخ
  DateTime? getDate(String category) {
    return _data[category]?['date'];
  }

  void updateAmount(String category, double amount, {DateTime? date}) {
  //final oldAmount = _data[category]?['amount'] ?? 0.0;

  _data[category] = {
   // 'amount': oldAmount + amount, // تجمع الجديد ويا القديم
    'amount':  amount, // ;كلما ادخل سعر يحذف قديم ويحفظ جديد
    'date': date ?? _data[category]?['date'],
  };
  notifyListeners();
}

  // إرجاع كل القيم (للشارت)
  Map<String, double> get allAmounts {
    return _data.map((key, value) => MapEntry(key, value['amount'] as double));
  }

  // إرجاع كل التواريخ (إذا تحتاجها لاحقاً)
  Map<String, DateTime?> get allDates {
    return _data.map((key, value) => MapEntry(key, value['date'] as DateTime?));
   // notifyListeners();
  }
  double get totalExpense {
    return allAmounts.values.fold(0, (a, b) => a + b);
  }
   double get expensefun => totalExpense;
   
 //double get totalBalance => maxValue - totalExpense;
 

  double get totalBalance {
    double balance =  maxValue - totalExpense;
 
    return balance < 0 ? 0 : balance; //  يخليها صفر إذا بالسالب
  }

  void setCardColor(Color color) {
    _cardColor = color;
    _textColor=color;
    notifyListeners();
  }

  // حفظ واسترجاع SharedPreferences
  Future<void> loadCardColor() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? savedColor = prefs.getInt('cardColor');
    if (savedColor != null) {
      _cardColor = Color(savedColor);
      _textColor = Color(savedColor);
      notifyListeners();
    }
  }

  Future<void> saveCardColor() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('cardColor', _cardColor.value);
        await prefs.setInt('textColor', _textColor.value);

  }
}
 