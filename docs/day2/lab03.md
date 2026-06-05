## Session 3 -- Tool-Using Agents

**Notebook:** `QAADE5/M7/colab/03-tool-using-agents.ipynb`
**Learner doc:** `day2/03-tool-using-agents.md`

**Goal:** Everyone has a working code-generating tool by 14:20.

---

### 13:20 -- Intro: what is a tool-using agent? (10 mins)

Frame the shift clearly: Sessions 1-2 were about conversation. Session 3 is about production -- agents that generate deliverables you can actually use.

---

### 13:30 -- Trainer demo: SQL generator (10 mins)

Run the `generate_sql_query()` function on screen. Show the output is clean SQL, no markdown, ready to paste into a database. Let learners suggest the second example's requirements.

---

### 13:40 -- Build your tool (40 mins)

Learners choose one option:

- **Data Quality Validation Generator** -- generates pandas validation code
- **SQL Query Explainer** -- takes a query, returns line-by-line explanation
- **ETL Pipeline Pseudocode Generator** -- requirements in, pipeline steps out
- **Data Type Converter** -- generates code to convert between formats
- **Test Data Generator** -- generates Python to produce realistic sample data

**First 30 mins:** Get the function working. Use the template -- don't invent a new structure. Test with 3 scenarios.

**Last 20 mins:** Add error handling (empty inputs, API errors), then an interactive interface if time allows.

Circulate during the build -- the most common stumbling block is the system prompt being too vague. If the output is noisy (lots of explanation when you just want code), prompt them to add "Output ONLY the code, no explanations" to their system prompt.

---

### 14:20 -- Review and discussion (10 mins)

Quick round: what did you build, show the output.

Ask: what would make this tool good enough to use in your actual job tomorrow?

---

### Watch for

- System prompt too vague -- output will be wordy rather than clean code
- Learner testing with invented scenarios rather than real ones -- push them to use actual work data
- Skipping the `.replace('```python', '')` cleanup step -- output will include markdown fences and won't be usable

---

### 14:30 -- Break
