# Git Hooks

This directory contains git hooks that enforce code quality and commit
standards.

## Available Hooks

### `pre-commit`

Automatically formats and lint-fixes staged Swift files before committing.

**What it does:**

1. Detects staged `.swift` files
2. Runs `SwiftFormat` to auto-format code
3. Runs `SwiftLint --fix` to auto-fix linting issues
4. Re-stages the modified files

**Result:** Your code is always formatted and lint-clean before commit! No more
manual `make fix` commands.

### `commit-msg`

Validates that commit messages follow the
[Conventional Commits](https://www.conventionalcommits.org/) format.

**Format:** `<type>(<scope>): <description>`

**Examples:**

```
feat: add Face/Off mode
fix(chat): resolve streaming response bug
docs: update README with setup instructions
```

**Valid Types:**

- `feat` - New feature
- `fix` - Bug fix
- `docs` - Documentation changes
- `style` - Code style (formatting, whitespace)
- `refactor` - Code refactoring
- `test` - Adding or updating tests
- `chore` - Maintenance tasks
- `perf` - Performance improvements
- `ci` - CI/CD changes
- `build` - Build system changes
- `revert` - Revert a previous commit

## Installation

Run from the project root:

```bash
make hooks-install
```

This configures git to use hooks from the `.githooks/` directory.

## Bypassing Hooks (Not Recommended)

If you absolutely need to skip hooks:

```bash
git commit --no-verify -m "your message"
```

**Warning:** This should only be used in exceptional circumstances (like
committing broken code to debug later).
