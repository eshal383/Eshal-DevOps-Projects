## README.md

README.md is the File that explains how the Code works

## Here's the way our Code is designed to work:

Browser

  ↓

Frontend ECS Service

  ↓

(ALB DNS)

  ↓

Backend ECS Service

## If BE is down:
👉 FE displays: ❌ Backend Not Reachable

## Backend
Runs on Port "8080"

Is supposed to be attached with a ALB

The Health check path for BE is "/health"

## Frontend
Fetches the data from BE using the ALB DNS (frontend/src/App.js - Line 3)

Runs on Port 80

Fetches data from BE on port 80 as well (the ALB listens to FE on Port 80 but when talking to the BE, it uses Port 8080)

## FE --> BE Connection, thing to notice:
We are not hardcoding the ALB DNS into our app's Code

We are using an Enviornment Variable fro storing our ALB DNS.
when creating you Frontend ECS Task Definition; add an Env Variable:
```
REACT_APP_BACKEND_URL = http://<YOUR_ALB_DNS>
```

## Things to Consider
Make sure to use Fargate ECS. And use "us-west-1" region for deploying everything