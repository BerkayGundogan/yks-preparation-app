import 'package:flutter/material.dart';

class LocalizedLabels {
  final String languageCode;

  LocalizedLabels(this.languageCode);

  static LocalizedLabels? of(BuildContext context) {
    final Locale locale = Localizations.localeOf(context);
    return LocalizedLabels(locale.languageCode);
  }

  // Navigation
  String get home => languageCode == 'tr' ? 'Anasayfa' : 'Home';
  String get settings => languageCode == 'tr' ? 'Ayarlar' : 'Settings';
  String get profile => languageCode == 'tr' ? 'Profil' : 'Profile';
  String get ai => languageCode == 'tr' ? 'Yapay Zeka' : 'AI';
  String get map => languageCode == 'tr' ? 'Harita' : 'Map';

  // Content
  String get homeContent =>
      languageCode == 'tr' ? 'Bu Anasayfa\'dır' : 'This is the Home page';
  String get settingsContent => languageCode == 'tr'
      ? 'Bu Ayarlar sayfasıdır'
      : 'This is the Settings page';
  String get profileContent => languageCode == 'tr'
      ? 'Bu Profil sayfasıdır'
      : 'This is the Profile page';
  String get aiContent =>
      languageCode == 'tr' ? 'Bu Yapay Zeka sayfasıdır' : 'This is the AI page';
  String get mapContent =>
      languageCode == 'tr' ? 'Bu Harita sayfasıdır' : 'This is the Map page';

  // Menu Items
  String get yapilacaklar => languageCode == 'tr' ? 'Yapılacaklar' : 'To-Do';
  String get hedeflerim => languageCode == 'tr' ? 'Hedeflerim' : 'My Goals';
  String get istatistik => languageCode == 'tr' ? 'İstatistik' : 'Statistics';
  String get denemeler => languageCode == 'tr' ? 'Denemeler' : 'Mock Exams';
  String get notDefteri => languageCode == 'tr' ? 'Not Defteri' : 'Notebook';
  String get oyunlar => languageCode == 'tr' ? 'Oyunlar' : 'Games';
  String get birikenSorular =>
      languageCode == 'tr' ? 'Biriken Sorular' : 'Pending Questions';
  String get appTitle => languageCode == 'tr' ? 'YKS Uygulaması' : 'YKS App';
  String get signOut => languageCode == 'tr' ? 'Çıkış Yap' : 'Sign Out';
  String get saat => languageCode == 'tr' ? 'Kalan Süre' : 'Remaining Time';

  // Authentication
  String get login => languageCode == 'tr' ? 'Giriş Yap' : 'Login';
  String get register => languageCode == 'tr' ? 'Kayıt Ol' : 'Register';
  String get email => languageCode == 'tr' ? 'E-posta' : 'Email';
  String get password => languageCode == 'tr' ? 'Şifre' : 'Password';
  String get emailEmpty => languageCode == 'tr'
      ? 'E-posta alanı boş olamaz'
      : 'Email cannot be empty';
  String get emailInvalid => languageCode == 'tr'
      ? 'Geçerli bir e-posta adresi girin'
      : 'Enter a valid email address';
  String get passwordEmpty => languageCode == 'tr'
      ? 'Şifre alanı boş olamaz'
      : 'Password cannot be empty';
  String get passwordTooShort => languageCode == 'tr'
      ? 'Şifre en az 6 karakter olmalıdır'
      : 'Password must be at least 6 characters';
  String get noAccount => languageCode == 'tr'
      ? 'Hesabınız yok mu? Kayıt olun'
      : 'Don\'t have an account? Register';
  String get hasAccount => languageCode == 'tr'
      ? 'Zaten hesabınız var mı? Giriş yapın'
      : 'Already have an account? Login';

  // Auth Errors
  String get invalidCredentials => languageCode == 'tr'
      ? 'Geçersiz e-posta veya şifre'
      : 'Invalid email or password';
  String get emailAlreadyExists => languageCode == 'tr'
      ? 'Bu e-posta adresi zaten kullanılıyor'
      : 'Email already in use';
  String get weakPassword =>
      languageCode == 'tr' ? 'Şifre çok zayıf' : 'Password is too weak';
  String get genericError =>
      languageCode == 'tr' ? 'Bir hata oluştu' : 'An error occurred';
  String get userNotFound =>
      languageCode == 'tr' ? 'Kullanıcı bulunamadı' : 'User not found';
  String get registrationFailed =>
      languageCode == 'tr' ? 'Kayıt işlemi başarısız' : 'Registration failed';
  String get loginFailed =>
      languageCode == 'tr' ? 'Giriş işlemi başarısız' : 'Login failed';
}
