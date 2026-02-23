from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List

from app.db.database import get_db
from app.models.recipe import Recipe
from app.models.ingredient import Ingredient
from app.schemas.recipe import RecipeCreate, RecipeResponse

router = APIRouter(prefix="/recipes", tags=["recipes"])


@router.post("/", response_model=RecipeResponse, status_code=201)
def create_recipe(recipe_data: RecipeCreate, db: Session = Depends(get_db)):
    """
    Crea una nueva receta en el sistema.
    
    Args:
        recipe_data: Datos de la receta a crear (título, instrucciones e IDs de ingredientes)
        db: Sesión de base de datos
    
    Returns:
        RecipeResponse: Receta creada con su ID
    
    Raises:
        HTTPException 404: Si algún ingrediente no existe
    """
    if recipe_data.ingredient_ids:
        ingredients = db.query(Ingredient).filter(
            Ingredient.id.in_(recipe_data.ingredient_ids)
        ).all()
        
        if len(ingredients) != len(recipe_data.ingredient_ids):
            found_ids = {ing.id for ing in ingredients}
            missing_ids = set(recipe_data.ingredient_ids) - found_ids
            raise HTTPException(
                status_code=404,
                detail=f"Ingredientes no encontrados: {missing_ids}"
            )
    else:
        ingredients = []
    
    new_recipe = Recipe(
        titulo=recipe_data.titulo,
        instrucciones=recipe_data.instrucciones
    )
    new_recipe.ingredientes = ingredients
    
    db.add(new_recipe)
    db.commit()
    db.refresh(new_recipe)
    
    response = RecipeResponse(
        id=new_recipe.id,
        titulo=new_recipe.titulo,
        instrucciones=new_recipe.instrucciones,
        ingredient_ids=[ing.id for ing in new_recipe.ingredientes]
    )
    
    return response


@router.get("/", response_model=List[RecipeResponse])
def get_recipes(db: Session = Depends(get_db)):
    """
    Obtiene la lista completa de recetas.
    
    Args:
        db: Sesión de base de datos
    
    Returns:
        List[RecipeResponse]: Lista de todas las recetas con sus ingredientes asociados
    """
    recipes = db.query(Recipe).all()
    
    response = [
        RecipeResponse(
            id=recipe.id,
            titulo=recipe.titulo,
            instrucciones=recipe.instrucciones,
            ingredient_ids=[ing.id for ing in recipe.ingredientes]
        )
        for recipe in recipes
    ]
    
    return response
