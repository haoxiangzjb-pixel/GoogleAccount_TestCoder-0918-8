from fastapi import FastAPI

app = FastAPI()

@app.post("/endpoint")
async def post_endpoint(data: dict):
    return {"received": data}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
