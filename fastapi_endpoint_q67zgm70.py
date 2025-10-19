from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

# Define a request model
class Item(BaseModel):
    name: str
    description: Optional[str] = None
    value: float

# Define a response model
class ItemResponse(BaseModel):
    id: str
    name: str
    description: Optional[str] = None
    value: float
    message: str = "Item created successfully"

@app.post("/items/", response_model=ItemResponse)
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a response with a generated ID
    """
    # Generate a random ID for the item
    item_id = str(uuid.uuid4())
    
    # Create response object
    response = ItemResponse(
        id=item_id,
        name=item.name,
        description=item.description,
        value=item.value
    )
    
    return response

# Additional POST endpoint for demonstration
@app.post("/data/")
async def receive_data(data: dict):
    """
    Generic POST endpoint that accepts any JSON data
    """
    return {
        "received_data": data,
        "status": "success",
        "message": "Data received successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)