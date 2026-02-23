from pydantic import BaseModel, Field
from typing import List


class RecipeBase(BaseModel):
    titulo: str = Field(..., min_length=1, max_length=200, description="Título de la receta")
    instrucciones: str = Field(..., min_length=1, description="Instrucciones de preparación")


class RecipeCreate(RecipeBase):
    ingredient_ids: List[int] = Field(default_factory=list, description="IDs de los ingredientes necesarios")


class RecipeResponse(RecipeBase):
    id: int
    ingredient_ids: List[int] = Field(default_factory=list, description="IDs de los ingredientes asociados")

    class Config:
        from_attributes = True
