# Documentation

This directory contains planning documents and feature specifications.

## Structure

- **`docs/`** - Active planning and work-in-progress documents
- **`docs/archive/`** - Completed work, historical records, and project evolution

## Naming Convention

Use descriptive names with dates, without project prefix:

- ✅ `enhancements-2025-10-27.md`
- ✅ `auth-system-2025-10-28.md`
- ❌ `FOLDINGKIT_ENHANCEMENTS_2025-10-27.md`

## Document Status

Track status in document frontmatter:

```markdown
# Feature Name

**Date:** 2025-10-27
**Status:** Planning | In Progress | Complete (archived)
```

## Lifecycle

1. **Planning** - Create in `docs/` with status "Planning"
2. **In Progress** - Update status and track progress
3. **Complete** - Update status, move to `docs/archive/`

## When to Create Planning Docs

**Do create for:**
- Multi-phase features
- Complex architectural changes
- Features requiring coordination
- Work needing stakeholder review

**Don't create for:**
- Simple bug fixes
- Quick UI tweaks
- Single-file changes

## Current Active Documents

- `enhancements-2025-10-27.md` - Production-ready enhancements (Planning)

## Archive

- `archive/bootstrap-2025-10-26.md` - Initial project setup (Complete)
