# Guia Prático de Skills — Angular

Guia com situações reais e exemplos de como utilizar cada skill do repositório `skill-angular`.

> **Nota:** As skills `md-clean-architecture` (Flutter/Go) e `md-front-end-developer` (React/NextJS) foram excluídas deste guia por não serem skills Angular.

---

## 1. ofc-angular-developer (Oficial Google)

**Skill de referência primária — 37 arquivos de referência cobrindo toda a API Angular.**

### Situações de uso

- Criar componentes com signal inputs/outputs
- Implementar reatividade com Signals, linkedSignal ou resource
- Construir formulários (Signal Forms, Reactive Forms, Template-driven Forms)
- Configurar dependency injection (providers, tokens, hierarquia de injetores)
- Implementar routing (lazy loading, guards, resolvers, animações de rota)
- Construir componentes acessíveis com Angular ARIA (Accordion, Listbox, Combobox, Menu, Tabs, etc.)
- Estilizar com Tailwind CSS ou Angular Animations
- Escrever testes (Vitest, component harnesses, router testing, E2E)
- Usar Angular CLI e migrations

### Como usar

Consultar o SKILL.md como dispatcher. Cada tópico aponta para um arquivo de referência específico. Sempre rodar `ng build` após gerar código.

### Exemplos (conforme a skill)

**Criar projeto novo (conforme regras do SKILL.md):**
```bash
# Verificar se CLI existe
which ng

# Se não existir, instalar
npm install -g @angular/cli

# Criar projeto
npx ng new my-app --interactive=false --ai-config=agents
```

**Signal inputs e outputs (conforme references/inputs.md e outputs.md):**
```typescript
@Component({
  selector: 'app-user-card',
  standalone: true,
  template: `
    <div class="card">
      <h3>{{ name() }}</h3>
      <button (click)="select.emit(id())">Select</button>
    </div>
  `
})
export class UserCardComponent {
  id = input.required<string>();
  name = input.required<string>();
  role = input<string>('User'); // com default
  select = output<string>();
  isSelected = model(false); // two-way binding
}
```

**Signal Forms — preferir em projetos v21+ (conforme references/signal-forms.md):**

A skill orienta: "prefer signal forms" para novos formulários em Angular v21+. Para apps existentes, usar o tipo de formulário já adotado pelo projeto.

**Acessibilidade com Angular ARIA (conforme references/angular-aria.md):**

Consultar a referência ao construir: Accordion, Listbox, Combobox, Menu, Tabs, Toolbar, Tree, Grid.

---

## 2. ofc-angular-new-app (Oficial Google)

**Criação de aplicações Angular com Angular CLI.**

### Situações de uso

- Criar um novo projeto Angular do zero
- Configurar Angular CLI pela primeira vez
- Adicionar Tailwind CSS ao projeto
- Gerar componentes, serviços, pipes, directives, guards, etc.

### Workflow completo (conforme a skill)

```bash
# 1. Verificar Angular CLI
which ng

# 2. Criar aplicação
npx ng new my-app --style=scss --routing --ssr --interactive=false --ai-config=agents

# 3. Gerar código com CLI
npx ng generate component user-profile
npx ng generate service auth
npx ng generate pipe format-date
npx ng generate guard auth
npx ng generate resolver user

# 4. Adicionar Tailwind CSS
npx ng add tailwindcss

# 5. Verificar build
npx ng build
```

**Flags úteis (conforme a skill):**
- `--style=scss|css|less` — formato de stylesheet
- `--routing` — adicionar módulo de routing
- `--ssr` — habilitar server-side rendering
- `--prefix=<prefix>` — prefixo do selector de componentes
- `--skip-tests` — apenas se o usuário pedir explicitamente

---

## 3. ag-angular

**Expert guide para Angular moderno (v20+).**

### Situações de uso

