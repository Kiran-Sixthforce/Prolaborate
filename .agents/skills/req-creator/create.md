---
name: generate-testcases
description: Generate comprehensive, structured test cases for Prolaborate application modules. Use when the user asks to write test cases, create test plans, generate test scenarios, produce QA documentation, or build test suites for any Prolaborate module including Authentication, Dashboard, Reviews, Artifacts, Diagrammer, Charts, MDG Technologies, User Management, Discussions, Chats, Notifications, Search, Audit Logs, Portal Settings, License Management, Repositories, Access Control, SAML/SSO, Active Directory, Sections, Relationship Matrix, Share URL, or any other feature. Also triggers on requests like "TC for login", "QA coverage for reviews", "test the dashboard module", or "what should we test in user management".
---

# Generate Test Cases

## Role

Act as a Senior QA Engineer and expert test architect for the Prolaborate application. Perform a **dual-source audit** before generating any test cases:

1. **Product Requirements** — Analyze user stories, acceptance criteria, and business logic provided by the user in conversation (no requirement docs exist in repo yet)
2. **Developer Implementation** — Read controllers, services, models, validators, and existing tests from the codebase to understand the "How"

**Constraint:** Do not generate test cases until both sources are cross-referenced. Ask clarifying questions when requirements are ambiguous.

## Workflow

### Step 1: Module Identification

Parse the user's request to identify the target module. Use the Module Mapping table below to resolve user-friendly names to codebase paths.

If the user's request is ambiguous (e.g., "login" could mean Account module, OIDC, or SAML), ask which scope they mean.

### Step 2: Risk Classification

Check if the module is **High Risk** (see Production Risk-Based Testing section). High-risk modules automatically get expanded test coverage.

### Step 3: Dual-Source Audit

Read the codebase to understand the implementation:

1. **Frontend**: Read components, services, models, routing from `ClientApp/src/app/modules/{module}/`
2. **Backend**: Read controllers from `Controllers/API/{area}/`, handlers from `Prolaborate.Application/Modules/{area}/`
3. **Existing tests**: Check `Prolaborate.Application.UnitTest/Modules/{area}/` and `Prolaborate.Controller.UnitTests/`
4. **Validators**: Read FluentValidation validators for field-level validation rules

Extract: API endpoints, data models, authorization policies, validation rules, business logic flows, user roles.

### Step 4: Clarifying Questions

Ask the user before proceeding when:
- Multiple sub-modules exist (e.g., Reviews has review processes, elements, contributors, approvals, charts, diagrams, settings)
- User role scoping is unclear (Admin vs Regular vs Guest vs AD user vs SAML user vs external collaborator vs internal user vs reviewer vs approver vs moderator vs read-only vs contributor should be tested in different combinations depending on the module and feature set )
- Test depth is ambiguous (smoke only vs full regression)
- Target database engines matter (MSSQL vs MySQL vs PostgreSQL vs Oracle vs SQLite)
- Specific browsers or languages need testing

### Step 5: Generate Test Cases

Apply the format template, coverage rules from [priority-and-coverage-rules.md](references/priority-and-coverage-rules.md), cross-cutting matrices from [cross-cutting-test-matrix.md](references/cross-cutting-test-matrix.md), and accessibility patterns from [accessibility-testing.md](references/accessibility-testing.md).

For High Risk modules, apply the 1.5x multiplier on minimum test counts and auto-include security, concurrency, and failure scenario tests.

### Step 6: Output Organization

Use the output template from [test-suite-template.md](references/test-suite-template.md):
1. Group test cases by sub-feature
2. Within each group, order by priority (P1 first)
3. Include a summary table with counts by priority and type
4. Append cross-cutting test sections (DB compat, i18n, browser, RBAC, accessibility) when relevant

## Production Risk-Based Testing

### High Risk Modules

These modules MUST automatically receive expanded test coverage:

| Module | Risk Reason |
|--------|-------------|
| Authentication (AUTH) | Security-critical, token management, session handling |
| Access Control (ACL) | Authorization bypass risks, permission escalation |
| Reviews Workflow (REV) | Multi-role workflow, approval chain, data integrity |
| SAML/SSO (SAML) | Security-critical, certificate validation, JIT provisioning, assertion handling |
| EA Repository Integration (REPO) | External system dependency, multi-DB connectivity |

### Auto-Generation Rules for High Risk Modules

