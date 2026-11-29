[◄ Índice da base de conhecimento](../README.md)

---

## ⛔ BUILD do frontend — SEMPRE ELIMINAR O ANTERIOR E REFAZER DO ZERO

> **REGRA DO USUÁRIO (2026-11-22):** a cada ciclo de REMAKE do MIGRATE, o BUILD
> anterior é **ELIMINADO COMPLETAMENTE** e um **BUILD NOVO é feito do zero**.
> Nunca reaproveitar nem manter arquivos do build anterior.

- Pasta do build: `src/public/app/` (inclui `assets/`). É saída gerada pelo Vite
  (código dividido por tela, com hash no nome), versionada e publicada na KingHost.
- **Ordem obrigatória:** (1) apagar `src/public/app/assets/`; (2) rodar o build do zero;
  (3) conferir o `index.html` e a contagem de arquivos; (4) só então commit.
- Build (Git Bash, a partir de `src/frontend/projeto54900`):
  `MSYS_NO_PATHCONV=1 VITE_BASE_PATH=/projeto54900/public/app/ npm run build`
  (sem `MSYS_NO_PATHCONV=1` os caminhos do `index.html` quebram).
- Conferir: no `src/public/app/index.html`, `src`/`href` começam com
  `/projeto54900/public/app/assets/`; nenhum arquivo órfão em `assets/` (todo arquivo
  alcançável a partir do `index.html`).
- O `vite.config` já usa `emptyOutDir: true` (o build limpa a pasta), mas a exclusão
  manual da pasta antes do build é o passo explícito deste ciclo.
- Os muitos `CreatePage-*.js`, `GetAllPage-*.js`, `UpdatePage-*.js` e `README_*.js` em
  `assets/` são normais: uma tela por arquivo e a base de conhecimento empacotada.
  Sem build anterior misturado, a contagem é a do código atual.

---

## Prompt padrão — pedir um REMAKE novo à IA

> NÃO EXISTE ALTERAÇÃO de MIGRATE: apenas no fim de cada ciclo um novo, para a renovação de todo o sistema.

> Copiar o bloco JSON abaixo, preencher `"timestamp"` com o `AAAAMMDDHHMM` do
> momento e colar como prompt. A IA deve **apenas gerar os 6 arquivos** (3
> `.sql` + 3 classes PHP) em `app/Database/Migrations/`, no formato fixo
> descrito no campo `"formato"` do próprio prompt (que é o padrão revisado
> pelo usuário e prevalece sobre a tabela "Modelo ativo: Migrate REMAKE"
> abaixo). **Não roda `spark migrate`.**

