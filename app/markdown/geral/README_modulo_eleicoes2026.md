[◄ Índice da base de conhecimento](../README.md)

---

# Domínio Eleicoes2026 — eleitorado e votos (RJ), somente leitura

> NÃO EXISTE ALTERAÇÃO de MIGRATE: apenas no fim de cada ciclo um novo, para a renovação de todo o sistema.

Criado em 2026-11-04. Domínio da API V1 para os dados das eleições 2026 (RJ) importados direto no banco DEV
(`codeigniter54900_db`, conexão `default`). Segue o [`ROADMAP_padrao_modulo.md`](ROADMAP_padrao_modulo.md): **um módulo
por tabela e um por view**, cada um com rotas, controller, service (`Processor`) e model. Este domínio **substitui** o
antigo `data-explorer`, que foi retirado (era um módulo genérico único, fora do padrão).

## 1. Regras do domínio

- **Nome:** o domínio e o grupo de rotas se chamam `Eleicoes2026` / `eleicoes2026-...`.
- **Somente leitura:** só as rotas de consulta são registradas. Os dados são importados; não há create, update nem delete.
  Por isso não existem `CreateRequest`/`UpdateRequest`, `$allowedFields` é `[]` e os métodos `getCreateRules()` e
  `getUpdateRules()` do controller devolvem `[]`.
- **Acesso:** filtro `eleicoesauth` (`Filters/EleicoesAccessFilter.php`), por wildcard `api/v1/eleicoes2026-*/*` em
  `Config/Filters.php`; substitui `jwtauth` + `adminonly` nesses grupos. Aceita (1) o **token especial das Eleições**
  (seção 6) ou (2) o access token de **admin** logado, como antes. Sem `company_id` (catálogo global): qualquer admin
  de qualquer empresa lê.
- **Votos:** os votos de todos os candidatos ficam em um único **módulo** do domínio, `Votos1t2tRj` (nome da tabela em PascalCase; sem número de candidato), com a
  tabela de votos (`EndpointTable.php`) e a view de votos (`EndPointView.php`) na mesma pasta, nos quatro caminhos
  (Routes, Controllers, Services, Models). Candidato novo = novas linhas na tabela (sem módulo novo). Não há
  subpasta por tabela dentro do módulo.
- **Nome do objeto no banco:** tabelas e views com número de candidato levam o número no nome
  (`..._22001_...`), e é por ele que se escolhe a subpasta.

## 2. Módulos

| Objeto no banco | Tipo | Módulo (pasta) | Grupo da API (`/api/v1/...`) |
| --------------- | ---- | -------------- | ---------------------------- |
| `eleitorado_1_turno_2026_RJ` | tabela | `Eleicoes2026/Eleitorado1TurnoRj` | `eleicoes2026-eleitorado-1-turno-rj` |
| `eleitorado_local_votacao_2026_RJ` | tabela | `Eleicoes2026/EleitoradoLocalVotacaoRj` | `eleicoes2026-eleitorado-local-votacao-rj` |
| `view_eleicoes_2026_1_turno_bairro` | view | `Eleicoes2026/Eleicoes1TurnoBairro` | `eleicoes2026-1-turno-bairro-view` |
| `eleicoes_2026_votos_1t_2t_RJ` | tabela | `Eleicoes2026/Votos1t2tRj` | `eleicoes2026-votos-1t-2t-rj` |
| `view_eleicoes_2026_votos_1t_2t_rj` | view | `Eleicoes2026/Votos1t2tRj` (mesmo módulo da tabela) | `eleicoes2026-votos-1t-2t-rj-view` |
| `view_eleicoes_2026_votos_1t_2t_rj_municipio` | view | `Eleicoes2026/Votos1t2tRjMunicipio` | `eleicoes2026-votos-1t-2t-rj-municipio-view` |
| `view_eleicoes_2026_votos_1t_2t_rj_bairro` | view | `Eleicoes2026/Votos1t2tRjBairro` | `eleicoes2026-votos-1t-2t-rj-bairro-view` |

