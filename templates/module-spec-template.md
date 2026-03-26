---
module: [module-name]
status: draft | review | approved
last-updated: YYYY-MM-DD
author: [name]
---

# Module Spec: [Module Name]

## Overview
[1-2 paragraphs describing what this module does and why it exists. Be specific about the problem it solves and who uses it.]

**Related PRD:** `docs/prd/[module-name]-prd.md`
**Requirements:** `docs/requirements/[module-name]-requirements.md`

---

## Architecture

### System Context
[How this module fits into the overall system. Which other modules/services does it interact with?]

```
[System diagram in ASCII or description of relationships]

[Module A] → [This Module] → [Module B]
                  ↓
             [Database / External Service]
```

### Internal Structure
[How the module is organized internally — layers, components, key files]

```
[module-name]/
  [component-a]     — [what it does]
  [component-b]     — [what it does]
  [component-c]     — [what it does]
```

### Key Design Decisions
[Reference any ADRs that explain architectural choices for this module]
- Decision: [choice made] — See `docs/decisions/NNN-title.md`

---

## Data Model

### Entities

#### [Entity Name]
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| id | uuid | Yes | Primary key |
| [field_name] | [type] | Yes/No | [Description] |
| created_at | timestamp | Yes | Creation timestamp |
| updated_at | timestamp | Yes | Last update timestamp |

#### [Entity Name 2]
| Field | Type | Required | Description |
|-------|------|----------|-------------|
| id | uuid | Yes | Primary key |
| [field_name] | [type] | Yes/No | [Description] |

### Relationships
- [Entity A] has many [Entity B] (via `[foreign_key]`)
- [Entity B] belongs to [Entity A]
- [Entity C] and [Entity D] have a many-to-many through [join_table]

### Indexes
| Index | Fields | Purpose |
|-------|--------|---------|
| [index_name] | [field1, field2] | [Why this index exists — query it optimizes] |

---

## API / Interface Specification

### Public Interface
[What this module exposes to the rest of the system — functions, classes, endpoints, events]

#### [Function/Method/Endpoint Name]

**Purpose:** [What this does]

**Signature / Request:**
```
[Function signature or HTTP method + path]
```

**Parameters / Request Body:**
| Name | Type | Required | Description |
|------|------|----------|-------------|
| [param] | [type] | Yes/No | [Description] |

**Returns / Response:**
```
[Return type or response schema]
```

**Example:**
```
[Code or HTTP example]
```

**Errors:**
| Code / Exception | Condition | Handling |
|-----------------|-----------|---------|
| [error] | [When this occurs] | [Expected caller behavior] |

---

## Integration Points

### Upstream (this module depends on)
| Module / Service | What it provides | How consumed |
|-----------------|-----------------|-------------|
| [Module A] | [Data/functionality] | [API call / event / direct import] |
| [External Service] | [Data/functionality] | [SDK / REST / webhook] |

### Downstream (depends on this module)
| Module / Service | What it needs | How provided |
|-----------------|--------------|-------------|
| [Module B] | [Data/functionality] | [API call / event / export] |

### Events
| Event | Direction | Payload | When emitted |
|-------|-----------|---------|-------------|
| [event-name] | emits / listens | [schema] | [trigger condition] |

---

## Error Handling

### Error Categories
| Category | Examples | Handling Strategy |
|----------|---------|------------------|
| Validation errors | Missing required fields, invalid format | Return immediately with clear message |
| External service failures | API timeout, 5xx response | Retry with backoff; fail gracefully after N attempts |
| Data integrity errors | Constraint violations, inconsistent state | Log + alert; do not silently ignore |
| Permission errors | Unauthorized access | Return 403; log attempt |

### Retry Policy
- **Transient errors:** [N] retries with [exponential/fixed] backoff, max [X] seconds total
- **Non-transient errors:** Fail immediately, no retry
- **Idempotency:** [Are operations safe to retry? How is idempotency ensured?]

### Logging Requirements
- Log all [entry points / errors / state transitions] at [level]
- Include: [what context must always be in logs — user ID, request ID, etc.]
- Do NOT log: [PII, credentials, sensitive fields]

---

## Performance Requirements

| Metric | Target | Measurement Method |
|--------|--------|--------------------|
| Response time (P50) | [<Xms] | [APM tool / load test] |
| Response time (P95) | [<Xms] | [APM tool / load test] |
| Throughput | [N req/sec] | [Load test] |
| Error rate | [<X%] | [Monitoring dashboard] |
| [Custom metric] | [Target] | [How measured] |

---

## Security Considerations

- **Authentication:** [How callers authenticate to this module]
- **Authorization:** [What permissions are checked and how]
- **Input validation:** [What inputs are validated and how — SQL injection, XSS, etc.]
- **Data sensitivity:** [What sensitive data does this module handle? How is it protected?]
- **Audit trail:** [What actions are logged for security/compliance purposes?]
- **Secrets management:** [How are API keys / credentials stored and accessed?]

---

## Testing Strategy

### Unit Tests
- Test each [function/method] in isolation
- Mock all external dependencies
- Cover: happy path, validation errors, edge cases (null, empty, boundary values)
- Target coverage: [N%]

### Integration Tests
- Test [key integration points] against real or stubbed dependencies
- Cover: [specific integration scenarios]

### End-to-End Tests
- Cover: [critical user flows through this module]

### Test Locations
- Unit: `[path/to/tests/]`
- Integration: `[path/to/integration-tests/]`
- E2E: `[path/to/e2e-tests/]`

---

## Migration / Rollout Plan

### Pre-launch Checklist
- [ ] Schema migrations applied and verified
- [ ] Feature flag configured (if applicable)
- [ ] Monitoring dashboards created
- [ ] Runbook written for on-call
- [ ] Rollback procedure documented

### Rollout Strategy
[How will this be released? Full release / feature flag / canary / phased?]

### Rollback Procedure
[How to safely undo this deployment if something goes wrong]

### Data Migration
[If applicable: what data needs to be migrated, how, and in what order]

---

## Open Questions
- [ ] [Question 1 — owner, due date]
- [ ] [Question 2]

---

## Change Log
| Date | Author | Change |
|------|--------|--------|
| YYYY-MM-DD | [Name] | Initial draft |

---
*Created from `templates/module-spec-template.md`*