```json
{
  "tarefa": "gerar_remake_migrations",
  "projeto": "projeto54900",
  "conexao": "default (codeigniter54900_db)",
  "timestamp": "AAAAMMDDHHMM",
  "instrucoes": "Gerar um REMAKE completo a partir do estado ATUAL do banco DEV: 3 arquivos .sql (dump) + 3 classes PHP (consumo), TODOS OS 6 com o MESMO timestamp, em app/Database/Migrations/. As 3 classes PHP são TÃO OBRIGATÓRIAS quanto os 3 .sql — a tarefa NÃO está completa com só os .sql. O campo 'formato' abaixo é o padrão revisado pelo usuário: ele prevalece sobre 'mais simples', sobre o que o mysqldump escreve e sobre os REMAKEs anteriores.",
  "fonte_de_dados": [
    "Tabelas, colunas, views e DADOS vêm do banco DEV lido nesta execução.",
    "PROIBIDO montar qualquer um dos 3 .sql reaproveitando, copiando ou 'completando' arquivos .sql de REMAKEs anteriores: o conteúdo deles fica velho e o REMAKE sai com dados errados.",
    "Antes de gerar: listar as tabelas base e as views do banco e contar os registros por tabela.",
    "Antes de escrever cada INSERT: consultar DESCRIBE/SHOW CREATE TABLE da tabela real e usar exatamente esse nome de tabela e essa ordem de colunas — NUNCA supor, adivinhar ou copiar de memória.",
    "Depois de gerar: conferir, tabela por tabela, se a quantidade de tuplas geradas bate com a contagem feita no banco."
  ],
  "formato": {
    "cabecalho_e_rodape": "Cada .sql abre com as 8 linhas /*!40101 ... */ usadas nos REMAKEs anteriores (entre elas /*!40101 SET NAMES utf8 */; e /*!50503 SET NAMES utf8mb4 */;) e fecha com as 5 linhas de restauração (TIME_ZONE, SQL_MODE, FOREIGN_KEY_CHECKS, CHARACTER_SET_CLIENT, SQL_NOTES). Blocos separados por linha em branco.",
    "replace_table": "Por tabela: DROP TABLE IF EXISTS `t`; e CREATE TABLE IF NOT EXISTS `t` (...) ENGINE=...; — sempre com IF NOT EXISTS.",
    "replace_view": "Divisória de 77 hífens precedidos de '-- ' (80 colunas, igual aos REMAKEs anteriores); comentários em português, sem palavra-chave SQL e sem '=' na divisória (regra anti-formatador deste README); SET NAMES utf8mb4; em linha própria; por view: DROP VIEW IF EXISTS `v`; e CREATE VIEW `v` AS com o SELECT alinhado.",
    "seed_bloco": "Por tabela: DELETE FROM `t`; e, na linha seguinte, INSERT INTO `t` (`col1`, `col2`, ...) VALUES — sem linha em branco entre o DELETE e o INSERT.",
    "seed_tuplas": "UMA TUPLA POR LINHA, indentada com TAB (\\t, NUNCA espaços — nem 4, nem 2, nenhum) — igual ao dump real do banco — cada uma terminando em vírgula, a última em ponto e vírgula. Tabela sem registros: fica só o DELETE FROM.",
    "seed_valores": "Espaço depois de cada vírgula entre os valores. Texto entre aspas simples, com aspas simples internas escapadas por barra invertida e aspas duplas internas normais (sem barra invertida antes delas). Nulo é NULL, sem aspas.",
    "seed_exemplo": [
      "DELETE FROM `tabela`;",
      "INSERT INTO `tabela` (`id`, `name`, `hexadecimal`, `created_at`) VALUES",
      "\t(1, 'Black', '#000000', '2026-09-23 17:00:07'),",
      "\t(2, 'grey11', '#1C1C1C', '2026-09-23 17:00:07');"
    ],
    "seed_proibido": "Tuplas separadas apenas por vírgula, sem espaço depois dela, todas na mesma linha, assim: ...) VALUES (1,'Black',...),(2,'grey11',...); — formato padrão do mysqldump. Se usar mysqldump, reformatar o arquivo antes de salvar. Também PROIBIDO indentar as tuplas com espaços (ex.: 4 espaços) — o único caractere correto é TAB (\\t)."
  },
  "arquivos": [
    {
      "ordem": 1,
      "sql": "AAAAMMDDHHMM_replace_table.sql",
      "classe_php": "AAAA-MM-DD-HHMM00_ReplaceTable<AAAAMMDD>.php",
      "conteudo": "DROP TABLE IF EXISTS + CREATE TABLE IF NOT EXISTS de TODAS as tabelas base do banco DEV atual, como em formato.replace_table"
    },
    {
      "ordem": 2,
      "sql": "AAAAMMDDHHMM_seed_table.sql",
      "classe_php": "AAAA-MM-DD-HHMM00_SeedTable<AAAAMMDD>.php",
      "conteudo": "DELETE FROM + INSERT com a lista de colunas e UMA TUPLA POR LINHA (indentação com TAB, ver formato.seed_tuplas), como em formato.seed_exemplo, de TODOS os dados atuais do banco DEV"
    },
    {
      "ordem": 3,
      "sql": "AAAAMMDDHHMM_replace_view.sql",
      "classe_php": "AAAA-MM-DD-HHMM00_ReplaceView<AAAAMMDD>.php",
      "conteudo": "DROP VIEW IF EXISTS + CREATE VIEW de TODAS as views atuais do banco DEV"
    }
  ],
  "regras": [
    "Cada classe PHP é cópia da classe do REMAKE anterior: só lê o .sql ao lado e executa statement por statement (executeSqlFile), sem Forge; nome do arquivo e nome da classe levam o sufixo AAAAMMDD para não colidir no namespace",
    "down() do ReplaceTable e SeedTable vazio; ReplaceView faz DROP VIEW IF EXISTS de cada view",
    "NÃO rodar 'spark migrate' nem qualquer comando que aplique o REMAKE no banco",
    "Apenas CRIAR os 6 arquivos; a aplicação (spark migrate) fica por conta do usuário, após revisão prévia",
    "UM SÓ timestamp por execução. PROIBIDO gerar um timestamp novo se o anterior ficou incompleto: complete o mesmo timestamp, ou apague os arquivos incompletos dele antes de tentar de novo. NUNCA deixar dois conjuntos parciais na pasta",
    "A resposta termina com: nº de tabelas base, nº de views e, por arquivo .sql, o total de bytes e de statements (INSERT/DELETE por tabela, CREATE/DROP por tabela ou view)",
    "Repetir ao final da resposta, sem executar, o comando fixo indicado abaixo deste prompt"
  ],
  "checklist_final": [
    "Antes de dar a tarefa como concluída, listar os 6 caminhos esperados com o timestamp usado nesta execução:",
    "app/Database/Migrations/<timestamp>_replace_table.sql",
    "app/Database/Migrations/<AAAA-MM-DD-HHMM00>_ReplaceTable<AAAAMMDD>.php",
    "app/Database/Migrations/<timestamp>_seed_table.sql",
    "app/Database/Migrations/<AAAA-MM-DD-HHMM00>_SeedTable<AAAAMMDD>.php",
    "app/Database/Migrations/<timestamp>_replace_view.sql",
    "app/Database/Migrations/<AAAA-MM-DD-HHMM00>_ReplaceView<AAAAMMDD>.php",
    "Confirmar CADA um dos 6 como criado. Se QUALQUER um estiver faltando, a tarefa NÃO está concluída — não afirmar sucesso; completar o que falta antes de responder, ou avisar explicitamente o que não foi possível gerar e por quê"
  ]
}
```

**Comando de aplicação — SEMPRE por conta do usuário, após revisão. Repetir
esta linha em toda resposta ao prompt acima; NÃO executar automaticamente:**
 
``` 
# C:\laragon\www\php\habilidade\projeto54900\src\app\markdown\geral\README_migrate.md
cd C:\laragon\www\php\habilidade\projeto54900
podman compose exec php php spark migrate
 
cd C:\laragon\www\js\habilidade\projeto54900
podman compose exec php php spark migrate
 
cd C:\xampp\htdocs\php\projeto54900
podman compose exec php php spark migrate
 
``` 

---

