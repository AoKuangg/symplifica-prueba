# Symplifica — Prueba Técnica Fullstack MID

Dashboard unificado para gestión de empleados y beneficios, consumiendo dos APIs internas y una integración externa con OpenStreetMap.

---

## Arquitectura

| Capa          | Tecnología                  |
| ------------- | --------------------------- |
| Backend A     | Java 21 + Spring Boot       |
| Backend B     | Ruby on Rails 8             |
| Frontend      | Vue 3 + Vite + Tailwind CSS |
| Base de datos | PostgreSQL 16 + H2          |
| Autenticación | JWT compartido              |

---

## Servicios

| Servicio                  | URL                     |
| ------------------------- | ----------------------- |
| Frontend                  | `http://localhost`      |
| Backend A — Employees API | `http://localhost:8080` |
| Backend B — Benefits API  | `http://localhost:3000` |
| PostgreSQL                | `localhost:5432`        |

---

# Stack Tecnológico

## Backend A — Employees API

* Java 21
* Spring Boot 4
* Spring Security
* JWT (JJWT)
* H2 Database
* JUnit + Mockito

## Backend B — Benefits API

* Ruby 4
* Rails 8
* PostgreSQL 16
* JWT
* RSpec
* REXML
* OpenStreetMap Nominatim API

## Frontend

* Vue 3
* Vite
* Tailwind CSS
* Axios
* Vue Router

## Infraestructura

* Docker
* Docker Compose

---

# Requisitos

* Docker
* Docker Compose

---

# Levantar el proyecto

```bash
git clone <url-del-repositorio>
cd symplifica-prueba
docker compose up --build
```

Abrir en el navegador:

```txt
http://localhost
```

---

# Autenticación

Todos los endpoints, excepto:

```txt
/api/auth/*
```

requieren el header:

```http
Authorization: Bearer <token>
```

El token se obtiene al registrarse o iniciar sesión desde el frontend.

---

# Endpoints

## Backend A — Employees API (Spring Boot)

| Método | Endpoint             | Descripción       | Auth |
| ------ | -------------------- | ----------------- | ---- |
| POST   | `/api/auth/register` | Registrar usuario | No   |
| POST   | `/api/auth/login`    | Iniciar sesión    | No   |
| GET    | `/api/employees`     | Listar empleados  | Sí   |
| POST   | `/api/employees`     | Crear empleado    | Sí   |

---

## Backend B — Benefits API (Rails)

| Método | Endpoint                              | Descripción              | Auth |
| ------ | ------------------------------------- | ------------------------ | ---- |
| GET    | `/api/v1/employees/:id/benefits`      | Listar beneficios        | Sí   |
| POST   | `/api/v1/employees/:id/benefits`      | Crear beneficio          | Sí   |
| GET    | `/api/v1/employees/:id/benefits/show` | Beneficios + coordenadas | Sí   |

---

# Tests

## Backend A — JUnit + Mockito

```bash
cd employees-api

# Windows
.\mvnw.cmd test

# Mac/Linux
./mvnw test
```

---

## Backend B — RSpec

```bash
cd benefits-api

rails db:migrate RAILS_ENV=test
bundle exec rspec
```

---

# Desarrollo local (sin Docker)

## 1. Levantar PostgreSQL

```bash
docker run --name symplifica-postgres \
-e POSTGRES_USER=postgres \
-e POSTGRES_PASSWORD=postgres123 \
-e POSTGRES_DB=benefits_api_development \
-p 5432:5432 \
-d postgres:16
```

---

## 2. Backend A — Spring Boot

```bash
cd employees-api

# Windows
.\mvnw.cmd spring-boot:run

# Mac/Linux
./mvnw spring-boot:run
```

Disponible en:

```txt
http://localhost:8080
```

---

## 3. Backend B — Rails

```bash
cd benefits-api

rails db:migrate
rails server -p 3000
```

Disponible en:

```txt
http://localhost:3000
```

---

## 4. Frontend — Vue 3

```bash
cd employees-dashboard

npm install
npm run dev
```

Disponible en:

```txt
http://localhost:5173
```

---

# Variables de entorno

| Variable       | Descripción            | Servicio                    |
| -------------- | ---------------------- | --------------------------- |
| `JWT_SECRET`   | Clave secreta para JWT | employees-api, benefits-api |
| `DATABASE_URL` | URL de PostgreSQL      | benefits-api                |

---

# Estructura del proyecto

```txt
symplifica-prueba/
├── employees-api/          # Backend A - Spring Boot
├── benefits-api/           # Backend B - Ruby on Rails
├── employees-dashboard/    # Frontend - Vue 3
├── docker-compose.yml      # Orquestación Docker
└── README.md
```

---

# Integración externa

El sistema consume la API de OpenStreetMap Nominatim en formato XML, procesada mediante REXML.

---

# Características principales

* Dashboard unificado
* Autenticación JWT compartida
* Arquitectura desacoplada
* Integración entre servicios
* Consumo de API externa
* Dockerización completa
* Tests automatizados

---

# Autor

Prueba técnica desarrollada para Symplifica.
