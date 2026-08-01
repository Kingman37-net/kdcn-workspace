#!/usr/bin/env python3
"""
KDCN37K AI Agent – Basic Assistant
"""
import os
from groq import Groq

client = Groq(api_key=os.environ.get("GROQ_API_KEY"))

def ask_groq(prompt):
    chat_completion = client.chat.completions.create(
        messages=[{"role": "user", "content": prompt}],
        model="llama3-70b-8192",
    )
    return chat_completion.choices[0].message.content

if __name__ == "__main__":
    print("🤖 KDCN37K AI Agent")
    print("Type 'exit' to quit.")
    while True:
        user_input = input("You: ")
        if user_input.lower() == "exit":
            break
        response = ask_groq(user_input)
        print(f"AI: {response}")
