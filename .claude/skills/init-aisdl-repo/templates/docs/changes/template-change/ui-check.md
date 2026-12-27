# UI check: {{change name}}

> Write this with plan.md, tailored to [intent.md](intent.md), and run it on the running app after the build, on temporary data. If the change touches no user interface, replace everything below with "Not applicable:" and the reason.

## What to check

- **Screens:** {{pages or views this change adds or alters, and how to reach them}}
- **Sizes and modes:** {{such as 390x844 and 1440x900, light and dark}}
- **Reference:** {{mockup, spec section or BRANDING.md rules to compare with}}

| # | Do this | Expect |
|---|---|---|
| 1 | {{steps for the main path}} | {{what's on screen}} |
| 2 | {{empty, loading and error states}} | {{what's on screen}} |
| 3 | {{long text, large numbers and many records}} | {{nothing overflows or is cut off}} |
| 4 | Use it with the keyboard only | Every control is reachable, with a visible focus outline |
| 5 | Watch the console | No errors |

## Results

Checked: {{address, date, sizes, modes and what was not checked}}

Screenshots: {{where they are}}

### Broken

{{Things that don't work, or "None".}}

### Off-brand

{{Things that work but don't match the reference, or "None".}}

### Nits

{{Small points, or "None".}}

## What was done about it

{{Each finding: fixed, or left and why. Say the app was stopped and its ports are free.}}
