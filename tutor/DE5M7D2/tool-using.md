## What is a Tool-Using Agent?

So far: agents that chat -- you ask, they answer

Tool-using agent: produces something -- a SQL query, a validation script, a pipeline design

Core pattern: structured input in → LLM processes it → clean, usable output out. The "tool" is the function itself.

**Ask the group:**
"Think of something repetitive at work -- same SQL query type, same validation checks, explaining the same logic to new starters. What if you could describe it in plain English and get working code back?"

Land the point: yesterday in Microsoft Foundry you were using someone else's tool. Today you're building your own. And it's just a Python function.