Renomeação (2026-11-28): o módulo `Candidato22001*` virou `Votos1t2tRj*`, as rotas `eleicoes2026-candidato-22001*` viraram `eleicoes2026-votos-1t-2t-rj*` e as views `view_eleicoes_2026_22001_22*` viraram `view_eleicoes_2026_votos_1t_2t_rj*` (script `Redmine/SCRIPTS/Sql/*_renomear_modulo_votos_1t_2t_rj.sql`; HML e KingHost precisam rodá-lo). A tabela `eleicoes_2026_votos_1t_2t_22001_RJ` passou a `eleicoes_2026_votos_1t_2t_RJ` (a tabela agora recebe votos de vários candidatos). Views, Model, migrations e SQLs de `doc/` atualizados; módulo, rota e nomes de view mantidos. HML e KingHost precisam do `RENAME TABLE` e da recriação das 7 views (script em `Redmine/SCRIPTS/Sql/20261128142138_renomear_tabela_votos_1t_2t_rj.sql`).

Não incluído: `eleicao_votacao_local_2024` (é de 2024).

### View de votos por seção

`view_eleicoes_2026_votos_1t_2t_rj` foi criada pelo usuário no banco DEV em 2026-11-04 (a antiga
`view_eleicoes_2026_flavio_menezes` deixou de existir). A definição segue o SQL registrado em
`doc/sql/view/eleicoes_2026_flavio_menezes.sql`: 18 colunas, `nr_turno` vindo do eleitorado (`e.nr_turno`, sempre 1) e
`INNER JOIN` de `eleicoes_2026_votos_1t_2t_RJ` com `eleitorado_1_turno_2026_RJ` por `cd_municipio_zona_secao`.
Conferido por `SELECT`: as 18 colunas são as do `SqlViewModel` e a view devolve 58.918 linhas.

A view não tem `id` nem chave única (várias linhas por seção: cargo e partido); por isso não tem `get/{id}` e a
ordenação deve usar `sort=cd_municipio_zona_secao`.

### Carga de DOUGLAS RUAS (22) na tabela de votos (2026-11-07)

Inseridas em `eleicoes_2026_votos_1t_2t_RJ` as 37.675 linhas de `bu_votos_1t_RJ` com `nr_votavel=22` e
`nm_votavel='DOUGLAS RUAS'` (`ds_cargo` GOVERNADOR, 4.271.199 votos), por `INSERT ... SELECT` direto no DEV (sem
migration). Regra de conversão: `cd_municipio` vira texto; `nr_zona = LPAD(...,3,'0')`; `nr_secao = LPAD(...,4,'0')`;
`cd_municipio_zona_secao = CONCAT(cd_municipio,'.',nr_zona,'.',nr_secao)` (ex.: `58009.255.0023`). `nr_partido` e
`sg_partido` foram preenchidos com 22 e PL (valores modelo da tabela; na origem eram NULL). A tabela passou de 58.918 para 96.593 linhas, e a view
`view_eleicoes_2026_votos_1t_2t_rj` também devolve 96.593 (GOVERNADOR aparece como terceiro `ds_cargo`). Backup anterior:
`src/writable/claude/20261107120000_douglas_ruas_backup.sql`. Rollback:
`DELETE FROM eleicoes_2026_votos_1t_2t_RJ WHERE nm_votavel='DOUGLAS RUAS' AND ds_cargo='GOVERNADOR'`.

### Carga de HELCIO ANGELO (70222) na tabela de votos (2026-11-07)

Inseridas em `eleicoes_2026_votos_1t_2t_RJ` as 1.867 linhas de `bu_votos_1t_RJ` com `nr_votavel=70222` e
`nm_votavel='HELCIO ANGELO'` (`ds_cargo` DEPUTADO ESTADUAL, AVANTE nr_partido 70, 2.788 votos, 1o turno), por
`INSERT ... SELECT` direto no DEV (sem migration/seed), mesma regra de conversao da carga de DOUGLAS RUAS
(registro modelo: origem id 1179, 58009/255/30 -> `58009`/`255`/`0030`/`58009.255.0030`). `sg_partido`, `nr_partido`,
`tp_voto` e `qt_votos` vieram da origem. Ids novos 7161249 a 7163115; zero divergencia entre
`cd_municipio_zona_secao` e a concatenacao. Rollback:
`DELETE FROM eleicoes_2026_votos_1t_2t_RJ WHERE nr_votavel=70222 AND nm_votavel='HELCIO ANGELO'`.

### Carga de EDUARDO PAES (55) e GAROTINHO (10) na tabela de votos (2026-11-08)

