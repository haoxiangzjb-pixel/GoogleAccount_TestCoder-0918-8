from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uvicorn

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    A sample POST endpoint that accepts item data and returns it with an ID
    """
    item_dict = item.dict()
    item_dict.update({"id": 123})
    return item_dict

# For testing purposes
if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)