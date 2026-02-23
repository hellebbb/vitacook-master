from pydantic import BaseModel, Field


class IngredientBase(BaseModel):
    nombre: str = Field(..., min_length=1, max_length=100, description="Nombre del ingrediente")
    cantidad: float = Field(..., ge=0, description="Cantidad disponible del ingrediente")


class IngredientCreate(IngredientBase):
    pass


class IngredientUpdate(BaseModel):
    nombre: str | None = Field(None, min_length=1, max_length=100)
    cantidad: float | None = Field(None, ge=0)


class IngredientResponse(IngredientBase):
    id: int

    class Config:
        from_attributes = True
