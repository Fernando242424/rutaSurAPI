# Uso de Inteligencia Artificial en el Desarrollo — RutaSur API

Este documento registra cómo se utilizó asistencia de inteligencia artificial (Claude, de Anthropic) durante el desarrollo, validación y documentación de **RutaSur API**, manteniendo el control, la ejecución y la verificación técnica humana en cada etapa.

## 1. Objetivo del apoyo de IA

Apoyar en el diseño de casos de prueba en Thunder Client, la depuración de errores HTTP, la preparación de la documentación y la aplicación de buenas prácticas de seguridad con Git.

## 2. Áreas donde se aplicó

- **Pruebas de API en Thunder Client:** estructuración de payloads JSON y flujos de prueba (`GET`, `POST`, `PATCH`, `DELETE`) para las 4 tablas (`/api/clientes/`, `/api/categorias/`, `/api/vehiculos/`, `/api/ordenes/`).
- **Validación de reglas de negocio (`400`) y manejo de errores (`404` / `405`):** diseño de casos límite (RUT sin guion, patente `< 6` caracteres, año fuera de `1960–2027`, `costo_total <= 0`, categoría inactiva, diagnóstico `< 15` caracteres en `FINALIZADA` e IDs inexistentes) y diagnóstico de errores como `405 Method Not Allowed` al enviar métodos incorrectos a rutas con ID.
- **Entorno y dependencias:** revisión de la salida real de `pip freeze` para documentar con exactitud las librerías (`Django==6.0`, `djangorestframework==3.18.3`, `python-decouple==3.8`, `mysqlclient==2.3.0`, `PyMySQL==1.2.3`).
- **Documentación y seguridad en Git:** redacción de `README.md` (incluyendo ejemplos de payload JSON) y `.env.example`, detección de archivos sensibles o de caché rastreados (`git ls-files`), configuración del `.gitignore` y guía para excluir `.env` y `__pycache__/`.

## 3. Verificación humana

Todas las peticiones, comandos de consola y archivos de configuración fueron ejecutados y verificados directamente en el entorno local (`VS Code`, `cmd.exe`, `Thunder Client` y servidor Django) antes de integrarse a la colección exportada (`thunder-collection_rutaSurEjemplo.json`) y al repositorio `Fernando242424/rutaSurAPI`. Las sugerencias de la IA fueron revisadas, entendidas y ajustadas por el autor; la responsabilidad del código entregado es del autor.