Inseridas em `eleicoes_2026_votos_1t_2t_RJ` 74.516 linhas de `bu_votos_1t_RJ` com `ds_cargo='GOVERNADOR'`, `nr_turno=1` e
`nr_votavel IN (55,10)` (o 55 tambem e Ronaldo Caiado, PRESIDENTE: por isso o filtro de cargo), por `INSERT ... SELECT` direto
no DEV (sem migration/seed), mesma regra de conversao da carga de DOUGLAS RUAS (`LPAD` de municipio 5, zona 3, secao 4 e
`cd_municipio_zona_secao` montado). EDUARDO PAES: 37.675 linhas, 3.706.984 votos, partido 55 PSD. GAROTINHO: 36.841 linhas,
274.411 votos, partido 10 REPUBLICANOS. Na origem os dois vinham sem partido; `nr_partido`/`sg_partido` foram preenchidos por
`UPDATE` com as siglas que `bu_votos_1t_RJ` ja usa para os numeros 55 e 10. Rollback:
`DELETE FROM eleicoes_2026_votos_1t_2t_RJ WHERE ds_cargo='GOVERNADOR' AND nr_votavel IN (55,10)`. As views `view_dash_*`
passaram a devolver GOVERNADOR com tres candidatos (22, 55, 10); a Home da empresa `paes55` os separa por `nr_votavel`.

### Carga dos candidatos da empresa `isquierdo22077` na tabela de votos (2026-11-08)

Inseridas em `eleicoes_2026_votos_1t_2t_RJ` 66.022 linhas de `bu_votos_1t_RJ` (`nr_turno=1`), por `INSERT ... SELECT` direto no DEV (sem
migration/seed), mesma regra de conversão da carga de DOUGLAS RUAS. **ALEXANDRE ISQUIERDO MALAFAIA** (22077, DEPUTADO ESTADUAL, PL 22):
26.224 linhas, 83.461 votos. **DR. LUIZINHO** (1177, DEPUTADO FEDERAL, PP 11): 29.137 linhas, 213.904 votos. **SARAH PONCIO** (7777,
DEPUTADO FEDERAL, SOLIDARIEDADE 77): 10.661 linhas, 20.474 votos. Partido, tipo e votos vieram da origem (sem UPDATE). Os outros "Luizinho"
da origem (2247, 7099, 12030) não foram copiados. Primeira vez com **DEPUTADO FEDERAL** na tabela; as views `view_dash_*` e
`view_eleicoes_2026_votos_1t_2t_rj*` o devolvem sem alteração (conferido: totais iguais aos da origem, zero divergência em `cd_municipio_zona_secao`).
Tabela: 172.976 → 238.998 linhas. Rollback: `src/writable/claude/20261108220000_isquierdo22077_candidatos_backup.sql`.

### Carga de SALVINO OLIVEIRA (5525) na tabela de votos (2026-11-29)

Inseridas em `eleicoes_2026_votos_1t_2t_RJ` **8.897 linhas** (26.932 votos) de `bu_votos_1t_RJ_2026` (`nm_votavel='SALVINO OLIVEIRA'`, `ds_cargo='DEPUTADO FEDERAL'`,
`nr_votavel` 5525, PSD 55, turno 1, 81 municípios), por `INSERT ... SELECT` direto no DEV (sem migration/seed), mesma regra de conversão (`LPAD` 5/3/4).
Conferido: totais iguais à origem, zero divergência em `cd_municipio_zona_secao` e **zero seções sem bairro** na view. Tabela: 238.998 → 247.895 linhas.
O 55255 (DEPUTADO ESTADUAL) é de **DR. LUCAS**, outro candidato: não foi carregado. Em 2024 o mesmo Salvino foi VEREADOR 55255; ver
[`README_modulo_eleicoes2024_mapa.md`](README_modulo_eleicoes2024_mapa.md). Script: `Redmine/SCRIPTS/Sql/20261129124500_carga_salvino_2026.sql`.
Rollback: `DELETE FROM eleicoes_2026_votos_1t_2t_RJ WHERE nm_votavel='SALVINO OLIVEIRA' AND ds_cargo='DEPUTADO FEDERAL';`

### Empresa `jcfroes` (2026-11-08)