# Migrations — comandos diretos (CodeIgniter 4)

## Modelo ativo: Migrate REMAKE (desde 2026-09-23)

> ⛔ **REGRA DO USUÁRIO (2026-09-24) — NENHUMA MIGRATION NOVA SEM AUTORIZAÇÃO**
>
> - **PROIBIDO** criar migration ou SQL nova por conta própria — nem
>   `alter_table`, nem `seed_table` avulso, nem `create_view`, nem REMAKE.
>   Criar sem autorização **atrapalha** o usuário.
> - **Quem decide quando um novo REMAKE deve ser feito é o usuário — ele
>   avisa.** Até lá, mudanças de schema/dados ficam só no banco DEV e na
>   documentação do módulo, sem arquivo em `app/Database/Migrations/`.
> - **Todo migrate SOBRESCREVE o anterior: DESTRÓI TUDO e REFAZ TUDO.** Não
>   existe migration incremental neste projeto.
> - Contraexemplo (o que **não** fazer): os arquivos criados sem autorização em
>   2026-09-24 — `202609241230_create_view.sql`, `202609241300_alter_table.sql`,
>   `202609241301_seed_table.sql`, `202609241400_alter_table.sql`,
>   `202609241500_seed_table.sql`, `202609241600_seed_table.sql`,
>   `202609241700_alter_table.sql`, `202609241701_seed_table.sql`.

**Decisão do usuário (2026-09-23):** substitui a pausa de 2026-09-22. Não se
escreve migration incremental (Forge, `ALTER TABLE` à mão, `spark
make:migration` por tabela). **Sempre que for preciso rodar os migrates, gera-se
um REMAKE** — um snapshot completo do banco DEV (`codeigniter54900_db`) que
recria tudo do zero.

**Um REMAKE = 3 SQLs + 3 classes PHP**, mesmo timestamp, em
`app/Database/Migrations/`:

| Ordem | SQL (dump do banco DEV)          | Classe PHP                                     | Conteúdo                                         |
| ----- | -------------------------------- | ---------------------------------------------- | ------------------------------------------------ |
| 1     | `AAAAMMDDHHMM_replace_table.sql` | `AAAA-MM-DD-HHMM00_ReplaceTable<AAAAMMDD>.php` | `DROP TABLE IF EXISTS` + `CREATE TABLE` de todas |
| 2     | `AAAAMMDDHHMM_seed_table.sql`    | `AAAA-MM-DD-HHMM00_SeedTable<AAAAMMDD>.php`    | `DELETE` + `INSERT` de todos os dados            |
| 3     | `AAAAMMDDHHMM_replace_view.sql`  | `AAAA-MM-DD-HHMM00_ReplaceView<AAAAMMDD>.php`  | `DROP VIEW IF EXISTS` + `CREATE VIEW` de todas   |

> **Mudança de sufixo (2026-09-27):** a 3ª migration passa de
> `create_view.sql`/`CreateView` para **`replace_view.sql`/`ReplaceView`** —
> mesmo padrão semântico de `replace_table` (destrói e recria). REMAKEs
> criados **antes** de 2026-09-27 continuam com o nome antigo
> (`*_create_view.sql` / `CreateView<AAAAMMDD>`); não foram renomeados.

Regras do REMAKE:

- **Classe = sufixo do nome do arquivo.** O CI4 monta o nome da classe a partir
  do trecho após o timestamp; por isso o sufixo `<AAAAMMDD>` vai no arquivo
  **e** na classe (`ReplaceTable20260922` em
  `2026-09-22-214000_ReplaceTable20260922.php`). Sem sufixo, colide com o
  REMAKE anterior no mesmo namespace.
- **A classe só lê o `.sql` ao lado e executa statement por statement**
  (`executeSqlFile()` + `$this->db->query()`), sem Forge. Espelho:
  `2026-09-22-2140*_*20260922.php`.
- **`CREATE DATABASE` / `USE` do dump são ignorados** pelo `executeSqlFile()`
  do ReplaceTable — o banco vem da conexão (`default`), não do nome cravado no
  `.sql`.
- `down()` do ReplaceTable/SeedTable fica vazio (sem inverso genérico);
  ReplaceView (antes de 2026-09-27: CreateView) faz `DROP VIEW IF EXISTS` de
  cada view.
- **Destrutivo:** `spark migrate` com um REMAKE pendente dropa todas as tabelas
  (inclusive `migrations`) e recarrega os dados do dump. Tudo gravado no banco
  depois do dump se perde — tirar backup antes se houver dado novo.
- Em banco vazio, `spark migrate` roda **todos** os REMAKEs pendentes em ordem;
  o último sobrescreve os anteriores (resultado final correto, só mais lento).
- Credenciais do banco DEV nunca gravadas em arquivo versionado (regra global
  de segredos, `CLAUDE.md`).

### Comentários no SQL de view (`*_replace_view.sql`, antes `*_create_view.sql`) — à prova do formatador

**Pedido do usuário (2026-09-24):** ao criar um SQL de view a pedido do
usuário, os comentários `--` devem sobreviver ao formatador de SQL do editor.
O formatador quebrou o `202609241714_create_view.sql` assim:

- **Divisor `-- =====` vira `-- =  =  =  =`** — e o `SET NAMES utf8mb4;` da
  linha seguinte foi colado dentro do comentário (desativado).
