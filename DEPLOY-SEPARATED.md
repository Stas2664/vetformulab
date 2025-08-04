# 🚀 Раздельный деплой VetFormuLab

## 🏗️ Архитектура:
- **🔧 Backend API** → Render.com
- **⚡ Frontend SPA** → Vercel.com

---

## 1️⃣ **Деплой Backend (API сервер)**

### На Render.com:

1. **Зайди на [render.com](https://render.com)** → Sign Up

2. **New → Web Service** → Connect GitHub

3. **Выбери репозиторий** с проектом

4. **Настройки:**
   - ✅ **Name:** `vetformulab-backend`
   - ✅ **Build Command:** `cd backend && npm install`
   - ✅ **Start Command:** `cd backend && npm start`
   - ✅ **Environment:** `NODE_ENV=production`

5. **Deploy** → получишь ссылку: `https://vetformulab-backend.onrender.com`

6. **Тест:** открой `/api/health` → должен показать статус API

---

## 2️⃣ **Деплой Frontend (React приложение)**

### На Vercel.com:

1. **Зайди на [vercel.com](https://vercel.com)** → Sign Up

2. **Import Project** → Connect GitHub

3. **Выбери репозиторий** с проектом

4. **Настройки:**
   - ✅ **Framework:** React
   - ✅ **Root Directory:** `frontend`
   - ✅ **Build Command:** `npm run build`
   - ✅ **Output Directory:** `build`

5. **Environment Variables:**
   ```
   REACT_APP_API_URL = https://vetformulab-backend.onrender.com
   ```

6. **Deploy** → получишь ссылку: `https://vetformulab.vercel.app`

---

## 🔧 **Автоматическая настройка:**

### ✅ **Backend уже настроен:**
- CORS для Vercel доменов
- API endpoints
- Health check
- База данных SQLite

### ✅ **Frontend уже настроен:**
- vercel.json конфигурация
- API URL для продакшена
- SPA роутинг

---

## 🎯 **Итоговые ссылки:**

- 🔧 **API:** `https://vetformulab-backend.onrender.com`
- ⚡ **Приложение:** `https://vetformulab.vercel.app`

---

## 💡 **Преимущества раздельного деплоя:**

✅ **Быстрая загрузка** - статический фронтенд на CDN  
✅ **Надежность** - независимые сервисы  
✅ **Масштабируемость** - можно отдельно масштабировать  
✅ **Бесплатно** - оба сервиса имеют бесплатные планы  

---

## ⚡ **Быстрый старт:**

1. **Backend** → Render → 5 минут
2. **Frontend** → Vercel → 3 минуты
3. **Готово!** → Отправляй ссылку заказчику

---

## 🆘 **Если что-то не работает:**

1. **Проверь CORS** - должен разрешать Vercel домены
2. **Проверь API URL** - должен указывать на Render
3. **Посмотри логи** на обеих платформах