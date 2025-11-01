// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Choose products`
  String get get_started1 {
    return Intl.message(
      'Choose products',
      name: 'get_started1',
      desc: '',
      args: [],
    );
  }

  /// `We have a variety of products to choose from. Select your product from our E-commerce shop`
  String get get_started2 {
    return Intl.message(
      'We have a variety of products to choose from. Select your product from our E-commerce shop',
      name: 'get_started2',
      desc: '',
      args: [],
    );
  }

  /// `Reliable And Fast Delivery`
  String get get_started3 {
    return Intl.message(
      'Reliable And Fast Delivery',
      name: 'get_started3',
      desc: '',
      args: [],
    );
  }

  /// `We deliver your products in the fastest way possible.`
  String get get_started4 {
    return Intl.message(
      'We deliver your products in the fastest way possible.',
      name: 'get_started4',
      desc: '',
      args: [],
    );
  }

  /// `Safe Payment`
  String get get_started5 {
    return Intl.message(
      'Safe Payment',
      name: 'get_started5',
      desc: '',
      args: [],
    );
  }

  /// `Payment methods trusted by customers worldwide for safe and secure transactions.`
  String get get_started6 {
    return Intl.message(
      'Payment methods trusted by customers worldwide for safe and secure transactions.',
      name: 'get_started6',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get Next {
    return Intl.message(
      'Next',
      name: 'Next',
      desc: '',
      args: [],
    );
  }

  /// `Log In`
  String get Log_in {
    return Intl.message(
      'Log In',
      name: 'Log_in',
      desc: '',
      args: [],
    );
  }

  /// `Forget Password?`
  String get Forget_pass {
    return Intl.message(
      'Forget Password?',
      name: 'Forget_pass',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get login1 {
    return Intl.message(
      'Enter your phone number',
      name: 'login1',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password`
  String get login2 {
    return Intl.message(
      'Enter your password',
      name: 'login2',
      desc: '',
      args: [],
    );
  }

  /// `If you don't have an account, sign up`
  String get login3 {
    return Intl.message(
      'If you don\'t have an account, sign up',
      name: 'login3',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get sign_up {
    return Intl.message(
      'Sign up',
      name: 'sign_up',
      desc: '',
      args: [],
    );
  }

  /// `Write your mobile phone`
  String get forget_Pass {
    return Intl.message(
      'Write your mobile phone',
      name: 'forget_Pass',
      desc: '',
      args: [],
    );
  }

  /// `Send Reset Code`
  String get Send_code {
    return Intl.message(
      'Send Reset Code',
      name: 'Send_code',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_pass {
    return Intl.message(
      'New Password',
      name: 'new_pass',
      desc: '',
      args: [],
    );
  }

  /// `Confirm New Password`
  String get new_pass_confirm {
    return Intl.message(
      'Confirm New Password',
      name: 'new_pass_confirm',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset {
    return Intl.message(
      'Reset Password',
      name: 'reset',
      desc: '',
      args: [],
    );
  }

  /// `Enter your first name`
  String get sign_up1 {
    return Intl.message(
      'Enter your first name',
      name: 'sign_up1',
      desc: '',
      args: [],
    );
  }

  /// `Enter your last name`
  String get sign_up2 {
    return Intl.message(
      'Enter your last name',
      name: 'sign_up2',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get sign_up3 {
    return Intl.message(
      'Enter your phone number',
      name: 'sign_up3',
      desc: '',
      args: [],
    );
  }

  /// `Confirm your password`
  String get sign_up4 {
    return Intl.message(
      'Confirm your password',
      name: 'sign_up4',
      desc: '',
      args: [],
    );
  }

  /// `Choose city`
  String get sign_up5 {
    return Intl.message(
      'Choose city',
      name: 'sign_up5',
      desc: '',
      args: [],
    );
  }

  /// `Damascus`
  String get Damascus {
    return Intl.message(
      'Damascus',
      name: 'Damascus',
      desc: '',
      args: [],
    );
  }

  /// `Aleppo`
  String get Aleppo {
    return Intl.message(
      'Aleppo',
      name: 'Aleppo',
      desc: '',
      args: [],
    );
  }

  /// `Homs`
  String get Homs {
    return Intl.message(
      'Homs',
      name: 'Homs',
      desc: '',
      args: [],
    );
  }

  /// `Hama`
  String get Hama {
    return Intl.message(
      'Hama',
      name: 'Hama',
      desc: '',
      args: [],
    );
  }

  /// `Latakia`
  String get Latakia {
    return Intl.message(
      'Latakia',
      name: 'Latakia',
      desc: '',
      args: [],
    );
  }

  /// `Rif_Damascus`
  String get Rif_Damascus {
    return Intl.message(
      'Rif_Damascus',
      name: 'Rif_Damascus',
      desc: '',
      args: [],
    );
  }

  /// `Tartus`
  String get Tartus {
    return Intl.message(
      'Tartus',
      name: 'Tartus',
      desc: '',
      args: [],
    );
  }

  /// `Quneitra`
  String get Quneitra {
    return Intl.message(
      'Quneitra',
      name: 'Quneitra',
      desc: '',
      args: [],
    );
  }

  /// `Ar-Raqqah`
  String get ARaqqah {
    return Intl.message(
      'Ar-Raqqah',
      name: 'ARaqqah',
      desc: '',
      args: [],
    );
  }

  /// `As-Suwayda`
  String get ASuwayda {
    return Intl.message(
      'As-Suwayda',
      name: 'ASuwayda',
      desc: '',
      args: [],
    );
  }

  /// `Daraa`
  String get Daraa {
    return Intl.message(
      'Daraa',
      name: 'Daraa',
      desc: '',
      args: [],
    );
  }

  /// `Idlib`
  String get Idlib {
    return Intl.message(
      'Idlib',
      name: 'Idlib',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get Error {
    return Intl.message(
      'Error',
      name: 'Error',
      desc: '',
      args: [],
    );
  }

  /// `Ok`
  String get ok {
    return Intl.message(
      'Ok',
      name: 'ok',
      desc: '',
      args: [],
    );
  }

  /// `Please fill all fields`
  String get required {
    return Intl.message(
      'Please fill all fields',
      name: 'required',
      desc: '',
      args: [],
    );
  }

  /// `Mrs. Beast Delivery`
  String get home1 {
    return Intl.message(
      'Mrs. Beast Delivery',
      name: 'home1',
      desc: '',
      args: [],
    );
  }

  /// `The ultimate delivery service for your every need, delivered with elegance.",\n`
  String get home2 {
    return Intl.message(
      'The ultimate delivery service for your every need, delivered with elegance.",\n',
      name: 'home2',
      desc: '',
      args: [],
    );
  }

  /// `Fast. Reliable. Affordable.`
  String get home3 {
    return Intl.message(
      'Fast. Reliable. Affordable.',
      name: 'home3',
      desc: '',
      args: [],
    );
  }

  /// `Features`
  String get Features {
    return Intl.message(
      'Features',
      name: 'Features',
      desc: '',
      args: [],
    );
  }

  /// `Notifications`
  String get Notifications {
    return Intl.message(
      'Notifications',
      name: 'Notifications',
      desc: '',
      args: [],
    );
  }

  /// `Notifications Name`
  String get Notifications_name {
    return Intl.message(
      'Notifications Name',
      name: 'Notifications_name',
      desc: '',
      args: [],
    );
  }

  /// `Body`
  String get Body {
    return Intl.message(
      'Body',
      name: 'Body',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get Profile {
    return Intl.message(
      'Profile',
      name: 'Profile',
      desc: '',
      args: [],
    );
  }

  /// `Order`
  String get Order {
    return Intl.message(
      'Order',
      name: 'Order',
      desc: '',
      args: [],
    );
  }

  /// `Info`
  String get Info {
    return Intl.message(
      'Info',
      name: 'Info',
      desc: '',
      args: [],
    );
  }

  /// `Search`
  String get Search {
    return Intl.message(
      'Search',
      name: 'Search',
      desc: '',
      args: [],
    );
  }

  /// `Search for items...`
  String get Search_for_items {
    return Intl.message(
      'Search for items...',
      name: 'Search_for_items',
      desc: '',
      args: [],
    );
  }

  /// `Logout`
  String get logout {
    return Intl.message(
      'Logout',
      name: 'logout',
      desc: '',
      args: [],
    );
  }

  /// `Mobile`
  String get Mobile {
    return Intl.message(
      'Mobile',
      name: 'Mobile',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get Email {
    return Intl.message(
      'Email',
      name: 'Email',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get Address {
    return Intl.message(
      'Address',
      name: 'Address',
      desc: '',
      args: [],
    );
  }

  /// `Location`
  String get Location {
    return Intl.message(
      'Location',
      name: 'Location',
      desc: '',
      args: [],
    );
  }

  /// `Advanced Search`
  String get info1 {
    return Intl.message(
      'Advanced Search',
      name: 'info1',
      desc: '',
      args: [],
    );
  }

  /// `Find exactly what you need with our powerful and intuitive search feature.`
  String get info2 {
    return Intl.message(
      'Find exactly what you need with our powerful and intuitive search feature.',
      name: 'info2',
      desc: '',
      args: [],
    );
  }

  /// `Favorites`
  String get info3 {
    return Intl.message(
      'Favorites',
      name: 'info3',
      desc: '',
      args: [],
    );
  }

  /// `Save your favorite items and access them instantly anytime.`
  String get info4 {
    return Intl.message(
      'Save your favorite items and access them instantly anytime.',
      name: 'info4',
      desc: '',
      args: [],
    );
  }

  /// `Multi-Language Support`
  String get info5 {
    return Intl.message(
      'Multi-Language Support',
      name: 'info5',
      desc: '',
      args: [],
    );
  }

  /// `Switch between languages easily to get the best experience.`
  String get info6 {
    return Intl.message(
      'Switch between languages easily to get the best experience.',
      name: 'info6',
      desc: '',
      args: [],
    );
  }

  /// `Easy Order`
  String get info7 {
    return Intl.message(
      'Easy Order',
      name: 'info7',
      desc: '',
      args: [],
    );
  }

  /// `Place orders effortlessly with our user-friendly interface.`
  String get info8 {
    return Intl.message(
      'Place orders effortlessly with our user-friendly interface.',
      name: 'info8',
      desc: '',
      args: [],
    );
  }

  /// `Editing Ability`
  String get info9 {
    return Intl.message(
      'Editing Ability',
      name: 'info9',
      desc: '',
      args: [],
    );
  }

  /// `Edit your orders to make the ordering process more dynamic.`
  String get info10 {
    return Intl.message(
      'Edit your orders to make the ordering process more dynamic.',
      name: 'info10',
      desc: '',
      args: [],
    );
  }

  /// `Push Notifications`
  String get info11 {
    return Intl.message(
      'Push Notifications',
      name: 'info11',
      desc: '',
      args: [],
    );
  }

  /// `Receive instant updates on your order status, promotions, and more.`
  String get info12 {
    return Intl.message(
      'Receive instant updates on your order status, promotions, and more.',
      name: 'info12',
      desc: '',
      args: [],
    );
  }

  /// `Multiple Payment Options`
  String get info13 {
    return Intl.message(
      'Multiple Payment Options',
      name: 'info13',
      desc: '',
      args: [],
    );
  }

  /// `Choose your preferred payment method, including credit cards and digital wallets.`
  String get info14 {
    return Intl.message(
      'Choose your preferred payment method, including credit cards and digital wallets.',
      name: 'info14',
      desc: '',
      args: [],
    );
  }

  /// `Favorite`
  String get Favorite {
    return Intl.message(
      'Favorite',
      name: 'Favorite',
      desc: '',
      args: [],
    );
  }

  /// `My Order`
  String get my_order {
    return Intl.message(
      'My Order',
      name: 'my_order',
      desc: '',
      args: [],
    );
  }

  /// `Create Order`
  String get create_order {
    return Intl.message(
      'Create Order',
      name: 'create_order',
      desc: '',
      args: [],
    );
  }

  /// `Show My Order`
  String get ShowOrder {
    return Intl.message(
      'Show My Order',
      name: 'ShowOrder',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get Cancel {
    return Intl.message(
      'Cancel',
      name: 'Cancel',
      desc: '',
      args: [],
    );
  }

  /// `Save`
  String get Save {
    return Intl.message(
      'Save',
      name: 'Save',
      desc: '',
      args: [],
    );
  }

  /// `Edit Quantity`
  String get Edit_Quantity {
    return Intl.message(
      'Edit Quantity',
      name: 'Edit_Quantity',
      desc: '',
      args: [],
    );
  }

  /// `Enter Quantity`
  String get Enter_Quantity {
    return Intl.message(
      'Enter Quantity',
      name: 'Enter_Quantity',
      desc: '',
      args: [],
    );
  }

  /// `Main Categories`
  String get Main_Cat {
    return Intl.message(
      'Main Categories',
      name: 'Main_Cat',
      desc: '',
      args: [],
    );
  }

  /// `Brands`
  String get Brands {
    return Intl.message(
      'Brands',
      name: 'Brands',
      desc: '',
      args: [],
    );
  }

  /// `View Products`
  String get View_Pro {
    return Intl.message(
      'View Products',
      name: 'View_Pro',
      desc: '',
      args: [],
    );
  }

  /// `Categories`
  String get Categories {
    return Intl.message(
      'Categories',
      name: 'Categories',
      desc: '',
      args: [],
    );
  }

  /// `Items :`
  String get Items {
    return Intl.message(
      'Items :',
      name: 'Items',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get Details {
    return Intl.message(
      'Details',
      name: 'Details',
      desc: '',
      args: [],
    );
  }

  /// `Amount`
  String get Amount {
    return Intl.message(
      'Amount',
      name: 'Amount',
      desc: '',
      args: [],
    );
  }

  /// `Price`
  String get Price {
    return Intl.message(
      'Price',
      name: 'Price',
      desc: '',
      args: [],
    );
  }

  /// `Description`
  String get Description {
    return Intl.message(
      'Description',
      name: 'Description',
      desc: '',
      args: [],
    );
  }

  /// `Add to chart`
  String get Add {
    return Intl.message(
      'Add to chart',
      name: 'Add',
      desc: '',
      args: [],
    );
  }

  /// `View Cart`
  String get View {
    return Intl.message(
      'View Cart',
      name: 'View',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get Name {
    return Intl.message(
      'Name',
      name: 'Name',
      desc: '',
      args: [],
    );
  }

  /// `No data found.`
  String get NoData {
    return Intl.message(
      'No data found.',
      name: 'NoData',
      desc: '',
      args: [],
    );
  }

  /// `Your Code is`
  String get yourCode {
    return Intl.message(
      'Your Code is',
      name: 'yourCode',
      desc: '',
      args: [],
    );
  }

  /// `Confirm`
  String get Confirm {
    return Intl.message(
      'Confirm',
      name: 'Confirm',
      desc: '',
      args: [],
    );
  }

  /// `longitude`
  String get longitude {
    return Intl.message(
      'longitude',
      name: 'longitude',
      desc: '',
      args: [],
    );
  }

  /// `latitude`
  String get latitude {
    return Intl.message(
      'latitude',
      name: 'latitude',
      desc: '',
      args: [],
    );
  }

  /// `enter your email`
  String get emailEnter {
    return Intl.message(
      'enter your email',
      name: 'emailEnter',
      desc: '',
      args: [],
    );
  }

  /// `Created At:`
  String get CreatedAt {
    return Intl.message(
      'Created At:',
      name: 'CreatedAt',
      desc: '',
      args: [],
    );
  }

  /// `ID`
  String get ID {
    return Intl.message(
      'ID',
      name: 'ID',
      desc: '',
      args: [],
    );
  }

  /// `Quantity`
  String get Quantity {
    return Intl.message(
      'Quantity',
      name: 'Quantity',
      desc: '',
      args: [],
    );
  }

  /// `Enter Product ID`
  String get Enter_Product_ID {
    return Intl.message(
      'Enter Product ID',
      name: 'Enter_Product_ID',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