- **Palavra-chave SQL dentro de comentário é jogada para uma linha nova, fora
  do `--`** — ex.: `-- Fonte: SHOW CREATE VIEW de cada uma` virou
  `-- Fonte: SHOW` + `CREATE VIEW de cada uma` solto; `-- cm LEFT JOIN ce`
  virou `LEFT JOIN ce` solto. O MySQL tenta executar essas linhas → erro.

Regras:

- **PROIBIDO divisor com `=`** (`-- =====`). Usar só `-- -----`, que o
  formatador preserva.
- **Nenhuma palavra-chave SQL em comentário** (`SELECT`, `JOIN`, `LEFT JOIN`,
  `CREATE`, `SHOW`, `DROP`, `FROM`, `WHERE`, `NULL`, ...). Descrever em
  português: "junção à esquerda", "sem junção", "vazio", "definição real de
  cada view no banco".
- `SET NAMES utf8mb4;` sempre em linha própria, fora de comentário.
- Espelho: `202609241714_create_view.sql`.

As seções "Criar migration", "Seeds" e o `$DBGroup` abaixo continuam válidos
como referência do CI4, mas o caminho ativo para o `codeigniter54900_db` é o
REMAKE.

---

**Comando principal** — aplicar as migrations no banco padrão
(`codeigniter54900_db`), digitado no host (PowerShell, na raiz do projeto):

```
podman compose exec php php spark migrate
 
```

Item a item:

| Trecho           | O que é                                                                                         |
| ---------------- | ----------------------------------------------------------------------------------------------- |
| `podman compose` | orquestrador de containers; lê o `docker-compose.yml` da pasta atual (igual a `docker compose`) |
| `exec`           | executa um comando **dentro de um container que já está rodando**                               |
| `php` (1º)       | nome do **serviço** no `docker-compose.yml` onde o comando vai rodar                            |
| `php` (2º)       | o **binário PHP** dentro do container (é o container que tem PHP 8.2, não o host)               |
| `spark`          | CLI do CodeIgniter 4 — arquivo `spark` na raiz de `src/`, montado em `/var/www/html`            |
| `migrate`        | ação do `spark`: aplica as migrations ainda não executadas                                      |

Sem `--group`, roda na conexão `default` = banco `codeigniter54900_db`
(credenciais `DB_*` do `docker-compose.yml`, serviço `php`). Para um módulo
específico, acrescentar `-g mapa` / `-g agenda` / `-g chat` — ver "Rodar
migrations". O restante deste arquivo é pré-requisito, variações e comandos
auxiliares.

---

Referência rápida para montar e evoluir os bancos do `projeto54900` com o
`spark`. Conexão `default` → banco `codeigniter54900_db` (usada sem `--group`);
além dela, um grupo por módulo: `mapa`, `agenda`, `chat` (bancos
`projeto54900_mapa`, `projeto54900_agenda`, `projeto54900_chat`).

## Onde rodar os comandos (a partir do host)

O PHP do host é 8.1 e o projeto exige 8.2; `vendor/` não fica no host. O `spark`
executa **dentro do container `php`** (`working_dir` = `/var/www/html`), mas
**você não precisa entrar no container** — todos os comandos são digitados no
**host**, no PowerShell, na raiz do projeto.

**1. Digite isto no host, uma vez, para subir o ambiente:**

``` 
cd C:\laragon\www\php\habilidade\projeto54900
podman compose up -d --build
```

**2. Aplicar as migrations — comando real, digitado no host:**

``` 
cd C:\laragon\www\php\habilidade\projeto54900
cd C:\laragon\www\php\habilidade\projeto54900
podman compose exec php php spark migrate
 
```

Roda na conexão `default` (`codeigniter54900_db`). Para um módulo, acrescente
`-g mapa` / `-g agenda` / `-g chat`.

Todos os demais comandos deste documento seguem o mesmo prefixo, mudando só a
parte final (a ação do `spark`):

```
podman compose exec php php spark migrate:status -g mapa
podman compose exec php php spark migrate:rollback -g mapa
podman compose exec php php spark make:migration CreateExampleTable
```

Leitura do prefixo: `podman` roda no host → `compose exec php` executa no
container `php` que já está de pé → `php spark ...` roda lá dentro. Você **não**
entra no container.

Confirme que o spark responde:

```
podman compose exec php php spark list
```

Notas:

- `docker compose exec php php spark ...` é equivalente (troque `podman` por `docker`).
- Sem TTY (scripts/CI): `podman compose exec -T php php spark <comando>`.
- Se preferir um shell interativo no container: `podman compose exec php sh` e,
  lá dentro, rode `php spark <comando>` sem o prefixo.

Nos exemplos abaixo, `SPARK` é abreviação de `podman compose exec php php spark`
(digitado no host).

## Criar migration

```
SPARK make:migration CreateExampleTable
SPARK make:migration Add_status_to_example
```

Gera `app/Database/Migrations/AAAA-MM-DD-His_Nome.php` (formato de timestamp
`Y-m-d-His_`, definido em `app/Config/Migrations.php`).

**Migration de módulo:** logo após gerar, editar a classe e declarar o grupo —
sem `$DBGroup`, a migration roda na conexão `default` (`codeigniter54900_db`),
não no banco do módulo:

```php
class CreateExampleTable extends Migration
{
    protected $DBGroup = 'agenda';   // mapa | agenda | chat
    // ...
}
```

Migration para o próprio `codeigniter54900_db`: não declarar `$DBGroup` (usa o
`default`).

## Rodar migrations