- Implementar Signals como primitivo reativo
- Criar Standalone Components sem NgModule
- Habilitar Zoneless Angular para melhor performance
- Configurar SSR com hydration incremental
- Implementar routing com functional guards e resolvers
- Usar `inject()` para dependency injection moderna
- Testar componentes com signal inputs

### Exemplos (conforme a skill)

**Signals — core API:**
```typescript
import { signal, computed, effect } from '@angular/core';

const count = signal(0);
count.set(5);           // set direto
count.update(v => v+1); // update funcional

const doubled = computed(() => count() * 2); // derivado

effect(() => {
  console.log(`Count changed to: ${count()}`);
});
```

**Zoneless Angular (conforme a skill):**
```typescript
// main.ts — habilitar Zoneless (v20+)
bootstrapApplication(AppComponent, {
  providers: [provideZonelessChangeDetection()]
});
```
Benefícios: sem zone.js patches (~15KB menor), stack traces limpos, melhor interop com micro-frontends.

**Hydration incremental (conforme a skill):**
```html
<app-hero />

@defer (hydrate on viewport) {
  <app-comments />
}

@defer (hydrate on interaction) {
  <app-chat-widget />
}
```

**Signals vs RxJS — quando usar cada (conforme tabela da skill):**

| Caso | Signals | RxJS |
|------|---------|------|
| Estado local do componente | ✅ Preferido | Overkill |
| Valores derivados/computados | ✅ `computed()` | `combineLatest` funciona |
| HTTP requests | ❌ | ✅ HttpClient retorna Observable |
| Event streams | ❌ | ✅ `fromEvent`, operators |
| Flows async complexos | ❌ | ✅ `switchMap`, `mergeMap` |

**Functional route guard (conforme a skill):**
```typescript
export const authGuard: CanActivateFn = (route, state) => {
  const auth = inject(AuthService);
  const router = inject(Router);

  if (auth.isAuthenticated()) return true;

  return router.createUrlTree(['/login'], {
    queryParams: { returnUrl: state.url }
  });
};
```

---

## 4. ag-angular-best-practices

**Otimização de performance com regras priorizadas por impacto.**

### Situações de uso

- Revisar código Angular para performance
- Eliminar waterfalls em data fetching
- Reduzir bundle size com lazy loading e @defer
- Configurar change detection (OnPush + Signals)
- Configurar SSR com hydration incremental
- Otimizar listas grandes com virtual scrolling

### Exemplos (conforme a skill)

**Change Detection — CRITICAL (conforme a skill):**
```typescript
// CORRETO: OnPush + Signals
@Component({
  changeDetection: ChangeDetectionStrategy.OnPush,
  template: `<div>{{ count() }}</div>`
})
export class CounterComponent {
  count = signal(0);
}

// ERRADO: Default change detection com propriedades mutáveis
@Component({
  template: `<div>{{ count }}</div>` // verificado a cada ciclo
})
export class CounterComponent {
  count = 0;
}
```

**Eliminar waterfalls — CRITICAL (conforme a skill):**
```typescript
// ERRADO: subscriptions aninhadas criam waterfalls
this.route.params.subscribe(params => {
  this.userService.getUser(params.id).subscribe(user => {
    this.postsService.getPosts(user.id).subscribe(posts => {});
  });
});

// CORRETO: execução paralela
forkJoin({
  user: this.userService.getUser(id),
  posts: this.postsService.getPosts(id)
}).subscribe(data => { /* buscados em paralelo */ });
```

**@defer para componentes pesados (conforme a skill):**
```html
@defer (on viewport) {
  <app-analytics-chart [data]="data()" />
} @placeholder {
  <div class="chart-skeleton"></div>
}
```

**Pure Pipes sobre métodos no template (conforme a skill):**
```typescript
// CORRETO: pipe pura, memoizada
@Pipe({ name: 'filterActive', standalone: true, pure: true })
export class FilterActivePipe implements PipeTransform {
  transform(items: Item[]): Item[] {
    return items.filter(i => i.active);
  }
}

// ERRADO: método chamado a cada change detection
@for (item of getActiveItems(); track item.id) { ... }
```

