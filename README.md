# Dashboard de Ética Legal ⚖️

Sistema de gestión integral para bufetes de abogados y profesionales legales. Permite gestionar clientes, casos, documentos, citas y generar reportes estadísticos de manera profesional y moderna.

## 🚀 Inicio Rápido (Docker)

La forma más sencilla y recomendada de ejecutar este proyecto es utilizando **Docker**. No necesitas instalar Python, Node.js ni MongoDB en tu máquina local.

### Requisitos Previos
- **Docker Desktop** instalado y en ejecución.

### Pasos para Ejecutar
1. **Clonar el repositorio**:
   ```bash
   git clone [URL_DEL_REPOSITORIO]
   cd dashboard-etica
   ```

2. **Levantar el sistema**:
   ```bash
   docker-compose up --build -d
   ```
   *Este comando descargará las imágenes necesarias, compilará el frontend y el backend, y pondrá todo en marcha.*

3. **¡Listo! Accede a la aplicación**:
   - **Frontend**: [http://localhost:3002](http://localhost:3002)
   - **Backend API**: [http://localhost:8000/api](http://localhost:8000/api)
   - **Documentación API (Swagger)**: [http://localhost:8000/docs](http://localhost:8000/docs)

---

## 🛠️ Tecnologías Utilizadas

- **Frontend**: React 18, Vite, Tailwind CSS, Radix UI.
- **Backend**: FastAPI (Python 3.11), Motor (MongoDB Async).
- **Base de Datos**: MongoDB.
- **Orquestación**: Docker & Docker Compose.

---

## 📂 Estructura y Persistencia

El sistema está configurado para que no pierdas información:

- **Base de Datos**: Los datos de MongoDB se guardan en un volumen persistente de Docker llamado `mongodb_data`.
- **Documentos/Uploads**: Los archivos subidos se sincronizan automáticamente con la carpeta local `backend/uploads/` de tu computadora.
- **Configuración**: Las variables de entorno principales están pre-configuradas en el archivo `docker-compose.yml`.

---

## ⚙️ Comandos Útiles de Docker

- **Ver logs**: `docker-compose logs -f`
- **Detener el sistema**: `docker-compose down`
- **Reiniciar servicios**: `docker-compose restart`
- **Reconstruir tras cambios**: `docker-compose up --build -d`

---

## 👨‍💻 Desarrollo Local (Sin Docker)

Si prefieres no usar Docker, puedes seguir estos pasos:

1. **MongoDB**: Debe estar corriendo en `localhost:27017`.
2. **Backend**:
   - `cd backend`
   - `pip install -r requirements.txt`
   - `python server.py` o `uvicorn server:app --reload`
3. **Frontend**:
   - `cd frontend`
   - `npm install`
   - `npm run dev`

---

Desarrollado con ❤️ para la gestión legal eficiente.
