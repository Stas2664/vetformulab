# ⚡ Деплой Frontend React App

## 🎯 **Цель:** Развернуть React приложение на Vercel.com

---

## 📋 **Что готово:**
✅ React приложение с TypeScript  
✅ Все компоненты и страницы  
✅ API интеграция настроена  
✅ vercel.json конфигурация  
✅ SPA роутинг  

---

## 🚀 **Шаги деплоя:**

### 1. **Заходи на vercel.com**
- Sign up бесплатно
- Connect GitHub account

### 2. **Import Project**
- New Project → Import Git Repository
- Выбери этот репозиторий
- Continue

### 3. **Настройки проекта:**
```
Project Name: vetformulab
Framework Preset: Create React App
Root Directory: frontend
```

### 4. **Environment Variables:**
Добавь в настройках:
```
REACT_APP_API_URL = https://vetformulab-backend.onrender.com
```
*(Замени на реальный URL твоего backend)*

### 5. **Build Settings (автоматически):**
```
Build Command: npm run build
Output Directory: build  
Install Command: npm install
```

### 6. **Deploy**
- Жми Deploy
- Ждать 2-3 минуты

### 7. **Получи ссылку:**
`https://vetformulab.vercel.app`

---

## ✅ **Тестирование:**

### Проверь эти страницы:
- `/` - главная страница
- `/calculator` - калькулятор питания
- `/feeds` - база кормов  
- `/comparisons` - аналитика кормов
- `/animals` - управление питомцами

### Проверь функционал:
- ✅ Расчет энергетических потребностей
- ✅ Загрузка списка кормов
- ✅ Сравнение кормов  
- ✅ Автоматический расчет веса
- ✅ Суточные нормы питательных веществ

---

## 🔧 **Настройка домена (опционально):**
- В Vercel dashboard → Settings → Domains
- Можно добавить custom domain

---

## 📊 **Мониторинг:**
- Analytics доступна в Vercel dashboard
- Автоматический мониторинг производительности
- Error tracking

---

## 🔄 **Обновления:**
- Автоматический деплой при push в GitHub
- Preview deployments для PR
- Откат к предыдущим версиям одним кликом

---

## 🆘 **Если API не работает:**
1. Проверь Environment Variables
2. Убедись что backend URL правильный
3. Проверь CORS настройки в backend