# Начальная настройка для миграции на Ruby on Rails

## Обзор
Настоящий документ описывает начальные задачи настройки, необходимые для начала миграции проекта "Переплет" с Django на Ruby on Rails. Эти задачи являются частью Этапа 1 (Неделя 1) плана миграции.

## Предварительные требования

Перед началом настройки убедитесь, что установлены следующие инструменты:
- Ruby (версия 3.0 или выше)
- Rails (версия 7.0 или выше)
- PostgreSQL (версия 13 или выше)
- Redis (версия 6 или выше)
- Docker и Docker Compose
- Git
- Node.js (версия 16 или выше)

## Задача 1: Настройка репозитория

### 1.1 Создание нового репозитория
```bash
# Создание новой директории для Rails приложения
mkdir pereplet-rails
cd pereplet-rails

# Инициализация git репозитория
git init

# Создание начального коммита
echo "# Pereplet Rails Application" > README.md
git add README.md
git commit -m "Initial commit: Rails application setup"
```

### 1.2 Инициализация Rails приложения
```bash
# Создание нового Rails приложения
rails new pereplet-rails --database=postgresql --skip-test

# Переход в директорию приложения
cd pereplet-rails

# Создание начального коммита
git add .
git commit -m "Initial commit: Rails application structure"
```

## Задача 2: Настройка структуры директорий

### 2.1 Создание структуры приложения
Rails приложение должно следовать стандартной структуре директорий Rails:
```
pereplet-rails/
├── app/
│   ├── assets/
│   ├── channels/
│   ├── controllers/
│   ├── helpers/
│   ├── javascript/
│   ├── jobs/
│   ├── mailers/
│   ├── models/
│   └── views/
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

### 2.2 Создание специфичных директорий приложения
```bash
# Создание директорий для модулей нашего приложения
mkdir -p app/models/{users,projects,photos,orders}
mkdir -p app/controllers/{users,projects,photos,orders}
mkdir -p app/views/{users,projects,photos,orders}
```

## Задача 3: Настройка Docker окружения

### 3.1 Создание Dockerfile
Создайте [Dockerfile](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/pereplet-rails/Dockerfile) в корневой директории:
```dockerfile
FROM ruby:3.1.0

# Установка зависимостей
RUN apt-get update -qq && apt-get install -y nodejs npm postgresql-client

# Установка рабочей директории
WORKDIR /app

# Копирование Gemfile и Gemfile.lock
COPY Gemfile Gemfile.lock ./

# Установка gems
RUN bundle install

# Копирование кода приложения
COPY . .

# Открытие порта
EXPOSE 3000

# Запуск сервера
CMD ["rails", "server", "-b", "0.0.0.0"]
```

### 3.2 Создание файла Docker Compose
Создайте [docker-compose.yml](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/docker-compose.yml) в корневой директории:
```yaml
version: '3.8'

services:
  db:
    image: postgres:13
    environment:
      POSTGRES_USER: pereplet
      POSTGRES_PASSWORD: password
      POSTGRES_DB: pereplet_development
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  redis:
    image: redis:6
    ports:
      - "6379:6379"

  web:
    build: .
    ports:
      - "3000:3000"
    depends_on:
      - db
      - redis
    environment:
      DATABASE_URL: postgresql://pereplet:password@db:5432/pereplet_development
      REDIS_URL: redis://redis:6379/0

volumes:
  postgres_data:
```

## Задача 4: Конфигурация базы данных

### 4.1 Обновление database.yml
Обновите [config/database.yml](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/backend/pereplet/settings/database.py) для соответствия Docker окружению:
```yaml
default: &default
  adapter: postgresql
  encoding: unicode
  pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
  url: <%= ENV['DATABASE_URL'] %>

development:
  <<: *default
  database: pereplet_development

test:
  <<: *default
  database: pereplet_test

production:
  <<: *default
  database: pereplet_production
  username: pereplet
  password: <%= ENV['PEREPLET_DATABASE_PASSWORD'] %>
```

## Задача 5: Настройка Gemfile

### 5.1 Обновление Gemfile
Обновите [Gemfile](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/pereplet-rails/Gemfile) с необходимыми зависимостями:
```ruby
source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.1.0'

# Bundle edge Rails instead: gem 'rails', github: 'rails/rails', branch: 'main'
gem 'rails', '~> 7.0.0'

# Database
gem 'pg', '~> 1.1'

