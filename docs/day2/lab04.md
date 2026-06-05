## Session 4 -- Advanced Patterns & Showcase

**Notebook:** `QAADE5/M7/colab/04-advanced-patterns.ipynb`
**Learner doc:** `day2/04-advanced-patterns.md`

**Goal:** Learners extend their work with one advanced pattern, 2-3 volunteers showcase to the group.

---

### 14:50 -- Intro: three paths (10 mins)

Explain the options clearly -- learners pick ONE:

**Option A: Multi-Agent** -- two agents in sequence. Agent 1 generates, Agent 2 reviews/improves. Good for learners who want to see agents collaborating. The SQL generator/reviewer in the notebook is a working example to adapt.

**Option B: RAG** -- inject context (company standards, database schema, team rules) into the system prompt. Good for learners with concrete standards or schemas from their workplace.

**Option C: Production Polish** -- take their Session 3 tool and add error handling, input validation, history logging, save to file. Best option if time is short or they're not confident with the advanced patterns.

Nudge anyone who looks hesitant toward Option C -- it's the most immediately useful and guaranteed to succeed in 30 mins.

---

### 15:00 -- Build (20 mins)

Let them work. Circulate.

For Multi-Agent: the template in the notebook is solid, they mainly need to swap in their own agent types.

For RAG: the main work is writing the context document. Encourage them to use something real -- even a short schema or a few bullet points of team conventions.

For Production Polish: walk them through the class structure if needed -- some learners will find OOP unfamiliar.

---

### 15:20 -- Showcase prep (10 mins)

Ask for 2-3 volunteers. Give them 5 mins to test their demo once and clear error messages from the screen.

Brief the rest: they'll give feedback after each demo -- what's useful, what would make it better.

---

### 15:30 -- Showcase (10 mins)

Volunteers demo one at a time. Suggested structure (keep it tight):
- What did you build and what does it do? (30 secs)
- Live demo (2-3 mins)
- Where would you use this at work? (30 secs)

Keep peer feedback brief -- one observation each, not a discussion.

---

### Watch for

- Learner starting Multi-Agent from scratch rather than adapting the example -- redirect them to the notebook template
- Demo running into an error -- have them run the cell once before presenting
- Showcase running long -- keep it to 3 volunteers max, cut to reflection if needed

---

### 15:40 -- Reflection (EVAL block)
