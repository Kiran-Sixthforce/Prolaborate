---
name: req-creator
description: Creates detailed software requirement documents (PRDs) or user stories based on product ideas. Use when tasked with writing, drafting, or updating requirements.
---

# Requirement Document Creator

This skill enables the AI assistant to generate structured requirement documents, such as Product Requirement Documents (PRDs) or User Stories.

## When to use
Use this skill when the user provides a, product idea, feature request, or technical requirement.

## Instructions
When asked to create a requirement document:
1.  Determine the Input Type: Evaluate if the user provided actual source code (e.g., frontend components or backend controllers) or just a conceptual product idea.
    * If source code is provided: Proceed through Steps 2, 3, and 4 to reverse-engineer the logic.
    * If only an idea is provided: Skip Steps 2, 3, and 4, and move directly to Step 5 to outline the structure.

2. **Analyze the Frontend (The User Experience)**: 
    * Identify the core product, target user, and primary goal.
    * Identify User Journeys: Look at the routing (e.g., React Router) to map out all the pages and navigation flows.
    * Extract Validations: Look at form components to find client-side constraints (e.g., max lengths, required fields, regex patterns for emails or passwords).
    * State & Triggers: See what user actions (clicks, submits) trigger state changes or API calls.
3. **Analyze the Backend (The Business Logic & Data)**:
    * Map the APIs: Look at the controllers/routers to document every endpoint, required headers, payloads, and HTTP methods.
    * Extract Business Rules: Dig into the service layer. Look for if/else conditions, calculations, and error-handling blocks. This is where the core logic lives.
    * Database Constraints: Check the data models/schemas (e.g., ORM files like Prisma, Hibernate, or Mongoose) to understand data types, relationships, and nullability.
4. **Connect the Dots (The Integration)**:
    * Map the frontend user actions to the specific backend API endpoints they consume. Document the flow: User does X → Frontend sends Payload Y → Backend processes logic Z → Database updates.
5. **Use the Structure**: Structure the output with these sections:
    *   **Title**: Clear, concise title.
    *   **Background/Goal**: Why are we building this?
    *   **User Personas**: Who is this for?
    *   **Functional Requirements**: Detailed bullet points of features.
    *   **Non-Functional Requirements**: Performance, security, etc.
    *   **Acceptance Criteria**: Defined scenarios for completion.
    *   **QA Validation Warning**: A mandatory, highly visible disclaimer stating: "WARNING: These requirements were reverse-engineered from existing code. To avoid validating incorrect developer assumptions, this document MUST be reviewed and approved by a Product Manager, Business Analyst, or Tech Lead before any test cases are written."
6. **Refine**: Ask clarifying questions if the prompt is vague (e.g., "Who is the target audience?").
7. **Format**: UseMarkdown for readability.

## Examples
*   "Create a requirement document for a new user login page."
*   "Draft a PRD for a mobile shopping cart feature."
