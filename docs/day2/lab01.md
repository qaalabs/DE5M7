## Session 1 -- Setup & First LLM Call

**Notebook:** `QAADE5/M7/colab/01-first-llm-call.ipynb`
**Learner doc:** `day2/01-first-llm-call.md`

**Goal:** Everyone has a working conversational agent by 10:40.

---

### 9:50 -- Open notebook (10 mins)

Share the notebook (Colab link or via GitHub at `ingwaneorg/ingwanelabs`).

Learners: File -> Save a copy in Drive. **Do not let them skip this** -- they'll lose work.

---

### 10:00 -- API key setup (10 mins)

Walk through together on screen share:

1. Open `aistudio.google.com` -- sign in with Google account
2. Get API key -> Create API key in new project
3. Copy key (starts `AIza...`)
4. Back in Colab: key icon (left sidebar) -> Add new secret
   - Name: `GEMINI_API_KEY`
   - Toggle notebook access ON

Run the verify cell together -- everyone should see `Key found!`

**Common issue:** popup asking to authorise access -- tell them to accept it.

---

### 10:10 -- First LLM call (10 mins)

Run the setup cells together (install, import, configure, create model instance).

Then `generate_content("Explain what a data warehouse is in one sentence")` -- run together, everyone sees a response.

**This is the moment.** Make sure everyone succeeds before moving on.

---

### 10:20 -- Experiment (10 mins)

Learners change the prompt to a data engineering question from their own work.

Let them run it a few times. Encourage variety -- SQL, ETL, data quality, pipeline design.

---

### 10:30 -- Conversational agent (10 mins)

Walk through Part 3: start a chat, send two messages, show how the second response references the first.

Then Part 4: run the interactive chat loop. Let them have a 5-minute conversation with their agent.

Challenge: test memory with the 3-step customers table sequence from the notebook.

---

### Watch for

- Learner still viewing the original (not their copy) -- they can't run cells
- API key secret not toggled on -- verify cell will fail
- Running cells out of order -- model not configured yet

---

### 10:40 -- Break
