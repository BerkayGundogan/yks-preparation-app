import 'package:flutter/material.dart';
import 'package:flutter_application_2/birikenSorular/ekranlar/DerslerEkran.dart';
import 'package:flutter_application_2/cudi/ekranlar/kalan_sure.dart';
import 'package:flutter_application_2/oyunlar/menu.dart';
import 'package:flutter_application_2/yapilacaklar/yapilacaklar_listesi.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'localized_labels.dart';
import 'auth/bloc/auth_bloc.dart';
import 'auth/bloc/auth_event.dart';
import 'package:flutter_application_2/cudi/ekranlar/giris_ekrani.dart';
import 'package:flutter_application_2/dersler/erenmain.dart';
import 'loading_page.dart';

class HomePage extends StatelessWidget {
  final String languageCode;

  HomePage({required this.languageCode});

  @override
  Widget build(BuildContext context) {
    final localizedLabels = LocalizedLabels(languageCode);
    final theme = Theme.of(context);
    final iconColor = theme.colorScheme.primary;
    final textColor = theme.textTheme.bodyMedium?.color ?? Colors.black;
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': localizedLabels.yapilacaklar,
        'icon': Icons.checklist,
        'sayfa': YapilacaklarListesi()
      },
      {'title': localizedLabels.denemeler, 
      'icon': Icons.assignment,
      'sayfa': ErenAnaSayfa(), },
      {
        'title': localizedLabels.notDefteri,
        'icon': Icons.sticky_note_2,
        'sayfa': girisEkrani()
      },
      {'title': localizedLabels.oyunlar,
        'icon': Icons.sports_esports,
        'sayfa':Oyunlaranasayfa()},
      {
        'title': localizedLabels.birikenSorular,
        'icon': Icons.ad_units_sharp,
        'sayfa': derslerEkrani()
      },
      {'title': localizedLabels.saat,
        'icon': Icons.watch_later,
        'sayfa': kalanSure()
      }
    ];

    final double ekranYukseklik = MediaQuery.of(context).size.height;
    final double maxKartYukseklik = (ekranYukseklik - kToolbarHeight - 40) / menuItems.length;
    final double kartYukseklik = maxKartYukseklik.clamp(60, 90);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizedLabels.appTitle),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              // cikis icin
              context.read<AuthBloc>().add(AuthSignOutRequested());
              //giris ekrana yonlendir
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/auth', (route) => false);
            },
            tooltip: localizedLabels.signOut,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: menuItems.length,
          separatorBuilder: (context, index) => SizedBox(height: 15),
          itemBuilder: (context, index) {
            final item = menuItems[index];
            return SizedBox(
              height: kartYukseklik,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    if (item.containsKey('sayfa')) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LoadingPage(nextPage: item['sayfa']),
                          )
                      );
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    child: Row(
                      children: [
                        Icon(item['icon'], size: 32, color: iconColor),
                        SizedBox(width: 20),
                        Expanded(
                          child: Text(
                            item['title'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ),
                        if (item.containsKey('sayfa'))
                          Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
