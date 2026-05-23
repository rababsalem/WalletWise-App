import 'package:flutter/material.dart';
import 'package:my_new_app/other/splash_screen.dart';
import 'package:my_new_app/providers/postprovider.dart';
import 'package:my_new_app/tabs/add.dart';
import 'package:my_new_app/tabs/chart.dart';
import 'package:my_new_app/tabs/settings.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter/services.dart';
import 'package:my_new_app/other/darkmode.dart';
import 'package:my_new_app/other/list .dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:my_new_app/providers/language_provider.dart';
import 'package:my_new_app/other/Locals.dart';
import 'package:google_fonts/google_fonts.dart';   
 
 void main()  async {
  
  WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PostProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
 
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Consumer<LanguageProvider>(
          builder: (context, languageProvider, child) {
            return MaterialApp(
              
              debugShowCheckedModeBanner: false,
              locale: languageProvider.currentLocale,
              supportedLocales: const [
                Locale('en', ''),
                Locale('ar', ''),
              ],
              localizationsDelegates: [
                const LocalsDelegate(),
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              theme: ThemeData.light().copyWith(
                 textTheme: GoogleFonts.latoTextTheme(
                  
                  ThemeData.light().textTheme),
                colorScheme: const ColorScheme.light(
                  
                  primary: Color.fromARGB(255, 30, 11, 11)          
                        ),
                          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Colors.white, // الخلفية في الوضع الفاتح
    selectedItemColor: Color.fromARGB(255, 24, 9, 9), // اللون المختار (الأحمر)
    unselectedItemColor: Colors.grey, // الأيقونات غير المختارة
  ),
              ),
              
              darkTheme: ThemeData.dark( ).copyWith(
                 textTheme: GoogleFonts.latoTextTheme(
                  ThemeData.dark().textTheme,
                ),
                colorScheme: const ColorScheme.dark(
                  primary: Color.fromARGB(255, 221, 59, 59),
                ),
                 bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                           backgroundColor: Colors.black, // أسود للوضع الليلي
                 selectedItemColor: Colors.white, // أيقونة مختارة باللون الأبيض
                             unselectedItemColor: Color.fromARGB(179, 255, 250, 250), // أيقونات غير مختارة بلون أبيض باهت
  ),

              
              ),
              themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
              home: const  SplashScreen(), 
            );
          },
        );
      },
    );
  }
}

class BudgetTracker extends StatefulWidget {
  const BudgetTracker({super.key});

  @override
  State<BudgetTracker> createState() => BudgetTrackerState();
}
 Color getTextColor(Color background) {
  return background.computeLuminance() > 0.5 ? Colors.black : Colors.white;
}


class BudgetTrackerState extends State<BudgetTracker> {
   int _currentIndex = 0;
  Color cardColor = Colors.black38;
  Color textColor = Colors.white;
  bool isDarkMode = false;
  