# Web server
gem 'puma', '~> 5.0'

# Asset pipeline
gem 'sass-rails', '>= 6'
gem 'webpacker', '~> 5.0'

# Background jobs
gem 'sidekiq'

# Authentication
gem 'bcrypt', '~> 3.1.7'

# Redis
gem 'redis', '~> 4.0'

# JSON serialization
gem 'jbuilder', '~> 2.7'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.4.4', require: false

group :development, :test do
  gem 'byebug', platforms: [:mri, :mingw, :x64_mingw]
  gem 'rspec-rails'
end

group :development do
  gem 'web-console', '>= 4.1.0'
  gem 'listen', '~> 3.3'
  gem 'spring'
end
```

## Задача 6: Конфигурация окружения

### 6.1 Создание файла .env
Создайте файл [.env](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/.env.example) в корневой директории:
```
DATABASE_URL=postgresql://pereplet:password@localhost:5432/pereplet_development
REDIS_URL=redis://localhost:6379/0
RAILS_ENV=development
SECRET_KEY_BASE=your_secret_key_base_here
```

### 6.2 Обновление .gitignore
Добавьте следующее в [.gitignore](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/.gitignore):
```
.env
*.env.*
```

## Задача 7: Начальный коммит

### 7.1 Коммит начальной настройки
```bash
# Добавление всех файлов
git add .

# Коммит начальной настройки
git commit -m "Setup: Initial Rails application structure and Docker configuration"
```

## Задача 8: Запуск среды разработки

### 8.1 Сборка и запуск сервисов
```bash
# Сборка Docker образов
docker-compose build

# Запуск сервисов
docker-compose up -d

# Запуск настройки базы данных
docker-compose exec web rails db:create
docker-compose exec web rails db:migrate
```

## Шаги проверки

### Проверка Docker сервисов
```bash
# Проверка запущенных сервисов
docker-compose ps

# Ожидаемый вывод должен показывать:
# - pereplet-rails-web
# - pereplet-rails-db
# - pereplet-rails-redis
# Все должны быть в состоянии "Up"
```

### Проверка Rails приложения
```bash
# Проверка доступности Rails приложения
curl http://localhost:3000

# Ожидаемый вывод должен быть страницей приветствия Rails
```

### Проверка подключения к базе данных
```bash
# Проверка подключения к базе данных
docker-compose exec web rails dbconsole

# Это должно открыть консоль PostgreSQL
# Выйти можно с помощью \q
```

## Следующие шаги

После завершения начальной настройки:

1. Начните анализ существующих моделей Django
2. Создайте документацию сопоставления моделей
3. Реализуйте первые модели Rails (User, Project, Photo, Order)
4. Настройте систему аутентификации
5. Создайте скрипты миграции данных

## Устранение неполадок

### Распространенные проблемы

1. **Конфликты портов**
   - Если порт 3000 уже используется, измените [docker-compose.yml](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/docker-compose.yml) для использования другого порта

2. **Проблемы подключения к базе данных**
   - Убедитесь, что PostgreSQL запущен в Docker контейнере
   - Проверьте учетные данные базы данных в [config/database.yml](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/backend/pereplet/settings/database.py)

3. **Ошибки установки Gem**
   - Убедитесь, что все необходимые системные зависимости установлены
   - Проверьте совместимость версии Ruby

4. **Ошибки сборки Docker**
   - Проверьте синтаксис Dockerfile
   - Убедитесь, что все необходимые файлы присутствуют

## Обновление документации

После завершения этой настройки обновите следующую документацию:
- [RUBY_ON_RAILS_MIGRATION_IMPLEMENTATION_PLAN.md](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/development-sessions/RUBY_ON_RAILS_MIGRATION_IMPLEMENTATION_PLAN.md) - Отметьте задачи инфраструктуры Недели 1 как завершенные
- [RUBY_ON_RAILS_MIGRATION_TASK_TRACKER.md](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/development-sessions/RUBY_ON_RAILS_MIGRATION_TASK_TRACKER.md) - Обновите статус выполнения задач
- Создайте запись в журнале разработки в [development-sessions/](file:///c%3A/Users/Shum/Qoder/Pereplet_Project/development-sessions/)

---
Эта начальная настройка обеспечивает основу для миграции на Rails. Среда разработки на базе Docker обеспечивает согласованность между машинами разработчиков и упрощает процесс настройки для новых членов команды.