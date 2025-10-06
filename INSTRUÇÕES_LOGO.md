# 📱 Como Adicionar a Logo da Asset nas Notificações

## 🎯 Onde Colocar a Logo PNG

### 1. Para ANDROID (Notificações Reais)
Coloque a logo PNG nos seguintes caminhos dentro do projeto:

**Principal (obrigatório):**
```
fake_notifications_app/android/app/src/main/res/drawable/asset_logo.png
```

**Para melhor qualidade em diferentes telas (recomendado):**
```
fake_notifications_app/android/app/src/main/res/drawable-mdpi/asset_logo.png     (48x48px)
fake_notifications_app/android/app/src/main/res/drawable-hdpi/asset_logo.png    (72x72px)
fake_notifications_app/android/app/src/main/res/drawable-xhdpi/asset_logo.png   (96x96px)
fake_notifications_app/android/app/src/main/res/drawable-xxhdpi/asset_logo.png  (144x144px)
fake_notifications_app/android/app/src/main/res/drawable-xxxhdpi/asset_logo.png (192x192px)
```

### 2. Para Flutter Assets (Interface do App)
```
fake_notifications_app/assets/asset_logo.png
```

### 3. Para iOS (se quiser testar no iPhone)
```
fake_notifications_app/ios/Runner/Assets.xcassets/AssetLogo.imageset/
```

## 📋 Tamanhos Recomendados

- **Logo para notificação**: 96x96px (transparente, PNG)
- **Formato**: PNG com fundo transparente
- **Cor**: Deve ser o triângulo azul da Asset igual ao print

## 🔧 Após Colocar a Logo

1. **Coloque o arquivo** `asset_logo.png` na pasta:
   `fake_notifications_app/android/app/src/main/res/drawable/`

2. **Reinicie o app** para aplicar as mudanças:
   ```
   flutter clean
   flutter pub get
   flutter run
   ```

3. **As notificações** vão mostrar sua logo automaticamente!

## ⚠️ Importante

- O nome do arquivo deve ser `asset_logo.png` (sem espaços, minúsculo)
- O arquivo deve estar na pasta `drawable` para funcionar no Android
- Para iOS, a logo funciona diferente e aparece apenas no app