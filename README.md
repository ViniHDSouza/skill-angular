# skill-angular

[![skills.sh](https://skills.sh/b/ViniHDSouza/skill-angular)](https://skills.sh/ViniHDSouza/skill-angular)

A curated collection of **8 agent skills** for Angular development — covering official Angular patterns, modern Signals/Standalone architecture, performance optimization, state management, UI patterns, and coding standards. Skills sourced from Google Angular Team, Antigravity, and MindRally.

## Installation

### Quick install (recommended)

Install all skills into your agent skills directory with the [`skills`](https://www.npmjs.com/package/skills) CLI:

```bash
npx skills add https://github.com/ViniHDSouza/skill-angular
```

### Install a single bucket

```bash
# Only official Google Angular skills
npx skills add ViniHDSouza/skill-angular/skills/official

# Only expert skills (modern Angular, performance, state, UI)
npx skills add ViniHDSouza/skill-angular/skills/expert

# Only coding standards
npx skills add ViniHDSouza/skill-angular/skills/standards
```

You can also pin a specific skill with `--skill`:

```bash
npx skills add ViniHDSouza/skill-angular/skills/expert --skill ag-angular
```

### Manual install

```bash
# Copy a single skill
cp -r skills/official/ofc-angular-developer ~/.claude/skills/ofc-angular-developer

# Or symlink an entire bucket
ln -s $(pwd)/skills/expert ~/.claude/skills/expert
```

## Usage

Skills are automatically picked up by Claude Code when placed in the `~/.claude/skills/` directory.

### Quick start by workflow

| When you need to... | Install these skills |
|---|---|
| **Create a new Angular project** | `ofc-angular-new-app` |
| **Build components, services, routing** | `ofc-angular-developer` + `ag-angular` |
| **Optimize performance** | `ag-angular-best-practices` |
| **Manage global state (Signals, NgRx)** | `ag-angular-state-management` |
| **Build UI (loading, errors, data display)** | `ag-angular-ui-patterns` |
| **Follow TypeScript coding standards** | `md-angular-coding-standards` |
| **Full Angular development guidance** | `md-angular-development` |

### Compatibility

| Agent | Instructions | Skills |
|---|---|---|
| **Claude Code** | `CLAUDE.md` | `skills/` |
| **OpenCode** | `AGENTS.md` | `skills/` |
| **VS Code** | `.vscode/settings.json` | `skills/` (via AI extensions) |

## Skill Catalog

### Official (Google)

Skills oficiais do Angular Team @ Google.

- **[Angular Developer (Oficial)](./skills/official/ofc-angular-developer)** — Complete Angular development with Signals, Standalone, SSR, routing, forms, testing
- **[Criar App Angular (Oficial)](./skills/official/ofc-angular-new-app)** — Bootstrap new Angular apps using the Angular CLI

### Expert

Angular moderno, performance, estado e UI.

- **[Angular Moderno](./skills/expert/ag-angular)** — Modern Angular (v20+) with Signals, Standalone, Zoneless
- **[Boas Práticas Angular](./skills/expert/ag-angular-best-practices)** — Performance optimization, bundle size, rendering efficiency
- **[Gerenciamento de Estado](./skills/expert/ag-angular-state-management)** — Signals, NgRx, RxJS state patterns
- **[Padrões de UI](./skills/expert/ag-angular-ui-patterns)** — Loading states, error handling, data display patterns

### Standards

Padrões de código e convenções.

- **[Padrões de Código Angular](./skills/standards/md-angular-coding-standards)** — TypeScript coding standards, file organization, naming conventions
- **[Desenvolvimento Angular](./skills/standards/md-angular-development)** — Scalable, high-performance Angular application guidance

## Structure

```
skills/
  official/<skill-name>/     # Google Angular Team official skills
  expert/<skill-name>/       # Modern Angular expert skills
  standards/<skill-name>/    # Coding standards & conventions

skills/<bucket>/<skill-name>/
  SKILL.md              # Main skill definition (required)
  references/           # Deep-dive reference material
```

## License

MIT
