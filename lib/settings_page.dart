import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) toggleTheme;
  final Function(String?) changeLanguage;
  final String languageCode;
  final bool notificationsEnabled;
  final Function(bool) toggleNotifications;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.toggleTheme,
    required this.changeLanguage,
    required this.languageCode,
    required this.notificationsEnabled,
    required this.toggleNotifications,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = theme.cardColor;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;
    final iconColor = theme.iconTheme.color ?? Colors.black;
    final activeColor = theme.colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(languageCode == 'tr' ? 'Ayarlar' : 'Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            elevation: 2,
            child: ListTile(
              leading: Icon(Icons.dark_mode, color: iconColor),
              title: Text(
                languageCode == 'tr' ? 'Koyu Mod' : 'Dark Mode',
                style: TextStyle(color: textColor),
              ),
              trailing: Switch(
                value: isDarkMode,
                onChanged: toggleTheme,
                activeColor: activeColor,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            elevation: 2,
            /*child: ListTile(
              leading: Icon(Icons.language, color: iconColor),
              title: Text(
                languageCode == 'tr' ? 'Dil Seçimi' : 'Language',
                style: TextStyle(color: textColor),
              ),
              trailing: DropdownButton<String>(
                value: languageCode,
                underline: const SizedBox(),
                onChanged: changeLanguage,
                style: TextStyle(color: activeColor),
                iconEnabledColor: activeColor,
                items: const [
                  DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                ],
              ),
            ),*/
          ),
          const SizedBox(height: 16),
          Material(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            elevation: 2,
            child: ListTile(
              leading: Icon(Icons.notifications, color: iconColor),
              title: Text(
                languageCode == 'tr' ? 'Bildirimler' : 'Notifications',
                style: TextStyle(color: textColor),
              ),
              trailing: Switch(
                value: notificationsEnabled,
                onChanged: toggleNotifications,
                activeColor: activeColor,
              ),
            ),
            
          ),
                         // SizedBox(height: ekranYukseklik-ekranYukseklik/1.4,),
        

        ],
      ),
    
  bottomNavigationBar: Card(
    margin: EdgeInsets.all(10),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Önemli!
        children: [
          Text("Developed by:", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Artiom GUJA"),
                  Text("Berkay GÜNDOĞAN"),
                  Text("Cudi KURT"),
                ],
              ),
              SizedBox(width: 40),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("İbrahim Resul GÖKSEL"),
                  Text("Safa BERBEROĞLU"),
                  Text("Yağız Eren ŞAHİN"),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
  ),
);  
  }
}
