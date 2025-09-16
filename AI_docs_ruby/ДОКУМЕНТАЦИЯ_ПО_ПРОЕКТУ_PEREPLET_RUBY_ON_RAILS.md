# Документация по реализации проекта "Переплет" на Ruby on Rails

## 1. Обзор проекта

### 1.1 Описание проекта
Проект "Переплет" - это веб-сервис для создания фотокниг с использованием технологий искусственного интеллекта. Пользователи могут загружать фотографии, автоматически сортировать их с помощью ИИ и создавать профессионально оформленные фотокниги.

### 1.2 Технологический стек
- **Backend и Frontend**: Ruby on Rails (монолитное приложение с встроенным фронтендом)
- **База данных**: PostgreSQL
- **Кэширование**: Redis
- **Очереди задач**: Sidekiq
- **Хранение файлов**: Локальное хранилище / S3
- **AI-сервис**: Python (FastAPI) - сохраняется без изменений
- **Веб-сервер**: Nginx

### 1.3 Преимущества единой кодовой базы
- **Максимальная простота разработки**: Единая кодовая база уменьшает сложность проекта
- **Упрощенное развертывание**: Одно приложение вместо нескольких сервисов
- **Улучшенная согласованность**: Отсутствие дублирования логики между фронтендом и бэкендом
- **Более быстрая разработка**: Разработчики могут работать над всем стеком приложения
- **Упрощенное тестирование**: Интеграционное тестирование становится проще
- **Низкая стоимость поддержки**: Меньше зависимостей и точек отказа

### 1.4 Подход к фронтенду
Вместо отдельного React-приложения будет использоваться встроенный фронтенд на основе:
- **ActionView** для серверного рендеринга шаблонов
- **Hotwire (Turbo + Stimulus)** для интерактивности
- **TailwindCSS** для стилизации
- **Alpine.js** для дополнительной интерактивности при необходимости

Этот подход обеспечивает:
- **Максимальную простоту разработки** - один язык (Ruby) и одна кодовая база
- **Высокую производительность** - серверный рендеринг с минимальным JavaScript
- **Удобный интерфейс** - современный UX с использованием Hotwire
- **Низкую стоимость поддержки** - меньше зависимостей и точек отказа

### 1.5 Архитектура системы
```mermaid
graph TD
    A[Пользовательский браузер] --> B[Веб-сервер - Nginx]
    B --> C[Ruby on Rails App]
    C --> D[(PostgreSQL)]
    C --> E[(Redis)]
    C --> F[Sidekiq]
    C --> G[AI Service - Python/FastAPI]
    F --> E
    G --> D
    G --> H[Файловое хранилище]
    
    style C fill:#bbf,stroke:#333
    style G fill:#f96,stroke:#333
```

## 2. Архитектура приложения

### 2.1 Структура проекта Ruby on Rails
```
pereplet-rails/
├── app/
│   ├── assets/
│   │   ├── stylesheets/
│   │   └── javascript/
│   ├── channels/
│   ├── controllers/
│   ├── helpers/
│   ├── jobs/
│   ├── mailers/
│   ├── models/
│   ├── services/
│   ├── views/
│   └── workers/
├── config/
├── db/
├── lib/
├── log/
├── public/
├── storage/
├── test/
├── tmp/
└── vendor/
```

### 2.1.1 Фронтенд архитектура
```
app/
├── assets/
│   ├── stylesheets/
│   │   ├── application.css
│   │   ├── components/
│   │   └── tailwind.css
│   └── javascript/
│       ├── application.js
│       ├── controllers/
│       │   ├── editor_controller.js
│       │   ├── photo_upload_controller.js
│       │   └── sortable_controller.js
│       └── components/
├── views/
│   ├── layouts/
│   ├── shared/
│   ├── users/
│   ├── projects/
│   ├── photos/
│   └── orders/
```

Используемые технологии фронтенда:
1. **Hotwire (Turbo + Stimulus)** - основной фреймворк для интерактивности
2. **TailwindCSS** - утилитарный CSS фреймворк
3. **Alpine.js** - легковесный фреймворк для дополнительной интерактивности
4. **Chart.js** - для визуализации данных аналитики
5. **Cropper.js** - для функций обрезки фотографий

### 2.2 Основные компоненты

