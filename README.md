# Squat Counter

Aplicativo Flutter para contagem de agachamentos usando o acelerômetro do celular.

---

## Opção 1 — Instalar o APK direto (mais fácil)

Sem precisar instalar Flutter. Só funciona em Android.

1. Baixe o arquivo `app-release.apk` que foi enviado
2. No celular Android, vá em **Configurações → Segurança** e ative **"Instalar apps de fontes desconhecidas"**
3. Abra o arquivo APK e instale

---

## Opção 2 — Rodar pelo código-fonte

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) instalado
- Android Studio instalado (para SDK e drivers Android)
- Celular Android com cabo USB

### Ativar Depuração USB no celular

1. Configurações → Sobre o telefone → toca **7 vezes** em "Número da versão"
2. Volta em Configurações → **Opções do desenvolvedor** → ativa **Depuração USB**
3. Conecta o cabo USB no PC e aceita a permissão que aparece na tela

### Comandos

```bash
# Instalar dependências
flutter pub get

# Rodar no celular conectado
flutter run

# Gerar APK para distribuição
flutter build apk --release
# APK gerado em: build/app/outputs/flutter-apk/app-release.apk
```

---

## Como usar o app

1. Configure o número de **séries** e **repetições por série**
2. Toque em **Iniciar treino**
3. Segure o celular na mão com a **tela voltada para você** e faça os agachamentos
4. O app conta as repetições automaticamente pelo acelerômetro
5. Ao terminar todas as séries, veja o **resumo da sessão**
