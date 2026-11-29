[◄ Índice da base de conhecimento](../README.md)

---

# Eleicoes2024 — views e módulos para o mapa (campanha 2024 x 2026)

> NÃO EXISTE ALTERAÇÃO de MIGRATE: apenas no fim de cada ciclo um novo, para a renovação de todo o sistema.

Criado em 2026-11-29 para a empresa `salvino-oliveira` (SALVINO OLIVEIRA). O mesmo candidato tem duas campanhas e o mapa SVG-2026 as compara **por ano**:
**2024** = VEREADOR, nº 55255, PSD (tabela `eleicoes_2024_votos_1t_2t_RJ`) e **2026** = DEPUTADO FEDERAL, nº 5525, PSD (tabela `eleicoes_2026_votos_1t_2t_RJ`).
Até então o backend de 2024 só tinha o módulo `Votos1t2tRj` (tabela + view de seção, ver [`README_modulo_eleicoes2024.md`](README_modulo_eleicoes2024.md)).
Estes 4 módulos de leitura completam o conjunto que o mapa consome, espelhando os de [Eleicoes2026](README_modulo_eleicoes2026.md).

## 1. Módulos novos (somente leitura, filtro `eleicoesauth`)

| Módulo (`Eleicoes2024/...`) | View | Grupo da API (`/api/v1/...`) | Espelho em 2026 |
| --- | --- | --- | --- |
| `Votos1t2tRjMunicipio` | `view_eleicoes_2024_votos_1t_2t_rj_municipio` | `eleicoes2024-votos-1t-2t-rj-municipio-view` | `Votos1t2tRjMunicipio` |
| `Votos1t2tRjBairro` | `view_eleicoes_2024_votos_1t_2t_rj_bairro` | `eleicoes2024-votos-1t-2t-rj-bairro-view` | `Votos1t2tRjBairro` |
| `DashVotosMunicipio` | `view_dash_2024_votos_municipio` | `eleicoes2024-dash-votos-municipio-view` | `DashVotosMunicipio` (`view_dash_votos_municipio`) |
| `DashVotosBairro` | `view_dash_2024_votos_bairro` | `eleicoes2024-dash-votos-bairro-view` | `DashVotosBairro` (`view_dash_votos_bairro`) |

Cada módulo tem 4 arquivos (Route `Config/Routes/Api/v1/Eleicoes2024/<Modulo>/EndPointView.php`, Controller, Service `Processor.php` e Model `SqlViewModel.php`);
os 4 grupos estão em `Config/Routes.php` e o filtro vem do wildcard `api/v1/eleicoes2024-*` já existente em `Config/Filters.php`.
Rotas: `find`/`get-grouped` (POST), `search`, `get-all`, `get-no-pagination` (GET). Sem `get/{id}` (as views não têm id).

## 2. Views (criadas direto no DEV, sem migration)

SQL em `doc/sql/view/` (um arquivo por view) e `Redmine/SCRIPTS/Sql/20261129124500_views_eleicoes2024.sql`.

- `view_eleicoes_2024_votos_1t_2t_rj_municipio` e `..._bairro`: agregam `view_eleicoes_2024_votos_1t_2t_rj` por município (e bairro), cargo e `nr_votavel`
  (`qt_votos` = soma, `qt_secoes` = seções). Conferido: 1 município (Rio, 60011), 161 bairros, 27.062 votos e 6.706 seções (iguais à view de seção), **0 seções sem bairro**.
- `view_dash_2024_votos_municipio` e `..._bairro`: votos + eleitorado + `pct_votos_eleitorado` + `pct_votos_estado`.
  **Eleitorado 2024:** `eleitorado_1_turno_2024_RJ` tem **uma linha por seção e por cargo** (Prefeito e Vereador), então os eleitores
  (`SUM(qt_aptos)`) e as seções são calculados só com `ds_cargo = 'VEREADOR'`; sem esse filtro o eleitorado dobraria.
  Conferido: Rio de Janeiro 5.009.373 eleitores e 12.218 seções; soma dos votos das duas views = 27.062.

Rollback: `DROP VIEW` das 4 views, remover os 4 grupos de `Config/Routes.php` e apagar as 4 pastas de módulo.
**Pendência:** o `replace_view` do snapshot precisa receber estas 4 definições na renovação do fim do ciclo (regra do projeto).

## 3. Validação (2026-11-29)

`php -l` nos 16 arquivos; cada rota nova devolve 401 sem token e 200 com o token especial das Eleições; login `salvino.admin` em
`salvino-oliveira` (200) consulta as views de bairro e de seção dos dois anos.
Arquivos gerados pelo script `Redmine/SCRIPTS/Py/20261129124500_gerar_modulos_eleicoes2024.py` (copia do módulo 2026, troca de 2026 por 2024).
HML e KingHost precisam rodar os scripts SQL.

## 4. Dashboard da Home (2026-11-29)

A Home única da `salvino-oliveira` (dashboard eleitoral com as campanhas 2024 e 2026 no mesmo painel) lê também resumo, zona e local de
votação de 2024. Mais 3 módulos de leitura, mesmo padrão (4 arquivos cada, gerados por
`Redmine/SCRIPTS/Py/20261129130737_gerar_modulos_dash_2024.py` a partir de `DashVotosBairro`):

| Módulo (`Eleicoes2024/...`) | View | Grupo da API (`/api/v1/...`) | Espelho em 2026 |
| --- | --- | --- | --- |
| `DashResumoGeral` | `view_dash_2024_resumo_geral` | `eleicoes2024-dash-resumo-geral-view` | `DashResumoGeral` (`view_dash_resumo_geral`) |
| `DashVotosZona` | `view_dash_2024_votos_zona` | `eleicoes2024-dash-votos-zona-view` | `DashVotosZona` (`view_dash_votos_zona`) |
| `DashVotosLocalVotacao` | `view_dash_2024_votos_local_votacao` | `eleicoes2024-dash-votos-local-votacao-view` | `DashVotosLocalVotacao` (`view_dash_votos_local_votacao`) |

- Views criadas direto no DEV (sem migration): `Redmine/SCRIPTS/Sql/20261129130737_views_dash_2024.sql` e cópias em `doc/sql/view/`.
  Mesmas colunas das de 2026, com `nr_votavel`. Eleitorado só `ds_cargo = 'VEREADOR'`; o **resumo** conta só os municípios com voto
  (eleição municipal: a base é o município da candidatura, não o estado).
- Conferido: resumo VEREADOR 55255 = 27.062 votos, 5.009.373 eleitores, 12.218 seções, 1.440 locais, 1 município, 49 zonas, 161 bairros;
  soma dos votos por zona (49 linhas) e por local (1.368 linhas) = 27.062. Rotas: 401 sem token, 200 com o token especial; `php -l` sem erro.
- Rollback: `DROP VIEW` das 3 views, remover os 3 grupos de `Config/Routes.php` e apagar as 3 pastas de módulo.
- **Pendência:** as 3 definições entram no `replace_view` na renovação do fim do ciclo (como as 4 anteriores). HML e KingHost precisam rodar o script SQL.

---

[◄ Índice da base de conhecimento](../README.md)