Sem carga: Douglas Ruas (GOVERNADOR 22), Flávio Bolsonaro (PRESIDENTE 22) e Eduardo Paes (GOVERNADOR 55) já existem na tabela (37.675 linhas cada, 1º turno). Só código do frontend e o slug em `temp_menu` 93/94 (feito na criação da empresa).

### Coluna `nr_votavel` nas views (2026-11-08)

Menezes (22001) e Hélcio (70222) são ambos `DEPUTADO ESTADUAL`; as views agrupavam só por `ds_cargo` e somavam os dois. Recriadas
**direto no DEV** (sem editar o `replace_view`, só no fim do ciclo) com `nr_votavel` na seleção, nos `GROUP BY` e no join do total por cargo:
`view_eleicoes_2026_votos_1t_2t_rj` (+`_bairro`, `_municipio`), `view_dash_resumo_geral`, `view_dash_votos_bairro|local_votacao|municipio|zona` e
`view_dash_ranking_bairro|municipio|zona` (ranking particiona por cargo + `nr_votavel`). `view_dash_votos_partido` já tinha a coluna.
Models `SqlViewModel` correspondentes: `nr_votavel` em `filterFields` e `sortableFields`. Conferido: Dep. Estadual 22001 = 46.700 e
70222 = 2.788 em todas as views. Backup das definições antigas: `src/writable/claude/20261108000000_views_votavel_backup.sql`.
**Pendência:** o `replace_view` do snapshot precisa receber essas definições na renovação do fim do ciclo.

### Views agregadas (2026-11-04)

Criadas direto no DEV (SQL em `doc/sql/view/view_eleicoes_2026_votos_1t_2t_rj_municipio.sql` e `..._bairro.sql`; sem migration,
a renovação do snapshot é do usuário no fim do ciclo). Ambas somam `qt_votos` da `view_eleicoes_2026_votos_1t_2t_rj`:

- `..._municipio`: `cd_municipio`, `nm_municipio`, `ds_cargo`, `qt_votos`, `qt_secoes` (92 municípios x 2 cargos).
- `..._bairro`: acrescenta `nm_bairro` (1.606 linhas de deputado estadual e 2.033 de presidente).

Totais conferidos com a view de origem: DEPUTADO ESTADUAL 46.700 (Coronel Menezes) e PRESIDENTE 4.966.844 (Flávio
Bolsonaro). **Na view o candidato só se distingue por `ds_cargo`** (não há nome/número do votável). `cd_municipio` é o
código do TSE (5 dígitos), não o IBGE do mapa SVG. Rotas de leitura iguais às da view de bairro (`sort=cd_municipio`).
Leitura pela API com token de admin ainda não testada (sem credencial na sessão); `php -l` e `spark routes` ok.

### Views de dashboard `view_dash_*` (2026-11-05)

Para a Home (sem login, token especial da seção 6). Criadas direto no DEV, SQL em `doc/sql/view/view_dash_*.sql`
(sem migration; a renovação do snapshot é do usuário no fim do ciclo). Todas somente leitura, 5 rotas por grupo
(`find`, `get-grouped`, `search`, `get-all`, `get-no-pagination`), sem `get/{id}`. Base: `eleitorado_1_turno_2026_RJ`
(38.738 seções, 12.857.000 eleitores, 92 municípios, 183 pares município-zona, 2.036 pares município-bairro, 5.061
locais) e `eleicoes_2026_votos_1t_2t_RJ` (Coronel Menezes 22001, deputado estadual 46.700 votos; Flávio Bolsonaro,
presidente 4.966.844 votos). Votos são somados por seção e cargo antes do `JOIN` (sem multiplicar o eleitorado).

