#!/bin/bash

echo "🔄 Тестируем build процесс для деплоя..."

# Проверяем наличие Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js не установлен"
    exit 1
fi

# Проверяем версию Node.js
NODE_VERSION=$(node --version)
echo "✅ Node.js версия: $NODE_VERSION"

# Устанавливаем зависимости
echo "📦 Устанавливаем зависимости..."
npm install

# Собираем проект
echo "🏗️ Собираем проект..."
npm run build

# Проверяем что файлы созданы
if [ -d "backend/public" ] && [ "$(ls -A backend/public)" ]; then
    echo "✅ Build успешно создан в backend/public/"
    echo "📁 Файлы:"
    ls -la backend/public/
else
    echo "❌ Build не создан или папка пуста"
    exit 1
fi

# Тестируем запуск сервера
echo "🚀 Тестируем запуск сервера..."
cd backend
NODE_ENV=production timeout 10s npm start &
SERVER_PID=$!

# Ждем запуск сервера
sleep 5

# Проверяем health check
if curl -f http://localhost:3001/api/health > /dev/null 2>&1; then
    echo "✅ Сервер запустился успешно!"
else
    echo "❌ Сервер не отвечает"
fi

# Останавливаем сервер
kill $SERVER_PID 2>/dev/null

echo ""
echo "🎉 Проект готов к деплою!"
echo "📋 Следующие шаги:"
echo "1. Зайти на render.com"
echo "2. Подключить GitHub репозиторий"
echo "3. Деплой запустится автоматически"