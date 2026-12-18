# RutaSur API — Gestión de Taller Automotriz

API RESTful desarrollada con **Django 6.0** y **Django REST Framework 3.18.3** para gestionar el ciclo operativo de un taller automotriz: clientes, categorías de servicio, vehículos y órdenes de trabajo.

## Requisitos previos

- Python 3.11 o superior (probado en Python 3.14)
- Base de datos MySQL / MariaDB
- `pip` y Git

## Instalación y puesta en marcha

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/Fernando242424/rutaSurAPI.git
   cd rutaSurAPI
   ```

2. **Crear y activar el entorno virtual (recomendado):**
   ```bash
   python -m venv venv
   # Windows (CMD):
   venv\Scripts\activate.bat
   # Windows (PowerShell):
   .\venv\Scripts\Activate.ps1
   # Linux / macOS:
   source venv/bin/activate
   ```

3. **Instalar dependencias:**
   ```bash
   pip install -r requirements.txt
   ```
   *(Dependencias principales: `Django==6.0`, `djangorestframework==3.18.3`, `python-decouple==3.8`, `mysqlclient==2.3.0`, `PyMySQL==1.2.3`).*

4. **Configurar variables de entorno:**
   Crea un archivo `.env` en la raíz del proyecto tomando como base `.env.example` (nunca subas `.env` con credenciales reales al repositorio):
   ```env
   SECRET_KEY=cambia-esta-clave-por-una-segura
   DEBUG=True
   ALLOWED_HOSTS=127.0.0.1,localhost
   DB_NAME=rutasur
   DB_USER=tu_usuario
   DB_PASSWORD=tu_password
   DB_HOST=127.0.0.1
   DB_PORT=3306
   ```

5. **Aplicar migraciones y levantar el servidor:**
   ```bash
   python manage.py migrate
   python manage.py runserver
   ```
   La API quedará disponible en `http://127.0.0.1:8000/api/`.

## Endpoints principales

Todos los endpoints usan barra final (`/`) y trabajan en formato JSON (`Accept: application/json` y `Content-Type: application/json`).

| Recurso / Endpoint | Métodos HTTP | Descripción |
| :--- | :--- | :--- |
| `/api/clientes/` | `GET`, `POST`, `PUT`, `PATCH`, `DELETE` | CRUD de clientes con validación de RUT y correo único. |
| `/api/categorias/` | `GET`, `POST`, `PUT`, `PATCH`, `DELETE` | CRUD del catálogo de servicios (con estado `activa`). |
| `/api/vehiculos/` | `GET`, `POST`, `PUT`, `PATCH`, `DELETE` | CRUD de vehículos asociados a un cliente (`ForeignKey`). |
| `/api/ordenes/` | `GET`, `POST`, `PUT`, `PATCH`, `DELETE` | CRUD de órdenes de trabajo vinculadas a vehículo y categoría. |

## Ejemplos de payload JSON

**POST `/api/clientes/`**
```json
{
  "rut": "12345678-5",
  "nombre": "Cliente Demo",
  "correo": "demo@rutasur.cl",
  "telefono": "+56981123499"
}
```

**POST `/api/categorias/`**
```json
{
  "nombre": "Diagnóstico electrónico",
  "descripcion": "Escaneo y diagnóstico de sistemas electrónicos",
  "activa": true
}
```

**POST `/api/vehiculos/`**
```json
{
  "patente": "ABCD99",
  "marca": "Toyota",
  "modelo": "Hilux",
  "anio": 2021,
  "propietario": 1
}
```

**POST `/api/ordenes/`**
```json
{
  "folio": "OT-0007",
  "vehiculo": 1,
  "categoria": 1,
  "diagnostico": "Revisión general de mantención preventiva",
  "costo_total": "85000.00",
  "estado": "INGRESADA"
}
```

**PATCH `/api/ordenes/1/`**
```json
{ "estado": "FINALIZADA" }
```

**Respuesta de error (`400 Bad Request`)**
```json
{ "diagnostico": ["Para marcar la orden como FINALIZADA, el diagnóstico debe tener al menos 15 caracteres."] }
```

## Reglas de negocio y validaciones (`400 Bad Request`)

- **Clientes:** RUT con formato válido (incluyendo guion) y correo electrónico único.
- **Vehículos:** Patente con mínimo 6 caracteres y año entre `1960` y `2027`.
- **Órdenes de trabajo:**
  - `folio` único.
  - `costo_total` estrictamente mayor a `0`.
  - No se permiten órdenes con una categoría inactiva (`activa = false`).
  - Al marcar una orden en estado `FINALIZADA`, el diagnóstico debe tener al menos `15` caracteres.

## Video demostrativo
https://www.youtube.com/watch?v=g6VOSG2etAM

## Pruebas con Thunder Client

En el repositorio se incluye la colección exportada `thunder-collection_rutaSurEjemplo.json` organizada en tres bloques:
- **CRUD exitoso (`200` / `201` / `204`):** Operaciones completas en las 4 tablas (`clientes`, `categorias`, `vehiculos` y `ordenes`).
- **Fallos de validación (`400 Bad Request`):** Casos de prueba para cada regla de negocio solicitada.
- **IDs inexistentes (`404 Not Found`):** Consultas `GET` a registros que no existen (ej. `/9999/`).
