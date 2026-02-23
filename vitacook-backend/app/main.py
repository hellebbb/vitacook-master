from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.core.config import settings
from app.db.database import engine, SessionLocal
from app.models.ingredient import Ingredient
from app.models.recipe import Recipe
from app.api.pantry import router as pantry_router
from app.api.recipes import router as recipes_router

app = FastAPI(
    title=settings.PROJECT_NAME,
    version=settings.VERSION,
    openapi_url=f"{settings.API_V1_STR}/openapi.json"
)

if settings.BACKEND_CORS_ORIGINS:
    app.add_middleware(
        CORSMiddleware,
        allow_origins=[str(origin) for origin in settings.BACKEND_CORS_ORIGINS],
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
    )

app.include_router(pantry_router, prefix=settings.API_V1_STR)
app.include_router(recipes_router, prefix=settings.API_V1_STR)


@app.on_event("startup")
def startup_event():
    from app.db.database import Base
    
    Base.metadata.create_all(bind=engine)
    
    db = SessionLocal()
    try:
        ingredient_count = db.query(Ingredient).count()
        
        if ingredient_count == 0:
            test_ingredients = [
                Ingredient(nombre="Tomate", cantidad=5.0),
                Ingredient(nombre="Cebolla", cantidad=3.0),
                Ingredient(nombre="Ajo", cantidad=10.0),
                Ingredient(nombre="Aceite de Oliva", cantidad=1.5)
            ]
            
            db.add_all(test_ingredients)
            db.commit()
            print("✅ Base de datos inicializada con ingredientes de prueba")
        else:
            print(f"ℹ️ Base de datos ya contiene {ingredient_count} ingredientes")
    except Exception as e:
        print(f"❌ Error al inicializar la base de datos: {e}")
        db.rollback()
    finally:
        db.close()


@app.get("/")
async def root():
    return {
        "message": "Welcome to VitaCook API",
        "version": settings.VERSION,
        "docs": f"{settings.API_V1_STR}/docs"
    }

@app.get("/health")
async def health_check():
    return {"status": "healthy"}