| View | Módulo (pasta `Eleicoes2026/`) | Grupo (`/api/v1/...`) | Colunas principais |
| ---- | ------------------------------ | --------------------- | ------------------ |
| `view_dash_resumo_geral` | `DashResumoGeral` | `eleicoes2026-dash-resumo-geral-view` | uma linha por cargo: votos, seções, eleitores, locais, municípios, zonas, bairros, % |
| `view_dash_eleitorado_municipio` | `DashEleitoradoMunicipio` | `eleicoes2026-dash-eleitorado-municipio-view` | eleitores (total, federal, estadual, municipal), seções, locais, zonas, bairros, % do estado |
| `view_dash_eleitorado_zona` | `DashEleitoradoZona` | `eleicoes2026-dash-eleitorado-zona-view` | idem por município e zona |
| `view_dash_eleitorado_bairro` | `DashEleitoradoBairro` | `eleicoes2026-dash-eleitorado-bairro-view` | idem por município e bairro |
| `view_dash_votos_municipio` | `DashVotosMunicipio` | `eleicoes2026-dash-votos-municipio-view` | por cargo: votos, seções com voto, eleitores, `pct_votos_eleitorado`, `pct_votos_estado` |
| `view_dash_votos_zona` | `DashVotosZona` | `eleicoes2026-dash-votos-zona-view` | idem por município e zona |
| `view_dash_votos_bairro` | `DashVotosBairro` | `eleicoes2026-dash-votos-bairro-view` | idem por município e bairro (só bairros com voto no cargo) |
| `view_dash_votos_local_votacao` | `DashVotosLocalVotacao` | `eleicoes2026-dash-votos-local-votacao-view` | por local de votação e cargo, com endereço, latitude e longitude |
| `view_dash_votos_partido` | `DashVotosPartido` | `eleicoes2026-dash-votos-partido-view` | por cargo, partido e votável: votos, municípios, seções, `pct_votos_cargo` |
| `view_dash_ranking_municipio` | `DashRankingMunicipio` | `eleicoes2026-dash-ranking-municipio-view` | `RANK()` por cargo: `nr_ranking_votos` e `nr_ranking_pct` |
| `view_dash_ranking_zona` | `DashRankingZona` | `eleicoes2026-dash-ranking-zona-view` | idem por município e zona |
| `view_dash_ranking_bairro` | `DashRankingBairro` | `eleicoes2026-dash-ranking-bairro-view` | idem por município e bairro |

Notas: `cd_municipio` é o código do TSE. Zonas e bairros são sempre dentro de um município (`cd_municipio` + `nr_zona` /
`nm_bairro`). Cada chamada recalcula a view (cerca de 0,7 a 1,4 s por requisição no DEV). Validado em 2026-11-05: 12
grupos = 200 com o token especial (`get-all`, `get-no-pagination`, `search`, `find`), 401 sem token, e `user-manager-view`
= 401 com o token especial. Totais conferidos por `SELECT` (eleitores 12.857.000 em município, zona e bairro).

## 3. Rotas

Base: `{{www}}/index.php/api/v1/<grupo>/...`. Mesmos nomes de rota do padrão, só que apenas as de leitura.

| Verbo | Caminho | Tabelas com `deleted_at` | Tabela de votos (sem `deleted_at`) | View de bairro |
| ----- | ------- | :-: | :-: | :-: |
| POST | `find` | sim | sim | sim |
| POST | `get-grouped` | sim | sim | sim |
| GET | `search?q=` | sim | sim | sim |
| GET | `get/{id}` | sim | sim | não (chave texto) |
| GET | `get-all` | sim | sim | sim |
| GET | `get-no-pagination` | sim | sim | sim |
| GET | `get-deleted/{id}`, `get-with-deleted/{id}`, `get-deleted-all`, `get-all-with-deleted[/{id}]` | sim | não | não |

- Query string padrão: `?page=1&limit=20&sort=id&order=asc`. Corpo do `find`: `{ "campo": "valor" }`.
- A view `view_eleicoes_2026_1_turno_bairro` não tem coluna `id`: a chave é `cd_municipio_zona_secao` (texto com
  pontos, ex.: `58696.027.0149`). Por isso não tem `get/{id}`, e a ordenação padrão deve ser
  `sort=cd_municipio_zona_secao`.
- Sem token: 401. Perfil que não é admin (e sem token especial): 403.

## 6. Token especial das Eleições (sem login) — 2026-11-05

Para a Home da `menezes22001` ler as APIs Eleições sem logar.

| Item | Valor |
| ---- | ----- |
| Emissão | `GET {{www}}/index.php/api/v1/eleicoes-public/token` — **pública** (grupo `eleicoes-public`, fora de qualquer filtro; o wildcard `eleicoes2026-*` não o alcança) |
| Resposta | `data.access_token`, `token_type=Bearer`, `expires_in` (segundos), `scope=eleicoes2026` |
| Claims | `iss`, `aud`, `iat`, `exp`, `typ=eleicoes`, `scope=eleicoes2026`; **sem** `sub`, `sid`, `cid` (nem usuário nem sessão) |
| TTL | `JWT_ELEICOES_TTL` (padrão 3600 s), lido em `Config/Jwt.php` (`eleicoesTtl`) |
| Assinatura | HS256 nativo (`JwtService::issueEleicoesToken`), mesmo `JWT_SECRET`; sem Composer |
| Onde vale | só nos grupos `eleicoes2026-*` (filtro `eleicoesauth`); somente leitura |
| Onde NÃO vale | demais APIs: o `JwtAuthFilter` exige `typ=access` (401) |