```
SPARK migrate                      # conexão default => codeigniter54900_db
SPARK migrate -g mapa              # aplica as pendentes no grupo mapa
SPARK migrate -g agenda
SPARK migrate -g chat
SPARK migrate --all                # todos os namespaces (App + libs)
```

Sem `-g`, o `spark` usa `$defaultGroup` (`default` => `codeigniter54900_db`)
para as migrations que não fixam `$DBGroup`. Uma tabela de controle `migrations`
é criada **em cada banco** — o `default` e cada banco de módulo têm a sua.

## Ver o estado

```
SPARK migrate:status              # lista migrations, batch e se foram aplicadas
SPARK migrate:status -g agenda
```

## Reverter

```
SPARK migrate:rollback            # desfaz o último batch (conexão default)
SPARK migrate:rollback -g agenda  # desfaz o último batch do grupo agenda
SPARK migrate:rollback -b 0       # desfaz TUDO até o início
SPARK migrate:rollback -b 3       # volta ao batch 3
```

## Recriar do zero (destrutivo)

```
SPARK migrate:refresh -g agenda   # rollback total + migrate no grupo agenda
SPARK migrate:refresh --all
```

**Comando destrutivo:** dropa e recria todas as tabelas do grupo — perde todos
os dados. Só usar em desenvolvimento.

## Seeds

```
SPARK make:seed ExampleSeeder
SPARK db:seed ExampleSeeder
```

Declarar o grupo na seed (`protected $DBGroup = 'agenda';`) ou obter a conexão
pelo grupo dentro do `run()`.

## Montar o banco do zero

1. Subir o ambiente: `podman compose up -d --build`.
   Em volume MySQL novo, o `docker/mysql/init.sql` cria `codeigniter54900_db`,
   os 3 bancos de módulo e os `GRANT`. Em volume já existente, criar bancos
   novos à mão (Adminer `:54902`).
2. Banco `default` (`codeigniter54900_db`) — migrations sem `$DBGroup`:
   ```
   SPARK migrate
   SPARK migrate:status
   ```
3. Bancos de módulo — cada migration do módulo declara `protected $DBGroup` e
   aplica-se por grupo:
   ```
   SPARK migrate -g mapa
   SPARK migrate -g agenda
   SPARK migrate -g chat
   ```
4. Conferir: `SPARK migrate:status` e `SPARK migrate:status -g <grupo>`.

## Subir o banco no servidor KingHost (MySQL 5.7) — leia antes de importar

Produção (KingHost) roda **MySQL 5.7.29**; o banco local (Podman) roda **MySQL 8.0**.
O snapshot dos 3 pares `.sql` é exportado do local, então sai com sintaxe do MySQL 8
que o 5.7 não aceita. Produção não tem `spark`: a importação é manual (HeidiSQL ou
cliente `mysql`).

### 1. Compatibilidade com MySQL 5.7 (conferir após CADA exportação/REMAKE)

| Sintaxe do MySQL 8 (gerada pelo export)                    | Erro no 5.7                                   | Troca                                                                                                |
| ---------------------------------------------------------- | --------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `regexp_replace(coalesce(phone,''),'[^0-9]','')` nas views | `1305 FUNCTION regexp_replace does not exist` | `replace(replace(replace(replace(replace(coalesce(phone,''),'(',''),')',''),'-',''),' ',''),'+','')` |
| `WITH RECURSIVE tree AS (...)` em `view_location_manager`  | `1064 syntax error near 'recursive'`          | auto-joins de profundidade fixa no lugar do CTE: **12 níveis, `n0..n11`** (desde 2026-11-07). Com 8 níveis, 3 locais de profundidade 8 sumiam em silêncio (banco com 15 locais e 9 níveis). Sempre conferir com `EXCEPT` contra a view real e ampliar se a árvore crescer                                 |
| `roles json NOT NULL DEFAULT (json_array(...))`            | `CREATE TABLE` falha e a tabela NÃO é criada  | `roles json DEFAULT NULL`                                                                            |
| Função de janela: `sum(...) OVER (...)`, `rank() OVER (...)` (views `view_dash_*`) | `1064 ... near 'OVER ()'` | total por grupo: subconsulta escalar ou junção com derivada agregada; `rank()`: `1 + (select count(0) ... onde o valor do outro é maior)` com `<=>` na partição |

**Como o `*_replace_view.sql` é gerado (2026-11-07, REMAKE `202611071912`):** a definição vem de `information_schema.views` do banco DEV (nunca do `.sql` anterior), tirando o prefixo `` `codeigniter54900_db`. `` de cada tabela. Só 4 views precisam de reescrita para o 5.7 (`view_company_memberships`, `view_message_contacts`, `view_message_group_memberships` com `regexp_replace`; `view_location_manager` com `WITH RECURSIVE`). Efeito colateral aceito: `view_message_contacts.phone_digits` passa de `longtext` para `varchar(20)`. Ordem do arquivo: views que dependem de outras (`view_dash_ranking_*`, `view_eleicoes_2026_votos_1t_2t_rj_*`, `view_movement_manager`, `view_product_manager`) vêm depois das dependências. Validação feita aplicando o arquivo num banco descartável só com estrutura (93 views criadas, `SELECT` em todas, colunas iguais às reais) e comparando as 4 reescritas com `EXCEPT` (0 linhas de diferença).

