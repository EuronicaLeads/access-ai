# AccessAI — Plain-Language Document & Action Simplifier

Built for **AI For All** (Team Tech4hack / Serverpod Hackathon).

## What It Does
AccessAI makes complex government notices, medical instructions, legal clauses, and study materials accessible to everyone by:
- Translating dense jargon into **plain-language summaries** (`Simple` and `Ultra-Simple` reading levels)
- Extracting **numbered action checklists**, **deadlines**, and **key amounts/numbers**
- Supporting **English, Hinglish, Hindi, and Spanish** framing + **Read Aloud (Web Speech API)**
- Caching repeated queries via Serverpod cache and persisting history in **PostgreSQL**

## Architecture
- `access_ai_server`: Serverpod 4.2.0 Dart backend (`AccessAiEndpoint`, `Simplification` PostgreSQL model, web UI & JSON API routes)
- `access_ai_client`: Auto-generated Serverpod Dart client
- `access_ai_flutter`: Companion Flutter client app
