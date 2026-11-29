[◄ Índice da base de conhecimento](../README.md)

---

# Dashboard de Eleições 2026 — Home da empresa `menezes22001` (e helcio-angelo-70222, paes55, isquierdo22077, jcfroes, salvino-oliveira com 2024 + 2026)

Criado em 2026-11-05. Título da Home: "Sistema Eleitoral 2026". Painel eleitoral na Home `/menezes22001`, **sem login**: lê as views `view_dash_*` do domínio
Eleicoes2026 pelo token especial (`typ=eleicoes`, ver `services/v1/eleicoes2026.public.ts` e o README do backend
`README_modulo_eleicoes2026.md`). Substitui os cards informativos que essa Home mostrava; as demais empresas seguem
com a `DefaultHome`.

## Pacotes

| Pacote | Versão | Licença | Uso |
| ------ | ------ | ------- | --- |
| `echarts` | ^6.1.0 | Apache 2.0 | motor dos gráficos (import modular, renderer Canvas) |
| `echarts-for-react` | ^3.0.6 | MIT | adaptador React (`lib/core`, sem o pacote inteiro) |

Instalados em 2026-11-05 por pedido do usuário. Gráfico novo = registrar o tipo em `echarts.use([...])` no
`components/charts/EChart.tsx`; nunca importar `echarts` inteiro.

## Arquivos

```
components/charts/EChart.tsx                 base: build(theme) -> opções; tema Bootstrap claro/escuro (data-bs-theme + --bs-*)
services/v1/eleicoes2026.dash.ts             leitura tipada das views (números da API vêm como texto -> number)
constants/api.ts                             12 grupos eleicoes2026-dash-*-view em API_GROUPS
pages/Home/company/Menezes22001Home.tsx      renderiza o dashboard
pages/Home/company/menezes22001/
  EleicoesDashboard.tsx                      layout, filtros (cargo, métrica) e painéis
  useDashboardData.ts                        5 chamadas em paralelo, estados loading/error/ok, reload
  chartOptions.ts                            opções de cada gráfico (funções puras)
  KpiCard.tsx / RankingBairros.tsx           indicador com contagem animada; tabela com busca e páginas
  dashFormat.ts                              formatadores pt-BR, cores e rótulos por cargo
```

## O que o painel mostra e de qual view vem

| Bloco | View |
| ----- | ---- |
| KPIs (eleitores, votos por cargo, municípios, zonas, locais) e medidores (% dos votos sobre o eleitorado) | `view_dash_resumo_geral` |
| Top 10 municípios (votos ou % do eleitorado) e rosca de participação | `view_dash_votos_municipio` |
| Treemap município › bairro e tabela de ranking de bairros | `view_dash_votos_bairro` |
| Mapa de calor das 20 maiores zonas | `view_dash_votos_zona` |
| Dispersão eleitores x votos por local (600 maiores de cada cargo, eixo Y próprio por cargo) | `view_dash_votos_local_votacao` (`search` com `filters[ds_cargo]`) |

Filtros: botões **Presidente / Governador / Dep. Estadual** (abre com Dep. Estadual selecionado; afetam top 10, treemap, rosca e ranking) e **Votos / % do eleitorado**
(só o top 10). Presidente = Flávio Bolsonaro (22); Governador = Douglas Ruas (22, incluído em 2026-11-07, cor `#2ecc71`); Dep. Estadual = Coronel Menezes (22001). Dep. Estadual da empresa `helcio-angelo-70222` = Hélcio Ângelo (70222). Desde 2026-11-08 as views têm a coluna `nr_votavel` e os candidatos se distinguem por
`ds_cargo` + `nr_votavel` (Dep. Estadual tem dois: 22001 e 70222).

## Cargos por empresa (2026-11-07)

O mesmo `EleicoesDashboard` serve mais de uma empresa. `dashFormat.ts` define `CARGOS_POR_EMPRESA` (slug da URL ->
cargos); empresa sem entrada mostra os 3. `CARGOS` (já filtrado), `CARGO_INICIAL` e `temCargo()` comandam botões,
KPIs, medidores (um por cargo, centros distribuídos por igual), heatmap, dispersão (o eixo Y do Dep. Estadual só existe
com o cargo) e o texto do cabeçalho (`CargoInfo.descricao`).

| Empresa | Home | Cargos | Abre com |
| ------- | ---- | ------ | -------- |
| `menezes22001` | `Menezes22001Home.tsx` | Presidente, Governador, Dep. Estadual | Dep. Estadual |
| `helcio-angelo-70222` | `HelcioAngelo70222Home.tsx` | Presidente, Governador, Dep. Estadual (Hélcio 70222; sem Coronel Menezes) | Dep. Estadual |

