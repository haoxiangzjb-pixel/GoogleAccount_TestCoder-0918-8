from fastapi import FastAPI
import uvicorn
from typing import Optional
from pydantic import BaseModel

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

# POST endpoint
@app.post("/items/")
async def create_item(item: Item):
    """
    A sample POST endpoint that receives item data and returns it with an ID
    """
    item_dict = item.dict()
    item_dict.update({"id": 123})  # In a real app, you'd generate a real ID
    return item_dict

# Health check endpoint
@app.get("/")
def read_root():
    return {"message": "FastAPI POST endpoint is running!"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)