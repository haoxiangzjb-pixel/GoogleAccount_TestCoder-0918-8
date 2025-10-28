from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Example request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    A sample POST endpoint that accepts item data and returns processed information.
    """
    item_dict = item.dict()
    item_dict["id"] = str(uuid.uuid4())  # Generate a random ID
    item_dict["message"] = f"Item {item.name} has been created successfully!"
    return item_dict

# Additional sample endpoint
@app.post("/data/")
async def receive_data(data: dict):
    """
    A generic POST endpoint that accepts any JSON data.
    """
    return {
        "received_data": data,
        "status": "success",
        "message": "Data received successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)