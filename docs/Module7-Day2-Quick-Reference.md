# Module 7 Day 2 - AI Agents Quick Reference
**Date:** Tomorrow (5 learners)
**Focus:** Building AI agents with Google Colab + Gemini API

---

## 🎯 Learning Objectives
By end of day, learners will:
- Build conversational AI agents from scratch
- Create specialised data engineering agents
- Generate code using tool-using agents
- Understand practical applications in their work

---

## 📚 Resources You Have

### Jupyter Notebooks (all .ipynb files)
1. **01-first-llm-call.ipynb** - Session 1
2. **02-specialized-agents.ipynb** - Session 2  
3. **03-tool-using-agents.ipynb** - Session 3

### How to Use Notebooks
**Option A - Direct Colab Share (Fastest):**
1. Upload notebooks to your Colab
2. Share → Get link → "Anyone with link can view"
3. Learners: Click link → File → Save a copy in Drive

**Option B - GitHub (Best Practice):**
1. Push to `ingwaneorg/ingwanelabs` under `module7-ai-agents/`
2. Learners: Colab → File → Open notebook → GitHub tab
3. Enter: `ingwaneorg/ingwanelabs`
4. Select notebook → Save copy

---

## ⏰ Session Structure

### Welcome (9:30-9:50) - 20 mins
- Yesterday's debrief (AI Foundry issues)
- Today's plan (hands-on building)
- Show day structure
- Set expectations (free tier API, save notebooks)

### Session 1 (9:50-10:40) - 50 mins
**Goal:** Everyone makes first LLM call and builds conversational agent

**Part 1: Setup (10 mins)**
- Open Colab
- Get Gemini API key from aistudio.google.com (FREE, no billing)
- Store securely in Colab secrets

**Part 2: First LLM Call (15 mins)**
- Simple API call
- Everyone succeeds
- Experiment with different questions

**Part 3: Conversational Agent (25 mins)**
- Add conversation history
- Build interactive chat
- Test memory/context

**Success:** Everyone has working agent

### Break (10:40-11:00)

### Session 2 (11:00-12:15) - 75 mins
**Goal:** Specialised agents with system prompts

**Part 1: System Prompts (20 mins)**
- Compare generic vs specialized
- Show how prompts shape behaviour

**Part 2: Build Your Agent (30 mins)**
Learners choose one:
- SQL Query Helper
- Data Quality Checker
- ETL Troubleshooting Assistant
- Database Design Advisor
- Python Data Processing Helper

**Part 3: Enhance with Examples (25 mins)**
- Add few-shot examples
- Compare before/after
- Test improvements

**Success:** Working specialised agent

### Lunch (12:15-13:15)

### Session 3 (13:15-14:30) - 75 mins
**Goal:** Tool-using agents that generate code

**Part 1: Demo SQL Generator (20 mins)**
- Show function wrapper around LLM
- Generate actual SQL code
- Clean output

**Part 2: Build Your Tool (35 mins)**
Options:
- Data Quality Code Generator
- SQL Query Explainer
- ETL Pipeline Generator
- Data Type Converter
- Test Data Generator

**Part 3: Test & Refine (20 mins)**
- Real scenarios from work
- Error handling
- Production-ready features

**Success:** Working code generator

### Break (14:30-14:50)

### Session 4 (14:50-15:50) - 60 mins
**Goal:** Advanced features + showcase

**Part 1: Enhancement (30 mins)**
Learners choose:

**Option A: Multi-Agent System**
```python
# Two agents working together
generator = genai.GenerativeModel(
    system_instruction="Generate SQL queries"
)
reviewer = genai.GenerativeModel(
    system_instruction="Review and optimize SQL"
)

# Workflow
requirements = input("What query?")
sql = generator.generate_content(requirements).text
review = reviewer.generate_content(f"Review: {sql}").text
```

**Option B: RAG Pattern**
```python
# Add context/documentation
context = """Company standards, best practices..."""

system_prompt = f"You are X. Follow: {context}"
model = genai.GenerativeModel(system_instruction=system_prompt)
```

**Option C: Polish Existing**
- Better error handling
- Save conversations
- Help menus
- Professional interface

**Part 2: Showcase (25 mins)**
- Each person demos (5 mins × 5 people)
- Show agent + use case
- Peer feedback

**Part 3: Reflection (5 mins)**
- Workplace applications
- What next?
- Better than AI Foundry?

### Wrap-up (15:50-16:00) - 10 mins

---

## 🔑 Key Setup Information

### Gemini API Setup (FREE)
1. Go to: aistudio.google.com
2. Sign in with Google account
3. Click "Get API key" → "Create API key in new project"
4. Copy key (starts with "AIza...")
5. In Colab: Key icon (left sidebar) → Add secret
   - Name: `GEMINI_API_KEY`
   - Value: paste key
   - Enable notebook access

**Important:** 
- NO credit card needed
- NO billing setup needed
- Free tier: 60 requests/min, 1500/day
- Perfect for classroom use

