# Estrutura do projeto mobile (React Native / Expo) — 18 passos

Registro, passo a passo, de como a terceira arquitetura do projeto54900 foi criada em
`src/mobile/projeto54900`, em MODO ESTUDO (cada passo foi apresentado e autorizado antes de ser feito).

- Data: 03-12-2026
- Plano: `Redmine/20261203143000_mobile_react_native_estrutura_plano.json`
- Script da instalação: `Redmine/SCRIPTS/Sh/20261203143000_mobile_react_native_estrutura.sh`

## Contexto: as três arquiteturas

| Arquitetura | Pasta | Tecnologia |
|---|---|---|
| Backend | `src/app` | CodeIgniter 4 (PHP), camadas Controller, Request, Service e Model, versionadas em V1 |
| Frontend web | `src/frontend/projeto54900` | React + Vite + TypeScript |
| Mobile | `src/mobile/projeto54900` | React Native (Expo) + TypeScript |

A ideia central: o mobile reaproveita o que o frontend web já tem. React e TypeScript são os mesmos,
então hooks, tipos, utilitários e o contrato da API V1 passam quase sem mudança. O que muda é a camada
visual (não há HTML nem CSS no nativo) e a navegação (não há URL).

Como no frontend e no backend, o desenvolvimento é por módulo, e os arquivos de serviço seguem o nome
da tabela ou view (ex.: `calendarManager.table.ts`, `chatMessages.view.ts`).

## Passo 1 de 18 — Instalação nativa do React Native (Expo)

- **O que foi feito:** executado o script `20261203143000_mobile_react_native_estrutura.sh`, que roda
  `npx create-expo-app@latest projeto54900 --template blank-typescript` dentro de `src/mobile`.
- **Por que Expo:** é a forma recomendada de iniciar um projeto React Native. Não exige Android Studio
  nem JDK para começar e permite testar no celular com o app Expo Go.
- **Por que `blank-typescript`:** o frontend web já é TypeScript, então o mobile segue o mesmo padrão.
- **Resultado:** `App.tsx`, `index.ts`, `app.json`, `package.json`, `tsconfig.json`, `assets/` e
  `node_modules/` (473 pacotes). O `npm install` apontou 3 vulnerabilidades moderadas, não corrigidas.
- **Observações:** não usa Composer. O `node_modules/` é pasta de dependências e não é lido nem alterado.

## Passo 2 de 18 — `.gitignore` (dispensado)

- **Previsto:** acrescentar `node_modules` ao `.gitignore`, se faltasse.
- **O que ocorreu:** o template já traz `node_modules/` na linha 4. Nada foi alterado.

## Passo 3 de 18 — `src/`

- **Pasta:** `src/mobile/projeto54900/src/`
- **Para que serve:** raiz do código da aplicação. O template deixa `App.tsx` e `index.ts` na raiz do
  projeto, e tudo o que for nosso fica aqui dentro.
- **Equivale no frontend:** `src/`.

## Passo 4 de 18 — `src/screens/v1/`

- **Pasta:** `src/mobile/projeto54900/src/screens/v1/`
- **Para que serve:** telas do app. Cada módulo ganha uma subpasta (`screens/v1/<módulo>/`), criada sob
  demanda, com uma tela por ação (ex.: `ListScreen.tsx`, `CreateScreen.tsx`).
- **Equivale no frontend:** `pages/v1/<módulo>/`.
- **Diferença do nativo:** a página se chama "screen". A tela é só um wrapper; a lógica de render fica em
  componente global com props.

## Passo 5 de 18 — `src/navigation/`

- **Pasta:** `src/mobile/projeto54900/src/navigation/`
- **Para que serve:** navegação do app com React Navigation. Terá um `<módulo>.navigator.tsx` por módulo
  e um navegador raiz que os reúne.
- **Equivale no frontend:** `routes/` (`<módulo>.routes.tsx` e `index.tsx`).
- **Diferença do nativo:** não existe URL nem `react-router`. A navegação é por pilha (stack), abas e gavetas.

## Passo 6 de 18 — `src/components/global/`

- **Pasta:** `src/mobile/projeto54900/src/components/global/`
- **Para que serve:** componentes dirigidos por dados e reutilizáveis entre módulos (formulário, lista,
  construção por `table_name`/`id`).
- **Equivale no frontend:** `components/global/`.
- **Regra:** nada fica preso a uma rota. O componente recebe props e a screen apenas o chama.

## Passo 7 de 18 — `src/components/ui/`

- **Pasta:** `src/mobile/projeto54900/src/components/ui/`
- **Para que serve:** componentes visuais básicos (botão, campo de texto, card, modal).
- **Equivale no frontend:** `components/ui/`.
- **Diferença do nativo:** em vez de `div`, `span` e `button`, usa `View`, `Text` e `Pressable`.

## Passo 8 de 18 — `src/components/layout/`

- **Pasta:** `src/mobile/projeto54900/src/components/layout/`
- **Para que serve:** estrutura de tela (cabeçalho, área segura, rodapé, container com rolagem).
- **Equivale no frontend:** `components/layout/`.
- **Diferença do nativo:** precisa tratar a área segura do aparelho (notch e barras do sistema).