**REMAKE `202611081730/31/32` (2026-11-08, empresa `isquierdo22077`):** `replace_table` (79 tabelas) e `seed_table` foram feitos pelo usuário; o `202611081732_replace_view.sql` (93 views, 177 KB, ASCII puro) foi gerado da definição real em `information_schema.views`, pelo mesmo método acima (4 reescritas para o 5.7: `view_company_memberships`, `view_message_contacts`, `view_message_group_memberships`, `view_location_manager`). Na árvore de locais, a primeira versão da reescrita falhou com `1271 Illegal mix of collations ... 'UNION'` por causa dos `cast(... as char)` no nível 0; resolvido usando `concat()` direto nas colunas em todos os níveis. Validado num banco descartável (`rv_check`, já apagado): 93 `CREATE VIEW`, `SELECT` em todas sem erro, colunas e ordem iguais às reais e `EXCEPT` com 0 linhas nas 4 reescritas (na `view_location_manager` convertendo `path_ids`/`path_names` para `utf8mb4`, porque a view real os devolve em `latin1`).
**Sufixo das classes:** como já existiam `ReplaceTable20261108`, `SeedTable20261108` e `ReplaceView20261108` (REMAKE `0010/0011/0012`), o sufixo só com a data colidiria no namespace; as novas usam data e hora: `2026-11-08-173000_ReplaceTable202611081730.php`, `...173100_SeedTable202611081730.php` e `...173200_ReplaceView202611081730.php`. Quando houver mais de um REMAKE no mesmo dia, usar `AAAAMMDDHHMM` no sufixo.

**REMAKE `202611082141/42/43` (2026-11-08, empresa `jcfroes`):** `replace_table` (78 tabelas) e `seed_table` foram feitos pelo usuário; o `202611082143_replace_view.sql` (93 views, 177.080 bytes, ASCII puro) foi gerado da definição real em `information_schema.views` do DEV, pelo mesmo método do REMAKE anterior (as mesmas 4 reescritas para o 5.7: `view_company_memberships`, `view_message_contacts`, `view_message_group_memberships` e `view_location_manager` com 12 níveis). Classes novas com sufixo `202611082141`: `2026-11-08-214100_ReplaceTable202611082141.php`, `...214200_SeedTable202611082141.php` e `...214300_ReplaceView202611082141.php`, copiadas das do REMAKE `1730` (só nome, caminho do `.sql` e comentário; o `down()` do `ReplaceView` lista as 93 views). Validação num banco descartável (`rv_check2`, já apagado): 93 `CREATE VIEW`, `SELECT` em todas sem erro, colunas e ordem iguais às reais (só mudam de tipo `view_message_contacts.phone_digits` e `view_location_manager.path_ids`, esperado pelas reescritas) e `EXCEPT` com 0 linhas nas 4 reescritas (a única linha diferente em `view_message_contacts` foi o `updated_at` de um login feito durante a conferência). O DEV tem 3 tabelas fora do `replace_table` novo (`audit_logs`, `bu_votos_1t_RJ`, `bu_votos_2t_RJ`); nenhuma view usa essas tabelas. `spark migrate` não foi rodado.

**REMAKE `202611151920/21/22` (2026-11-15):** `replace_table` (80 tabelas, com as novas `sgd_document_types` e `sgd_fields`) e `seed_table` foram feitos pelo usuário; o `202611151922_replace_view.sql` (94 views, 177.681 bytes, ASCII puro) é o do REMAKE `2143` com a nova `view_sgd_document_types` (definição lida de `information_schema.views` do DEV, sem o prefixo do banco). `sgd_fields` não tem view. Classes novas com sufixo `202611151920`: `2026-11-15-192000_ReplaceTable202611151920.php`, `...192100_SeedTable202611151920.php` e `...192200_ReplaceView202611151920.php`, copiadas das do REMAKE `2141` (só nome, caminho do `.sql` e comentário; o `down()` do `ReplaceView` lista as 94 views). `php -l` OK nas 3. `spark migrate` não foi rodado.

**REMAKE `202611221920/21/22` (2026-11-22):** `replace_table` (91 tabelas) e `seed_table` foram refeitos pelo usuario; o `202611221922_replace_view.sql` (102 views, 188.882 bytes, ASCII puro) foi gerado da definicao real em `information_schema.views` do DEV, sem o prefixo do banco, na ordem das dependencias. Mesmas 4 reescritas para o 5.7 (`view_company_memberships`, `view_message_contacts`, `view_message_group_memberships` com `replace` encadeado; `view_location_manager` com 12 niveis). Classes com sufixo `202611221920`: `2026-11-22-192000_ReplaceTable202611221920.php`, `2026-11-22-192100_SeedTable202611221920.php` e `2026-11-22-192200_ReplaceView202611221920.php`, copiadas das do REMAKE `1115` (o `down()` do `ReplaceView` lista as 102 views). Validacao num banco descartavel (`rv_check`, ja apagado): 91 tabelas, 102 views, `SELECT` em todas sem erro, colunas iguais as reais (so mudam de tipo `view_message_contacts.phone_digits` e `view_location_manager.path_ids`, esperado pelas reescritas); as 3 reescritas de telefone deram 0 linhas de diferenca (`EXCEPT`) e a de locais bateu 15 de 15 linhas. `php -l` OK nas 3 classes. `spark migrate` nao foi rodado. Os `Ajuste posterior` abaixo (2026-11-22) descrevem a versao anterior dos arquivos; o DEV real e a fonte.

