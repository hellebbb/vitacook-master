# VitaCook Backend

Backend API para VitaCook construido con FastAPI, SQLAlchemy y PostgreSQL.

## Estructura del Proyecto

```
vitacook-backend/
├── app/
│   ├── api/          # Endpoints de la API
│   ├── core/         # Configuración central
│   ├── db/           # Configuración de base de datos
│   ├── models/       # Modelos SQLAlchemy
│   ├── schemas/      # Esquemas Pydantic
│   ├── services/     # Lógica de negocio
│   ├── utils/        # Utilidades
│   └── main.py       # Punto de entrada
├── .env              # Variables de entorno
├── docker-compose.yml
├── Dockerfile
└── requirements.txt
```

## Tecnologías

- **FastAPI**: Framework web de alto rendimiento
- **Pydantic**: Validación de datos
- **SQLAlchemy**: ORM para base de datos
- **PostgreSQL**: Base de datos
- **Docker**: Contenerización

## Instalación

### Con Docker (Recomendado)

```bash
docker-compose up --build
```

### Sin Docker

```bash
# Crear entorno virtual
python -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate

# Instalar dependencias
pip install -r requirements.txt

# Ejecutar servidor
uvicorn app.main:app --reload
```

## Endpoints

- **Documentación**: http://localhost:8000/api/v1/docs
- **API Root**: http://localhost:8000/
- **Health Check**: http://localhost:8000/health

## Variables de Entorno

Configurar en el archivo `.env`:

- `DATABASE_URL`: URL de conexión a PostgreSQL
- `SECRET_KEY`: Clave secreta para JWT
- `BACKEND_CORS_ORIGINS`: Orígenes permitidos para CORS

## Desarrollo

El servidor se recarga automáticamente al detectar cambios en el código.