**Checklist de novo componente (conforme a skill):**
- `changeDetection: ChangeDetectionStrategy.OnPush`
- `standalone: true`
- Signals para estado (`signal()`, `input()`, `output()`)
- `inject()` para dependências
- `@for` com `track` expression

---

## 5. ag-angular-state-management

**Gerenciamento de estado com Signals, NgRx e RxJS.**

### Situações de uso

- Escolher entre Signal Services, Component Stores ou NgRx Store
- Implementar estado local com Signal Services
- Configurar NgRx SignalStore para feature stores
- Configurar NgRx Store completo (actions, reducers, selectors, effects)
- Migrar de BehaviorSubject para Signals
- Implementar optimistic updates

### Critérios de seleção (conforme a skill)

```
App simples, estado simples       → Signal Services
App média, estado moderado        → Component Stores
App grande, estado complexo       → NgRx Store
Heavy server interaction          → NgRx Query + Signal Services
Real-time updates                 → RxAngular + Signals
```

### Exemplos (conforme a skill)

**Signal Service simples:**
```typescript
@Injectable({ providedIn: 'root' })
export class CounterService {
  private _count = signal(0);
  readonly count = this._count.asReadonly();
  readonly doubled = computed(() => this._count() * 2);

  increment() { this._count.update(v => v + 1); }
  reset() { this._count.set(0); }
}
```

**NgRx SignalStore (conforme a skill):**
```typescript
export const ProductStore = signalStore(
  { providedIn: 'root' },
  withState({ products: [], loading: false, filter: '' }),
  withComputed(store => ({
    filteredProducts: computed(() => {
      const f = store.filter().toLowerCase();
      return store.products().filter(p => p.name.toLowerCase().includes(f));
    })
  })),
  withMethods((store, productService = inject(ProductService)) => ({
    async loadProducts() {
      patchState(store, { loading: true });
      const products = await productService.getAll();
      patchState(store, { products, loading: false });
    },
    setFilter(filter: string) { patchState(store, { filter }); }
  }))
);
```

**Migração de BehaviorSubject para Signals (conforme a skill):**
```typescript
// ANTES: RxJS
private userSubject = new BehaviorSubject<User | null>(null);
user$ = this.userSubject.asObservable();
setUser(user: User) { this.userSubject.next(user); }

// DEPOIS: Signals
private _user = signal<User | null>(null);
readonly user = this._user.asReadonly();
setUser(user: User) { this._user.set(user); }
```

---

## 6. ag-angular-ui-patterns

**Patterns UI para loading, erros, formulários e estados vazios.**

### Situações de uso

- Implementar loading states (skeleton vs spinner)
- Tratar erros de forma visível ao usuário (nunca engolir silenciosamente)
- Desabilitar botões durante operações assíncronas
- Criar empty states para listas/coleções
- Implementar formulários com validação e feedback
- Criar dialogs de confirmação

### Exemplos (conforme a skill)

**Regra de ouro para loading (conforme a skill):**
```html
<!-- Mostrar loading APENAS quando não há dados -->
@if (error()) {
  <app-error-state [error]="error()" (retry)="load()" />
} @else if (loading() && !items().length) {
  <app-skeleton-list />
} @else if (!items().length) {
  <app-empty-state message="No items found" />
} @else {
  <app-item-list [items]="items()" />
}
```

**CRÍTICO — Nunca engolir erros (conforme a skill):**
```typescript
// ERRADO: usuário não vê nada
try { await this.store.create(data); }
catch (error) { console.error(error); } // silencioso!

// CORRETO: erro surfado ao usuário
try {
  await this.store.create(data);
  this.toast.success('Item created');
} catch (error) {
  console.error('createItem failed:', error);
  this.toast.error('Failed to create item. Please try again.');
}
```

