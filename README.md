# 📱 Gerador de Notificações Falsas

Um aplicativo Flutter cross-platform que gera notificações falsas de vendas para fins de demonstração e captura de screenshots.

## 🚀 Funcionalidades

- **Campo de Valor Personalizável**: Digite qualquer valor monetário com formatação automática R$ 
- **3 Tipos de Notificação**:
  - 🔵 **PIX Gerado**: "Você recebeu: R$ XX,XX"
  - ✅ **Venda Aprovada**: "Você recebeu: R$ XX,XX" 
  - 💳 **Venda no Cartão**: "Você recebeu: R$ XX,XX"
- **Interface Limpa**: Design moderno e intuitivo
- **Notificações Reais**: Aparecem na central de notificações do sistema

## 📋 Pré-requisitos

- Flutter SDK >= 3.9.0
- Dart SDK >= 3.9.0
- Android Studio (para Android)
- Xcode (para iOS)

## 🛠️ Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd fake_notifications_app
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Execute o aplicativo:
```bash
flutter run
```

## 📦 Dependências

- `flutter_local_notifications: ^17.2.4` - Notificações locais
- `intl: ^0.19.0` - Internacionalização e formatação
- `mask_text_input_formatter: ^2.9.0` - Máscara para campo monetário

## 🔧 Configurações

### Android
- **Permissões**: POST_NOTIFICATIONS, WAKE_LOCK, RECEIVE_BOOT_COMPLETED, VIBRATE
- **Target SDK**: 34+
- **Minimum SDK**: 21+

### iOS
- **Background Modes**: background-processing, background-fetch
- **Notification Alert Style**: alert
- **iOS Version**: 12.0+

## 📱 Como Usar

1. **Abra o aplicativo**
2. **Digite o valor** desejado no campo (ex: R$ 70,09)
3. **Toque em um dos botões**:
   - PIX Gerado
   - Venda Aprovada 
   - Venda no Cartão
4. **A notificação aparecerá** na central de notificações do sistema

## ⚠️ Aviso Legal

Este aplicativo é destinado **apenas para fins de demonstração e testes**. As notificações são completamente falsas e não representam transações reais. Use com responsabilidade.

## 🏗️ Arquitetura

```
lib/
├── main.dart                 # Tela principal e configuração do app
└── services/
    └── notification_service.dart  # Serviço de notificações
```

## 🎯 Testagem

Execute os testes com:
```bash
flutter test
```

## 🚀 Build para Produção

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## 📝 Licença

Este projeto é de código aberto e está disponível sob a licença MIT.

---

**Desenvolvido com ❤️ usando Flutter**
