import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/providers/postprovider.dart';
import 'package:my_new_app/page_of_tools/your_profile.dart';
import 'package:my_new_app/other/darkmode.dart';
import 'package:my_new_app/providers/language_provider.dart';
import 'package:my_new_app/other/Locals.dart';

class SettingsContent extends StatelessWidget {
  const SettingsContent({super.key});

  @override
  Widget build(BuildContext context) {
    final locals = Locals.of(context);
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.black
          : Colors.white,

      body: Theme(
        data: Theme.of(context).copyWith(
        
          textTheme: GoogleFonts.latoTextTheme(Theme.of(context).textTheme),
          primaryTextTheme:
              GoogleFonts. latoTextTheme(Theme.of(context).primaryTextTheme),
          listTileTheme: ListTileThemeData(
            titleTextStyle: GoogleFonts.lato(),
            subtitleTextStyle: GoogleFonts.lato(),
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: Column(
              children: [
                SettingsList(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  sections: [
                    
                    SettingsSection(
                      title: Text(
                        locals?.generalTransleted ?? 'General',
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      tiles: [
                        SettingsTile.navigation(
                          leading: const Icon(Icons.person),
                          title: Consumer<PostProvider>(
                            builder: (context, postProvider, child) {
                              String displayName = postProvider.name.isEmpty
                                  ? locals?.profileTransleted ?? "Profile"
                                  : postProvider.name;
                              return Text(
                                displayName,
                                style: GoogleFonts.lato(),
                              );
                            },
                          ),
                          onPressed: (context) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ProfileForm(),
                              ),
                            );
                          },
                        ),
                        SettingsTile.navigation(
                          leading: const Icon(Icons.dark_mode),
                          title: Text(
                            locals?.darkModeTransleted ?? 'Dark Mode',
                            style: GoogleFonts.lato(
                             ),
                          ),
                          trailing: Switch(
                            value: themeProvider.isDarkMode,
                            onChanged: (value) {
                              themeProvider.toggleTheme();
                            },
                            activeColor:
                                const Color.fromARGB(255, 192, 22, 22),
                          ),
                        ),
                      ],
                    ),

                    
                    SettingsSection(
                      title: Text(
                        locals?.accountTransleted ?? 'Account',
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      tiles: [
                        SettingsTile.navigation(
                          leading: const Icon(Icons.language),
                          title: Text(
                            locals?.languageTransleted ?? 'Language',
                            style: GoogleFonts.lato(),
                          ),
                          value: Consumer<LanguageProvider>(
                            builder: (context, langProvider, child) {
                              return Text(
                                langProvider.currentLocale.languageCode == 'en'
                                    ? 'English'
                                    : 'العربية',
                                style: GoogleFonts.lato(),
                              );
                            },
                          ),
                          onPressed: (context) {
                            Provider.of<LanguageProvider>(context,
                                    listen: false)
                                .toggleLanguage();
                          },
                        ),
                        SettingsTile.switchTile(
                          onToggle: (value) {},
                          initialValue: true,
                          leading: const Icon(Icons.notifications),
                          title: Text(
                            locals?.enableNotificationsTransleted ??
                                'Enable Notifications',
                            style: GoogleFonts. lato(),
                          ),
                          activeSwitchColor:
                              const Color.fromARGB(255, 192, 22, 22),
                        ),
                      ],
                    ),

                     
                    SettingsSection(
                      title: Text(
                        locals?.aboutTransleted ?? 'About',
                        style: GoogleFonts.lato(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      tiles: [
                        SettingsTile.navigation(
                          leading: const Icon(Icons.verified_user_outlined),
                          title: Text(
                            locals?.appVersionTransleted ?? 'App Version : 1.0.0',
                            style: GoogleFonts.lato(),
                          ),
                        ),
                        SettingsTile.navigation(
                          leading: const Icon(Icons.support),
                          title: Text(
                            locals?.supportTransleted ?? 'Support',
                            style: GoogleFonts.lato(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
