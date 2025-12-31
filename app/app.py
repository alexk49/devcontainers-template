from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def read_root():
    return {"status": "ok"}


@app.get("/hi")
def say_hi():
    return {"status": "ok"}


@app.get("/bye")
def say_bye():
    return {"status": "ok"}