**Filtro por candidato:** `dashFormat.ts` define, por empresa, os cargos (`CARGOS_POR_EMPRESA`) e o `numero` (nr_votavel) de cada
um (`DEPUTADO_POR_EMPRESA` troca o Menezes pelo Hélcio). `useDashboardData` descarta as linhas fora de `ehCandidatoExibido(cargo, numero)`
e `fetchDashVotosLocais` consulta só os candidatos da empresa. **Limite:** o filtro é só de tela; as views inteiras (inclui os dois
deputados) continuam nas respostas da API (DevTools). Validado em tela em 2026-11-08: `/helcio-angelo-70222` mostra Dep. Estadual
0,02% do eleitorado (Hélcio) e nenhum texto "Menezes"; `/menezes22001` segue com 46.700 votos.

## Vários candidatos no mesmo cargo — `paes55` (2026-11-08)

`dashFormat.ts`: cada candidato é um `CargoInfo` com `id = cargo|numero` (`idDe(ds_cargo, nr_votavel)`), `icon`, `tone` e `principal`.
O estado `cargo` do painel passou a ser esse `id` (tipo `Cargo = string`); gráficos, ranking, heatmap, medidores e KPIs filtram por
`idDe(linha.cargo, linha.numero) === id`, e os KPIs são um por candidato (`Votos <label>`). Empresa com lista própria usa
`CANDIDATOS_POR_EMPRESA` (tem prioridade sobre `CARGOS_POR_EMPRESA`). `CARGO_INICIAL` = candidato `principal`; o cabeçalho mostra "Candidato
principal" quando outro está selecionado. Menezes e Helcio continuam com a mesma tela.

| Empresa | Home | Candidatos | Abre com |
| ------- | ---- | ---------- | -------- |
| `paes55` | `PaesHome.tsx` | Governador: Eduardo Paes (55, principal), Douglas Ruas (22), Garotinho (10) | Eduardo Paes |
| `isquierdo22077` | `IsquierdoHome.tsx` | Dep. Estadual: Alexandre Isquierdo (22077, principal); Dep. Federal: Dr. Luizinho (1177), Sarah Poncio (7777) | Alexandre Isquierdo |
| `jcfroes` | `JcfroesHome.tsx` | Governador: Douglas Ruas (22, principal) e Eduardo Paes (55); Presidente: Flávio Bolsonaro (22) | Douglas Ruas |

**`jcfroes` (2026-11-08):** sem carga de dados (os três já estão na tabela, 1º turno: Flávio 4.966.844 votos, Douglas 4.271.199, Paes 3.706.984). Entrada `jcfroes` em `CANDIDATOS_POR_EMPRESA` de `dashFormat.ts`, Home `JcfroesHome.tsx` registrada em `companyHomes.ts`. Não conferido logado em tela.

**`isquierdo22077` (2026-11-08):** primeira empresa só com **deputados** e com **Dep. Federal** (`CARGO_DEPUTADO_FEDERAL` em
`eleicoes2026.dash.ts`; `CargoKey` e `ehDeputado()`/`temDeputado()` em `dashFormat.ts`). No gráfico de dispersão de locais, quando todos os
candidatos são deputados (`soDeputados`) há um único eixo "Votos (Dep.)"; com Presidente/Governador junto, deputados seguem no eixo da direita.
Medidores: Alexandre 0–1%, Dr. Luizinho 0–2%, Sarah 0–1%. Conferido em Chrome headless: Home carrega com os 3 candidatos e os percentuais do eleitorado
(0,65%, 1,66%, 0,16%); `tsc -b` e ESLint sem erro. Os contadores animados e os gráficos ainda estavam em animação na captura.

Conferido em tela (Chrome headless, 2026-11-08): Paes 28,83% do eleitorado, Douglas Ruas 33,22%, Garotinho 2,13%; `tsc -b` e ESLint sem erro.
Medidores: Paes e Ruas 0–100%, Garotinho 0–10%.

## Duas campanhas no mesmo painel — `salvino-oliveira` (2026-11-29)

**Uma Home única** (`SalvinoOliveiraHome.tsx`, registrada em `companyHomes.ts`) com o mesmo candidato em duas eleições:

| Botão | Candidato | Views | Base do eleitorado |
| ----- | --------- | ----- | ------------------ |
| Campanha 2024 | Salvino Oliveira, VEREADOR 55255 | `view_dash_2024_*` (grupos `eleicoes2024-dash-*-view`) | município do Rio (5.009.373 eleitores, 12.218 seções) |
| Campanha 2026 (principal) | Salvino Oliveira, DEPUTADO FEDERAL 5525 | `view_dash_*` (grupos `eleicoes2026-dash-*-view`) | estado (12.857.000 eleitores) |

