 import 'package:flutter/material.dart';

class Locals {
  final Locale locale;

  Locals(this.locale);

  static Locals? of(BuildContext context) {
    return Localizations.of(context, Locals);
  }

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      'health': 'Health',
      'Top3SpendingCategories': ' Top 3 Spending Categories :',
      'profileForm':'ProfileForm',
      'Total Balance': 'Total Balance',
      'name': 'Name ',
      'email': 'Email',
      'password': 'Password',
      'numberofcard': 'Numberofcard',
      'yourBalance': 'Your Balance :',
      'Food ': 'Food',
      'Grocery': 'Grocery',
      'Fuel': 'Fuel',
      'Services': 'Services',
      'entertainment': 'Entertainment',
      'Bills': 'Bills',
      'Travel': 'Travel',
      'Transportation': 'Transportation',
      'Other': 'Other',
      'Save': 'Save',
      'details': 'Details',
      'enterAmount': 'Enter Amount',
      'nodateselected': 'No date selected',
      'Income vs Expense ': 'Income vs Expense',
      'Income': 'Income',
      'Expense': 'Expense',
      'category Breakdown': 'Category Breakdown',
      'noData': 'No Data',
      'Sumbit': 'Submit',
      'noitems yet,add something!': 'No items yet , add something!',
      'amount': 'Amount',
      'category': 'Category',
      'description': 'Description',
      'data': 'Data',
      'general': 'General',
      'add': 'Add',
      'darkmode': 'Dark mode',
      'account': 'Account',
      'language': 'Language',
      'enableNotifications': 'Enable Notifications',
      'logout': 'Logout',
      'about': 'About',
      'appVersion:1.0.0': 'App Version: 1.0.0',
      'support': 'Support',
      'ratethisApp': 'Rate this App',
      'Home': 'Home',
      'Statistics': 'Statistics',
      'Settings': 'Settings',
      'Select': 'Select',
      'Cancel': 'cancel',
      'recent transcation': 'Recent Transcation:', 
          'profile': 'Profile',
          'enteryourname ': 'enter your name',
          'enteryourvaildemail ': ' Enter Your Vaild Email',
          'enterYourPassword  ': ' enter Your Password',
          ' yourincome  ': ' your income',
          'novalue': ' no value',
            ' updateprofilesuccess': ' Update Profile Success',
            'profileform ': 'profileform',
            'type':'type',
    },
    'ar': {
      'health': 'الصحة',
      'Top3SpendingCategories': ': أفضل 3 فئات إنفاق',
      'profileForm':'نموذج الملف الشخصي',
       'Total Balance': 'الرصيد الاجمالي',
      'name': 'الاسم',
      'email': 'البريد الالكتروني',
      'password': 'كلمة السر',
      'numberofcard': 'رقم البطاقة',
      'yourBalance': 'رصيدك :',
      'Food ': ' الطعام',
      'Grocery': ' البقالة',
      'Fuel': ' الوقود',
      'Services': ' لخدمات',
      'entertainment': ' التسلية',
      'Bills': ' الفواتير',
      'Travel': ' السفر',
      'Transportation': ' المواصلات',
      'Other': ' اخرى',
      'No date': 'لا  يوجد تاريخ',
      'Save': 'حفظ',
      'details': 'تفاصيل',
      'enterAmount': 'ادخل المبلغ',
      'nodateselected': 'لم يتم اختيار تاريخ',
      'incomevsExpense ': 'الدخل مقابل النفقات',
      'Income': 'الدخل',
      'Expense': 'النفقات',
      'categoryBreakdown': 'تصنيف الفئات',
      'noData': 'لا توجد بيانات',
      'sumbit': 'تسليم',
      'noitemsyet,addsomething!': 'لا توجد عناصر بعد، أضف شيئًا!',
      'amount': 'المبلغ',
      'category': 'النوع',
      'description': 'الوصف',
      'data': 'البيانات',
      'general': 'عام',
      'add': 'اضف',
      'darkmode': 'الوضع المظلم',
      'account': 'حساب',
      'language': 'اللغة',
      'english': 'English',
      'enableNotifications': 'تفعيل الاشعارات',
      'logout': 'تسجيل الخروج',
      'about': 'حول',
      'appVersion:1.0.0': 'نسخة التطبيق: 1.0.0',
      'support': 'دعم',
      'ratethisApp': 'قيم التطبيق',
      'Home': 'الصفحة الرئيسية',
      'Statistics': 'إحصائيات',
      'Settings': 'إعدادات',
      'Select': 'تحديد',
      'Cancel': 'الغاء',
      'recent transcation': 'المعاملات الأخيرة :', 
         'profile': 'الملف الشخصي',
          'enteryourname ': 'ادخل اسمك',
          'enteryourvaildemail ': 'ادخل بريدك الالكتروني',
           "enterYourPassword  ": "ادخل كلمة السر",
           ' yourincome  ': 'دخل',
           'novalue': 'لا يوجد قيمة',
            ' updateprofilesuccess': 'تم تحديث الملف الشخصي بنجاح',
            'profileform ': '  الملف الشخصي',
             'type':'النوع',
    },
  };
  String get  health {
    return _localizedValues[locale.languageCode]?['health'] ?? 'health';
  }
  String get  Top3SpendingCategories {
    return _localizedValues[locale.languageCode]?['Top3SpendingCategories'] ?? ' Top 3 Spending Categories';}  
   String get  typeTransleted {
    return _localizedValues[locale.languageCode]?['type'] ?? 'type';
  }
   String get  updateprofilesuccessTransleted {
    return _localizedValues[locale.languageCode]?[' updateprofilesuccess'] ?? ' Update Profile Success';
  }
  String get  novalueTransleted {
    return _localizedValues[locale.languageCode]?['novalue'] ?? ' no value';
  }
   String get  yourincomeTransleted {
    return _localizedValues[locale.languageCode]?[' yourincome  '] ?? ' your income';
  }
   String get  enterYourPasswordTransleted {
    return _localizedValues[locale.languageCode]?['enterYourPassword  '] ?? ' enter Your Password';
  }
  String get enteryourvaildemailTransleted {
    return _localizedValues[locale.languageCode]?['enteryourvaildemail '] ?? ' Enter Your Vaild Email';
  }
   String get enteryournameTransleted {
    return _localizedValues[locale.languageCode]?['enteryourname '] ?? ' enter your name';
  }
   String get profileformTransleted {
    return _localizedValues[locale.languageCode]?['profileform '] ?? 'profileform';
  }
  String get profileTransleted {
    return _localizedValues[locale.languageCode]?['profile'] ?? 'profile';
  }
 String get recenttranscationTransleted {
    return _localizedValues[locale.languageCode]?['recent transcation'] ?? 'recent transcation';
  }
  String get totalBalanceTransleted {
    return _localizedValues[locale.languageCode]?['Total Balance'] ?? 'Total Balance';
  }

  String get nameTransleted {
    return _localizedValues[locale.languageCode]?['name'] ?? 'name';
  }

  String get emailTransleted {
    return _localizedValues[locale.languageCode]?['email'] ?? 'email';
  }

  String get passwordTransleted {
    return _localizedValues[locale.languageCode]?['password'] ?? 'password';
  }

  String get numberofcardTransleted {
    return _localizedValues[locale.languageCode]?['numberofcard'] ?? 'numberofcard';
  }

  String get yourBalanceTransleted {
    return _localizedValues[locale.languageCode]?['yourBalance'] ?? 'yourBalance';
  }

  String get foodTransleted {
    return _localizedValues[locale.languageCode]?['Food '] ?? 'Food';
  }

  String get groceryTransleted {
    return _localizedValues[locale.languageCode]?['Grocery'] ?? 'Grocery';
  }

  String get fuelTransleted {
    return _localizedValues[locale.languageCode]?['Fuel'] ?? 'Fuel';
  }

  String get servicesTransleted {
    return _localizedValues[locale.languageCode]?['Services'] ?? 'Services';
  }

  String get entertainmentTransleted {
    return _localizedValues[locale.languageCode]?['entertainment'] ?? 'entertainment';
  }

  String get billsTransleted {
    return _localizedValues[locale.languageCode]?['Bills'] ?? 'Bills';
  }

  String get travelTransleted {
    return _localizedValues[locale.languageCode]?['Travel'] ?? 'Travel';
  }

  String get transportationTransleted {
    return _localizedValues[locale.languageCode]?['Transportation'] ?? 'Transportation';
  }

  String get otherTransleted {
    return _localizedValues[locale.languageCode]?['Other'] ?? 'Other';
  }

  String get noDateTransleted {
    return _localizedValues[locale.languageCode]?['nodate'] ?? 'No date';
  }

  String get saveTransleted {
    return _localizedValues[locale.languageCode]?['Save'] ?? 'Save';
  }

  String get detailsTransleted {
    return _localizedValues[locale.languageCode]?['details'] ?? 'details';
  }

  String get enterAmountTransleted {
    return _localizedValues[locale.languageCode]?['enterAmount'] ?? 'enter Amount';
  }

  String get noDateSelectedTransleted {
    return _localizedValues[locale.languageCode]?['nodateselected'] ?? 'No date selected';
  }

  String get incomeVsExpenseTransleted {
    return _localizedValues[locale.languageCode]?['incomevsExpense '] ?? 'Income vs Expense';
  }

  String get incomeTransleted {
    return _localizedValues[locale.languageCode]?['Income'] ?? 'Income';
  }

  String get expenseTransleted {
    return _localizedValues[locale.languageCode]?['Expense'] ?? 'Expense';
  }

  String get categoryBreakdownTransleted {
    return _localizedValues[locale.languageCode]?['categoryBreakdown'] ?? 'Category Breakdown';
  }

  String get noDataTransleted {
    return _localizedValues[locale.languageCode]?['noData'] ?? 'No Data';
  }

  String get submitTransleted {
    return _localizedValues[locale.languageCode]?['sumbit'] ?? 'Submit';
  }

  String get noItemsYetTransleted {
    return _localizedValues[locale.languageCode]?['noitemsyet,addsomething!'] ?? 'Noitemsyet,add something!';
  }

  String get amountTransleted {
    return _localizedValues[locale.languageCode]?['amount'] ?? 'Amount';
  }

  String get categoryTransleted {
    return _localizedValues[locale.languageCode]?['category'] ?? 'Category';
  }

  String get descriptionTransleted {
    return _localizedValues[locale.languageCode]?['description'] ?? 'Description';
  }

  String get dataTransleted {
    return _localizedValues[locale.languageCode]?['data'] ?? 'Data';
  }

  String get generalTransleted {
    return _localizedValues[locale.languageCode]?['general'] ?? 'General';
  }

  String get addTransleted {
    return _localizedValues[locale.languageCode]?['add'] ?? 'Add';
  }

  String get darkModeTransleted {
    return _localizedValues[locale.languageCode]?['darkmode'] ?? 'Dark mode';
  }

  String get accountTransleted {
    return _localizedValues[locale.languageCode]?['account'] ?? 'Account';
  }

  String get languageTransleted {
    return _localizedValues[locale.languageCode]?['language'] ?? 'Language';
  }

  String get enableNotificationsTransleted {
    return _localizedValues[locale.languageCode]?['enableNotifications'] ?? 'Enable Notifications';
  }

  String get logoutTransleted {
    return _localizedValues[locale.languageCode]?['logout'] ?? 'Logout';
  }

  String get aboutTransleted {
    return _localizedValues[locale.languageCode]?['about'] ?? 'About';
  }

  String get appVersionTransleted {
    return _localizedValues[locale.languageCode]?['appVersion:1.0.0'] ?? 'App Version: 1.0.0';
  }

  String get supportTransleted {
    return _localizedValues[locale.languageCode]?['support'] ?? 'Support';
  }

  String get rateThisAppTransleted {
    return _localizedValues[locale.languageCode]?['ratethisApp'] ?? 'Rate this App';
  }

  String get homeTransleted {
    return _localizedValues[locale.languageCode]?['Home'] ?? 'Home';
  }

  String get statisticsTransleted {
    return _localizedValues[locale.languageCode]?['Statistics'] ?? 'Statistics';
  }

  String get settingsTransleted {
    return _localizedValues[locale.languageCode]?['Settings'] ?? 'Settings';
  }

  String get selectTransleted {
    return _localizedValues[locale.languageCode]?['Select'] ?? 'Select';
  }

  String get cancelTransleted {
    return _localizedValues[locale.languageCode]?['Cancel'] ?? 'Cancel';
  }
  
 
}

class LocalsDelegate extends LocalizationsDelegate<Locals> {
  const LocalsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ar'].contains(locale.languageCode);

  @override
  Future<Locals> load(Locale locale) async {
    return Locals(locale);
  }

  @override
  bool shouldReload(LocalsDelegate old) => false;
}