**CRÍTICO — Botão desabilitado durante operação (conforme a skill):**
```html
<button (click)="save()" [disabled]="saving()">
  @if (saving()) {
    <app-spinner size="sm" /> Saving...
  } @else {
    Save
  }
</button>
```

**Empty state obrigatório em coleções (conforme a skill):**
```html
@for (item of items(); track item.id) {
  <app-item-card [item]="item" />
} @empty {
  <app-empty-state
    title="No items yet"
    description="Create your first item to get started"
    actionLabel="Create Item"
    (action)="openCreateDialog()" />
}
```

---

## 7. md-angular-coding-standards

**Padrões de código Angular/TypeScript.**

### Situações de uso

- Definir convenções de naming e organização de arquivos
- Estabelecer regras de estilo (indentação, quotes, etc.)
- Verificar type safety (nunca usar `any`)

### Regras-chave (conforme a skill)

- Interfaces para data models (nunca `any`)
- Naming: `isUserLoggedIn`, `fetchData()` — descritivo
- Arquivos em kebab-case: `user-profile.component.ts`
- Single quotes, 2-space indent, `const` para imutáveis
- `inject()` para serviços, `async` pipe para observables
- `NgOptimizedImage` para imagens, `trackBy` com `ngFor`
- Prevenir XSS: nunca usar `innerHTML`, usar sanitização Angular

---

## 8. md-angular-development

**Guia complementar de desenvolvimento Angular.**

### Situações de uso

- Mesmas situações do `md-angular-coding-standards` — as skills são complementares
- Orientação geral sobre standalone components, signals, lazy loading

### Nota

O conteúdo é muito similar ao `md-angular-coding-standards`. Ambas podem ser consultadas em conjunto como referência de estilo e boas práticas gerais.

---

## Tabela de Decisão Rápida

| Cenário | Skill(s) a consultar |
|---------|---------------------|
| Criar projeto Angular novo | `ofc-angular-new-app` |
| Gerar componente/serviço/pipe | `ofc-angular-new-app` (CLI commands) |
| Implementar componente com Signals | `ofc-angular-developer` (references/inputs, outputs, signals-overview) |
| Implementar formulário novo (v21+) | `ofc-angular-developer` (references/signal-forms.md) |
| Implementar routing/guards | `ofc-angular-developer` (references/define-routes, route-guards) |
| Acessibilidade (ARIA) | `ofc-angular-developer` (references/angular-aria.md) |
| Configurar SSR/Hydration | `ag-angular` (seção SSR) + `ag-angular-best-practices` (seção SSR) |
| Configurar Zoneless Angular | `ag-angular` (seção Zoneless) |
| Otimizar performance | `ag-angular-best-practices` |
| Eliminar waterfalls | `ag-angular-best-practices` (seção Async) |
| Reduzir bundle size | `ag-angular-best-practices` (seção Bundle) |
| Escolher solução de estado | `ag-angular-state-management` (critérios de seleção) |
| Implementar NgRx Store | `ag-angular-state-management` (seção NgRx) |
| Implementar Signal Service | `ag-angular-state-management` (Pattern 1/2) |
| Loading/Error/Empty states | `ag-angular-ui-patterns` |
| Formulários com validação visual | `ag-angular-ui-patterns` (seção Forms) |
| Desabilitar botões durante async | `ag-angular-ui-patterns` (seção Button States) |
| Padrões de código/estilo | `md-angular-coding-standards` |
| Testes (Vitest, E2E) | `ofc-angular-developer` (references/testing-fundamentals, e2e-testing) |
| Tailwind CSS | `ofc-angular-new-app` (adicionar) + `ofc-angular-developer` (references/tailwind-css) |
| Animações | `ofc-angular-developer` (references/angular-animations) |
| Migrar BehaviorSubject → Signals | `ag-angular-state-management` (seção Migration) |
