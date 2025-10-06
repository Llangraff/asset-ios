import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:io';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initializeNotifications() async {
    // Configurações Android
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    // Configurações iOS
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);

    // Solicitar permissões para Android 13+
    if (Platform.isAndroid) {
      await _requestPermissions();
    }

    // Criar canal de notificação para Android
    await _createNotificationChannel();
  }

  Future<void> _requestPermissions() async {
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  Future<void> _createNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'sales_notifications', // ID
      'Notificações de Vendas', // Nome
      description: 'Canal para notificações de vendas e PIX',
      importance: Importance.max,
      showBadge: true,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> showPixNotification(String valor) async {
    final AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'sales_notifications',
      'Notificações de Vendas',
      channelDescription: 'Canal para notificações de vendas e PIX',
      importance: Importance.max,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      showWhen: true,
      visibility: NotificationVisibility.public,
      category: AndroidNotificationCategory.message,
      enableLights: true,
      enableVibration: true,
      playSound: true,
      ticker: 'PIX Gerado - Você recebeu: R\$ $valor',
      autoCancel: true,
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'PIX Gerado',
      'Você recebeu: R\$ $valor',
      notificationDetails,
    );
  }

  Future<void> showVendaAprovadaNotification(String valor) async {
    final AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'sales_notifications',
      'Notificações de Vendas',
      channelDescription: 'Canal para notificações de vendas e PIX',
      importance: Importance.max,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      showWhen: true,
      visibility: NotificationVisibility.public,
      category: AndroidNotificationCategory.message,
      enableLights: true,
      enableVibration: true,
      playSound: true,
      ticker: 'Venda Aprovada - Você recebeu: R\$ $valor',
      autoCancel: true,
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'Venda Aprovada',
      'Você recebeu: R\$ $valor',
      notificationDetails,
    );
  }

  Future<void> showVendaCartaoNotification(String valor) async {
    final AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
      'sales_notifications',
      'Notificações de Vendas',
      channelDescription: 'Canal para notificações de vendas e PIX',
      importance: Importance.max,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
      largeIcon: const DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      showWhen: true,
      visibility: NotificationVisibility.public,
      category: AndroidNotificationCategory.message,
      enableLights: true,
      enableVibration: true,
      playSound: true,
      ticker: 'Venda no Cartão - Você recebeu: R\$ $valor',
      autoCancel: true,
    );

    const DarwinNotificationDetails iosNotificationDetails =
        DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: iosNotificationDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      'Venda no Cartão',
      'Você recebeu: R\$ $valor',
      notificationDetails,
    );
  }
}