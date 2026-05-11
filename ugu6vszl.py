from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()


class Item(BaseModel):
    name: str
    value: int | None = None


@app.post("/endpoint")
async def create_item(item: Item):
    return {"message": "Item received", "data": item}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
