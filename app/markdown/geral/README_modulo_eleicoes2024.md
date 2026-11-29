[◄ Índice da base de conhecimento](../README.md)

---

# Domínio Eleicoes2024 — votos por seção (RJ), somente leitura

> NÃO EXISTE ALTERAÇÃO de MIGRATE: apenas no fim de cada ciclo um novo, para a renovação de todo o sistema.

Criado em 2026-11-28. Espelha o módulo `Votos1t2tRj` do domínio [Eleicoes2026](README_modulo_eleicoes2026.md): mesma estrutura de tabela,
mesmas 6 rotas de leitura, mesmo filtro `eleicoesauth` (token especial das Eleições ou admin logado). Sem create, update nem delete.

## 1. Módulo

| Objeto no banco | Tipo | Módulo (pasta) | Grupo da API (`/api/v1/...`) |
| --------------- | ---- | -------------- | ---------------------------- |
| `eleicoes_2024_votos_1t_2t_RJ` | tabela | `Eleicoes2024/Votos1t2tRj` | `eleicoes2024-votos-1t-2t-rj` |
| `view_eleicoes_2024_votos_1t_2t_rj` | view | `Eleicoes2024/Votos1t2tRj` (mesmo módulo da tabela) | `eleicoes2024-votos-1t-2t-rj-view` |

Arquivos: `Config/Routes/Api/v1/Eleicoes2024/Votos1t2tRj/EndpointTable.php`, `Controllers/Api/V1/Eleicoes2024/Votos1t2tRj/ResourceTableController.php`,
`Config/Routes/Api/v1/Eleicoes2024/Votos1t2tRj/EndPointView.php`, `Controllers/Api/V1/Eleicoes2024/Votos1t2tRj/ResourceViewController.php`,
`Services/V1/Eleicoes2024/Votos1t2tRj/Processor.php`, `Models/V1/Eleicoes2024/Votos1t2tRj/SqlTableModel.php` e `SqlViewModel.php`. Grupo registrado em `Config/Routes.php`
e filtro `eleicoesauth` pelo wildcard `api/v1/eleicoes2024-*` em `Config/Filters.php`. Não há tela.

## 2. Tabela `eleicoes_2024_votos_1t_2t_RJ`

14 colunas, iguais às de `eleicoes_2026_votos_1t_2t_RJ`: `id`, `sg_uf`, `nr_turno`, `cd_municipio`, `nr_zona`, `nr_secao`,
`cd_municipio_zona_secao`, `ds_cargo`, `tp_voto`, `nr_partido`, `sg_partido`, `nr_votavel`, `nm_votavel`, `qt_votos`.
Índices `idx_ev24_secao`, `idx_ev24_votavel`, `idx_ev24_partido`, `idx_ev24_municipio_zona_secao`. Criada **só no DEV**, fora das migrations.

### Carga de SALVINO OLIVEIRA (2026-11-28)

Origem: `bu_votos_1t_RJ_2024`, filtro `nm_votavel = 'SALVINO OLIVEIRA'` (VEREADOR, PSD 55, `nr_votavel` 55255, 1º turno, município 60011).
**Não filtrar por `nr_votavel`**: o 55255 também pertence a outros candidatos de outros municípios. Resultado: 6.706 linhas, 27.062 votos
(iguais à origem), zero divergência em `cd_municipio_zona_secao`.

Regra de conversão: `nr_zona = LPAD(...,3,'0')`; `nr_secao = LPAD(...,4,'0')`;
`cd_municipio_zona_secao = CONCAT(cd_municipio,'.',nr_zona,'.',nr_secao)` (ex.: `60011.191.0028`); `ds_cargo = UPPER(ds_cargo_pergunta)`;
`tp_voto = UPPER(ds_tipo_votavel)` (NOMINAL); número, partido, votável e votos copiados da origem.

Script: `Redmine/SCRIPTS/Sql/20261128213750_criar_carregar_eleicoes_2024_votos_1t_2t_rj.sql`. Candidato novo = novo `INSERT ... SELECT`
com outro `nm_votavel`. Rollback: `DROP TABLE eleicoes_2024_votos_1t_2t_RJ;` (e remover o grupo em `Config/Routes.php` e o wildcard em `Config/Filters.php`).

Validado: 6 rotas listadas no `spark routes` com `eleicoesauth`; sem token = 401; token especial = 200 (`total` 6.706). HML e KingHost precisam rodar o script.

## 3. View `view_eleicoes_2024_votos_1t_2t_rj` (2026-11-28)

Criada **direto no DEV** (sem migration; a renovação do snapshot é do usuário no fim do ciclo). SQL em `doc/sql/view/view_eleicoes_2024_votos_1t_2t_rj.sql`
e `Redmine/SCRIPTS/Sql/20261128220345_criar_view_eleicoes_2024_votos_1t_2t_rj.sql`. 20 colunas (atualizado em 2026-11-29): votos da tabela + local de votação (`nm_municipio`, `nm_local_votacao`, `ds_endereco`, `nm_bairro`, `nr_cep`, `nr_telefone_local`, `nr_latitude`, `nr_longitude`, `qt_eleitor_secao`).