Arquivos: `Filters/EleicoesAccessFilter.php`, `Controllers/Api/V1/Eleicoes2026/EleicoesToken/TokenController.php`,
`Config/Routes/Api/v1/Eleicoes2026/EleicoesToken/EndpointPublic.php`, registro em `Config/Routes.php` e alias/lista
`eleicoesauth` em `Config/Filters.php`.

Validado (2026-11-05): token novo emitido sem login; com ele, `get-all` e `get-no-pagination` das views município e
bairro = 200; sem token e com token inválido = 401; com o token especial `auth/me`, `user-manager-view/get-all` e
`template-render/get` = 401. O caminho do admin logado (fallback para `jwtauth` + `adminonly`) **não foi testado**
(sem credencial na sessão). Risco aceito: qualquer visitante obtém leitura das APIs Eleições pelo TTL do token.

## 4. Arquivos (mesmo caminho em cada camada)

```
Config/Routes/Api/v1/Eleicoes2026/<Modulo>/EndpointTable.php  e/ou EndPointView.php
Controllers/Api/V1/Eleicoes2026/<Modulo>/ResourceTableController.php  (ou ResourceViewController.php)
Services/V1/Eleicoes2026/<Modulo>/Processor.php
Models/V1/Eleicoes2026/<Modulo>/SqlTableModel.php  (ou SqlViewModel.php)
```

`<Modulo>` de candidato: `Votos1t2tRj` (tabela e view juntas). Registro dos grupos em `Config/Routes.php` (bloco
`/Eleicoes2026`) e do filtro em `Config/Filters.php` (listas `jwtauth` e `adminonly`).

## 5. Pendências e observações

- Validado: `php -l`, rotas listadas no `spark routes` (todas com `jwtauth adminonly`), 401 sem token, 404 no antigo
  `data-explorer` e `SELECT` direto na view do candidato. **Leitura pela API com token de admin ainda não testada**
  (sem credencial na sessão).
- Tabela de votos sem `deleted_at` nem `created_at`: o model usa `$useSoftDeletes=false` e `$useTimestamps=false`.
- Frontend: consumido pela tela `/v1/svg-2026` (ver `README_SVG_2026.md` do frontend).
- Histórico: o `data-explorer` (plano `20261104150759_api_leitura_busca_todas_tabelas_views`) foi removido em 2026-11-04.

### Tabela `bu_votos_RJ_2024` (2026-11-28)

Detalhe de votação por seção do RJ, Eleições Municipais 2024 (TSE, `detalhe_votacao_secao_2024_RJ.csv`).
72.416 linhas, 92 municípios, cargos Prefeito e Vereador (36.208 cada), turno 1. Uma linha por seção e cargo;
38 colunas do CSV em minúsculas + `id`. Não traz votos por candidato (só aptos, comparecimento, abstenções,
nominais, brancos, nulos, legenda e local de votação).

- Criada **só no DEV**, fora das migrations (mesmo padrão de `bu_votos_1t_RJ_2026`). Sem tela, rota, menu ou ligação
  com outros módulos.
- Carga: `Redmine/SCRIPTS/Py/20261128153829_importar_bu_votos_rj_2024.py` (Latin-1 para UTF-8, datas ISO, `#NULO`
  vira vazio) gera `doc/eleicoes/2026/saida/bu_votos_RJ_2024.csv`; `Redmine/SCRIPTS/Sql/20261128153829_importar_bu_votos_rj_2024.sql`
  (cópia em `doc/eleicoes/scripts/carregar_bu_votos_RJ_2024.sql`) cria a tabela, faz `LOAD DATA INFILE` e os índices.
- Índices: `idx_bv2024_secao (cd_municipio, nr_zona, nr_secao)` e `idx_bv2024_cargo (ds_cargo, nr_turno)`.
- Rollback: `DROP TABLE bu_votos_RJ_2024;`.

