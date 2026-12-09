from fastapi import FastAPI

app = FastAPI(title="AWS Ops Sentinel Demo")

@app.get("/")
def root():
    return {"message": "AWS Ops Sentinel is running"}

@app.get("/health")
def health():
    return {"status": "healthy"}