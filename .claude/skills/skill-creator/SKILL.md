# Skill Creator

Create new Claude Code skills for this project.

## When to Use

When you identify a repeatable workflow that should be codified as a skill.

## What Makes a Good Skill

- **Repeatable** — You've done this task more than twice
- **Multi-step** — More than a single command
- **Error-prone** — Easy to forget steps or make mistakes
- **Domain-specific** — Requires project knowledge

## Skill Structure

```
.claude/skills/<skill-name>/
├── SKILL.md          # Main workflow document (required)
└── references/       # Supporting files (optional)
    └── *.md
```

## Creating a New Skill

### Step 1: Name it

Use a verb-noun pattern: `debug-cloud-function`, `deploy-function`, `create-migration`.

### Step 2: Write SKILL.md

Follow this template:

```markdown
# <Skill Name>

<One-line description of what this skill does.>

## When to Use

<When should this skill be invoked? What triggers it?>

## Workflow

### Step 1: <First Action>
<Details and commands>

### Step 2: <Next Action>
<Details and commands>

...

## Common Issues

| Issue | Fix |
|-------|-----|
| ... | ... |
```

### Step 3: Principles

- **Be concise** — Agent context is limited. Every line must earn its place.
- **Use code blocks** — Show exact commands, not prose descriptions.
- **Include error handling** — What to do when steps fail.
- **Reference project paths** — Use actual file paths from the project.
- **No hardcoded values** — Use placeholders like `<project-id>`, `<function-name>`.

### Step 4: Test the skill

Invoke it manually and verify the workflow works end-to-end.
