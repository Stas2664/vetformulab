@echo off
chcp 65001 >nul
title VetFormuLab - УБРАТЬ БОБИКА (ИСПРАВЛЕНО)
color 0A

echo ==========================================
echo УБИРАЕМ БОБИКА И ИСПРАВЛЯЕМ ПИТОМЦЫ!
echo ==========================================

REM Переходим в правильную папку
cd /d "C:\Users\Admin\Desktop\ж2"
echo Текущая папка: %CD%

REM Проверяем существование папок
if not exist "backend" (
    echo ОШИБКА: Папка backend не найдена!
    pause
    exit /b 1
)

if not exist "frontend" (
    echo ОШИБКА: Папка frontend не найдена!
    pause
    exit /b 1
)

echo ЧТО ИСПРАВЛЕНО:
echo - Убран "бобик" с главной страницы
echo - Проверка валидности данных из localStorage
echo - Очистка поврежденных данных автоматически  
echo - Страница Питомцы для неавторизованных готова
echo - Исправлена иконка калькулятора

echo.
echo 1. Останавливаем все процессы...
taskkill /F /IM node.exe 2>nul
taskkill /F /IM npm.exe 2>nul

echo 2. Удаляем старую базу данных...
if exist "backend\data\vetformulab.db" (
    del /f "backend\data\vetformulab.db"
    echo База данных удалена
)

echo 3. Запускаем Backend...
start /min "VetFormuLab Backend NO-BOBIK" cmd /k "cd /d C:\Users\Admin\Desktop\ж2\backend && node src\server.js"

echo Ждем 15 секунд для создания базы данных...
timeout /t 15 /nobreak

echo 4. Запускаем Frontend...
start "VetFormuLab Frontend NO-BOBIK" cmd /k "cd /d C:\Users\Admin\Desktop\ж2\frontend && npm start"

echo Ждем 10 секунд для запуска frontend...
timeout /t 10 /nobreak

echo ==========================================
echo БОБИК УБРАН! ВСЕ ИСПРАВЛЕНО!
echo ==========================================
echo.
echo ПРОВЕРЬТЕ РЕЗУЛЬТАТ:
echo.
echo 1. ГЛАВНАЯ СТРАНИЦА: http://localhost:3000
echo    - БОЛЬШЕ НЕТ "бобика"!
echo    - Показывается "Данные не введены" или реальные данные
echo    - Кнопка "Перейти к Калькулятору"
echo.
echo 2. ПИТОМЦЫ БЕЗ ЛОГИНА: http://localhost:3000/animals  
echo    - Замок "База данных пациентов"
echo    - "Контент доступен по подписке"
echo    - Кнопка "Перейти к калькулятору"
echo.
echo 3. ПИТОМЦЫ С ЛОГИНОМ: demo@clinic.com / demo123
echo    - Полная база данных пациентов
echo    - Панель управления и статистика
echo.
echo 4. ИКОНКА КАЛЬКУЛЯТОРА:
echo    - Нормальная иконка вместо плюсика
echo.
echo ==========================================
echo Если видите "бобика" - очистите кеш браузера!
echo Ctrl+Shift+Delete -> Удалить все данные
echo ==========================================

REM Открываем браузер
start http://localhost:3000/animals

echo.
echo Готово! Проверьте результат в браузере!
echo.
pause 