# ARCHITECTURE — <Project name>

## 1. Directory structure (conflict-free ownership)
```
<repo>/
  <src/core/>        # <owner>
  <src/feature-a/>   # <owner>
  <assets/>          # <owner>
  docs/
```

## 2. Single-source-of-truth constants
| Constant | Value | Defined in | Used by |
|---|---|---|---|
| `<NAME>` | `<value>` | `<file>` | <who> |

## 3. Integration contracts
### A. <Part A> ↔ <Part B>
- <Name / event / API, who fires it, who listens.>

### B. Runtime lookups
- `<name or path>` is found by `<file>`; renaming breaks <what> with no compile error.

## 4. Data flow
<Short description, or link to a rendered PNG diagram.>
