# skill-angular — Claude Code

**Skills de desenvolvimento Angular organizadas em buckets**
Instale todas ou escolha por bucket/skill.

> Instrucoes completas em `AGENTS.md`. Exemplos praticos em `GUIA-SKILLS.md`.

---

## Regras para Claude Code

1. Skills estao em `skills/<bucket>/<skill>/` — carregue o `SKILL.md` antes de gerar codigo.
2. `ofc-angular-developer` e a skill base — sempre carregar para qualquer tarefa Angular.
3. Novos projetos usam `ofc-angular-new-app` via Angular CLI.
4. Consulte `GUIA-SKILLS.md` para exemplos praticos em portugues.
5. Skills sao auto-contidas e nao dependem de fontes externas.

---

## Skills Disponiveis

| Bucket | Skills |
|--------|--------|
| `official/` | `ofc-angular-developer`, `ofc-angular-new-app` |
| `expert/` | `ag-angular`, `ag-angular-best-practices`, `ag-angular-state-management`, `ag-angular-ui-patterns` |
| `standards/` | `md-angular-coding-standards`, `md-angular-development` |

---

## Instalacao

```bash
# Todas as skills
npx skills add https://github.com/ViniHDSouza/skill-angular

# Um bucket especifico
npx skills add ViniHDSouza/skill-angular/skills/official

# Uma skill especifica
npx skills add ViniHDSouza/skill-angular/skills/expert --skill ag-angular
```

---

## Compatibilidade

| Ferramenta | Arquivo de instrucoes | Skills |
|------------|----------------------|--------|
| Claude Code | `CLAUDE.md` (este) | `skills/` |
| OpenCode | `AGENTS.md` | `skills/` |
| VSCode | `.vscode/settings.json` | `skills/` |
