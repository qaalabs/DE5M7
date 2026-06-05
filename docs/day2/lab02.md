## Session 2 -- Specialised Agents with System Prompts

**Notebook:** `QAADE5/M7/colab/02-specialised-agents.ipynb`
**Learner doc:** `day2/02-specialised-agents.md`

**Goal:** Everyone has a working specialised agent with few-shot examples by 12:10.

---

### 11:00 -- Intro: what is a system prompt? (10 mins)

Explain the concept: a system prompt tells the LLM who it is, what it knows, how to respond.

Frame it as a "job description" for the agent. Contrast with Session 1 where the model had no instructions.

---

### 11:10 -- Demo: generic vs specialised (10 mins)

Run the two cells in Part 1 of the notebook side by side -- same question, two models.

Point out what changes: the specialised agent asks for context, gives code, uses the right terminology.

**Key message:** the code is identical -- the only difference is `system_instruction`.

---

### 11:20 -- Build your agent (30 mins)

Learners choose one agent type and fill in the template. Give them the options clearly:

- SQL Query Helper
- Data Quality Checker
- ETL Troubleshooting Assistant
- Database Design Advisor
- Python/pandas Helper

**Nudge:** push them toward something from their actual job, not a hypothetical.

Let them test with 3-5 questions from their own work. Circulate -- if someone is stuck on what to ask, help them think of a real task they did recently.

---

### 11:50 -- Enhance with examples (20 mins)

Walk through the before/after demo in Part 3 first (2 mins), then let learners add examples to their own prompt.

Goal: 1-2 examples added, then run the comparison cell. Most learners will see a noticeable difference.

---

### 12:10 -- Compare and discuss (10 mins)

Quick round: what agent did you build, what surprised you?

Ask one learner to show their before/after comparison on screen if anyone is willing.

---

### Watch for

- Learner copying the example SQL prompt without adapting it -- prompt them to change it
- System prompt too vague ("be helpful") -- guide them to add specifics
- Learner skipping the examples section -- it's where the biggest improvement comes from

---

### 12:20 -- Lunch
