# Documentation

This directory contains planning documents, feature specifications, and guides.

## Structure

- **`docs/ai-dev/`** - AI-assisted development planning docs
- **`docs/ai-dev/completed/`** - Completed development planning docs
- **`docs/how-to/`** - Implementation and activation guides

## AI Development Planning

### Active Documents

Active planning documents live in `docs/ai-dev/`:

- None currently - All planned enhancements complete!

### Completed Documents

Completed documents are moved to `docs/ai-dev/completed/`:

- `completed/bootstrap-2025-10-26.md` - Initial FoldingKit transformation
- `completed/enhancements-2025-10-27.md` - Production-ready enhancements (6
  features)

## How-To Guides

Implementation guides for enabling features:

- `how-to/APP_SERVICES.md` - Push notifications, background tasks, universal
  links

## Naming Convention

Use descriptive names with dates, without project prefix:

- ✅ `enhancements-2025-10-27.md`
- ✅ `auth-system-2025-10-28.md`
- ❌ `FOLDINGKIT_ENHANCEMENTS_2025-10-27.md`

## Document Status

Track status in document frontmatter:

```markdown
# Feature Name

**Date:** 2025-10-27 **Status:** Planning | In Progress | Complete
```

## Lifecycle

1. **Planning** - Create in `docs/ai-dev/` with status "Planning"
2. **In Progress** - Update status and track progress
3. **Complete** - Update status, move to `docs/ai-dev/completed/`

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