#### 2.2.1 Контроллеры
1. **UsersController** - управление пользователями и аутентификацией
2. **ProjectsController** - управление проектами фотокниг
3. **PhotosController** - управление фотографиями
4. **OrdersController** - управление заказами
5. **EditorController** - интерактивный редактор фотокниг
6. **DashboardController** - пользовательская панель управления
7. **AdminController** - административная панель

#### 2.2.2 Stimulus контроллеры (для интерактивности)
1. **EditorController** - управление редактором фотокниг
2. **PhotoUploadController** - загрузка и обработка фотографий
3. **SortableController** - drag-and-drop сортировка фотографий
4. **PreviewController** - предварительный просмотр фотокниги
5. **AiSortController** - управление AI-сортировкой

#### 2.2.3 Модели данных
```mermaid
erDiagram
    USERS {
        uuid id PK
        string email
        string password_digest
        string first_name
        string last_name
        string phone
        timestamp created_at
        timestamp updated_at
    }
    
    PROJECTS {
        uuid id PK
        uuid user_id FK
        string title
        string description
        string status
        string format
        integer page_count
        json layout_data
        timestamp created_at
        timestamp updated_at
    }
    
    PHOTOS {
        uuid id PK
        uuid project_id FK
        uuid user_id FK
        string original_filename
        string file_path
        integer file_size
        string source
        integer width
        integer height
        string format
        json ai_analysis
        float quality_score
        integer faces_count
        integer page_number
        float position_x
        float position_y
        float scale
        float rotation
        string processing_status
        timestamp created_at
        timestamp updated_at
    }
    
    ORDERS {
        uuid id PK
        uuid user_id FK
        uuid project_id FK
        string status
        string order_number
        decimal total_price
        json delivery_info
        json payment_data
        timestamp created_at
        timestamp updated_at
    }
    
    USERS ||--o{ PROJECTS : "owns"
    PROJECTS ||--o{ PHOTOS : "contains"
    USERS ||--o{ ORDERS : "places"
    PROJECTS ||--|| ORDERS : "associated_with"
```

#### 2.2.4 Сервисы
1. **UserService** - управление пользователями
2. **ProjectService** - управление проектами фотокниг
3. **PhotoService** - управление фотографиями
4. **OrderService** - управление заказами
5. **AIService** - интеграция с AI-сервисом
6. **CloudService** - интеграция с облачными хранилищами

#### 2.2.5 Задачи в очереди (Background Jobs)
1. **ProcessPhotoJob** - обработка загруженных фотографий
2. **AIPhotoAnalysisJob** - анализ фотографий с помощью ИИ
3. **SendNotificationJob** - отправка уведомлений пользователям
4. **CleanupExpiredProjectsJob** - очистка истекших проектов

## 3. API Endpoints и маршруты

### 3.1 Основные маршруты приложения (серверный рендеринг)
```
GET    /                    # Главная страница
GET    /login               # Страница входа
POST   /login               # Обработка входа
DELETE /logout              # Выход из системы
GET    /register            # Страница регистрации
POST   /register            # Обработка регистрации

GET    /dashboard           # Панель пользователя
GET    /projects            # Список проектов пользователя
GET    /projects/new        # Создание нового проекта
POST   /projects            # Обработка создания проекта
GET    /projects/{id}       # Просмотр проекта
GET    /projects/{id}/edit  # Редактирование проекта
PUT    /projects/{id}       # Обновление проекта
DELETE /projects/{id}       # Удаление проекта
POST   /projects/{id}/sort  # AI-сортировка фотографий в проекте
GET    /projects/{id}/preview # Предварительный просмотр

GET    /photos/{id}         # Просмотр фотографии
POST   /photos/upload       # Загрузка фотографий
DELETE /photos/{id}         # Удаление фотографии
PUT    /photos/{id}         # Обновление информации о фотографии

GET    /orders              # Список заказов
GET    /orders/new          # Создание заказа
POST   /orders              # Обработка создания заказа
GET    /orders/{id}         # Просмотр заказа
POST   /orders/{id}/pay     # Оплата заказа
```

