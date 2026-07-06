---
name: generate-test-cases
description: Analyzes a requirements document and generates structured test cases in markdown or CSV.
---

# Generate Test Cases Skill

When asked to generate test cases, read the provided requirement document (e.g., `requirements.md` or `feature.md`).

## Workflow
1.  **Analyze**: Read the requirement document to identify functional requirements, edge cases, and acceptance criteria.
2.  **Generate**: Create a Markdown table containing:
    *   Test Case ID
    *   Scenario
    *   Testcase Description
    *   Preconditions
    *   Steps
    *   Expected Output
3.  **Refine**: Ensure to cover positive, negative, and boundary testing scenarios.

## Example Output Format

| ID   | Scenario     | Testcase Description                                   | Preconditions                  | Steps                   | Expected              |
|:-----|:-------------|:-------------------------------------------------------|--------------------------------|:------------------------|:----------------------|
| TC01 | Valid login  | Verify user can able to login with valid credentials   | The user is on the login page  | Enter valid user/pass   | Redirect to dashboard |
| TC02 | Invalid pass | Verify user can able to login with Invalid credentials | The user is on the login page  | Enter user/invalid pass | Show error message    |

## Constraints
*   If the requirement is ambiguous, ask for clarification before generating tests.
*   Focus on edge cases (e.g., empty fields, maximum input length).
*   Ensure each test case is clearly written, structured, and suitable for enterprise-level QA validation.
