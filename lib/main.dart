import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'services/notification_service.dart';
import 'services/auto_notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar serviços de forma segura
  try {
    await NotificationService().initializeNotifications();
    print('✅ NotificationService inicializado');
  } catch (e) {
    print('⚠️ Erro no NotificationService: $e');
    // Continua sem crashar
  }

  try {
    await AutoNotificationService().initialize();
    print('✅ AutoNotificationService inicializado');
  } catch (e) {
    print('⚠️ Erro no AutoNotificationService: $e');
    // Continua sem crashar - app funciona mesmo sem notificações automáticas
  }

  runApp(const FakeNotificationsApp());
}

class FakeNotificationsApp extends StatelessWidget {
  const FakeNotificationsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Asset Pay',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _valorController = TextEditingController();
  final NotificationService _notificationService = NotificationService();
  final AutoNotificationService _autoNotificationService = AutoNotificationService();
  bool _isLoading = false;
  bool _isAutoRunning = false;

  @override
  void initState() {
    super.initState();
    // Valor padrão já formatado
    _valorController.text = 'R\$ 70,09';
    // Verificar se o timer automático está rodando
    _checkAutoStatus();
  }

  Future<void> _checkAutoStatus() async {
    setState(() {
      _isAutoRunning = _autoNotificationService.isRunning;
    });
  }

  // Formatador monetário customizado
  String _formatCurrency(String value) {
    // Remove tudo exceto números
    String numbersOnly = value.replaceAll(RegExp(r'[^\d]'), '');
    
    if (numbersOnly.isEmpty) return 'R\$ 0,00';
    
    // Converte para centavos
    double cents = double.parse(numbersOnly);
    
    // Divide por 100 para obter reais
    double reais = cents / 100;
    
    // Formata como moeda brasileira
    return 'R\$ ${reais.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  String _getCleanValue() {
    String value = _valorController.text;
    // Remove R$ e espaços, mantém apenas números e vírgula
    value = value.replaceAll('R\$ ', '').replaceAll(' ', '');
    return value;
  }

  Future<void> _sendNotification(String type) async {
    if (_valorController.text.isEmpty || _valorController.text == 'R\$ 0,00') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite um valor!')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      String valor = _getCleanValue();
      
      switch (type) {
        case 'pix':
          await _notificationService.showPixNotification(valor);
          break;
        case 'venda_aprovada':
          await _notificationService.showVendaAprovadaNotification(valor);
          break;
        case 'venda_cartao':
          await _notificationService.showVendaCartaoNotification(valor);
          break;
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notificação enviada!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao enviar notificação: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _startAutoNotifications() async {
    print('Botão "Iniciar Automático" pressionado');

    if (_valorController.text.isEmpty || _valorController.text == 'R\$ 0,00') {
      print('Valor inválido: ${_valorController.text}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite um valor primeiro!')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      String valor = _getCleanValue();
      print('Iniciando notificações automáticas com valor: $valor');

      await _autoNotificationService.startAutoNotifications(valor);

      setState(() {
        _isAutoRunning = true;
      });

      print('Notificações automáticas iniciadas com sucesso');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notificações automáticas iniciadas! Aguardar 1:30 min'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      print('Erro ao iniciar notificações automáticas: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao iniciar notificações automáticas: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _stopAutoNotifications() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await _autoNotificationService.stopAutoNotifications();

      setState(() {
        _isAutoRunning = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Notificações automáticas paradas!'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erro ao parar notificações automáticas: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Asset Pay',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue[700],
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo/Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blue[700],
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_active,
                size: 40,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 32),

            // Título
            Text(
              'Digite o valor da venda:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),

            // Campo de valor com formatação automática
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    spreadRadius: 1,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _valorController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
                decoration: const InputDecoration(
                  hintText: 'Digite: 4990 para R\$ 49,90',
                  hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(20),
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (value) {
                  String formatted = _formatCurrency(value);
                  _valorController.value = TextEditingValue(
                    text: formatted,
                    selection: TextSelection.collapsed(offset: formatted.length),
                  );
                },
              ),
            ),
            const SizedBox(height: 40),

            // Botões de notificação
            Column(
              children: [
                // PIX Gerado
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : () => _sendNotification('pix'),
                    icon: const Icon(Icons.pix, size: 24),
                    label: const Text(
                      'PIX Gerado',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Venda Aprovada
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : () => _sendNotification('venda_aprovada'),
                    icon: const Icon(Icons.check_circle, size: 24),
                    label: const Text(
                      'Venda Aprovada',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[600],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Venda no Cartão
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : () => _sendNotification('venda_cartao'),
                    icon: const Icon(Icons.credit_card, size: 24),
                    label: const Text(
                      'Venda no Cartão',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange[600],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Botões de controle automático
            Row(
              children: [
                // Iniciar Automático
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading || _isAutoRunning ? null : _startAutoNotifications,
                      icon: const Icon(Icons.play_arrow, size: 20),
                      label: const Text(
                        'Iniciar Automático',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[600],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Parar Automático
                Expanded(
                  child: SizedBox(
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _isLoading || !_isAutoRunning ? null : _stopAutoNotifications,
                      icon: const Icon(Icons.stop, size: 20),
                      label: const Text(
                        'Parar Automático',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[600],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Loading indicator
            if (_isLoading)
              const CircularProgressIndicator(),

            const SizedBox(height: 16),

            // Instrução
            Text(
              'Digite apenas números: 4990 = R\$ 49,90\nToque em um botão para gerar notificação\n\nAutomático: notificações a cada 1:30 min\n\nStatus: ${_isAutoRunning ? "ATIVO" : "INATIVO"}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: _isAutoRunning ? Colors.green : Colors.grey[600],
                fontWeight: _isAutoRunning ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _valorController.dispose();
    super.dispose();
  }
}
