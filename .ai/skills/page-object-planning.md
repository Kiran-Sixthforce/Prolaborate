# Page Object Planning Skill

Whenever I ask for a Page Object Plan:

Read:

.ai/skills/automation-script.md

Analyze:

- BasePage
- Existing Pages
- PageObjectManager
- BaseSteps
- WaitUtils
- ClickUtils
- Component enums

Read the DOM HTML provided.

Return ONLY:

1. Required page classes
2. Elements
3. Best locators
4. Existing reusable methods
5. PageObjectManager updates
6. BaseSteps updates
7. Only include reusable business elements.

Do not list every HTML element.

Ignore:

- Labels
- Static text
- One-time validation messages
- Read-only display fields

Only include elements required by reusable business actions.

Do NOT create Java files.
Do NOT generate code.
Only produce the implementation plan.