### Tabela `detalhe_votacao_secao_2024_RJ` (2026-11-28)

Mesmo CSV do TSE (`detalhe_votacao_secao_2024_RJ.csv`) carregado integralmente, sem filtro: 75.040 linhas
(74.522 da Eleição Ordinária de 2024 e 518 de Eleições Extraordinárias/suplementares). 37 colunas do CSV em
minúsculas + `id`. Sem índices.

- Criada **só no DEV**, fora das migrations. Sem tela, rota, menu ou ligação com outros módulos. Independente de `bu_votos_RJ_2024`.
- Carga: `Redmine/SCRIPTS/Py/20261128170000_importar_detalhe_votacao_secao_2024_rj.py` (Latin-1 para UTF-8, datas ISO, `#NULO`/`#NE` viram vazio) gera
  `doc/eleicoes/2026/saida/detalhe_votacao_secao_2024_RJ.csv`; `Redmine/SCRIPTS/Sql/20261128170000_importar_detalhe_votacao_secao_2024_rj.sql` cria a tabela e faz `LOAD DATA INFILE`.
- Rollback: `DROP TABLE detalhe_votacao_secao_2024_RJ;`.

### Tabela `bu_votos_1t_2t_RJ_2024` (2026-11-28)

Boletim de urna web do TSE (`bweb_1t_RJ_091020241636.csv`, 1,5 GB, layout em `_leiame-boletimurnaweb.pdf`), Eleições Municipais 2024.
45 colunas do CSV em minúsculas, na mesma ordem, + `id`. Carregada com o CSV integral do 1º turno: 3.374.711 linhas (251.044 Prefeito e 3.123.667 Vereador), soma de `qt_votos` = 19.227.996.
Índices `idx_bu24_secao` (município, zona, seção), `idx_bu24_votavel` (cargo, votável) e `idx_bu24_partido`. O `nr_turno` distingue 1º e 2º turno (2º turno ainda não carregado).

- Criada **só no DEV**, fora das migrations. Sem tela, rota, menu ou ligação com outros módulos.
- Regras do CSV para a carga futura: Latin-1, `;`, campos entre aspas; `#NULO#` (texto) e `-1` (número) = NULL.
- Scripts: `Redmine/SCRIPTS/Sql/20261128180000_criar_bu_votos_1t_2t_rj_2024.sql` (criação); carga: `Redmine/SCRIPTS/Py/20261128190000_carregar_bu_votos_1t_2t_rj_2024.py`
  (Latin-1 para UTF-8, `#NULO#`/`-1` viram vazio, `DT_GERACAO` para ISO; gera `doc/eleicoes/2026/saida/bu_votos_1t_2t_RJ_2024.csv`) e
  `Redmine/SCRIPTS/Sql/20261128190000_carregar_bu_votos_1t_2t_rj_2024.sql` (`LOAD DATA INFILE` + índices).
