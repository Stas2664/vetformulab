# 🔧 Деплой Backend API

## 🎯 **Цель:** Развернуть API сервер на Render.com

---

## 📋 **Что готово:**
✅ CORS настроен для Vercel доменов  
✅ SQLite база с 1000+ кормов  
✅ API endpoints для всех функций  
✅ Health check для мониторинга  
✅ render.yaml конфигурация  

---

## 🚀 **Шаги деплоя:**

### 1. **Заходи на render.com**
- Sign up бесплатно
- Connect GitHub account

### 2. **Создай Web Service**
- New → Web Service
- Connect your repository
- Выбери этот проект

### 3. **Настройки автоматически подтянутся:**
```yaml
Name: vetformulab-backend
Build Command: cd backend && npm install  
Start Command: cd backend && npm start
Environment: NODE_ENV=production
```

### 4. **Deploy**
- Жми Deploy
- Ждать 5-10 минут

### 5. **Получи ссылку:**
`https://vetformulab-backend.onrender.com`

---

## ✅ **Тестирование:**

### Проверь эти URL:
- `/` - информация об API
- `/api/health` - статус сервера  
- `/api/feeds` - список кормов
- `/api/animals` - список животных

### Ожидаемый ответ `/api/health`:
```json
{
  "status": "OK",
  "message": "VetFormuLab Backend API работает!",
  "env": "production"
}
```

---

## 📊 **Мониторинг:**
- Логи доступны в Render dashboard
- Health check автоматически мониторит сервер
- Автоматические перезапуски при ошибках

---

## 🔄 **Обновления:**
- Деплой происходит автоматически при push в GitHub
- Можно также деплоить вручную из dashboard