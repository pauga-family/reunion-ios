---
name: pr-description
description: Writes pull request descriptions. Use when creating a PR, writing a PR, or when the user asks to summarize changes for a pull request.
---
---
When writing a PR description:
1. Run `git diff main...HEAD` to inspect all changes on the current branch.
2. Read the surrounding code context rather than working strictly off the raw diff hunks.
3. Structure the PR body using a clear, consistent template as defined in the project's .git folder:
   - **Summary:** A link to the ticket on the Github Project. A brief(1-3 sentences) summary of the changes focused on .
   - **What Changed:** Bulleted list of key technical changes bullets should be short and to the point. An example is - Updated `UserService` with a new method called `doSomething()` that does something.
   - The PR template has #Screenshots and #Testing sections.
      - If there are UI changes, these should be added by the developer and not any AI agents.
      - The `Ran on simulator/device` check should be completed by the engineer
   - Unit tests added should follow the same format as `What Changed` bullets. They should be short, covering which test class was updated and what tests were added.
4. Avoid generic AI fluff ("delve", "testament to", or overly padded prose).
5. Do not automatically create or push the PR without asking for confirmation. Output the entire format in the prompt chat for the developer to review.