### 3.2 API Endpoints (для AJAX запросов и внешних интеграций)
```
POST   /api/v1/auth/register        # Регистрация пользователя
POST   /api/v1/auth/login           # Вход в систему
POST   /api/v1/auth/logout          # Выход из системы
POST   /api/v1/auth/refresh         # Обновление токена

GET    /api/v1/users/profile        # Получение профиля пользователя
PUT    /api/v1/users/profile        # Обновление профиля пользователя

GET    /api/v1/projects             # Получение списка проектов
POST   /api/v1/projects             # Создание нового проекта
GET    /api/v1/projects/{id}        # Получение проекта по ID
PUT    /api/v1/projects/{id}        # Обновление проекта
DELETE /api/v1/projects/{id}        # Удаление проекта
POST   /api/v1/projects/{id}/sort   # AI-сортировка фотографий в проекте

POST   /api/v1/photos/upload        # Загрузка фотографий
GET    /api/v1/photos/{id}          # Получение информации о фотографии
DELETE /api/v1/photos/{id}          # Удаление фотографии
PUT    /api/v1/photos/{id}          # Обновление информации о фотографии
POST   /api/v1/photos/import/yandex # Импорт из Яндекс.Диска
POST   /api/v1/photos/import/google # Импорт из Google Drive

POST   /api/v1/orders               # Создание заказа
GET    /api/v1/orders/{id}          # Получение информации о заказе
PUT    /api/v1/orders/{id}/status   # Обновление статуса заказа
POST   /api/v1/orders/{id}/pay      # Оплата заказа
```

## 4. Модели данных и ORM

### 4.1 Модель User
```ruby
class User < ApplicationRecord
  has_secure_password
  
  has_many :projects, dependent: :destroy
  has_many :photos, dependent: :destroy
  has_many :orders, dependent: :destroy
  
  validates :email, presence: true, uniqueness: true
  validates :first_name, :last_name, presence: true
  
  before_create :generate_uuid
  
  private
  
  def generate_uuid
    self.id = SecureRandom.uuid
  end
end
```

### 4.2 Модель Project
```ruby
class Project < ApplicationRecord
  belongs_to :user
  has_many :photos, dependent: :destroy
  has_one :order, dependent: :destroy
  
  validates :title, presence: true
  validates :format, presence: true
  validates :page_count, presence: true, numericality: { greater_than: 0 }
  
  enum status: { draft: 'draft', in_progress: 'in_progress', review: 'review', 
                 completed: 'completed', archived: 'archived' }
  
  before_create :generate_uuid
end
```

### 4.3 Модель Photo
```ruby
class Photo < ApplicationRecord
  belongs_to :project
  belongs_to :user
  
  validates :original_filename, presence: true
  validates :file_size, presence: true
  validates :width, :height, presence: true
  
  enum source: { upload: 'upload', yandex_disk: 'yandex_disk', 
                 google_drive: 'google_drive', url: 'url' }
  enum processing_status: { pending: 'pending', processing: 'processing', 
                           completed: 'completed', failed: 'failed' }
  
  before_create :generate_uuid
end
```

### 4.4 Модель Order
```ruby
class Order < ApplicationRecord
  belongs_to :user
  belongs_to :project
  
  validates :total_price, presence: true, 
            numericality: { greater_than_or_equal_to: 0 }
  
  enum status: { pending: 'pending', paid: 'paid', processing: 'processing', 
                 printing: 'printing', shipped: 'shipped', delivered: 'delivered',
                 cancelled: 'cancelled', refunded: 'refunded' }
  
  before_create :generate_uuid
  before_create :generate_order_number
  
  private
  
  def generate_order_number
    self.order_number = "PB#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(4).upcase}"
  end
end
```

## 5. Бизнес-логика

### 5.1 Создание проекта
1. Пользователь выбирает стиль фотокниги
2. Создается новый проект в базе данных
3. Пользователь загружает фотографии
4. Фотографии обрабатываются асинхронно
5. AI-сервис анализирует фотографии
6. Пользователь может редактировать макет
7. Пользователь оформляет заказ

### 5.2 AI-сортировка фотографий
1. Пользователь запускает AI-сортировку
2. Создается задача в очереди для обработки
3. Ruby on Rails приложение вызывает AI-сервис
4. AI-сервис возвращает результаты анализа
5. Результаты сохраняются в базе данных
6. Пользователь видит отсортированные фотографии

### 5.3 Обработка фотографий
1. При загрузке фотографии ставятся в очередь на обработку
2. Background job обрабатывает фотографию (ресайз, создание миниатюр)
3. Извлекаются метаданные фотографии
4. Результаты обработки сохраняются в базе данных