- `dashFormat.ts`: `CargoInfo.campanha` (ano; sem valor = 2026), `CARGO_VEREADOR` em `CargoKey`, entrada `'salvino-oliveira'` em
  `CANDIDATOS_POR_EMPRESA`, e os derivados `anoDe()`, `CAMPANHAS` (anos exibidos) e `CANDIDATOS_2024`.
- `useDashboardData.ts`: se `CANDIDATOS_2024` não está vazio, lê também as 5 views de 2024 (`services/v1/eleicoes2024.dash.ts`:
  `fetchDashResumo2024`, `fetchDashVotosMunicipio2024`, `fetchDashVotosZona2024`, `fetchDashVotosBairro2024`, `fetchDashVotosLocais2024`)
  e **soma** as linhas às de 2026. Como o painel separa candidatos por `cargo + numero`, VEREADOR 55255 não colide com DEP. FEDERAL 5525.
  Empresas sem candidato de 2024 não fazem chamada extra.
- `EleicoesDashboard.tsx`: título e faixa com os anos (`CAMPANHAS`: "2024 e 2026" aqui; "2026" nas demais); a **base do eleitorado**
  (KPIs Eleitores, Municípios, Zonas, Locais e o texto do cabeçalho) segue o **candidato selecionado** (nas demais empresas todas as linhas
  têm a mesma base, então nada muda); o subtítulo do medidor avisa que 2024 é sobre o município e 2026 sobre o estado.
- Conferido em tela (2026-11-29, `localhost:54910/salvino-oliveira`): Campanha 2026 = 26.932 votos (0,21%), 92 municípios, 165 zonas;
  Campanha 2024 = 27.062 votos (0,54%), 5.009.373 eleitores, 1 município, 49 zonas, 1.440 locais, ranking com 161 bairros
  (Cidade de Deus 7.112). `/jcfroes` segue "Sistema Eleitoral 2026" sem chamadas de 2024. Modo claro e celular não conferidos.
- **Desempenho:** as views de 2026 levam ~4 a 10 s cada no DEV; a Home fica em esqueleto até todas responderem (vale para todas as empresas).

## Regras e cuidados

- **Bootstrap primeiro:** cards, grid, botões, tabela, placeholders e barras são classes do Bootstrap; não há SCSS novo.
  Só ficaram `style` inline para tamanhos pontuais e cores do gráfico.
- **Sem `any`:** respostas entram como `unknown` e passam por `normalizeList`; tooltips escapam texto da API (`esc`).
- **Falha de API:** o painel mostra alerta com "Tentar de novo"; a Home não quebra.
- **Desempenho:** cada view leva cerca de 1 s no DEV; as chamadas rodam em paralelo com esqueleto de carregamento. O
  treemap usa 12 municípios x 10 bairros; a dispersão, 1.200 pontos.
- **Heatmap:** a cor é relativa ao maior % de cada cargo (Presidente e Dep. Estadual têm escalas muito diferentes); o
  tooltip mostra o % real.
- **Medidores:** um por cargo exibido (Presidente e Governador 0–100%, Dep. Estadual 0–1%), indicados no rótulo de cada um.
- **KPIs:** 7 cards (6 sem o Dep. Estadual) (`col-xxl` divide a linha por igual), incluindo "Votos Governador".
- **Dispersão:** Presidente e Governador dividem o eixo Y da esquerda (mesma ordem de grandeza); Dep. Estadual tem eixo próprio. `fetchDashVotosLocais` busca 3 x 600 locais.
- **Candidato novo:** nova constante `CARGO_*` em `eleicoes2026.dash.ts`, entrada em `TODOS_CARGOS` (`dashFormat.ts`, com `descricao` e `gaugeMax`; o medidor sai sozinho) e KPI em `EleicoesDashboard.tsx`; as views `view_dash_*` já devolvem todo `ds_cargo` da tabela do candidato.

## Validação (2026-11-05)

`tsc -b` e ESLint sem erro; `npm run build` (com `VITE_BASE_PATH=/projeto54900/public/app/`) ok; Home conferida em
`localhost:54910/menezes22001` (tema escuro) com os totais das views (12.857.000 eleitores, 4.966.844 e 46.700 votos).
Modo claro e celular **não** conferidos em tela.

---

[◄ Índice da base de conhecimento](../README.md)