`INNER JOIN` com `eleitorado_1_turno_2024_RJ` (RJ, 72.416 linhas, só 1º turno; uma linha por seção e por cargo: Prefeito e Vereador). Colunas mapeadas: `ds_endereco` vem de `ds_local_votacao_endereco`
e `qt_eleitor_secao` vem de `qt_aptos`. `cd_situ_local_votacao` não existe na tabela (existia na antiga `eleitorado_local_votacao_2024_RJ`, que deixou de ser usada pela view). Bairro, CEP, telefone, latitude e longitude vêm do complemento da seção 4.
O join é por `cd_municipio`, `nr_zona` e `nr_secao` (convertidos com `CAST`), `nr_turno` **e `ds_cargo`** (sem o cargo as linhas duplicam). `eleitorado_cd_municipio_zona_secao`
é montado por `CONCAT` com `LPAD` (5, 3 e 4).
Sem `id` nem chave única: sem `get/{id}`; ordenar por `sort=cd_municipio_zona_secao`. Rotas: `find`, `get-grouped`, `search`, `get-all`, `get-no-pagination`.

Conferido em 2026-11-29 (troca de tabela): 6.706 linhas e 27.062 votos (iguais à tabela), 6.706 seções; só o 1º turno (a tabela de eleitorado não tem 2º turno); 401 sem token e 200 com o token especial.
**Atualização 2026-11-29 (zona/seção em texto):** em `eleitorado_1_turno_2024_RJ`, `nr_zona` passou a `VARCHAR(3)` e `nr_secao` a `VARCHAR(4)`, com zero à esquerda (ex.: `023`, `0028`), iguais à tabela de votos. O join da view usa `e.nr_zona = v.nr_zona` e `e.nr_secao = v.nr_secao` (sem `CAST`), usando o índice `idx_bv2024_secao`. Conferido: 6.706 linhas, 27.062 votos, 6.706 seções (iguais ao anterior). Script: `Redmine/SCRIPTS/Sql/20261129112137_eleitorado_zona_secao.sql`; backup: `Sql/DUMP/20261129112137_eleitorado_zona_secao_antes.sql`. A tabela não está nas migrations (snapshot); HML e KingHost precisam rodar o script.
Rollback: `DROP VIEW view_eleicoes_2024_votos_1t_2t_rj;` (e remover o grupo em `Config/Routes.php`). HML e KingHost precisam rodar o script.
**Pendência:** o `replace_view` do snapshot precisa receber esta definição na renovação do fim do ciclo.


## 4. Complemento de local de votação em `eleitorado_1_turno_2024_RJ` (2026-11-29)

Colunas `nm_bairro`, `nr_cep`, `nr_telefone_local`, `nr_latitude`, `nr_longitude` e `origem_complemento` (critério usado em cada linha). **Estado final: 100% das 72.416 linhas (4.971 locais) preenchidas.**
Etapas, em ordem de prioridade (scripts em `Redmine/SCRIPTS/Sql/`, backups em `Sql/DUMP/`; nome e endereço normalizados = maiúsculas e só letras/números, comparados sem acento):

| `origem_complemento` | Linhas | Locais | Critério |
|---|---|---|---|
| `nome` | 64.264 | 4.331 | `eleitorado_1_turno_2026_RJ`: `cd_municipio` + `nr_zona` + `nr_local_votacao` + nome igual |
| `endereco` | 3.910 | 283 | idem, com endereço igual (pega local renomeado) |
| `nome_endereco_sem_numero` | 88 | 13 | `cd_municipio` + nome + endereço iguais, sem o número do local |
| `api_viacep` | 1.352 | 117 | ViaCEP (cidade + logradouro; resultado único ou número dentro da faixa); 1 req a cada 1,2 s, cache em `Redmine/SCRIPTS/Py/*_cache.json` |
| `tse_secao` | 2.802 | 227 | `eleitorado_local_votacao_2024_RJ` (TSE) por `cd_municipio` + `nr_zona` + `nr_secao`, turno 1 |

Só casamentos únicos entram. As linhas `api_viacep` receberam CEP e bairro do ViaCEP; latitude, longitude, telefone e os 298 bairros vazios (CEP geral do município, terminado em `000`, não tem bairro) foram completados depois pela tabela do TSE por seção, sem alterar CEP nem `origem_complemento`.
O número do local (`nr_local_votacao`) não é chave permanente: em cerca de 6% dos pares ele aponta para outro local entre 2024 e 2026, por isso a exigência de nome ou endereço iguais.
**Pendência:** `replace_table` do snapshot receber as colunas na renovação do fim do ciclo (regra do projeto).

## 5. Módulos de município, bairro e eleitorado (2026-11-29)

Para o mapa comparar a campanha 2024 com a de 2026 do mesmo candidato, o domínio ganhou 4 módulos de leitura (`Votos1t2tRjMunicipio`, `Votos1t2tRjBairro`,
`DashVotosMunicipio`, `DashVotosBairro`) e 4 views. Detalhe, validação e rollback em [`README_modulo_eleicoes2024_mapa.md`](README_modulo_eleicoes2024_mapa.md).
Rollback: restaurar o dump mais antigo desejado em `Redmine/SCRIPTS/Sql/DUMP/` (`20261129113500_..._antes.sql`, `20261129120000_..._antes.sql`, `20261129140000_..._antes.sql`, `20261129150000_..._antes.sql`).
---

[◄ Índice da base de conhecimento](../README.md)