**Ajuste posterior (2026-11-22):** o `202611221920_replace_table.sql` ganhou `calendar_events.health_exam_id` (com índice e FK para `health_exams`) e `health_allergies.company_id` passou a aceitar NULL; o `202611241922_replace_view.sql` teve `view_calendar_manager` e `view_health_exams` atualizadas (continuam 102 views). Validado aplicando os dois arquivos num banco descartável (91 tabelas, 102 views, `SELECT` em todas). O `seed_table.sql` não reflete os novos registros de `form_manager`/`list_manager`.

**Ajuste posterior (2026-11-22, FK entre módulos aceita NULL):** no `202611221920_replace_table.sql`, `company_id` de `health_exams`, `health_patients`, `health_prescriptions`, `health_records`, `health_registrations` e `health_vitals` passou a `bigint DEFAULT NULL` (FKs mantidas), junto com a `health_allergies` já feita. Validado num banco descartável: 91 tabelas, 0 FK `NOT NULL` em `health_*`, 7 FKs de empresa.

**Ajuste posterior (2026-11-22, sinais vitais):** `health_vitals` ganhou 8 colunas opcionais (glicemia e momento, colesterol total, triglicerídeos, ácido úrico, frequência respiratória, cintura, gordura corporal) no `202611221920_replace_table.sql`, e `view_health_vitals` foi atualizada no `202611241922_replace_view.sql` (102 views). Validado num banco descartável (91 tabelas, 102 views). O `seed_table.sql` não tem as colunas novas, os campos de formulário nem os valores de teste.

**Ajuste posterior (2026-11-22, sinais vitais do guest):** `view_health_vitals` ganhou `patient_user_id` no `202611241922_replace_view.sql` (102 views). O `seed_table.sql` não tem a coluna, os `roles` com `guest` nem os dados de teste.

**Ajuste posterior (2026-11-22, exames e receitas do guest):** `view_health_exams` e `view_health_prescriptions` ganharam `patient_user_id` no `202611241922_replace_view.sql` (102 views). O `seed_table.sql` não tem as colunas, os `roles` com `guest` nem os dados de teste.

**REMAKE `202611291750/51/52` (2026-11-29, ciclo atual):** `replace_table` (95 tabelas) e `seed_table` foram refeitos pelo usuário; o `202611291752_replace_view.sql` (110 views, ASCII puro, literal com acento em `_utf8mb4 0xHEX`) foi gerado da definição real de cada view no banco DEV, ordenadas por dependência, pelo script `Redmine/SCRIPTS/Py/20261129180301_migrate_views_build.py`. As 3 classes PHP (`2026-11-29-175000_ReplaceTable202611291750.php`, `2026-11-29-175100_SeedTable202611291750.php`, `2026-11-29-175200_ReplaceView202611291750.php`) foram geradas por `..._migrate_views_build_classes.py`. `spark migrate` não foi executado. O ciclo anterior `202611221920/21/22` continua na pasta. Build do frontend refeito do zero no mesmo dia.

**Seed dividido (2026-11-29):** nenhum arquivo de seed pode passar de 100 MB. O `202611291751_seed_table.sql` único foi substituído pela pasta `202611291751_seed_table/codeigniter54900_db/` (92 `.sql`, um por tabela, DELETE + INSERT; o maior tem 39 MB). A classe `SeedTable202611291750` lê todos em ordem alfabética (cada arquivo desliga `FOREIGN_KEY_CHECKS`, a ordem não importa). Sem arquivo de seed, e portanto vazias após o migrate: `bu_votos_1t_RJ_2026`, `bu_votos_2t_RJ_2024` e `bu_votos_2t_RJ_2026`.

**Views sem função de janela (2026-11-29, MySQL 5.7 da KingHost):** `view_dash_2024_votos_bairro`, `_municipio` e `_zona` usam `sum(qt_votos) OVER (PARTITION BY ds_cargo, nr_votavel)` no DEV (MySQL 8), o que dá erro 1064 na KingHost. No `202611291752_replace_view.sql` a janela foi trocada por `join` com o total pré-agregado (`t.qt_total`); o gerador `Redmine/SCRIPTS/Py/20261129180301_migrate_views_build.py` faz a troca sozinho. Resultado conferido igual ao da view original (linhas, soma de `qt_votos` e de `pct_votos_estado`). As 3 views no DEV continuam com a janela (não alteradas). Ao gerar um REMAKE novo, rodar a checagem `OVER (` no `.sql` de views.

Checagem rápida antes de subir (deve retornar 0 ocorrências):
```bash
grep -niE "regexp_replace|with recursive|DEFAULT \(json_array|json_table|utf8mb4_0900| over ?\(|row_number|dense_rank|json_arrayagg" \
  202610182152_replace_table.sql 202610182153_seed_table.sql 202610182154_replace_view.sql
```
Tabelas afetadas por `roles`: `location_manager`, `movement_manager`, `product_manager`,
`service_manager`, `service_order`. Efeito: `roles` fica NULL quando o INSERT não informa.

