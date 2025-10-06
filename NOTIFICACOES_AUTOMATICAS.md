# 🔔 Notificações Automáticas - Asset Pay

## ✨ Nova Funcionalidade: Timer Automático

O Asset Pay agora possui **notificações automáticas** que funcionam em background, enviando notificações de "Venda Aprovada" a cada **1:30 minutos (90 segundos)**.

## 🎯 Como Funciona

### 1. **Configuração**
- Digite o valor desejado no campo R$ (ex: `4990` = R$ 49,90)
- O valor será usado em todas as notificações automáticas

### 2. **Iniciar Timer**
- Toque em **"▶️ Iniciar Automático"**
- O timer começará imediatamente
- Notificações aparecerão a cada 90 segundos

### 3. **Parar Timer**
- Toque em **"⏹️ Parar Automático"**
- O timer será cancelado
- Não haverá mais notificações automáticas

## 🔧 Funcionalidades Técnicas

### **Funcionamento**
- ✅ **Funciona em BACKGROUND** (app fechado)
- ✅ **WorkManager** para tarefas em background
- ✅ **Timer Dart** para feedback em foreground
- ✅ **Persistente** mesmo após reinicialização

### **Tipo de Notificação**
- Sempre envia **"Venda Aprovada"**
- Usa o valor configurado no campo R$
- Aparece na tela de bloqueio e central de notificações

### **Armazenamento**
- Valor é salvo localmente (SharedPreferences)
- Persiste entre sessões do app

## 📱 Interface

```
[Campo R$ 70,09]

[PIX Gerado] [Venda Aprovada] [Venda Cartão]

[▶️ Iniciar Automático] [⏹️ Parar Automático]

Digite apenas números: 4990 = R$ 49,90
Toque em um botão para gerar notificação

Automático: notificações a cada 1:30 min
```

## ⚙️ Implementação Técnica

### **Dependências**
```yaml
shared_preferences: ^2.2.3
```

### **Arquivos Modificados**
- `lib/services/auto_notification_service.dart` - Serviço de timer automático
- `lib/main.dart` - Interface e controles
- `pubspec.yaml` - Dependências shared_preferences

### **Como Funciona**
- ✅ **Timer Dart** - Usa Timer.periodic do Dart
- ✅ **Foreground only** - Funciona apenas enquanto o app está aberto
- ✅ **Armazenamento local** - Valor salvo em SharedPreferences
- ✅ **Reinício automático** - Timer reinicia se app for fechado e reaberto

## 🚀 Como Usar

1. **Abra o app Asset Pay**
2. **Digite o valor** (ex: 4990 para R$ 49,90)
3. **Toque em "Iniciar Automático"**
4. **MINIMIZE ou Feche o app** (funciona em background)
5. **Aguarde as notificações** a cada 1:30 minutos

## 📋 Notas Importantes

- ⚠️ **Valor deve ser configurado antes** de iniciar o timer
- 🔄 **Funciona em BACKGROUND** (app pode ser fechado)
- 📱 **WorkManager garante execução** mesmo com app fechado
- 🛑 **Use "Parar Automático"** para cancelar completamente
- 🔋 **Android pode otimizar** - notificações podem atrasar
- 🛑 **Use "Parar Automático"** para cancelar
- 📱 **Compatível** com Android e iOS
- 🔋 **Pode afetar** a bateria em uso prolongado

## 🎉 Resultado Final

O Asset Pay agora oferece **notificações automáticas reais** que funcionam perfeitamente para capturas de tela de vendas, com timer preciso de 1:30 minutos e funcionamento em background!