### Cost If You Use Your Own Key
- With 5 learners, moderate usage: £2-5 for whole day
- Gemini Flash is cheapest, perfectly adequate
- You can monitor usage in real-time

---

## 💡 Teaching Tips

### Why This Works Better Than AI Foundry
- Hands-on building vs passive watching
- Everyone creates something tangible
- No technical barriers ("didn't load")
- Feels cutting-edge and exciting
- Aligns with learner-centred principles

### Engagement Strategies
- Start each session with working demo
- Give time to experiment
- Real scenarios from their work
- Build → Test → Improve cycle
- Peer sharing at end

### Common Issues & Solutions

**"I can't get the API key"**
- Walk through together on screen share
- Check they're signed into correct Google account

**"My code doesn't run"**
- Check they saved a copy (not viewing original)
- Verify API key secret is enabled
- Run cells in order

**"I don't know what to build"**
- Provide clear options/templates
- Connect to their actual work
- Start simple, add complexity

**"API calls are slow"**
- Normal - it's calling external service
- Free tier can have rate limits
- Have them work on prompts while waiting

---

## 📊 Learning Principles Coverage

1. **Learner-centred** ✓
   - They choose which agent to build
   - Their work scenarios
   - Self-paced within structure

2. **Stretch and challenge** ✓
   - Move from simple → complex
   - Production-ready tools
   - Advanced patterns in Session 4

3. **Assessment for learning** ✓
   - Working agents = tangible progress
   - Each session builds on last
   - Showcase demonstrates mastery

4. **Applied connections** ✓
   - Real data engineering tasks
   - Workplace scenarios
   - Immediately useful tools

5. **Recognising differences** ✓
   - Multiple agent options
   - Choose complexity level
   - Support individual needs

6. **Professional etiquette** ✓
   - Production-ready code
   - Best practices
   - Professional workflows

---

## 🎯 Success Criteria

### By End of Day 2:
- ✓ Every learner has working Gemini API access
- ✓ Everyone built at least 3 agents
- ✓ Each person created code-generating tool
- ✓ Learners can explain how agents work
- ✓ Can articulate workplace applications

### Red Flags:
- ❌ Learners watching you instead of building
- ❌ Technical barriers preventing progress
- ❌ No tangible outputs by end of sessions
- ❌ Can't explain what they built

---

## 🔄 Pivot Options

### If Moving Too Fast:
- Spend more time in Session 1
- Skip advanced features in Session 4
- More time for testing/refinement

### If Moving Too Slow:
- Provide more complete starter code
- Reduce number of agent options
- Combine Sessions 3 & 4

### If API Issues:
- Use one shared key (your paid account)
- Reduce API calls, more discussion
- Focus on understanding concepts

---

## 📝 Homework/Follow-up

**Encourage learners to:**
1. Save all notebooks to Drive
2. Continue experimenting with free tier
3. Build agent for actual work task
4. Share with team members

**Next module connection:**
- These skills apply to any AI API
- Understanding of LLM capabilities
- Prompt engineering fundamentals
- Production tool building

---

## 🚀 To Continue in New Chat

**If this chat fills up, start new chat with:**

"I'm teaching Module 7 Day 2 on AI Agents for data engineering apprentices. I have three Colab notebooks ready:
- 01-first-llm-call.ipynb
- 02-specialized-agents.ipynb  
- 03-tool-using-agents.ipynb

I need help with [specific question]. Here's my session structure:
- 9:30-9:50: Welcome
- 9:50-10:40: Session 1 (50 mins)
- 11:00-12:15: Session 2 (75 mins)
- 13:15-14:30: Session 3 (75 mins)
- 14:50-15:50: Session 4 (60 mins)

Can you help me with [specific need]?"

---

## 📞 Emergency Contacts

**If completely stuck:**
- Google Gemini API docs: ai.google.dev
- Colab help: Research.google.com/colaboratory
- Your GitHub repo: github.com/ingwaneorg/ingwanelabs

**Backup plan if Gemini unavailable:**
- OpenAI API (but requires billing)
- Anthropic Claude API (same)
- Focus on concepts, manual demos

---

## ✅ Pre-Session Checklist

**Tonight:**
- [ ] Upload notebooks to Colab OR push to GitHub
- [ ] Get share links OR verify GitHub paths
- [ ] Test one notebook yourself with your API key
- [ ] Prepare day structure slide/doc
- [ ] Have backup examples ready

**Tomorrow morning (before 9:30):**
- [ ] Share notebook links in chat
- [ ] Have aistudio.google.com ready to show
- [ ] Test screen share works
- [ ] Colab open in your browser
- [ ] Example API key setup ready

---

## 🎉 Remember

**This will work because:**
- Colab removes technical barriers
- Free API removes cost barriers
- Hands-on building drives engagement
- Immediate, tangible results
- Genuinely useful for their work

**You've got this!**

The notebooks are solid, the structure is clear, and with 5 learners you can give individual attention when needed.

**Most important:** Let them BUILD. Resist urge to demo too much. Get them coding in first 20 minutes and keep them building all day.

Good luck! 🚀
