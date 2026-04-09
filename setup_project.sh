#!/usr/bin/env bash
set -e

echo "==> Verificando Flutter"
flutter --version

echo "==> Gerando plataformas faltantes (android/linux/windows/web etc.)"
flutter create .

echo "==> Baixando dependencias"
flutter pub get

echo "==> Projeto pronto. Agora rode: flutter run"