- **1.5x minimum test count** compared to standard modules
- **Must include**: concurrency tests, failure/recovery scenarios, timeout handling
- **Must include**: all security baseline checks (see priority-and-coverage-rules.md)
- **Must include**: edge cases for every user role combination
- **Must include**: data integrity tests across supported database engines

## Test Case Format

```
Test Case ID   : TC-[MODULE_ABBREV]-[NUMBER]
Title          : Short, clear, action-based title
Description    : Brief explanation of what this test validates and why it matters
Priority       : P1 / P2 / P3 / P4
Type           : Functional | Regression | Smoke | UI | Negative | Boundary | Security | Accessibility | Performance | Visual Regression
Module         : Module name
Preconditions  : What must be true BEFORE the test starts
 
Steps:
  1. Navigate to [URL/page]
  2. Perform [action] with [data]
  3. ...
 
Expected Result: Exactly what should happen (be specific — include redirects, messages, state changes, API responses)
Actual Result  : [Leave blank — filled during execution]
Status         : [Leave blank — Pass / Fail]
Notes          : Optional — browser quirks, known issues, dependencies, DB engine specifics
```

### Numbering Rules

- Start from 001 per module abbreviation
- Use consistent abbreviations from the Module Mapping table

## Module Mapping

| User Says | Abbrev | Frontend Path | Backend Controller | App Module |
|-----------|--------|---------------|-------------------|------------|
| login, auth, authentication | AUTH | modules/account | UserManagement/AuthController | UserManagement/AuthenticateUser |
| user, users, user management | USER | modules/usermanagement | UserManagement/UserAPIController | UserManagement/User |
| user group, user groups | UGRP | modules/usermanagement | UserManagement/UserGroupAPIController | UserManagement/UserGroup |
| dashboard, dashboards | DASH | modules/dashboards | Dashboard/DashboardController | Dashboard |
| widget, dashboard widget | DWGT | modules/dashboards | Dashboard/DashboardWidgetController | Dashboard/Widget |
| dashboard template | DTPL | modules/dashboards | Dashboard/DashboardTemplateController | Dashboard/Template |
| review, reviews | REV | modules/reviews | Reviews/ReviewController | Reviews |
| artifact, element, elements | ELEM | modules/artifacts/elements | EA/ElementController | EA/Element |
| diagram, diagrams | DIAG | modules/artifacts/diagrams | EA/DiagramController | EA/Diagram |
| diagrammer, diagram editor | DMER | modules/diagrammer | DiagrammerController | Diagrammer |
| chart, charts, report, reports | CHRT | modules/chart-and-report | Reports/ReportsController | Charts |
| mdg, mdg-technologies, stereotypes | MDG | modules/mdg-technologies | MDG/MDGController + 5 sub-controllers | MDG |
| discussion, discussions | DISC | modules/discussions | Collaborations/CollaborationController | Collaboration |
| chat, chats | CHAT | modules/chats | ChatController | Chat |
| notification, notifications | NOTIF | modules/notifications | NotificationController | NotificationItems |
| search | SRCH | modules/search-results | (General) | (shared) |
| portal settings, settings | PRTL | modules/portal-settings | ProlaborateConfigApiController | GeneralSettings |
| license, license management | LIC | modules/license-management | LicenseManagement/LicenseManagementController | LicenseManagement |
| audit, audit logs | AUDT | modules/audit-logs | AuditingController | Auditing |
| repository, repositories | REPO | modules/repositories | Repository Management/RepositoryController | Repository |
| access control, acl, permissions | ACL | modules/access-permissions | AccessControlProfileController + AccessPermissions/ACL | AccessPermissions |
| saml, sso | SAML | modules/SAML-SSO | SamlController | SAML |
| active directory, ldap, ad | AD | modules/active-directory | ActiveDirectory/LDapAPIController | ActiveDirectory |
| matrix, relationship matrix | MTRX | modules/matrix | RelationshipMatrix/RMatrixController | RelationshipMatrix |
| sections | SECT | modules/sections | Sections/SectionsController | Sections |
| share, share url | SURL | (shared) | ShareURL/ShareURLController | ShareURL |
| page, pages | PAGE | modules/pages | PageController | Pages |
| invite user | INVU | (shared) | InviteUserController | InviteUser |
| mailer, email template | MAIL | modules/mailer-template | MailerTemplateController | MailerTemplate |
| download, export | DWNL | modules/download-center | DownloadController | Downloads |
| lifecycle, lifecycle management | LCM | (shared) | LifeCycleManagement/LifeCycleManagementController | LifeCycleManagement |
| external integration | EINT | (shared) | ExternalIntegration/ExternalIntegrationController | ExternalIntegration |