### 5.4 Создание заказа
1. Пользователь подтверждает проект фотокниги
2. Создается заказ в системе
3. Пользователь выбирает способ доставки и оплаты
4. Заказ передается в систему обработки
5. Пользователь получает подтверждение заказа

## 6. Интеграция с AI-сервисом

### 6.1 Архитектура интеграции
AI-сервис остается на Python/FastAPI и интегрируется с Ruby on Rails приложением через REST API.

### 6.2 Основные функции AI-сервиса
1. **Анализ качества фотографий** - оценка резкости, освещения, композиции
2. **Детекция лиц** - обнаружение и анализ лиц на фотографиях
3. **Распознавание объектов** - идентификация объектов на фотографиях
4. **Автоматическая сортировка** - группировка фотографий по схожести

### 6.3 API интеграция
```ruby
class AIService
  def self.analyze_photo(photo_path)
    # Вызов AI-сервиса для анализа фотографии
  end
  
  def self.sort_photos(project_id)
    # Вызов AI-сервиса для сортировки фотографий в проекте
  end
end
```

## 7. Фронтенд реализация

### 7.1 Использование Hotwire
Hotwire обеспечивает интерактивность без написания большого количества JavaScript:
- **Turbo** - для навигации без перезагрузки страниц
- **Stimulus** - для интерактивных компонентов

### 7.2 Интерактивный редактор фотокниг
Редактор использует Stimulus контроллеры для:
- Drag-and-drop перемещения фотографий
- Масштабирования и поворота изображений
- Предварительного просмотра макета

### 7.3 Адаптивный дизайн
Использование TailwindCSS для создания адаптивного дизайна под мобильные устройства.

## 8. Безопасность

### 8.1 Аутентификация
- Использование bcrypt для хеширования паролей
- JWT токены для API аутентификации
- Защита от CSRF атак

### 8.2 Авторизация
- Role-based access control (RBAC)
- Проверка прав доступа на уровне контроллеров

### 8.3 Защита данных
- Валидация всех входных данных
- Защита от SQL-инъекций
- HTTPS шифрование всех коммуникаций

## 9. Производительность

### 9.1 Кэширование
- Использование Redis для кэширования
- Кэширование результатов AI-анализа
- Кэширование часто запрашиваемых данных

### 9.2 Оптимизация базы данных
- Правильное индексирование таблиц
- Использование eager loading для предотвращения N+1 запросов
- Пагинация для больших наборов данных

### 9.3 Background обработка
- Использование Sidekiq для асинхронных задач
- Обработка фотографий в фоне
- Отправка уведомлений в фоне

## 10. Тестирование

### 10.1 Unit тесты
- Тестирование моделей
- Тестирование сервисов
- Тестирование валидаций

### 10.2 Интеграционные тесты
- Тестирование контроллеров
- Тестирование API endpoints
- Тестирование пользовательских сценариев

### 10.3 End-to-end тесты
- Тестирование пользовательского интерфейса
- Тестирование рабочих процессов
- Тестирование интеграции с AI-сервисом

## 11. Развертывание

### 11.1 Docker контейнеризация
- Dockerfile для Ruby on Rails приложения
- Docker Compose конфигурация для всех сервисов
- Multi-stage builds для оптимизации размера образов

### 11.2 CI/CD pipeline
- Автоматическое тестирование при каждом коммите
- Автоматическая сборка Docker образов
- Автоматическое развертывание на staging и production

### 11.3 Мониторинг
- Логирование всех операций
- Метрики производительности
- Алертинг при ошибках

## 12. План миграции

### 12.1 Этап 1: Создание нового приложения
- Создание нового Ruby on Rails приложения
- Настройка базы данных и инфраструктуры
- Реализация базовых моделей

### 12.2 Этап 2: Перенос функциональности
- Реализация пользовательской системы
- Реализация проектов и фотографий
- Реализация заказов

### 12.3 Этап 3: Интеграция с AI-сервисом
- Настройка API интеграции
- Тестирование функциональности ИИ
- Оптимизация производительности

### 12.4 Этап 4: Фронтенд и тестирование
- Реализация пользовательского интерфейса
- Полное тестирование всех компонентов
- Подготовка к production развертыванию

### 12.5 Этап 5: Production развертывание
- Настройка production окружения
- Миграция данных из старой системы
- Мониторинг и оптимизация производительности