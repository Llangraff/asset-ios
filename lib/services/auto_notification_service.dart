import 'dart:async';
import 'dart:ui';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'notification_service.dart';

class AutoNotificationService {
  static const String _taskName = 'auto_notification_task';
  static const String _valorKey = 'auto_notification_valor';

  static final AutoNotificationService _instance = AutoNotificationService._internal();
  factory AutoNotificationService() => _instance;
  AutoNotificationService._internal();

  Timer? _foregroundTimer;
  bool _isRunning = false;
  NotificationService? _notificationService;

  // Callback para tarefas em background
  @pragma('vm:entry-point')
  static Future<void> callbackDispatcher() async {
    Workmanager().executeTask((task, inputData) async {
      try {
        print('WorkManager: Executando tarefa em background: $task');

        // Obter valor salvo
        final prefs = await SharedPreferences.getInstance();
        final valor = prefs.getString(_valorKey) ?? '70,09';
        print('WorkManager: Valor recuperado: $valor');

        // Inicializar notificações (necessário em background)
        final notificationService = NotificationService();
        await notificationService.initializeNotifications();

        // Enviar notificação
        await notificationService.showVendaAprovadaNotification(valor);
        print('WorkManager: Notificação enviada com sucesso: R\$ $valor');

        return Future.value(true);
      } catch (e) {
        print('WorkManager: Erro na tarefa: $e');
        return Future.value(false);
      }
    });
  }

  // Inicializar serviço
  Future<void> initialize() async {
    print('🔧 DIAGNÓSTICO AutoNotificationService: Iniciando inicialização...');
    
    // Verificar se é iOS
    if (Platform.isIOS) {
      print('📱 DIAGNÓSTICO: Plataforma iOS detectada - PULANDO WorkManager');
      print('⚠️ iOS: Notificações automáticas funcionarão apenas com app aberto');
    } else {
      // Só inicializar WorkManager no Android/outras plataformas
      try {
        print('🤖 DIAGNÓSTICO: Plataforma Android - Inicializando WorkManager...');
        await Workmanager().initialize(
          callbackDispatcher,
          isInDebugMode: true,
        );
        print('✅ DIAGNÓSTICO: WorkManager inicializado com sucesso no Android');
      } catch (e, stackTrace) {
        print('❌ DIAGNÓSTICO: ERRO no WorkManager.initialize(): $e');
        print('📋 DIAGNÓSTICO: StackTrace WorkManager: $stackTrace');
        // Não fazer throw para não crashar
        print('⚠️ Continuando sem WorkManager...');
      }
    }

    try {
      print('🔔 DIAGNÓSTICO: Inicializando _notificationService...');
      _notificationService = NotificationService();
      await _notificationService!.initializeNotifications();
      print('✅ DIAGNÓSTICO: _notificationService inicializado com sucesso');
    } catch (e, stackTrace) {
      print('❌ DIAGNÓSTICO: ERRO no _notificationService: $e');
      print('📋 DIAGNÓSTICO: StackTrace _notificationService: $stackTrace');
    }

    print('✅ AutoNotificationService inicializado completamente');
  }

  // Iniciar notificações automáticas
  Future<void> startAutoNotifications(String valor) async {
    if (_isRunning) return;

    // Salvar valor
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_valorKey, valor);

    _isRunning = true;

    // Verificar plataforma antes de usar WorkManager
    if (Platform.isIOS) {
      print('📱 iOS: Iniciando apenas timer foreground (sem background)');
      // No iOS, só usar timer foreground
      _startForegroundTimer();
      print('✅ iOS: Notificações automáticas iniciadas - Apenas Foreground');
    } else {
      print('🤖 Android: Iniciando foreground + background WorkManager');
      
      try {
        // Cancelar tarefa anterior se existir
        await Workmanager().cancelByUniqueName(_taskName);

        // Iniciar timer em foreground (para feedback imediato)
        _startForegroundTimer();

        // Agendar tarefa em background (WorkManager)
        await Workmanager().registerPeriodicTask(
          _taskName,
          _taskName,
          frequency: const Duration(minutes: 1, seconds: 30), // 1:30 minutos
          initialDelay: const Duration(minutes: 1, seconds: 30),
          constraints: Constraints(
            networkType: NetworkType.not_required,
            requiresBatteryNotLow: false,
            requiresCharging: false,
            requiresDeviceIdle: false,
            requiresStorageNotLow: false,
          ),
          existingWorkPolicy: ExistingWorkPolicy.replace,
        );
        
        print('✅ Android: Notificações automáticas iniciadas - Foreground + Background');
      } catch (e) {
        print('⚠️ Erro no WorkManager, continuando só com foreground: $e');
        _startForegroundTimer();
        print('✅ Notificações automáticas iniciadas - Apenas Foreground (fallback)');
      }
    }
  }

  // Timer para foreground (feedback visual)
  void _startForegroundTimer() {
    _foregroundTimer?.cancel();

    _foregroundTimer = Timer.periodic(const Duration(seconds: 90), (timer) async {
      if (!_isRunning) {
        timer.cancel();
        return;
      }

      try {
        // Obter valor atual
        final prefs = await SharedPreferences.getInstance();
        final valor = prefs.getString(_valorKey) ?? '70,09';

        // Enviar notificação (mesmo em foreground para consistência)
        await _notificationService?.showVendaAprovadaNotification(valor);
        print('Foreground: Notificação enviada: R\$ $valor');
      } catch (e) {
        print('Foreground: Erro ao enviar notificação: $e');
      }
    });
  }

  // Parar notificações automáticas
  Future<void> stopAutoNotifications() async {
    if (!_isRunning) return;

    _isRunning = false;

    // Cancelar timer foreground
    _foregroundTimer?.cancel();
    _foregroundTimer = null;

    // Cancelar tarefa background apenas se não for iOS
    if (!Platform.isIOS) {
      try {
        await Workmanager().cancelByUniqueName(_taskName);
        print('🤖 Android: WorkManager cancelado');
      } catch (e) {
        print('⚠️ Erro ao cancelar WorkManager: $e');
      }
    } else {
      print('📱 iOS: Não há WorkManager para cancelar');
    }

    // Limpar valor salvo
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_valorKey);

    print('✅ Notificações automáticas paradas');
  }

  // Verificar se está rodando
  bool get isRunning => _isRunning;

  // Limpar recursos
  void dispose() {
    _foregroundTimer?.cancel();
    _isRunning = false;
  }
}