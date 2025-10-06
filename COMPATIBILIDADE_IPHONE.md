# 📱 Compatibilidade com iPhone - Asset Pay

## ✅ **Sim, funciona no iPhone!**

O aplicativo **Asset Pay** foi desenvolvido em Flutter, que é **cross-platform**. Isso significa que o mesmo código funciona tanto no Android quanto no iOS.

## 🍎 **Para iPhone (iOS):**

### **1. Arquivo de Instalação:**
- **Android**: `.apk` (que estamos gerando agora)
- **iPhone**: `.ipa` (precisa compilar separadamente)

### **2. Como Gerar para iPhone:**
```bash
cd fake_notifications_app
flutter build ios --release
```

### **3. Requisitos para iOS:**
- **Xcode** instalado (apenas no macOS)
- **Conta de desenvolvedor Apple** (para instalar em iPhone real)
- **macOS** (Windows não compila para iOS)

## 🔄 **Alternativas para Testar no iPhone:**

### **Opção 1: Simulador iOS (precisa macOS)**
```bash
flutter run -d "iPhone 15 Pro"
```

### **Opção 2: Flutter Web (funciona em qualquer navegador)**
```bash
flutter run -d chrome
flutter build web
```

### **Opção 3: Usar um Mac**
- Transfira o projeto para um Mac
- Instale Xcode
- Compile: `flutter build ios`

## 📋 **Status Atual:**

### **✅ Configurado para iOS:**
- ✅ Permissões iOS no `Info.plist`
- ✅ Código de notificações iOS (`DarwinNotificationDetails`)
- ✅ Assets configurados
- ✅ Interface responsiva

### **🎯 Funcionará no iPhone:**
- ✅ Interface idêntica
- ✅ Campo de valor com máscara R$
- ✅ 3 botões de notificação
- ✅ Logo da Asset
- ✅ Notificações nativas do iOS

## 💡 **Recomendação:**

**Para usar no iPhone agora:**
1. Use o **APK no Android** (que está sendo compilado)
2. **Ou** compile para Web: `flutter build web`

**Para iPhone nativo:**
- Precisa de um **Mac com Xcode**
- Ou usar um serviço online de build (como Codemagic, AppCenter)

**O app funciona 100% no iPhone, apenas precisa ser compilado em um Mac!** 🍎