### 2. Encoding — texto acentuado virou `CalendÃ¡rios` / `AuditÃ³rio`
Causa: o HeidiSQL leu o `.sql` (UTF-8 sem BOM) como ANSI e gravou o texto já corrompido.
**REGRA (2026-10-29): todo `.sql` do REMAKE sai em ASCII puro** — sem BOM e sem byte acima
de 127. Texto com acento/símbolo vira `_utf8mb4 0xHEX` (ex.: `Formulário` =
`_utf8mb4 0x466F726D756CC3A172696F`; vale em INSERT, `DEFAULT` e `CASE` de view). Assim o
arrasto no HeidiSQL (KingHost) e o `spark migrate` (DEV/localhost) funcionam sem depender
do encoding do cliente. Ao gerar o REMAKE, converter os literais não-ASCII antes de entregar
e conferir que o arquivo não tem nenhum byte >= 128. Não colocar BOM (o `.php` da migration
lê o `.sql`). Se ainda assim precisar importar por linha de comando:
```bash
mysql --default-character-set=utf8mb4 -h <host> -u <usuario> -p <banco> < 202610182153_seed_table.sql
```
(a senha é pedida no prompt; nunca em arquivo). No HeidiSQL: **Arquivo > Abrir**, escolhendo
a codificação **UTF-8** (conversão na abertura) — não arrastar o arquivo. Ao fim de cada
criação de MIGRATE, a IA deve sugerir essa forma de importação na KingHost. O seed faz
`DELETE FROM` antes de cada `INSERT`; para corrigir, basta recarregá-lo.

### 3. Ordem e conferência (o HeidiSQL segue em frente após erro — o script "roda" mesmo falhando)
1. `*_replace_table.sql` — **apaga e recria todas as tabelas (perde dados)**.
2. Conferir a contagem; deve bater com o número de `CREATE` do arquivo:
   ```sql
   SELECT table_type, COUNT(*) FROM information_schema.tables
   WHERE table_schema = '<banco>' GROUP BY table_type;
   ```
   ```bash
   grep -c "^CREATE TABLE" 202610182152_replace_table.sql   # BASE TABLE esperadas
   grep -c "^CREATE VIEW"  202610182154_replace_view.sql    # VIEW esperadas
   ```
3. `*_seed_table.sql` (com UTF-8, ver item 2).
4. `*_replace_view.sql`.
5. Conferir colunas de uma tabela crítica: `SHOW COLUMNS FROM user_manager;` deve ter
   `token_prev`, `token_prev_until`, `company_ids`.

### 4. Sintomas e causa
| Sintoma                                                                         | Causa provável                                                                                                                              |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `1054 Unknown column 'um.company_ids'` ao criar view                            | `user_manager` do servidor é versão antiga; o `replace_table` não rodou até o fim                                                           |
| `1146 Table ... doesn't exist` ao criar view                                    | o `CREATE TABLE` dela falhou (ver tabela de compatibilidade)                                                                                |
| Login "não dá erro" e volta para a Home; 401 em `temp-nav/find`, `auth/refresh` | `UPDATE user_manager` do login falha (`Unknown column 'token_prev'`): tabela desatualizada. Sem gravar a sessão, todo token novo é recusado |
| Acentos quebrados                                                               | importação sem UTF-8 (item 2)                                                                                                               |

Se faltar só coluna e não puder perder dados, usar `ALTER TABLE ... ADD COLUMN` (sem DROP):
```sql
ALTER TABLE user_manager
  ADD COLUMN token_prev varchar(255) DEFAULT NULL AFTER token,
  ADD COLUMN token_prev_until datetime DEFAULT NULL AFTER token_prev,
  ADD COLUMN company_ids json DEFAULT NULL AFTER user_role_id;
```
Depois do reimport, limpar o Local Storage do navegador (sessão antiga) e logar de novo.

### 5. Diagnóstico de login/401 em produção
- Logs do CodeIgniter: `~/www/projeto54900/writable/logs/log-AAAA-MM-DD.log`
  (`tail -n 40 log-AAAA-MM-DD.log`). Em produção o `threshold` é 4: só erros — as linhas
  `[auth]` (warning/info) não aparecem.
- Navegador: F12, aba **Rede**, clicar na requisição 401 e ler a aba **Resposta**:
  "Token de acesso ausente" (cabeçalho não chega), "invalido ou expirado" (chave/relógio),
  "Sessao encerrada" (token do usuário não confere ou sem vínculo em `company_members`).

### 6. Colação
Local e servidor usam `utf8mb4_general_ci` (as tabelas já declaram a colação por coluna).
Local: `ALTER DATABASE codeigniter54900_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;`
e `command: --character-set-server=utf8mb4 --collation-server=utf8mb4_general_ci` no
serviço `mysql` do `docker-compose.yml` (vale ao recriar o container).

## Observações do projeto

- **Conexão `default`** (`codeigniter54900_db`): credenciais lidas via `env()`
  das chaves `DB_*` do `docker-compose.yml` (serviço `php`). Os grupos de módulo
  usam as constantes `DB_*` de `app/Config/Database.php`. Sem arquivo `.env`.
  Ver [`README_conecta_banco_enviroments.md`](README_conecta_banco_enviroments.md).
- `$defaultGroup = 'default'`. `SPARK migrate` sem `-g` roda no
  `codeigniter54900_db`. Para um módulo, declarar `$DBGroup` na migration e usar
  `-g <grupo>`.
- As migrations REMAKE em `app/Database/Migrations/` **não** declaram
  `$DBGroup`: rodam no `codeigniter54900_db`, inclusive as tabelas do módulo
  `Calendar` (`calendar_manager`, `calendar_events`, ...), que hoje vivem nesse
  banco.
- Testes usam o grupo `tests` (SQLite em memória): `SPARK migrate -g tests` não
  é necessário no fluxo normal.
- `timestampFormat` = `Y-m-d-His_`; tabela de controle = `migrations`;
  `Config\Migrations::$enabled = true`.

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