  void _loadCardColor() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? savedColor = prefs.getInt('cardColor');
    if (savedColor != null) {
      setState(() {
        cardColor = Color(savedColor);
        textColor = Color(savedColor);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCardColor();
  }

  @override
  Widget build(BuildContext context) {
    final locals = Locals.of(context);

final List<Widget> _pages = [
  Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
      ? Colors.black
      : Colors.white,
  
    appBar: AppBar(
      
      title: Row(
        
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
         
          IconButton(
            icon: const Icon(Icons.add, size: 30,),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddPageUI()),
              );
            },
          ),
        ],
      ),
    ),
    body: Padding(
      padding: EdgeInsets.zero,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          const Padding(padding: EdgeInsets.all(16.0)),
          
          
          Consumer<PostProvider>(
            builder: (context, info, child) {
              final locals = Locals.of(context);
                Color cardTextColor = getTextColor(info.cardColor);

              return Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 150),
                decoration: BoxDecoration(
                  color: info.cardColor,
                  borderRadius: const BorderRadius.all(Radius.elliptical(16, 20)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromARGB(255, 68, 66, 66),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                         
                          child: Text(
                            locals?.yourBalanceTransleted ?? "Your Balance",
                            style:  TextStyle(
                              color:   cardTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              
                            ),
                          ),
                        ),
                        IconButton(
                          icon:   Icon(Icons.color_lens, color:   cardTextColor),
                          onPressed: () {
                            final provider = context.read<PostProvider>();
                            Color tempColor = provider.cardColor;

                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text(locals?.selectTransleted ?? "Select"),
                                content: SingleChildScrollView(
                                  child: ColorPicker(
                                    pickerColor: provider.cardColor,
                                    onColorChanged: (color) => tempColor = color,
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    child: Text(locals?.cancelTransleted ?? "Cancel"),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                  ElevatedButton(
                                    child: Text(locals?.addTransleted ?? "Select"),
                                    onPressed: () async {
                                      provider.setCardColor(tempColor);
                                      await provider.saveCardColor();
                                      Navigator.pop(context);
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                     
                    // الرصيد
                    Text(
                      ' \$${info.totalBalance}',
                      style:   TextStyle(
                        color:  cardTextColor,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // الاسم
                    Text(
                          ' ${info.name}',
                      style:   TextStyle(
                        color:   cardTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight. bold,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // رقم البطاقة
                    Text(
                     ' ${info.numberofcard}',
                      style:   TextStyle(
                        color:  cardTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // الدوائر المتداخلة
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          width: 48,
                          height: 24,
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft, // المحاذاة على اليسار
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  decoration: const BoxDecoration(
                                    color: Colors.red, // الكرت الأساسي
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft, // المحاذاة على اليسار
                                child: Transform.translate(
                                  offset: const Offset(10, 0), // <--- القيمة الصحيحة للتداخل على اليسار
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    decoration: const BoxDecoration(
                                      color: Colors.orange, // الكرت المتداخل
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ]
                    )
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 20),
          Consumer<PostProvider>(
            builder: (context, info, child) {
              double currentValue = info.expensefun;
              double maxValue = info.maxValue;
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double progressWidth = 0;
                    if (maxValue != 0 && maxValue != null) {
                      progressWidth = (currentValue / maxValue) * constraints.maxWidth;
                      if (currentValue > maxValue) {
                        currentValue = maxValue;
                      }
                    }

                    return Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 55, 52, 52),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.black, width: 2),
                      ),
                      child: Stack(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                            width: progressWidth,
                            decoration: BoxDecoration(
                              color:  Color.fromARGB(255, 203, 38, 38),
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          Center(
                            child: Text(
                              "${currentValue.toInt()}/${maxValue.toInt()}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
          Text(
            locals?.recenttranscationTransleted ?? 'Recent Transaction',
            style: const TextStyle(color: Color.fromARGB(255, 203, 38, 38), 
            fontSize: 20, fontWeight: FontWeight.bold,fontFamily: 'Lato'),
          ),
          buildTransactionTile(context, locals?.foodTransleted ?? "Food"
          , Icons.restaurant_menu ),
          buildTransactionTile(context, locals?.groceryTransleted ?? "Grocery", Icons.local_grocery_store),
          buildTransactionTile(context, locals?.fuelTransleted ?? "Fuel", Icons.local_gas_station),
          buildTransactionTile(context, locals?.health?? " health", Icons.medical_information),
          buildTransactionTile(context, locals?.entertainmentTransleted ?? "Entertainment", Icons.theaters),
          buildTransactionTile(context, locals?.billsTransleted ?? "Bills", Icons.receipt_long),
          buildTransactionTile(context, locals?.travelTransleted ?? "Travel", Icons.travel_explore),
          buildTransactionTile(context, locals?.transportationTransleted ?? "Transportation", Icons.directions_car),
          buildTransactionTile(context, locals?.otherTransleted ?? "Other", Icons.circle),
          
        ],
      ),
    ),
  ),
  ChartPageWidget(),
  SettingsContent(),
];

    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: BottomNavigationBarThemeData().backgroundColor,
        selectedItemColor: BottomNavigationBarThemeData().selectedItemColor,
        selectedLabelStyle: const TextStyle(
    fontFamily: 'Lato',
    fontWeight: FontWeight.bold,
  ),
        unselectedItemColor: const Color.fromARGB(255, 243, 240, 240),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: locals?.homeTransleted ?? 'Home',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.pie_chart),
            label: locals?.statisticsTransleted ?? 'Statistics',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.settings),
            label: locals?.settingsTransleted ?? 'Settings',
            
          ),
        ],
      ),
    );
  }
}
