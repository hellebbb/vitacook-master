from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session
from typing import List

from app.db.database import get_db
from app.models.ingredient import Ingredient
from app.schemas.ingredient import IngredientResponse

router = APIRouter(prefix="/pantry", tags=["pantry"])


@router.get("/", response_model=List[IngredientResponse])
def get_pantry(db: Session = Depends(get_db)):
    """
    Obtiene el inventario completo de la despensa.
    
    Returns:
        List[IngredientResponse]: Lista de todos los ingredientes en la despensa
    """
    ingredients = db.query(Ingredient).all()
    return ingredients
