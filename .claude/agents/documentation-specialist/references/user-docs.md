# User Documentation Reference

Load when: writing user manuals, product help documentation, help center articles, in-app guidance, onboarding flows for non-technical users, or any documentation where the audience isn't developers.

---

## THE SHIFT FROM DEVELOPER TO USER DOCS

| Developer Docs | User Docs |
|---|---|
| Assumes technical vocabulary | Defines or avoids technical terms |
| Reference-oriented | Task-oriented |
| "What does this do?" | "How do I accomplish my goal?" |
| Code examples | Screenshots and numbered steps |
| Organized by system structure | Organized by user tasks and workflows |
| Tolerates density | Requires visual breathing room |

---

## PLAIN LANGUAGE RULES

### Words to Avoid and Replacements

| Avoid | Use Instead |
|---|---|
| Utilize | Use |
| Functionality | Feature |
| Navigate to | Go to |
| Leverage | Use |
| Initiate | Start |
| Terminate | Stop / End |
| Subsequently | Then / Next |
| Prior to | Before |
| In order to | To |
| Due to the fact that | Because |
| At this point in time | Now |
| In the event that | If |

### Sentence Structure
- **Short sentences**: 15–20 words maximum for instructions
- **One idea per sentence**: Don't chain conditions and actions
- **Active voice**: "Click Save" not "The Save button should be clicked"
- **Imperative for instructions**: "Open the Settings menu" not "You should open..."

### Reading Level
Target 6th–8th grade reading level. Use [Hemingway Editor](https://hemingwayapp.com) to check.

---

## HELP ARTICLE STRUCTURE

### Template
```markdown
# [Task-Focused Title]

[One sentence: what this feature does and when you'd use it]

---

## Before You Start

[Anything the user needs or needs to know before step 1]

---

## Steps

1. Go to **[Location]** → **[Section]**

2. Click **[Button/Option name]**

   [Screenshot of step 2]

3. Fill in your [information]:
   - **[Field name]**: [What to enter / what it means]
   - **[Field name]**: [What to enter]

4. Click **[Save / Submit / Confirm]**

---

## You'll See

[What success looks like — screenshot or description]

---

## Frequently Asked Questions

**[Common question]**
[Direct answer]

**[Common question]**
[Direct answer]

---

## Troubleshooting

**[Problem description]**
[Cause and how to fix it]

---

*Was this article helpful? [👍 Yes] [👎 No]*
```

---

## WRITING STEPS

### Each Step Should:
- Start with an action verb (Click, Go to, Enter, Select, Toggle)
- Name UI elements exactly as they appear on screen (bold them)
- Include one action only
- Show what success looks like when non-obvious

```markdown
# BAD
1. Find the settings area and click on account preferences, then 
   you'll want to look for the notification section where you can 
   adjust your preferences.

# GOOD
1. Click **Settings** (top-right corner)
2. Select **Account** → **Notifications**
3. Toggle on **Email digests**
4. Click **Save changes**
```

### Referencing UI Elements
- **Buttons**: Bold exactly as labeled — click **Send Message**
- **Menu paths**: Use arrow notation — **Settings** → **Privacy** → **Blocked Users**
- **Fields**: Bold the label — enter your email in the **Email address** field
- **Toggles/checkboxes**: say "toggle on/off" or "check/uncheck"
- **Tabs**: click the **Overview** tab

---

## SCREENSHOTS AND VISUALS

Screenshots are the single most effective element in user docs. When to include them:

- **Always**: First step of a new section, showing where to navigate
- **Always**: Any step where the target element might be hard to find
- **Always**: The success state ("you should see...")
- **Sometimes**: Complex forms with multiple fields
- **Skip**: Simple steps on prominent elements ("click the red button")

### Screenshot Rules
- Crop to show only the relevant area — not the whole screen
- Annotate with red arrows/circles for non-obvious target elements
- Use consistent window size (800px or 1200px width)
- Retake screenshots after each major UI update
- Add alt text describing what's shown

---

## TITLING HELP ARTICLES

Title format should match how users search:

```
✅ "How to change your password"     → matches "change password" search
✅ "Why are my notifications delayed?"  → matches frustration queries
✅ "Export your data"                 → action-focused
✅ "Understanding billing cycles"    → for conceptual articles
✅ "Connecting your Google Calendar" → specific integration

❌ "Password Management"             → too vague
❌ "Notification Settings Overview"  → system-organized, not task-organized
❌ "Data Export Feature"             → feature-named, not task-named
```

---

## IN-APP GUIDANCE

### Tooltips
- Max 1–2 sentences
- Explain what the control does in terms of benefit to user
- Never say "Click this button to..." — that's what buttons look like

```
✅ "Show only messages from the last 7 days"
✅ "Prevents others from seeing when you were last active"
❌ "Toggle this setting to change visibility"
```

### Empty States
Every empty state should answer: "What do I do now?"

```markdown
Structure:
  [Illustration — optional but high-impact]
  [Headline: what's empty in plain language]
  [Body: why it's empty + what to do about it]
  [Primary CTA button]

Example:
  [Illustration of an empty inbox]
  "Your inbox is empty"
  "When someone sends you a message, it'll appear here."
  [Start a conversation →]
```

### Onboarding Tooltips / Coach Marks
- Show only once, per feature
- Trigger when the user first encounters a feature (not on first launch)
- Dismissable always — never force users through a tour
- Maximum 3–4 steps in a single flow
- Each step = one concept

```markdown
Coach mark copy:
  Headline: [What it is, 3–4 words]
  Body: [What it does for you, 1 sentence]
  CTA: [Got it] / [Try it] / [Next →]
```

---

## GLOSSARY AND TERMINOLOGY

Establish a consistent glossary for app-specific terms. Don't use the same term to mean different things:

```markdown
# Glossary

**Orbit** — Your personal network visualization. The closer a person 
is to the center, the more frequently you interact.

**Space** — A shared location (like "the office" or "the gym") where 
you can see and connect with others who are also present.

**Broadcast** — A message sent to everyone in a Space, visible to all 
current members.

**Connection** — A person you've added to your Orbit. They can be in 
your Inner, Middle, or Outer ring.
```

---

## ERROR MESSAGES (In-App Copy)

Error messages are user documentation that appears at the worst moment. They must:
1. Explain what went wrong (not in system terms)
2. Tell the user what to do next
3. Not blame the user

```markdown
# BAD errors
"Error 422: Unprocessable entity"
"Invalid input detected"
"An unexpected error occurred. Please try again."  (unhelpful)
"You did not enter a valid email."  (blaming)

# GOOD errors
"That email address doesn't look right. Check for typos and try again."
"We couldn't send your message — check your connection and try again."
"This username is taken. Try adding numbers or using a different name."
"Something went wrong on our end. We're looking into it — try again in a moment."
```

---

## AUDIT CHECKLIST

- [ ] No jargon without definition
- [ ] All steps start with an action verb
- [ ] UI element names bolded and match the actual labels exactly
- [ ] Screenshots present for complex navigation
- [ ] Every article answers "what do I do next?"
- [ ] Empty states have CTAs
- [ ] Error messages explain what happened AND what to do
- [ ] Reading level appropriate (use Hemingway Editor)
- [ ] No passive voice in instructions
- [ ] FAQ covers the top 3 questions support receives about this feature
- [ ] Article title matches how users would search for this