## Passo 9 de 18 — `src/services/v1/`

- **Pasta:** `src/mobile/projeto54900/src/services/v1/`
- **Para que serve:** chamadas à API do backend. Um arquivo por tabela ou view, com o nome dela
  (`<tabela>.table.ts`, `<view>.view.ts`).
- **Equivale no frontend:** `services/v1/`.
- **Ligação com o backend:** consome as mesmas rotas V1 de `src/app`, sem rota nova.

## Passo 10 de 18 — `src/hooks/`

- **Pasta:** `src/mobile/projeto54900/src/hooks/`
- **Para que serve:** hooks React customizados.
- **Equivale no frontend:** `hooks/`.
- **Observação:** os hooks do React funcionam igual no nativo, então muitos podem ser copiados do web.

## Passo 11 de 18 — `src/context/`

- **Pasta:** `src/mobile/projeto54900/src/context/`
- **Para que serve:** contextos React (sessão, empresa, tema).
- **Equivale no frontend:** `context/`.
- **Diferença do nativo:** não existe `localStorage`. O token e a sessão usam armazenamento seguro do
  aparelho (ex.: `expo-secure-store`).

## Passo 12 de 18 — `src/types/`

- **Pasta:** `src/mobile/projeto54900/src/types/`
- **Para que serve:** tipos TypeScript (entidades de tabela e view, respostas da API).
- **Equivale no frontend:** `types/`.
- **Observação:** por serem TypeScript puro, podem ser copiados do frontend.

## Passo 13 de 18 — `src/utils/`

- **Pasta:** `src/mobile/projeto54900/src/utils/`
- **Para que serve:** funções puras (formatação de data e moeda, validações, máscaras).
- **Equivale no frontend:** `utils/`.
- **Observação:** o que não depende de DOM é reaproveitável.

## Passo 14 de 18 — `src/constants/`

- **Pasta:** `src/mobile/projeto54900/src/constants/`
- **Para que serve:** valores fixos (URL base da API, chaves de armazenamento, enums).
- **Equivale no frontend:** `constants/`.

## Passo 15 de 18 — `src/config/`

- **Pasta:** `src/mobile/projeto54900/src/config/`
- **Para que serve:** configuração do app (ambientes e temas por empresa).
- **Equivale no frontend:** `config/` (que tem `themes`).
- **Regra:** nenhuma credencial aqui. Segredos só por variável de ambiente, fora do versionamento.

## Passo 16 de 18 — `src/theme/`

- **Pasta:** `src/mobile/projeto54900/src/theme/`
- **Para que serve:** cores, espaçamentos e tipografia, como objetos de tema e `StyleSheet`.
- **Equivale no frontend:** `styles/`.
- **Diferença do nativo:** não há CSS. Todo estilo é objeto JavaScript, aplicado por `StyleSheet.create`.

## Passo 17 de 18 — `src/markdown/README.md`

- **Arquivo:** `src/mobile/projeto54900/src/markdown/README.md`
- **Para que serve:** índice da documentação mobile, com a tabela de equivalência entre as pastas.
- **Equivale no frontend:** `src/markdown/README.md`.
- **Regra do projeto:** documentação faz parte da entrega, e todo markdown novo entra neste índice.

## Passo 18 de 18 — `src/markdown/geral/`

- **Pasta:** `src/mobile/projeto54900/src/markdown/geral/`
- **Para que serve:** documentação geral do mobile, onde fica este documento.
- **Equivale no frontend e no backend:** `markdown/geral/`.

## Desvio em relação ao plano inicial

- **`src/assets/` não foi criada.** O Expo já traz `assets/` na raiz do projeto (ícones e splash), e
  essa é a pasta padrão para imagens e fontes. Por isso o plano passou de 19 para 18 passos.

## Equivalência resumida com o frontend

| Mobile | Frontend web | Muda o quê |
|---|---|---|
| `screens/v1` | `pages/v1` | Nome. |
| `navigation` | `routes` | React Navigation no lugar de URL. |
| `components/*` | `components/*` | `View`/`Text`/`Pressable` no lugar de HTML. |
| `services/v1` | `services/v1` | Quase nada. |
| `hooks`, `types`, `utils`, `constants` | idem | Quase nada. |
| `context` | `context` | Armazenamento seguro no lugar de `localStorage`. |
| `config` | `config` | Igual. |
| `theme` | `styles` | `StyleSheet` no lugar de CSS. |
| `markdown` | `markdown` | Igual. |

## Regras herdadas do projeto

- Módulos e arquivos seguem o nome da tabela/view, como no frontend.
- Lógica de render dirigida por dados fica em componente global com props; a screen é só um wrapper.
- Inglês em código e rotas; PT-BR em comentário e interface.
- Credenciais só por variável de ambiente.

## Verificação

- `npx tsc --noEmit` passou sem erros após a criação das pastas.
- `npx expo start` ainda não foi executado.

## Observações

- O Git não versiona pasta vazia. Antes do primeiro commit, cada pasta precisa de um `.gitkeep` ou do
  primeiro arquivo.
- O template criou `.claude/` e `AGENTS.md` dentro de `projeto54900/`.
- O repositório `src/` é publicado na KingHost, e `mobile/` não entra no build do frontend.
