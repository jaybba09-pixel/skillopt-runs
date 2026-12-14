---
name: general-systematic-debugging
description: Use for any problem — video render fail, API error, routine breaking, money leak, app crash. Root cause before fixes.
---
# General Systematic Debugging
**Iron Law: NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST.** Symptom fixes are failure.
## Phases
1. **Reproduce.** Make the problem happen reliably. Note exact inputs, time, error text. If you cannot reproduce, gather evidence until you can.
2. **Isolate.** Change one variable at a time. Narrow where it breaks: which step, which input, which service.
3. **Root cause.** State the cause with evidence. "Probably X" is a hypothesis; test it before believing it.
4. **Fix.** Smallest change that addresses the cause. Keep the core feature working.
5. **Verify.** Reproduce again: problem gone, nothing else broken. Report both.
## Rules
- Read error messages fully before acting. Exact error text is evidence.
- Past failure is a snapshot, not a verdict: retest fresh before declaring something dead.
- One change at a time; if you change three things, you learned nothing.
- Two failed fixes: stop, re-investigate from Phase 1, do not stack guesses.
## Red Flags
| Thought | Reality |
| "Just retry, it will work" | Retry without cause is gambling. |
| "Fix the symptom quickly" | Symptom returns. Find cause. |
| "It worked yesterday" | Snapshot. Retest now. |
