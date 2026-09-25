#!/usr/bin/env python3
"""
KDCN AI Worker Generator
Bundles the brain + system prompt into a deployable Cloudflare Worker
"""

import os
import json

BRAIN_FILE = "Compiled/kdcn_brain_v1.txt"
PROMPT_FILE = "System-Prompts/web_chat.txt"
OUTPUT_FILE = "Workers/kdcn-ai-worker.js"

def read(path):
    with open(path, 'r', encoding='utf-8') as f:
        return f.read()

def main():
    print("🔧 Generating KDCN AI Worker...")

    brain = read(BRAIN_FILE)
    system_prompt = read(PROMPT_FILE)

    # Combine system prompt + brain as the AI's context
    full_context = system_prompt + "\n\n" + "=" * 80 + "\n" + "KDCN KNOWLEDGE BASE\n" + "=" * 80 + "\n\n" + brain

    # Escape for JS template literal
    escaped = full_context.replace("\\", "\\\\").replace("`", "\\`").replace("${", "\\${")

    worker_code = '''/**
 * KDCN AI Agent Worker
 * Kingman Digital Cyber Network
 *
 * Proxies chat requests to Google Gemini 2.0 Flash
 * Embeds full KDCN knowledge base (15,425 words) as system context
 */

const KDCN_CONTEXT = `''' + escaped + '''`;

export default {
  async fetch(request, env) {
    // CORS preflight
    if (request.method === "OPTIONS") {
      return new Response(null, {
        headers: {
          "Access-Control-Allow-Origin": "*",
          "Access-Control-Allow-Methods": "POST, OPTIONS",
          "Access-Control-Allow-Headers": "Content-Type",
        },
      });
    }

    if (request.method !== "POST") {
      return new Response("Method not allowed", { status: 405 });
    }

    try {
      const { messages } = await request.json();

      if (!Array.isArray(messages) || messages.length === 0) {
        return jsonResponse({ error: "Invalid messages array" }, 400);
      }

      // Keep last 10 turns for context
      const recent = messages.slice(-10);

      // Gemini API endpoint
      const url = `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash-exp:generateContent?key=${env.GEMINI_API_KEY}`;

      // Build contents: first the KDCN context as a user message, then the conversation
      const contents = [
        {
          role: "user",
          parts: [{ text: "You are the KDCN AI Assistant. Here is your complete knowledge base:\\n\\n" + KDCN_CONTEXT }]
        },
        {
          role: "model",
          parts: [{ text: "Karibu! I'm the KDCN AI Assistant. I have full knowledge of Kingman Digital Cyber Network's services, pricing, packages, and operations. How can I help you today?" }]
        },
        ...recent.map(m => ({
          role: m.role === "assistant" ? "model" : "user",
          parts: [{ text: m.content }]
        }))
      ];

      const body = {
        contents,
        generationConfig: {
          temperature: 0.7,
          maxOutputTokens: 700,
          topP: 0.9,
          topK: 40
        },
        safetySettings: [
          { category: "HARM_CATEGORY_HARASSMENT", threshold: "BLOCK_ONLY_HIGH" },
          { category: "HARM_CATEGORY_HATE_SPEECH", threshold: "BLOCK_ONLY_HIGH" },
          { category: "HARM_CATEGORY_SEXUALLY_EXPLICIT", threshold: "BLOCK_ONLY_HIGH" },
          { category: "HARM_CATEGORY_DANGEROUS_CONTENT", threshold: "BLOCK_ONLY_HIGH" }
        ]
      };

      const res = await fetch(url, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(body)
      });

      if (!res.ok) {
        const err = await res.text();
        console.error("Gemini error:", err);
        return jsonResponse({
          reply: "⚠️ I'm having trouble right now. Please try again or contact us at info@kingmandigital.co.ke",
          error: err
        }, 200);
      }

      const data = await res.json();
      const reply = data?.candidates?.[0]?.content?.parts?.[0]?.text
        || "I couldn't generate a response. Please try again.";

      return jsonResponse({ reply }, 200);

    } catch (err) {
      console.error("Worker error:", err);
      return jsonResponse({
        reply: "⚠️ Connection issue. Please try again or contact info@kingmandigital.co.ke",
        error: err.message
      }, 200);
    }
  }
};

function jsonResponse(data, status) {
  return new Response(JSON.stringify(data), {
    status,
    headers: {
      "Content-Type": "application/json",
      "Access-Control-Allow-Origin": "*"
    }
  });
}
'''

    os.makedirs("Workers", exist_ok=True)
    with open(OUTPUT_FILE, 'w', encoding='utf-8') as f:
        f.write(worker_code)

    size_kb = len(worker_code) / 1024
    print(f"✅ Worker generated: {OUTPUT_FILE}")
    print(f"📊 Size: {size_kb:.1f} KB")
    print(f"🎯 Ready to deploy to Cloudflare Workers")

if __name__ == "__main__":
    main()
