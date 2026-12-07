## Work ledger — write the work down as it happens, not when it ends

- For anything that spans more than a couple of steps, **open a ledger file before the work and
  update it as the work proceeds.** A record written at the end is written from memory, and memory
  is the thing that goes missing: a compaction, a crash, a closed terminal or a new session all
  take the conversation and leave the ledger. Use the Superpowers plan machinery for it
  (`superpowers:writing-plans`, and the `progress.md` shape the subagent-driven-development skill
  uses) rather than inventing a format.
- **What it holds, under its own headings:**
  - **Requested** — what the user actually asked for, in their own words. Not your paraphrase of
    it, because the paraphrase is where the drift starts.
  - **Done** — each item **with the date**, and what verified it. "Tested" with no command and no
    output is not a done item.
  - **Remaining** — including anything the user deferred.
  - **Done but wrong** — things that were finished and later turned out broken, with what the
    symptom was. This is the heading that saves the most time and the one most often missing,
    because nobody wants to write it.
  - **Decisions taken on the user's behalf** — the call, the reason, and what it costs if it is
    wrong, so the user can read them later and undo the ones they disagree with.
- **When the user defers something** — "skip it for now", "later", "leave that one" — it goes into
  **Remaining immediately**, in the same turn. A deferral that lives only in the conversation is a
  deferral that is lost, and the user believes it was recorded.
- **Put durable facts in session memory, not only in the ledger.** The ledger belongs to one piece
  of work; memory outlives it. Operational detail that would be expensive to rediscover — which
  host is reachable and which is production, which ssh alias answers, where a key file lives, what
  depends on what, a trap that cost an hour — belongs in a memory file the moment it is learned.
- **Never write a secret value into memory or into the ledger.** A memory file is plain markdown
  that is loaded into the context of every later session, and a ledger is often committed. Write
  the **pointer** — "the key is at `~/.smarine/.generic_key`", "the token is encrypted in the
  runner" — never the value. A credential belongs only where it already lives.
- **Delete it when the work is completely finished** — it is scaffolding like any other plan, and
  the *Specs* rule applies to it. But delete it only after it has been harvested: its durable facts
  moved into memory, and its record left in git history by the commits it describes. The ledger
  exists to carry work across a compaction, a crash or a new session; once there is nothing left to
  carry, the commits are the record and memory holds what outlives them. **A ledger that still
  lists open items is not finished work** — it stays until they close.
