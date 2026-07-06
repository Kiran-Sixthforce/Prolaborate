# Prolaborate Automation Framework Standard

## Purpose
This document defines the mandatory standards for generating and maintaining Cucumber-based automation in Prolaborate.  
The goal is to ensure:
- Maximum step reuse
- High readability
- Maintainable and scalable automation
- Zero duplication

---

# 1. WHEN TO USE THIS
Use this standard when:
- Automating testcases from Excel
- Creating/updating feature files
- Writing step definitions
- Refactoring existing automation

---

# 2. PROJECT STRUCTURE

Feature Files:
src/test/resources/featureFiles/<module>/

Step Definitions:
src/test/java/org/test/prolaborate/stepDefinitions/<module>/

Page Objects:
src/test/java/org/test/prolaborate/pages/<module>/

Utilities:
src/test/java/org/test/prolaborate/utils/

---

# 3. REUSE-FIRST PRINCIPLE (MANDATORY)

Before creating ANY new step:

Search in order:
1. common stepDefinitions
2. all module stepDefinitions
3. existing feature files

Rules:
- Reuse exact step text if available
- Do NOT create synonyms
- Do NOT slightly modify wording

❌ Wrong:
User clicks Filters  
User presses Filters

✅ Correct:
User click "Filters" button

---

# 4. CANONICAL STEP LIBRARY (USE FIRST)

- Login as {string}
- User open repository
- User click on burger menu
- User click on the "{option}" option under Repository Configuration
- User click "{button}" button
- User click "{button}" icon
- User open {dropdown} dropdown
- User select from dropdown {string}
- User performs browser action Refresh
- Sign out the user

---

# 5. STEP NAMING CONVENTION (STRICT)

Rules:
- Always start with "User"
- Use "click", not click/press/tap
- Always quote UI labels

Pattern:
User click "{button}" button  
User open {dropdown} dropdown  
User select from dropdown {string}

❌ Forbidden:
User clicks
User taps
User selects value

---

# 6. FEATURE FILE RULES

## Structure

Given → Setup  
When → First action  
And → Continuation  
Then → Validation

## Rules
- One action per line
- No multi-action steps
- No wrapper steps
- No technical jargon
- Keep business-readable

---

# 7. FORBIDDEN STEP TYPES

❌ Wrapper steps:
User execute testcase {string}

❌ Combined steps:
User opens dashboard and creates widget

❌ Raw text parameters:
User validate result {full text}

---

# 8. STEP DECOMPOSITION RULE

If step not reusable:

BREAK INTO:
- Click actions
- Input actions
- Visibility checks
- Layout checks
- Data validations

Example:

Input:
"Panel slides from left with width 310px"

Output:
Then filter panel should be visible  
And filter panel should slide from left  
And filter panel width should be 310px

---

# 9. ASSERTION STANDARD (MANDATORY)

Rules:
- Always validate expected outcome
- Always include failure message
- Always wait before assertion

Example:
assertTrue(element.isDisplayed(), "Filter panel not visible");

❌ Forbidden:
assertTrue(element.isDisplayed());

---

# 10. SYNCHRONIZATION RULES

MANDATORY:
- Wait before every interaction
- Wait before assertion

Use:
- WaitUtils methods only

❌ Forbidden:
Thread.sleep  
Implicit waits

Required waits:
- Loader invisibility
- Element visibility
- Page ready state

---

# 11. LOCATOR STRATEGY

Priority:
1. id
2. data-testid
3. aria-label
4. stable CSS

❌ Avoid:
- xpath with index
- dynamic class names
- text-based locators (unless stable)

---

# 12. CODE STRUCTURE RULES

Step Definitions:
- Only step mapping
- No driver logic

Page Classes:
- All UI interactions
- Locator definitions

Utils:
- Waits
- Common helpers

❌ Forbidden:
Driver calls inside step definitions

---

# 13. DASHBOARD & CHART FLOW (REUSE TEMPLATE)

Navigation:
User open repository  
User click on burger menu  
User click on the "Dashboards" option under Repository Configuration

Create Dashboard:
User click "Create Dashboard" button  
User click "Create New" button

Add Widget:
User click "Add Widget" icon  
User click "Add New" button

Save Flow:
User click "Next" button  
User click "Next" button  
User click on "Save" in model window  
User click "Save" button

---

# 14. SCENARIO DESIGN RULES

- Group dependent steps in one scenario
- Avoid over-splitting
- Use Background for common setup

Good:
1 scenario → full flow

Bad:
5 scenarios → same setup repeated

---

# 15. NEW STEP CREATION POLICY

Create new step ONLY if:
- No existing step matches
- Cannot reuse wording
- Cannot compose from smaller steps

Rules:
- Must be generic
- Must be reusable
- Must not include test-specific data

---

# 16. VALIDATION RULES (STRICT)

INVALID if:
- Multi-action steps
- Wrapper steps
- Full text parameters
- Duplicate step wording
- Hardcoded values

---

# 17. OUTPUT CHECKLIST

Before finalizing:

✔ Feature file follows structure  
✔ Steps reused wherever possible  
✔ No duplicate steps  
✔ Assertions included  
✔ Waits handled  
✔ Naming convention followed

---

# 18. COMPILE CHECK

Run:
mvn -q -DskipTests test-compile

Result must be:
PASS

---

# 19. READABILITY VS REUSE BALANCE

Priority:
1. Reuse
2. Consistency
3. Readability

If readability is severely impacted:
→ Allow controlled new step

---

# FINAL RULE

"DO NOT WRITE STEPS FOR TODAY — WRITE STEPS THAT WILL WORK FOR NEXT 2 YEARS"