# skill-angular

**Repositório de Skills para Desenvolvimento Angular**
Fonte: [github.com/ViniHDSouza/skill-angular](https://github.com/ViniHDSouza/skill-angular)

> **Nota:**
> Este documento é destinado a agentes de IA e LLMs para orientar a seleção e
> aplicação correta das skills ao manter, gerar ou refatorar codebases Angular.
> Humanos também podem utilizá-lo como referência rápida.

---

## Visão Geral

Este repositório contém uma coleção de skills focadas no ecossistema Angular moderno (v20+). As skills são distribuídas em quatro diretórios espelhados para compatibilidade com diferentes plataformas de agentes:

- `.claude/skills/` — Claude Code
- `.agents/skills/` — Agentes genéricos
- `.copilot/skills/` — GitHub Copilot
- `.github/skills/` — GitHub

O conteúdo é idêntico em todos os diretórios. Os diretórios `skin-*` na raiz contêm as fontes originais de cada skill.

---

## Índice de Skills

### Categorias

| Categoria | Skills |
|-----------|--------|
| **Angular Core (oficial Google)** | `ofc-angular-developer`, `ofc-angular-new-app` |
| **Angular Expert** | `ag-angular` |
| **Performance & Best Practices** | `ag-angular-best-practices` |
| **State Management** | `ag-angular-state-management` |
| **UI Patterns** | `ag-angular-ui-patterns` |
| **Coding Standards** | `md-angular-coding-standards`, `md-angular-development` |
| **Não-Angular (genéricos)** | `md-clean-architecture`*, `md-front-end-developer`* |

> \* `md-clean-architecture` cobre Flutter e Go (não Angular). `md-front-end-developer` cobre React/NextJS (não Angular). Ambas foram incluídas no repositório mas não são skills Angular.

---

## Mapa de Skills

### ofc-angular-developer
- **Descrição:** Gera código Angular e fornece orientação arquitetural. Skill oficial do Angular Team @ Google.
- **Quando usar:** Ao criar projetos, componentes ou serviços Angular, ou para boas práticas sobre reatividade (signals, linkedSignal, resource), formulários, dependency injection, routing, SSR, acessibilidade (ARIA), animações, styling (Tailwind CSS), testes ou tooling CLI.
- **Referências (37 arquivos):**
  - **Componentes:** `references/components.md`, `references/inputs.md`, `references/outputs.md`, `references/host-elements.md`, `references/component-styling.md`
  - **Reatividade:** `references/signals-overview.md`, `references/linked-signal.md`, `references/resource.md`, `references/effects.md`
  - **Formulários:** `references/signal-forms.md`, `references/template-driven-forms.md`, `references/reactive-forms.md`
  - **Dependency Injection:** `references/di-fundamentals.md`, `references/creating-services.md`, `references/defining-providers.md`, `references/injection-context.md`, `references/hierarchical-injectors.md`
  - **Routing:** `references/define-routes.md`, `references/loading-strategies.md`, `references/show-routes-with-outlets.md`, `references/navigate-to-routes.md`, `references/route-guards.md`, `references/data-resolvers.md`, `references/router-lifecycle.md`, `references/rendering-strategies.md`, `references/route-animations.md`
  - **Acessibilidade:** `references/angular-aria.md`
  - **Styling/Animações:** `references/tailwind-css.md`, `references/angular-animations.md`
  - **Testes:** `references/testing-fundamentals.md`, `references/component-harnesses.md`, `references/router-testing.md`, `references/e2e-testing.md`
  - **Tooling:** `references/cli.md`, `references/migrations.md`, `references/mcp.md`
- **Regra crítica:** Sempre rodar `ng build` após gerar código para garantir que não há erros.
- **Fonte:** Google LLC (MIT)

### ofc-angular-new-app
- **Descrição:** Cria uma nova aplicação Angular usando o Angular CLI. Skill oficial do Angular Team @ Google.
- **Quando usar:** Sempre que o usuário quiser criar uma nova aplicação Angular.
- **Workflow:**
  1. Verificar se Angular CLI está instalado (`which ng` / `where ng`)
  2. Criar aplicação com `npx ng new <app-name> --interactive=false --ai-config=agents`
  3. Usar `npx ng generate` para gerar componentes, serviços, pipes, diretivas, guards, etc.
  4. Adicionar Tailwind com `npx ng add tailwindcss`
- **Regra:** Preferir Signal Forms para formulários em projetos novos (Angular v21+).
- **Fonte:** Angular Team @ Google (MIT)

### ag-angular
- **Descrição:** Expert em Angular moderno (v20+) — Signals, Standalone Components, Zoneless, SSR/Hydration e patterns reativos.
- **Quando usar:** Ao construir aplicações Angular v20+, implementar Signals, criar Standalone Components, configurar Zoneless, implementar SSR/hydration ou otimizar performance.
- **Quando NÃO usar:** Migração de AngularJS (1.x), legacy Angular sem upgrade, ou issues TypeScript gerais.
- **Tópicos cobertos:** Signals (inputs, outputs, model, queries), Standalone Components, Zoneless Angular, SSR & Hydration (incremental), Routing moderno, Dependency Injection (`inject()`), Component Composition, State Management com Signals, Forms, Performance, Testing.
- **Fonte:** Antigravity

### ag-angular-best-practices
- **Descrição:** Guia de otimização de performance para Angular com regras priorizadas por impacto.
- **Quando usar:** Ao escrever, revisar ou refatorar código Angular para performance, bundle size e rendering.
- **Categorias por prioridade:**
  1. Change Detection (CRITICAL) — Signals, OnPush, Zoneless
  2. Async Waterfalls (CRITICAL) — RxJS patterns, SSR preloading
  3. Bundle Optimization (CRITICAL) — Lazy loading, tree shaking
  4. Rendering Performance (HIGH) — @defer, trackBy, virtualization
  5. Server-Side Rendering (HIGH) — Hydration, prerendering
  6. Template Optimization (MEDIUM) — Control flow, pipes
  7. State Management (MEDIUM) — Signal patterns, selectors
  8. Memory Management (LOW-MEDIUM) — Cleanup, subscriptions
- **Fonte:** Antigravity

### ag-angular-state-management
- **Descrição:** Gerenciamento de estado Angular moderno com Signals, NgRx e RxJS.
- **Quando usar:** Ao configurar estado global, gerenciar component stores, escolher entre soluções de estado ou migrar de patterns legados.
- **Quando NÃO usar:** State management React (usar skills React).
- **Patterns cobertos:** Signal Services (simples), Feature Signal Store, NgRx SignalStore, NgRx Store (global), ComponentStore (RxJS), Server State com Signals, migração de BehaviorSubject para Signals, bridging Signals/RxJS.
- **Critérios de seleção:**
  - App simples → Signal Services
  - App média → Component Stores
  - App grande/complexa → NgRx Store
  - Heavy server interaction → NgRx Query + Signal Services
- **Fonte:** Antigravity

### ag-angular-ui-patterns
- **Descrição:** Patterns UI modernos para loading states, error handling e data display.
- **Quando usar:** Ao construir componentes UI, lidar com dados async ou gerenciar estados de componentes.
- **Princípios:** Nunca mostrar UI stale, sempre surfar erros, optimistic updates, progressive disclosure com `@defer`, graceful degradation.
- **Patterns cobertos:** Loading State (skeleton vs spinner), Control Flow (@if/@for/@defer), Error Handling (hierarquia de erros), Button States, Empty States, Form patterns, Dialog/Modal, Anti-patterns.
- **Fonte:** Antigravity

### md-angular-coding-standards
- **Descrição:** Padrões de código Angular/TypeScript — organização de arquivos, naming conventions e type safety.
- **Quando usar:** Como referência transversal de estilo de código em projetos Angular.
- **Regras-chave:** Interfaces para data models (nunca `any`), kebab-case para arquivos, single quotes, 2-space indent, `const` para imutáveis, `inject()` para DI, `async` pipe para observables, `NgOptimizedImage` para imagens.
- **Fonte:** MindRally

### md-angular-development
- **Descrição:** Orientação para desenvolvimento Angular/TypeScript focado em aplicações web escaláveis e de alta performance.
- **Quando usar:** Como complemento ao `md-angular-coding-standards` para guia de desenvolvimento Angular.
- **Sobreposição:** Conteúdo muito similar ao `md-angular-coding-standards`. As regras são complementares.
- **Fonte:** MindRally

### md-clean-architecture
- **Descrição:** Guidelines para Clean Architecture em aplicações Flutter e Go.
- **⚠️ Nota:** Esta skill NÃO é sobre Angular. Cobre Flutter (com flutter_bloc, Freezed, Dartz) e Go backend. Foi incluída no repositório mas seu conteúdo é para outro ecossistema.
- **Fonte:** MindRally

### md-front-end-developer
- **Descrição:** Expertise em ReactJS, NextJS, JavaScript, TypeScript, HTML, CSS e frameworks UI modernos (TailwindCSS, Shadcn, Radix).
- **⚠️ Nota:** Esta skill NÃO é sobre Angular. Cobre React/NextJS. Foi incluída no repositório mas seu conteúdo é para outro ecossistema.
- **Fonte:** MindRally

---

## Classificação por Origem (skills-lock.json)

| Origem | Skills |
|--------|--------|
| **skin-angular-official** (Google LLC, MIT) | `ofc-angular-developer`, `ofc-angular-new-app` |
| **skin-antigravity** | `ag-angular`, `ag-angular-best-practices`, `ag-angular-state-management`, `ag-angular-ui-patterns` |
| **skin-mindrally** | `md-angular-coding-standards`, `md-angular-development`, `md-clean-architecture`*, `md-front-end-developer`* |

> \* Skills não relacionadas a Angular.

---

## Relação entre Skills Angular

Existem múltiplas skills que cobrem Angular com diferentes focos:

| Skill | Foco | Nível |
|-------|------|-------|
| `ofc-angular-new-app` | **Criação de projeto** — bootstrap com Angular CLI, flags, Tailwind | Scaffolding |
| `ofc-angular-developer` | **Referência oficial** — 37 arquivos de referência cobrindo toda a API Angular | Referência/Implementação |
| `ag-angular` | **Expert guide** — Signals, Standalone, Zoneless, SSR, DI, Routing, Testing | Implementação avançada |
| `ag-angular-best-practices` | **Performance** — 8 categorias priorizadas por impacto | Otimização |
| `ag-angular-state-management` | **Estado** — Signals, NgRx, RxJS, migração | State Management |
| `ag-angular-ui-patterns` | **UI** — Loading, errors, forms, empty states, dialogs | Componentes UI |
| `md-angular-coding-standards` | **Estilo** — Naming, organização, TypeScript standards | Code Style |
| `md-angular-development` | **Desenvolvimento** — Guia geral complementar | Code Style |

---

## Regras para Agentes

1. **`ofc-angular-developer` é a skill de referência primária.** Contém 37 arquivos de referência oficiais do Google cobrindo toda a API Angular. Consultar as referências correspondentes ao tópico antes de gerar código.
2. **Sempre rodar `ng build` após gerar código** (conforme `ofc-angular-developer`).
3. **Para criar projetos novos:** usar `ofc-angular-new-app` e seguir o workflow de 5 passos.
4. **Para performance:** consultar `ag-angular-best-practices` — as categorias são priorizadas por impacto (CRITICAL > HIGH > MEDIUM > LOW).
5. **Para state management:** consultar `ag-angular-state-management` e seguir os critérios de seleção (Signal Services vs NgRx).
6. **Para UI patterns:** consultar `ag-angular-ui-patterns` — nunca engolir erros silenciosamente, sempre desabilitar botões durante operações async.
7. **`md-clean-architecture` e `md-front-end-developer` NÃO são skills Angular.** Não aplicar a projetos Angular.
8. **Preferir Signals sobre RxJS** para estado local e derivado. Usar RxJS para HTTP requests, event streams e flows async complexos (conforme tabela em `ag-angular`).
9. **Preferir Signal Forms** para formulários em projetos Angular v21+ (conforme `ofc-angular-developer`).

---

## Referências

- Documentação Angular oficial: [angular.dev](https://angular.dev)
- Angular Signals Guide: [angular.dev/guide/signals](https://angular.dev/guide/signals)
- Angular SSR Guide: [angular.dev/guide/ssr](https://angular.dev/guide/ssr)
- Angular Update Guide: [angular.dev/update-guide](https://angular.dev/update-guide)
- NgRx Documentation: [ngrx.io](https://ngrx.io/)
- NgRx SignalStore: [ngrx.io/guide/signals](https://ngrx.io/guide/signals)
- Tailwind CSS: [tailwindcss.com](https://tailwindcss.com)
- Angular Blog: [blog.angular.dev](https://blog.angular.dev)
