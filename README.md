# AI ChatGPT Clone (Full-Stack)

A full-stack AI chat web application built with React, Python Flask, MySQL (Docker), and the Google Gemini API.

## GitHub Repository
https://github.com/mariab306/chatgpt-clone

## Tech Stack
- **Frontend:** React (Vite SPA), React Router, Custom CSS
- **Backend:** Python Flask REST API
- **Database:** MySQL 8.0 (Docker)
- **AI Integration:** Google Gemini API (`google-genai`)

## Setup & Run Instructions

### 1. Start the MySQL Database
```bash
docker-compose up -d
```

### 2. Start the Python Flask Backend
```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```
Create a `backend/.env` file with your database credentials and `GEMINI_API_KEY`, then run:
```bash
python app.py
```

### 3. Start the React Frontend
```bash
cd frontend
npm install
npm run dev
```
