# The Bigger Picture: How Many Models Are Out There?

**Module 7 - Day 1, ahead of the Foundry model catalogue**

Duration: ~40 minutes | Format: learner-led investigation and discussion

**Purpose:** before learners meet the ~11,000 models in the Foundry catalogue, give them the context that this is a curated slice of a far larger world. No ML background assumed.

Comes straight after the **What is a Model?** slides (code `WHAT-MODEL`), which cover what a model file actually is and where models come from - so learners already have that grounding going into the hook below.

---

## 1. The hook - guess the number (5 min, tutor-led into learner-led)

Ask out loud: **"The biggest open catalogue of these model files - how many do you think are in it?"**

Get them to commit to a number. They'll land in the low thousands. Write a couple of guesses up.

Then have them go to **huggingface.co/models** and find the real count. Let the gap do the work - it's getting on for **three million**, and still climbing fast.

Optional second beat: "Sort by most downloaded and look at the top one." It isn't a chatbot - it's a small model that turns sentences into numbers (`sentence-transformers/all-MiniLM-L6-v2`, about 80MB), pulled hundreds of millions of times a month. The thing the world uses most is the quiet plumbing, not the flashy stuff.

---

## 2. The investigation (20 min, learner-led)

**The task:** "Find a model you could imagine using for something real, open its model card, and decide - would you trust it?"

To decide, check four things on the card:

1. **What does it do?** The task it's built for - classifying text, summarising, turning text into numbers, and so on.
2. **What's its licence?** Could you actually use it at work, or does the licence say no?
3. **Is it still looked after?** When was it last updated - recently, or abandoned two years ago?
4. **How big is it?** Could you realistically run it, or is it enormous?

These four are the real checks before anything goes near a pipeline. The model card is just documentation, which they already understand. Twenty minutes is enough to look at two or three and form a genuine view.

---

## 3. Making sense of it (15 min, tutor-led discussion)

A few learners share what they found and whether they'd trust it. Fish for the friction:

- "The best one had a licence I couldn't use."
- "It hadn't been touched in years."
- "It was far too big to run."

Once that friction is on the table, make the move that matters:

> This is why a catalogue like Foundry's ~11,000 exists. Out of nearly three million, someone has taken on the job of narrowing it to a set that's been brought in, hosted, and made ready to deploy - and stood behind. The gap isn't models missing. The gap is the work someone did so you don't have to check three million licences yourself.

That's the bridge into the Foundry catalogue - and it arrives feeling earned rather than asserted.

**Back-pocket prompts** (if the room is quiet):
- "Did anyone's best-looking model turn out to have a licence you couldn't use?"
- "How would you even start choosing between two models that do the same thing?"
- "Would you put the one you picked into something real at work? What's stopping you?"

---

## Timing at a glance

| Segment | Time | Mode |
|---|---|---|
| Guess the number | 5 min | Tutor into learner |
| Investigation | 20 min | Learner-led |
| Making sense of it | 15 min | Tutor-led discussion |

Runs slightly over 40; the guess and the share-back flex to fit. Add ~10 min for the `WHAT-MODEL` slides that now precede this.

## Numbers you can stand behind

- Hugging Face: getting on for three million models, still climbing (mid-2026 snapshots ~2.9M).
- Most-downloaded model is an ~80MB embedding model, not an LLM - the RAG/search plumbing.
- Foundry catalogue: around 11,000 models (Microsoft's own docs say "10,000+ open-source and partner models, ~50 new each month").