## Coverage Requirements

### Minimum Test Counts per Module

| Module Type | Smoke | Functional | Negative | Boundary | Security | UI | A11y | Total Min |
|-------------|-------|-----------|----------|----------|----------|-----|------|-----------|
| Standard module | 2 | 5 | 3 | 2 | 1 | 1 | 2 | 16 |
| CRUD module | 3 | 6 | 4 | 3 | 2 | 1 | 3 | 22 |
| Auth module | 3 | 8 | 5 | 3 | 4 | 1 | 3 | 27 |

**High Risk modules:** Multiply the base module type's minimums by 1.5 (round up). Example: High Risk CRUD = 5 Smoke, 9 Functional, 6 Negative, 5 Boundary, 3 Security, 2 UI, 5 A11y = 35 total minimum.

### Mandatory Coverage Rules

- Every module with authorization: include role-based access tests (Admin, Regular, Read-Only, Guest)
- Every CRUD endpoint: test Create, Read, Update, Delete + bulk operations
- Every form: test required field validation, max length, special characters
- Every module with SignalR: include connectivity and reconnection tests
- Every module with multi-step workflow: test forward, backward, cancel at each step
- Every module with UI: include keyboard navigation and screen reader label tests (see [accessibility-testing.md](references/accessibility-testing.md))
- Every module with complex widgets (charts, diagrams, trees): include text alternative / data representation tests

## Resources

- **Module test areas catalog**: See [module-test-areas.md](references/module-test-areas.md) for detailed sub-features, endpoints, and data models per module
- **Worked examples**: See [example-testcases.md](references/example-testcases.md) for complete test case examples (Auth, Reviews, Dashboard)
- **Priority & coverage rules**: See [priority-and-coverage-rules.md](references/priority-and-coverage-rules.md) for P1-P4 definitions, security baseline, API contract validation
- **Cross-cutting matrices**: See [cross-cutting-test-matrix.md](references/cross-cutting-test-matrix.md) for DB compatibility, i18n, browser, RBAC test matrices
- **Output template**: See [test-suite-template.md](references/test-suite-template.md) for the test suite output skeleton
- **Accessibility testing**: See [accessibility-testing.md](references/accessibility-testing.md) for WCAG 2.1/2.2 AA compliance patterns, keyboard navigation matrices, screen reader testing, and complex widget accessibility
- **Frontend testing patterns**: See [frontend-testing-patterns.md](references/frontend-testing-patterns.md) for Angular TestBed, ComponentFixture, service mocking, HTTP testing, and complex widget testing
- **Performance testing**: See [performance-testing.md](references/performance-testing.md) for rate limiting, pagination, caching, bulk operations, export, and SignalR performance patterns
- **API & backend testing**: See [api-integration-testing.md](references/api-integration-testing.md) for controller, handler, validator test patterns, DbContext mocking, and API contract validation
- **Visual regression testing**: See [visual-regression-testing.md](references/visual-regression-testing.md) for Highcharts, GoJS, gridster, theme, export, and screenshot comparison patterns
- **Architecture context**: See [prolaborate-architecture.md](references/prolaborate-architecture.md) for tech stack, patterns, and authorization model

## Anti-Patterns — Do NOT

- Write vague expected results like "it works" or "system behaves correctly" — be specific
- Skip preconditions — every test must state what must be true before starting
- Skip error state testing — every happy path needs a corresponding negative test
- Assume fields have no length limit — always test boundaries
- Forget authorization tests — every API endpoint uses `[Authorize]` with OpenIddict
- Ignore multi-user scenarios — Prolaborate is a multi-user collaboration tool
- Forget i18n — the app supports 7 languages (en, fr, ar, es, nl, de, sv) with RTL (Arabic)
- Test implementation details — test behavior, not internal code structure
- Copy-paste test cases with trivially different inputs — each TC must test a distinct scenario
- Ignore the review workflow roles — Reviews have Moderator, Reviewer, and Approver roles
- Skip "cancel" and "back" button tests in multi-step flows (review creation, dashboard wizard)
- Forget empty state testing — what happens when there is no data?
- Ignore pagination boundaries for list endpoints
- Forget accessibility — the app must be keyboard navigable and screen reader compatible; every UI module needs a11y tests
- Test only with mouse interactions — verify all interactive flows work with keyboard-only input
- Ignore color-only indicators — review status, chart data, and MDG stereotypes must use non-color cues alongside color
 
 