- Colunas varchar (2026-11-28, `Redmine/SCRIPTS/Sql/20261128200000_bu_votos_varchar.sql`): `ano_eleicao`(4), `nr_turno`(2), `cd_tipo_eleicao`, `cd_pleito`, `cd_eleicao`, `cd_municipio`, `nr_zona`, `nr_secao`, `nr_votavel`, `nr_urna_efetivada`, `qt_elei_biom_sem_habilitacao`, `nr_junta_apuradora`, `nr_turma_apuradora` (10). `nm_votavel` já era varchar(150). Ordenação e comparação passam a ser textuais.
- Colunas varchar em `bu_votos_1t_RJ_2026` (2026-11-28, `Redmine/SCRIPTS/Sql/20261128202335_bu_votos_1t_rj_2026_varchar.sql`, só DEV, fora das migrations): `nr_turno` varchar(2) NOT NULL, `cd_municipio`, `nr_zona`, `nr_secao` varchar(10) NOT NULL, `nr_partido` varchar(10) NULL e `nr_votavel` varchar(20) NULL. Conferido: 7123578 linhas e soma de `qt_votos` 59089137, iguais ao antes. Backup em `Redmine/SCRIPTS/Sql/DUMP/20261128202335_backup_bu_votos_1t_rj_2026.sql`. Rollback: `ALTER TABLE` de volta para tinyint/int/smallint ou restaurar o backup.
- Colunas varchar em `bu_votos_2t_RJ_2026` (2026-11-28, `Redmine/SCRIPTS/Sql/20261128202705_bu_votos_2t_rj_2026_varchar.sql`, só DEV, fora das migrations): mesmos tipos e nulidade de `bu_votos_1t_RJ_2026` (`nr_turno` varchar(2); `cd_municipio`, `nr_zona`, `nr_secao`, `nr_partido` varchar(10); `nr_votavel` varchar(20)). Conferido: 152468 linhas e soma de `qt_votos` 10156921, iguais ao antes. Backup em `Redmine/SCRIPTS/Sql/DUMP/20261128202705_backup_bu_votos_2t_rj_2026.sql`. Rollback: `ALTER TABLE` de volta para tinyint/int/smallint ou restaurar o backup.
- Colunas varchar também em `bu_votos_1t_RJ_2024` (2026-11-28, `Redmine/SCRIPTS/Sql/20261128200328_bu_votos_1t_varchar.sql`): `nr_local_votacao`, `cd_cargo_pergunta` (NOT NULL), `nr_partido`, `cd_tipo_urna` e `cd_tipo_votavel`, varchar(10), igualando a `bu_votos_2t_RJ_2024`. Backup em `Redmine/SCRIPTS/Sql/DUMP/20261128200328_backup_bu_votos_1t_rj_2024.sql`. Rollback: `ALTER TABLE` de volta para int/smallint/tinyint.
- Rollback: `DROP TABLE bu_votos_1t_2t_RJ_2024;`.

### Tabela `bu_votos_2t_RJ_2024` (2026-11-28)

Boletim de urna web do TSE, 2º turno das Eleições Municipais 2024 (`bweb_2t_RJ_281020241046.csv`, layout em `_leiame-boletimurnaweb.pdf`).
45 colunas do CSV em minúsculas, na mesma ordem e com os mesmos tipos de `bu_votos_1t_2t_RJ_2024`, + `id`. 8.376 linhas, só cargo Prefeito, 2 municípios
(Niterói 58653 e Petrópolis 58777), 6 zonas, 2.106 combinações município/zona/seção; soma de `qt_votos` = 447.461. `#NULO#` e `-1` viram NULL.

- Criada **só no DEV**, fora das migrations. Sem tela, rota, menu ou ligação com outros módulos.
- Scripts: `Redmine/SCRIPTS/Sql/20261128195726_criar_bu_votos_2t_rj_2024.sql` (criação); `Redmine/SCRIPTS/Py/20261128195726_carregar_bu_votos_2t_rj_2024.py` (Latin-1 para UTF-8; gera `doc/eleicoes/2026/saida/bu_votos_2t_RJ_2024.csv`) e `Redmine/SCRIPTS/Sql/20261128195726_carregar_bu_votos_2t_rj_2024.sql` (`LOAD DATA INFILE` + índices).
- Índices: `idx_bu24_2t_secao`, `idx_bu24_2t_votavel`, `idx_bu24_2t_partido`.
- Colunas varchar (2026-11-28, `Redmine/SCRIPTS/Sql/20261128200119_bu_votos_2t_varchar.sql`): `nr_local_votacao`, `cd_cargo_pergunta` (NOT NULL), `nr_partido`, `cd_tipo_urna` e `cd_tipo_votavel`, todas varchar(10). Backup em `Redmine/SCRIPTS/Sql/DUMP/20261128200119_backup_bu_votos_2t_rj_2024.sql`. Rollback: `ALTER TABLE` de volta para int/smallint/tinyint.
- Rollback: `DROP TABLE bu_votos_2t_RJ_2024;`.

---

[◄ Índice da base de conhecimento](../README.md)

---

### 📌 Metadados do Autor

| Campo               | Informação                                                                                                                   |
| ------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| **Nome**            | Gustavo Hammes                                                                                                               |
| **Local**           | Rio de Janeiro                                                                                                               |
| **LinkedIn**        | [linkedin.com/in/gustavo-hammes](https://www.linkedin.com/in/gustavo-hammes)                                                 |
| **Stack principal** | PHP (Laravel, Symfony, Cake, Codeigniter), Java Spring Boot, JS/TS (React, Angular, Node.js), Mobile (React Native, Flutter) |
