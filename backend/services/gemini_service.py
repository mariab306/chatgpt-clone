import os
from google import genai
from google.genai import types
from dotenv import load_dotenv

load_dotenv()

client = genai.Client(api_key=os.getenv("GEMINI_API_KEY"))
MODEL = "gemini-3.5-flash-lite"
SYSTEM_INSTRUCTION = (
    "You are a helpful, clear, and concise AI assistant. "
    "Respond in plain text only without Markdown, asterisks, or bold symbols. "
    "Break your answer into short, well-spaced paragraphs separated by blank lines so it is easy to read."
)
def chat(history):
    contents = [
        types.Content(
            role=m["role"],
            parts=[types.Part(text=m["content"])]
        )
        for m in history
    ]
    response = client.models.generate_content(
        model=MODEL,
        contents=contents,
        config=types.GenerateContentConfig(
            system_instruction=SYSTEM_INSTRUCTION
        )
    )
    text = (response.text or "").strip()
    if not text:
        raise ValueError("Model returned an empty response")
    return text