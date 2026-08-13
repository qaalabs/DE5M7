# Module 7 - AI Agents for Data Engineering
# Session 5 (Bonus): Breaking Free from Colab

## Why This Matters

Everything so far has run inside a Colab notebook. That's fine for learning, but no real system runs in a notebook -- production code runs as a script, in a container, on a schedule, or behind an API.

The good news: your Session 4 **Production Polish** agent is already almost there.

---

## Look at What You Already Built

Compare the three Session 4 options:

- **Option A (Multi-Agent)** and **Option B (RAG)** used `display(Markdown(...))` to render nice output -- that's a Jupyter/Colab-only trick.
- **Option C (`ProductionSQLGenerator`)** used plain `print()` everywhere.

That wasn't an accident. "Production-ready" means the code doesn't depend on a notebook to display its output. If you built Option C, you can lift the class out of the notebook and run it from a terminal with almost no changes.

---

## Step 1: Set Up a Local Project

You'll need Python 3.10+ installed. Then, in a terminal:

```bash
mkdir sql-agent && cd sql-agent
python3 -m venv venv
source venv/bin/activate      # Windows: venv\Scripts\activate

pip install google-generativeai python-dotenv
```

---

## Step 2: Store Your API Key Outside Colab

In Colab, the key came from `userdata.get('GEMINI_API_KEY')`. Locally, there's no secrets manager built into the notebook, so instead you keep the key in a `.env` file that never gets committed to git:

```
# .env
GEMINI_API_KEY=your-key-here
```

**Add `.env` to `.gitignore`** -- an API key in a public repo will get scraped and abused within minutes.

---

## Step 3: The Script

Save this as `production_sql_generator.py`. It's the same class from the notebook -- the only changes are the setup block at the top:

```python
import os
import json
from datetime import datetime

from dotenv import load_dotenv
import google.generativeai as genai

load_dotenv()
genai.configure(api_key=os.environ["GEMINI_API_KEY"])

LLM_MODEL = "gemini-2.5-flash-lite"
TEMPERATURE = 0.7


class ProductionSQLGenerator:
    """
    Production-ready SQL generator with error handling and logging.
    """

    def __init__(self):
        system_prompt = """You are a SQL Query Generator.
        Generate ONLY SQL queries with no explanations.
        Use standard SQL syntax."""

        self.model = genai.GenerativeModel(
            LLM_MODEL,
            generation_config=genai.GenerationConfig(temperature=TEMPERATURE),
            system_instruction=system_prompt
        )
        self.history = []

    def generate(self, requirements):
        """
        Generate SQL with error handling and logging.
        """
        if not requirements or len(requirements.strip()) < 5:
            return {"error": "Requirements too short. Please provide more details."}

        try:
            response = self.model.generate_content(requirements)
            sql = response.text.strip()
            sql = sql.replace('```sql', '').replace('```', '').strip()

            self.history.append({
                "timestamp": datetime.now().isoformat(),
                "requirements": requirements,
                "sql": sql
            })

            return {"success": True, "sql": sql}

        except Exception as e:
            error_msg = f"Generation failed: {str(e)}"
            self.history.append({
                "timestamp": datetime.now().isoformat(),
                "requirements": requirements,
                "error": error_msg
            })
            return {"error": error_msg}

    def show_history(self, n=5):
        """
        Show last n queries.
        """
        recent = self.history[-n:]
        for i, entry in enumerate(recent, 1):
            print(f"\n{i}. {entry['timestamp']}")
            print(f"Requirements: {entry['requirements'][:50]}...")
            if 'sql' in entry:
                print(f"SQL: {entry['sql'][:80]}...")
            else:
                print(f"Error: {entry['error']}")

    def save_history(self, filename="sql_history.json"):
        """
        Save conversation history to file.
        """
        with open(filename, 'w') as f:
            json.dump(self.history, f, indent=2)
        print(f"✓ History saved to {filename}")


if __name__ == "__main__":
    generator = ProductionSQLGenerator()

    result = generator.generate("Get all active customers from London")
    if result.get('success'):
        print("✓ Generated SQL:")
        print(result['sql'])
    else:
        print("✗ Error:", result['error'])

    print("\n" + "=" * 80 + "\n")

    result = generator.generate("sql")
    if result.get('success'):
        print("✓ Generated SQL:")
        print(result['sql'])
    else:
        print("✗ Error:", result['error'])

    print("\n" + "=" * 80 + "\n")

    generator.show_history()
```

---

## Step 4: Run It

```bash
python production_sql_generator.py
```

Same output you saw in Colab -- except now it's a file you can put under version control, schedule with cron, wrap in an API, or ship in a container.

---

## What Actually Changed?

| Colab | Local script |
|---|---|
| `userdata.get('GEMINI_API_KEY')` | `load_dotenv()` + `os.environ["GEMINI_API_KEY"]` |
| `display(Markdown(x))` | `print(x)` |
| Runs in a browser tab | Runs anywhere Python runs |

Two lines. Everything else -- the class, the prompt, the error handling -- is identical.

---

## 🎯 Try It Yourself

If you built Option A or B instead of Option C, port that one across:

- Swap every `display(Markdown(x))` for `print(x)`
- Move the API key into `.env` as shown above
- Everything else copies straight across

**Where next:** the same class works behind a Flask/FastAPI endpoint, as a scheduled batch job, or inside a Docker container -- the notebook was training wheels, this is the bike.
