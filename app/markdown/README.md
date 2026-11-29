# Base de conhecimento — projeto54900

> NÃO EXISTE ALTERAÇÃO de MIGRATE: apenas no fim de cada ciclo um novo, para a renovação de todo o sistema.

Índice geral da base de conhecimento (`src/app/markdown/`). Cada tópico tem uma
palavra-chave e uma frase de 5 palavras. A palavra-chave no índice é âncora para
o resumo correspondente; cada resumo termina com o link para o conteúdo completo.

> Regra: sempre que um novo markdown for criado em `src/app/markdown/` (qualquer
> subpasta), este arquivo deve ser atualizado — nova entrada no índice, novo
> bloco de resumo e novo link. Procedimento em
> [`geral/README_atualiza_readme.md`](geral/README_atualiza_readme.md).

---

## Índice

**1. Entender o sistema**

| #   | Palavra-chave             | Assunto (5 palavras)                  |
| --- | ------------------------- | ------------------------------------- |
| 1   | [`deepseek`](#deepseek)   | Análise de entendimento do sistema    |
| 2   | [`diagramas`](#diagramas) | Gerar diagramas vetoriais de telas    |
| 3   | [`modulo`](#modulo)       | Como criar novos módulos padronizados |

**2. Ambiente e regras**

| #   | Palavra-chave           | Assunto (5 palavras)                      |
| --- | ----------------------- | ----------------------------------------- |
| 4   | [`compose`](#compose)   | Setup do ambiente Docker e example public |
| 5   | [`conexao`](#conexao)   | Conexão de banco por módulo               |
| 6   | [`migracao`](#migracao) | Rodar e reverter migrations CodeIgniter   |
| 7   | [`composer`](#composer) | PHP Composer proibido sem autorização     |

**3. Base compartilhada**

| #   | Palavra-chave                   | Assunto (5 palavras)                     |
| --- | ------------------------------- | ---------------------------------------- |
| 8   | [`rotas`](#rotas)               | Mapa de todas as rotas REST              |
| 9   | [`schema`](#schema)             | Introspecção do banco por API            |
| 10  | [`navmenu`](#navmenu)           | Config do app e árvore de navegação      |
| 11  | [`formulario`](#formulario)     | Módulo de formulários dinâmicos no banco |
| 12  | [`multiempresa`](#multiempresa) | Login por slug e isolamento por empresa  |
| 13  | [`empresas`](#empresas)         | Empresas e acesso individual             |
| 14  | [`upload`](#upload)             | Módulo de anexos para outros módulos     |
| 15  | [`template`](#template)         | Template por empresa em tabelas          |

**4. Módulos de negócio**

| #   | Palavra-chave                                       | Assunto (5 palavras)              |
| --- | --------------------------------------------------- | --------------------------------- |
| 16  | [`messages`](#messages)                             | Mensagens diretas, nunca um chat  |
| 17  | [`chatrooms`](#chatrooms)                           | Módulo de salas de chat moderadas |
| 18  | [`timeline`](#timeline)                             | Módulo de publicações e timeline  |
| 19  | [`map`](#map)                                       | Mapas, pontos, trajetos e CEP     |
| 20  | [`calendar-event-invites`](#calendar-event-invites) | Convite de evento por e-mail      |
| 21  | [`location`](#location)                             | Locais em árvore recursiva livre  |
| 22  | [`eleicoes2026`](#eleicoes2026)                     | Eleitorado e votos 2026, leitura  |

**5. Operação e manutenção**

| #   | Palavra-chave                 | Assunto (5 palavras)                  |
| --- | ----------------------------- | ------------------------------------- |
| 22  | [`kinghost`](#kinghost)       | Deploy via git na hospedagem KingHost |
| 23  | [`avaliacao`](#avaliacao)     | Valor comercial do sistema, teto      |
| 24  | [`atualizacao`](#atualizacao) | Registrar novo markdown neste índice  |
| 25  | [`podman`](#podman)           | Vite e Podman: porta bloqueada        |
| 26  | [`independencia`](#independencia) | Módulos independentes, ligação sob pedido |
| 27  | [`product`](#product) | Produto de qualquer escala, atributos |
| 28  | [`movement`](#movement) | Entrada, saída, separação, desperdício, encomenda |
| 29  | [`service`](#service) | Serviço qualquer: pedido, prazo, prestador |

---

## Resumos

### `deepseek`

Análise de entendimento do sistema antes do novo módulo, gravada a pedido do
usuário para conferência. Cobre os três pedidos: como o sistema é desenvolvido
(backend por módulo, frontend por página/`FormGrid`/motor de listagem, base de
conhecimento e fluxo de plano), o que é o BUILD de Form/List/Menu (definição no
banco renderizada por Build, com a ação `Build` em `list_actions` do
`form-manager` e a rota `/v1/form-constructor/:table/:id`) e o modelo de migrate
REMAKE (destrutivo, só sob autorização; estrutura e dados alterados direto no
banco DEV). Fecha com as lacunas observadas e os pontos em aberto.

[`geral/README_DeepSeek.md`](geral/README_DeepSeek.md) — análise de entendimento do sistema antes do novo módulo.

### `diagramas`

Pasta dos **diagramas vetoriais de tela**: o caminho completo que uma requisição
percorre para construir a tela — do boot do SPA até as tabelas do banco — com os
nomes reais dos arquivos em cada camada e subcamada. Cada diagrama sai em dois
artefatos do **mesmo modelo de dados**: `.svg` para visualizar (autocontido,
imprime em PDF, entra em markdown por imagem) e `.drawio` para editar. O
`README.md` da pasta é o **método global** — roteiro de análise, métricas de
layout, validação e o **PROMPT em JSON** para pedir a próxima tela — e não é
ancorado em nenhum módulo: o módulo aparece apenas como exemplo publicado.

[`geral/diagramas/README.md`](geral/diagramas/README.md) — método e prompt para gerar diagramas vetoriais de qualquer tela.

[`geral/diagramas/README_diagrama_timeline_home_feed.svg`](geral/diagramas/README_diagrama_timeline_home_feed.svg) — exemplo publicado do padrão, para visualizar.

[`geral/diagramas/README_diagrama_timeline_home_feed.drawio`](geral/diagramas/README_diagrama_timeline_home_feed.drawio) — o mesmo exemplo, para editar.

### `modulo`

Padrão **obrigatório** para todo módulo novo da API V1: Routes + Controller +
Request + Processor/Service + Model + Migration, com classes base e SOLID. Fixa
a árvore de arquivos, o contrato de rotas (18 de tabela + 10 de view), o
envelope de resposta e o mapa tipo-de-coluna → regra de validação. Traz o
checklist para criar um módulo do zero e as pendências em aberto (ex.:
`DB_GROUP_001` aponta para grupo inexistente).

[`geral/ROADMAP_padrao_modulo.md`](geral/ROADMAP_padrao_modulo.md) — padrão obrigatório de módulo da API V1.

### `pod`

Como levantar o ambiente Podman do zero (pod `projeto54900.yaml`): serviços
(`mysql`, `adminer`, `php`, `node` WebSocket, `nginx`), Dockerfiles em
`podman/php` e `podman/node` e portas no host (`54900` app, `54901` mysql,
`54902` adminer). Credenciais geradas no pod, sem `.env`.


[`geral/README_podman_pod.md`](geral/README_podman_pod.md) — pod Podman (`projeto54900.yaml`): portas 54900-54902, credenciais sem `.env`, build das imagens e subida.

### `conexao`

Como o sistema conecta aos bancos usando podman e o pod (`projeto54900.yaml`). Há a
conexão `default` (banco `codeigniter54900_db`, credenciais `DB_*` via `env()`)
e um grupo nomeado por módulo (`mapa`, `agenda`, `chat`, constantes `DB_*` da
classe). Sem arquivo `.env`. Inclui como subir os containers e como adicionar um
novo módulo/banco.

[`geral/README_conecta_banco_enviroments.md`](geral/README_conecta_banco_enviroments.md) — conexão de bancos com podman e o pod (`projeto54900.yaml`).

### `migracao`

Comandos diretos do `spark` para criar, aplicar e reverter migrations, digitados
no host com `podman compose exec php php spark ...` (o container tem PHP 8.2).
`migrate` sem `-g` roda na conexão `default` (`codeigniter54900_db`);
`-g mapa|agenda|chat` para os módulos. Cobre `make:migration`, `migrate:status`,
`rollback`, `migrate:refresh` (destrutivo), seeds e o fluxo de montar o banco do
zero. Alerta: as migrations atuais não declaram `$DBGroup`.

**Modelo ativo (REMAKE, desde 2026-09-23): sempre 3 migrations** por rodada,
mesmo timestamp — `replace_table` (destrói e recria **todas** as tabelas do
zero), `seed_table` (repovoa **todos** os inserts, limpando quaisquer
vestígios de dados anteriores) e a 3ª que recria **todas** as views (sufixo
`create_view` até 2026-09-26; **`replace_view` a partir de 2026-09-27**, mesmo
padrão semântico de `replace_table`). **Proibido criar migration/SQL nova
(ALTER, SEED, REMAKE) sem autorização do usuário** — ele avisa quando fazer
novo REMAKE; todo migrate destrói tudo e refaz tudo (2026-09-24).

[`geral/README_migrate.md`](geral/README_migrate.md) — comandos de migration do CodeIgniter por módulo.

### `composer`

O usuário **nunca** autorizou uso de PHP Composer neste projeto. Proibido
`composer install/require/update/create-project` e criar/editar a pasta
`vendor/`. Qualquer tarefa que pareça exigir Composer/vendor deve **parar e
avisar antes de propor plano**, com o texto fixo do alerta. Preferir sempre a
alternativa nativa do PHP (ex.: `app/Libraries/Auth/JwtService.php` gera JWT
HS256 só com `hash_hmac`, sem lib externa). Origem: incidente real em
2026-09-14 — `composer install` rodado e commitado sem autorização, revertido.

[`geral/README_regra_composer_proibido.md`](geral/README_regra_composer_proibido.md) — Composer/vendor proibidos sem autorização explícita.

### `rotas`

Mapa textual de todas as rotas REST da API V1 (`app/Config/Routes/Api/v1`),
agrupadas por módulo (Auth, User, Upload, Form, List, BootstrapIcons, AuxCor,
Calendar, Timeline, Nav, Menu, Meta) na mesma ordem em que são registradas em
`Config/Routes.php`. Cada módulo lista o arquivo
`EndpointTable.php`/`EndPointView.php` de origem e a tabela completa
Método/Rota/Controller::method (18 rotas canônicas de tabela, 9 de view, mais os
desvios sancionados de contagem: `auth` com 6, `db-schema` com 3, `upload`
multipart/streaming com 3, `user-profiles/me`, `calendar-event-attendees/respond`
e `calendar-event-invites/accept-token`).
Traz também a **legenda de filtros** (`jwtauth`/`adminonly` — por wildcard de URI
ou rota a rota) e a observação de que `temp-nav`/`temp-menu` aparecem
duplicados em `Config/Routes.php`. Espelha, do lado do backend, o
`README_rotas_frontend.md` do frontend (lá o eixo é Path React → Página; aqui é
Método HTTP → Controller).

[`geral/README_rotas_swagger.md`](geral/README_rotas_swagger.md) — mapa de todas as rotas REST da API V1.

### `schema`

Utilitário REST **read-only** `api/v1/db-schema` que introspecta o banco da API
V1 via `INFORMATION_SCHEMA`: `GET db-schema/tables` (tabelas + views com engine,
linhas estimadas, comentário), `GET db-schema/columns/{tabela}` (colunas com
tipo, `nullable`, `default`, `key`, `extra`, `enum_values`) e
`GET db-schema/describe/{tabela}` (colunas + PK + FKs). Alimenta os `select` do
construtor de formulários para não referenciar coluna inexistente. Desvio
sancionado (3 rotas próprias, não as 18/9); `SchemaController` estende
`BaseResourceViewController` só pelo envelope. Segurança: nome de tabela sempre
validado contra `$db->listTables()` antes de qualquer query e consultas com
bind; schema exposto sem JWT — ok em homolog/dev.

[`geral/README_modulo_db_schema.md`](geral/README_modulo_db_schema.md) — introspecção do banco pela API (`db-schema`).

### `navmenu`

Dois recursos ligados por FK: `temp_nav` (config/branding do app — nome,
imagem, versão) e `temp_menu` (árvore de itens navegáveis de um nav, FK
`temp_nav_id` + auto-relacionamento `parent_id`). `temp_menu` guarda
**todas** as rotas do site na mesma tabela; a distinção "aparece no navbar" é
feita por faixa de `sort_order` (`<100` = navbar real, `>=1000` = catálogo
extra, `>=2000` = árvore administrativa exibida só na tela de gestão). O
Navbar real (`template-render/get`, antes `Navbar.tsx` + `useSiteMenu.ts`) lê só a faixa `<100` com
`parent_id` nulo, com fallback estático se a API falhar. Documenta também um
bug conhecido (charset `utf8` em vez de `utf8mb4` na conexão `default` —
título acentuado causa HTTP 500) e os seeders `TempNavSeeder`/
`TempMenuSeeder`.

[`geral/README_modulo_nav_menu.md`](geral/README_modulo_nav_menu.md) — módulo Nav/Menu, convenção de sort_order, bug de charset e seeders.

### `formulario`

Domínio `Form` da API V1: guarda no banco a definição estrutural de formulários
dinâmicos (como o `src/public/form_test.html`) e a expõe por APIs REST
**públicas** (sem JWT). Quatro tabelas encadeadas — `form_manager` (o
formulário: slug, título, grupo de perfil, rota React, status),
`form_groups` (subgrupos de contexto), `form_rows` (linhas de 1 a 12 campos) e
`form_fields` (atributos de qualquer componente do `FormGrid`, em colunas
explícitas + flags + colunas JSON) — mais a view `view_form_manager` que
achata os quatro níveis (1 linha por campo) para o front baixar o formulário
inteiro numa consulta. Segue o padrão de módulo; cada tabela tem as 18 rotas
canônicas e a view as 9 de leitura (81 no total). Regras de negócio (unicidade
de slug, FK ativa, teto de 12 do grid, serialização de JSON) nos Processors.

[`geral/README_modulo_form.md`](geral/README_modulo_form.md) — módulo de formulários dinâmicos da API V1.

Migrations/seed de `form` abolidos (2026-09-20) — fonte de verdade agora é
dump + markdown revisado antes do `INSERT`, mesmo padrão do `README_menu.md`.

[`geral/README_form.md`](geral/README_form.md) — índice dos 16 formulários já
desenhados (todos com `INSERT` executado), organizados por pasta de
`geral/form/`.

### `multiempresa`

Cada empresa é um tenant. O endereço é auto declarado: `/v1/login` e `/default/v1/login` entram na DEFAULT;
`/<slug-empresa>/v1/login` só aceita usuário com o id da empresa em `company_ids`. Falhas de login são sempre
a mesma resposta genérica (401), sem revelar motivo. A sessão fica amarrada a UMA empresa (claim `cid`, conferida a
cada chamada). Os dados são isolados na API por um trait nos models base (`column`, `via_table`, `membership`, `self`):
39 tabelas de conteúdo ganharam `company_id`, a gravação sempre usa a empresa da sessão e as chaves estrangeiras
são conferidas entre empresas. Cadastro: só DEFAULT nasce `active`; qualquer outra combinação nasce `inactive`.

[`geral/README_multiempresa_isolamento.md`](geral/README_multiempresa_isolamento.md) — login por slug, sessão, escopo, migrations, testes e pendências.

[`geral/README_multiempresa_guia_modulos.md`](geral/README_multiempresa_guia_modulos.md) — fluxo de ponta a ponta, modo de escopo por módulo e passo a passo para módulo novo.

### `empresas`

Cadastro de empresas e controle de acesso. Tabela `company_manager` (empresa **DEFAULT** id 1, protegida contra exclusão),
coluna JSON `user_manager.company_ids` (ids das empresas que o usuário acessa; em **host de desenvolvimento**
quem nasce sem empresa entra na DEFAULT — o container roda com `ENVIRONMENT=production`, então "dev" é decidido por
`Config\Company::$devHosts`) e tabela `user_resource_access` (permissão **individual** do usuário a um form ou list,
independente da empresa). Rota `GET resource-access/check` responde por precedência: admin → linha do usuário
(`allowed` 1/0) → `roles` do form/list. 101 rotas: CRUD de empresas (leitura aberta, escrita só admin), acesso individual (só admin) e **membros por empresa** (`company_members`, espelho de `message_group_members`: 18 rotas + `sync`, 3 views, escrita só admin, `company_ids` do usuário recalculado a cada vínculo). Menu "Empresa" com submenus.
Aplicado no banco DEV em 2026-10-11 sem migration (entra no próximo REMAKE autorizado); verificação só no frontend por ora.

[`geral/README_modulo_companies.md`](geral/README_modulo_companies.md) — módulo Company/UserResourceAccess: tabelas, regras, rotas e pendências.

### `upload`

Módulo `Upload/UploadManager` da API V1: recurso REST polimórfico que armazena
e serve arquivos (Office, imagem, áudio, vídeo, PDF, compactados) como anexos
de qualquer outro módulo, identificados por `module` + `reference_id`
(+ `collection`). Tabela `uploads` sem FK; arquivos em
`writable/uploads/<module>/<reference_id>/<file_key><AAAAMMDDHHMMSS>.<ext>`
(sem versão na pasta). Segue o padrão de módulo com dois desvios sancionados:
tabela sem foreign key e 3 rotas extras (`upload` multipart, `serve`,
`download`). Traz o contrato das rotas, a política de `Config/Upload.php` e
como outro módulo anexa/lista/exibe arquivos.

[`geral/README_modulo_upload.md`](geral/README_modulo_upload.md) — módulo de upload/anexos da API V1.

### `template`

Substitui os JSONs `template001/002/003.json` por tabelas `temp_*`: `temp_nav` (casca), `temp_menu` (árvore; `navbar` = nav,
`offcanvas` = menu lateral), `temp_header` e `temp_footer` (várias linhas ativas empilhadas por `sort_order`) e `temp_manager`
(catálogo dos templates e as empresas de cada um). Cada tabela tem `company_manager`, lista JSON de **slugs** de empresa
(`["default","tryikads"]`); leitura filtrada pelo slug da sessão (escopo `json_slug`) e escrita só admin (`temp_manager`: só
superuser). Uma empresa pode ter vários templates: vale o escolhido pelo usuário (`user_manager.temp_manager_id`) ou o de menor id.
`GET template-render/get` entrega o template da sessão; `GET template-public/get/{slug}` (sem login) entrega template, cabeçalhos e
rodapés da empresa para o visitante. Frontend: layout global `TemplateLayout`, cores sempre do `env`.

[`geral/README_modulo_template.md`](geral/README_modulo_template.md) — tabelas, rotas, escopo por empresa, template do usuário, rota pública e layout global.

### `messages`

Mensagens diretas entre usuários, 1 para 1 ou 1 para grupo, com agendamento, anexo, marcação (@),
leitura por membro e filtro de palavrão com advertência — **nunca uma sala de chat** (a conversa é
entre usuários, não uma sala). 8 tabelas e 14 views, **271 rotas** de API V1 (conjunto completo
Tabela + View por recurso), listas e formulários administrativos (área administrativa **irrestrita**:
só autorização, sem trava de estado) e o **modo chat** (lista de conversas, conversa privada e de grupo,
não lidas, regra "só edita enquanto agendada"). Atualização **só por polling** (sem WebSocket) e entrega
das agendadas **sem cron** (gatilho em toda requisição autenticada; hospedagem só com FTP). Pronto no banco
DEV. Falta: visibilidade da mensagem de grupo no `messages-manager`, migrations REMAKE e testes permanentes.

[`geral/README_modulo_messages.md`](geral/README_modulo_messages.md) — módulo Message: schema, API, regras, estado e pendências.

### `chatrooms`

Salas de chat moderadas: quem cria vira dono/moderador; qualquer usuário
autenticado (exceto `guest`) entra sem pedir permissão. Sete tabelas —
`chat_rooms_manager`, `chat_room_members`, `chat_messages`, `chat_room_attachments`
(anexo em tabela própria, isolada do Upload/Timeline), `chat_room_attachment_reports`
(denúncia de anexo com bloqueio imediato do autor, sem 3 chances),
`chat_room_warnings` (advertência automática do filtro de palavrão —
dicionário JSON estático — 3 delas bloqueiam o membro) e `chat_room_favorites`
(favorito por usuário, não flag global) — mais as 7 views de apoio, uma por
tabela. Sala fecha sozinha ao atingir 3 membros bloqueados; só o dono reabre.
Tela mostra só as últimas 100 mensagens, histórico completo fica no banco.
Schema aplicado no banco DEV em 2026-09-28. Backend PHP de
`chat_rooms_manager` completo (27 rotas, espelha `Timeline/TimelineManager`);
as outras 6 tabelas, o dicionário de palavrões e o frontend ainda não
existem.

[`geral/README_modulo_chatrooms.md`](geral/README_modulo_chatrooms.md) — módulo ChatRooms: 7 tabelas, 7 views e regras de moderação.

### `timeline`

Módulo Messages / recorte Timeline: o usuário ganha uma timeline (tabela pai) na primeira publicação e publica posts com anexos.
Sete tabelas — `timeline_manager`, `timeline_posts` (republicação por `repost_of_id`), `timeline_post_attachments`, `timeline_post_comments`, `timeline_post_reactions`, `timeline_post_ratings` e `timeline_post_reports` — mais as 7 views: a do feed (`view_timeline_posts`) e uma de apoio por tabela.
Anexo em tabela própria, isolada do módulo Upload e do Calendar; reação e estrela são ação, não formulário.
Tabelas, views e as **189 rotas** (7 tabelas × 18 + 7 views × 9) aplicadas no banco DEV e no `Config/Routes.php`/`route_manager` em 2026-09-26; backend PHP (Controller/Request/Processor/Model) implementado e testado rota a rota, e os 5 `form_manager` + o `list_manager` do feed inseridos, em 2026-09-27 — backend completo. Fase 2 do frontend também concluída em 2026-09-27 (listagem clássica do feed em `/v1/timeline-posts`, criação via renderizador genérico, curtir/avaliar/republicar funcionando, menu ativo); falta só a Fase 3 (Home Feed com feed misto/scroll infinito) e as páginas de detalhe/edição de post.

[`geral/README_modulo_timeline.md`](geral/README_modulo_timeline.md) — módulo Messages/Timeline: tabelas, views (feed e apoio) e regras.

### `map`

Módulo de mapas sobre Leaflet + OpenStreetMap + OpenRouteService + Nominatim +
ViaCEP (nenhum tem banco; tudo persiste no MySQL, banco `default`, prefixo
`map_`). Desenho aprovado em 2026-10-11 com 10 tabelas e 10 views: `map_links`
(vínculo universal: qualquer módulo registrado em `Config/MapLinkables.php`, inclusive
Upload, recebe CEP, endereço, ponto ou rota por `module` + `reference_id`) e `map_icons`,
`map_manager`, `map_categories`, `map_postal_codes`, `map_addresses`,
`map_points`, `map_routes`, `map_route_stops` e `map_geocode_cache` (exigido
pela política do Nominatim). Coordenadas em `DECIMAL(10,7)`, trajeto em GeoJSON.
Banco DEV aplicado e backend PHP completo (270 rotas + 5 do proxy `map-geo`, `jwtauth` por wildcard,
`adminonly` na exclusão definitiva, regras de slug/CEP/coordenadas/hash nos
Processors); frontend pronto (ver `README_mapa.md` do frontend), ainda não verificado em tela. Proxy `map-geo` (Nominatim, CEP por ViaCEP/BrasilAPI,
trajeto e tempo por OpenRouteService) com cache em `map_geocode_cache`, espaçamento
de 1 req/s e limite por usuário; a chave do ORS vem só do ambiente do container
(`ORS_API_KEY`), nunca de arquivo versionado.

[`geral/README_modulo_map.md`](geral/README_modulo_map.md) — módulo Map: tabelas, colunas, decisões e pendências.

### `calendar-event-invites`

Convite de evento por e-mail com token temporário de uso único (72h). Modo A:
convidado já cadastrado (`user_manager_id` ou e-mail que já existe em
`user_profiles`). Modo B: convidado sem conta (só `email`) — o `accept-token`
faz auto-cadastro na hora (`UserManager`/`UserProfiles::Processor::create()`
já existentes; username/senha = parte local do e-mail) e envia um segundo
e-mail com usuário/senha/login. `POST create` (organizador, autenticado) gera
o token e envia o e-mail 1 (`Libraries/Mail/MailerService`); `POST
accept-token` (única rota pública do módulo) valida o token e chama o
`create()` já existente de `CalendarEventAttendees` para adicionar o
convidado. Depois disso, aceitar/recusar segue o `respond` já existente,
exigindo login normal. Tabela `calendar_event_invites` criada/alterada direto
no banco DEV (sem migration — ver regra em `README_migrate.md`).

[`geral/README_modulo_calendar_event_invites.md`](geral/README_modulo_calendar_event_invites.md) — módulo de convite de evento por e-mail/token da API V1.

### `location`

Locais de qualquer escala (galáxia, país, rua, galpão, caixa, pasta) numa só
tabela recursiva: `location_manager.parent_id` aponta para a própria tabela e é
nulo no topo, então a árvore se monta de baixo para cima (a caixa adota o
corredor, que adota o galpão...) ou de cima para baixo. `location_types` guarda
só rótulos (o tipo não define nível). `view_location_manager` traz `depth`,
`path_ids` e `path_names` por CTE recursiva. 45 rotas (2 tabelas, 1 view), ciclo
bloqueado no `Processor` e em trigger, isolamento por empresa. Módulo
independente; a integração com Map, Produto, Estoque etc. fica para depois.

[`geral/README_modulo_location.md`](geral/README_modulo_location.md) — módulo Location: tabelas, rotas, regras e pendências.

### `eleicoes2026`

Domínio `Eleicoes2026`: eleitorado e votos das eleições 2026 (RJ), importados no banco e expostos **somente para
leitura** (admin). Um módulo por tabela e por view, no padrão do projeto: eleitorado do 1º turno, eleitorado por local
de votação, view de bairro e o módulo `Votos1t2tRj` (tabela de votos e view de votos, na mesma pasta). Grupos
`eleicoes2026-...`; candidato novo = novas linhas na tabela de votos (sem módulo novo). Substitui o antigo `data-explorer`
(retirado). A view `view_eleicoes_2026_votos_1t_2t_rj` já existe no banco.
Desde 2026-11-04 há também as views agregadas por município e por bairro (módulos `Votos1t2tRjMunicipio` e
`Votos1t2tRjBairro`), usadas pelo mapa SVG-2026 do frontend. Desde 2026-11-05 há 12 views de dashboard `view_dash_*`
(resumo, eleitorado, votos e ranking por município, zona, bairro, local de votação e partido), lidas pela Home com o
token especial sem login (módulos `Dash*`).

[`geral/README_modulo_eleicoes2026.md`](geral/README_modulo_eleicoes2026.md) — domínio Eleicoes2026: módulos, rotas, regras e pendências.

### `kinghost`

Setup completo de deploy via git na hospedagem KingHost (servidor `web36f42`):
chave SSH de deploy gerada no servidor, deploy key cadastrada no GitHub
(read-only), `~/.ssh/config` com host alternativo, clone manual em
`~/www/projeto54900` (painel KingHost não efetivou o clone automático). API
confirmada em `public/`. Frontend React passou a buildar **direto em**
`src/public/app/` (versionado no git, não mais `dist/` solto) — deploy é só
`git push` (local, pede confirmação) + `git pull` (servidor). Documenta um bug
do Git Bash no Windows: sem `MSYS_NO_PATHCONV=1`, `VITE_BASE_PATH=/...` vira
caminho do Windows e quebra os assets gerados. Credenciais de produção (DB +
e-mail + URL do frontend): tentativa com `.env` **abandonada** — a KingHost
desabilita `putenv()`, e `system/Config/DotEnv.php` chama sem guard (fatal
error); solução final é `SetEnv` num `.htaccess` na raiz do projeto (fora de
`public/`, nunca servido, nunca versionado — `/.htaccess` no `.gitignore`),
que popula `$_SERVER` direto sem passar por `putenv()`. Exige `chmod 644`
(não `600`, senão Apache não lê e devolve 403). Pendências: deploy automático
via webhook do painel (hoje é `git pull` manual), credenciais de e-mail e
migração do banco de produção (o usuário faz manualmente via cliente de banco).

[`geral/README_git_kinghost.md`](geral/README_git_kinghost.md) — deploy via git na KingHost: SSH, deploy key, build do frontend e bug do Git Bash.

### `avaliacao`

Avaliação de mercado (teto), a pedido do usuário em 2026-10-12, dos dois
modelos de monetização do sistema: venda de código-fonte e assinatura SaaS
mensal. Resumo do sistema (9 módulos: Form/List builder, Map, Messages,
ChatRooms, Timeline, Companies multi-tenant, Calendar, Upload, Nav/Menu),
comparáveis de mercado (Retool/Appsmith, SaaS verticais com mapa/mensageria,
venda white-label), composição de custo de infraestrutura (servidor, banco
dedicado, fileserver pesado, APIs de mapa, chaves/licenças/domínio, reserva
para IA futura, suporte) e a memória de cálculo linha a linha. Um **card único
de investimento** dilui todos os custos e o lucro no valor total, nas duas
ofertas: compra do sistema R$ 238.500–374.400 (desenvolvimento + implantação e
12 meses de operação assistida, markup 50%) e uso mensal por empresa
R$ 3.000–8.700 (markup 50%; extremo 100%: R$ 4.000–11.600). Ressalva: é
estimativa de mercado, não proposta comercial fechada.

[`geral/README_avaliacao_comercial_saas.md`](geral/README_avaliacao_comercial_saas.md) — card único de investimento (compra e uso mensal) com custos e lucro diluídos, memória de cálculo e infra.

### `atualizacao`

Como manter esta base viva. Todo markdown novo em `src/app/markdown/` exige
atualizar `README.md`: acrescentar a linha no índice (palavra-chave + frase de
5 palavras), escrever o bloco de resumo e adicionar o link para o conteúdo
completo ao fim do próprio resumo. Todo markdown da base começa e termina com um
link para este `README.md`.

[`geral/README_atualiza_readme.md`](geral/README_atualiza_readme.md) — atualização desta base de conhecimento.

### `podman`

`npm run dev` falha com "Port 54910 is already in use" sem nenhum processo na
porta. Causa: com o Podman no ar (WSL `networkingMode=mirrored`) o Windows
bloqueia o bind da faixa oculta `52810–56905`. Solução validada: `wsl --shutdown`,
`npm run dev` (Vite pega a 54910 primeiro), `podman machine start` e
`podman compose up -d`. Sem rebuild dos containers.

[`geral/README_podman_vite_porta_bloqueada.md`](geral/README_podman_vite_porta_bloqueada.md) — diagnóstico e solução da porta 54910 bloqueada.

Containers em `ERROR` com `rootlessport ... 54901: bind: address already in use`
sem nenhum processo na porta: o Windows reservou a faixa (`netsh ... show
excludedportrange` mostra `54877–54976`). Solução validada: PowerShell como
administrador, `net stop winnat`, `netsh int ipv4 add excludedportrange
protocol=tcp startport=54900 numberofports=3`, `net start winnat`, reiniciar a
VM e subir os containers. Sem rebuild nem reinício do Windows.

[`geral/README_podman_porta_reservada_winnat.md`](geral/README_podman_porta_reservada_winnat.md) — porta reservada pelo Windows (WinNAT) e reserva administrada.

### `independencia`

Todos os módulos podem se ligar a todos, mas cada um é independente. A ligação é
uma chave opcional (`NULL` por padrão); desligar é a ausência da chave. Ligações
só são criadas mediante pedido. SaaS: toda tabela tem `company_id` e um registro
nunca interfere no de outra empresa, inclusive pela chave de ligação.

[`geral/README_modulos_independentes.md`](geral/README_modulos_independentes.md) — regra geral de independência, ligação opcional, isolamento por empresa e dependência como responsabilidade do código (não do banco).

### `product`

Produto de qualquer escala (comprimido a aeronave) com 2 tabelas: `product_manager`
(núcleo, `parent_id`, `location_id` opcional, `stock_min`/`stock_max`) e
`product_attributes` (grupo -> campo -> valor/unidade, catálogo em
`doc/json/produto.json`). 54 rotas, `roles` e `company_id` por registro, sem
triggers; regras no `Processor`. Independente do Location (chave nula = sem local).

[`geral/README_modulo_product.md`](geral/README_modulo_product.md) — módulo Product: tabelas, rotas, regras e pendências.

### `movement`

Movimento de produto em `movement_manager`: entrada, saída, separação,
desperdício e encomenda, com usuário, datas e origem. `view_movement_stock` traz
saldo, reservado, encomendado, disponível e alerta de abaixo do mínimo.
Semi-dependente do Produto (`product_id`). Confirmar separação gera saída;
receber encomenda gera entrada. 36 rotas, sem triggers.

[`geral/README_modulo_movement.md`](geral/README_modulo_movement.md) — módulo Movement: tipos, saldo, rotas e regras.

### `service`

Serviço de qualquer tipo (de troca de chuveiro a construção civil) com 3 tabelas:
`service_manager` (catálogo, `parent_id`, prestador `biscate`/`mei`/`company`,
unidade de cobrança, duração e prazo com unidade de tempo), `service_attributes`
(grupo -> campo, catálogo em `doc/json/servico.json`) e `service_order` (pedido,
orçamento, agenda, execução e nota). 4 views, 90 rotas, `roles` e `company_id`
por registro, sem triggers. Independente de Produto, Location e Movement.

[`geral/README_modulo_service.md`](geral/README_modulo_service.md) — módulo Service: tabelas, fluxo do pedido, rotas e regras.

---

## Conteúdo

### `geral/`

- [`README_atualiza_readme.md`](geral/README_atualiza_readme.md) — como atualizar esta base de conhecimento.
- [`README_podman_vite_porta_bloqueada.md`](geral/README_podman_vite_porta_bloqueada.md) — Vite não sobe na 54910 com Podman ativo (WSL mirrored): causa e ordem de inicialização.
- [`README_podman_porta_reservada_winnat.md`](geral/README_podman_porta_reservada_winnat.md) — containers com "address already in use" por faixa reservada pelo Windows (WinNAT): causa e reserva administrada das portas.
- [`README_avaliacao_comercial_saas.md`](geral/README_avaliacao_comercial_saas.md) — avaliação de mercado (teto): venda de código-fonte x SaaS mensal, composição de custo de infra e memória de cálculo.
- [`README_conecta_banco_enviroments.md`](geral/README_conecta_banco_enviroments.md) — conexão de bancos com podman e o pod (`projeto54900.yaml`), grupos por módulo.
- [`README_multiempresa_isolamento.md`](geral/README_multiempresa_isolamento.md) — multiempresa: login por slug, sessão amarrada à empresa, isolamento de dados na API, cadastro e pendências.
- [`README_multiempresa_guia_modulos.md`](geral/README_multiempresa_guia_modulos.md) — multiempresa: fluxo completo, escopo por módulo e como incluir módulo novo.
- [`README_modulo_companies.md`](geral/README_modulo_companies.md) — módulo Company/UserResourceAccess: empresas, `company_ids` do usuário e permissão individual a form/list.
- [`README_modulo_template.md`](geral/README_modulo_template.md) — módulo Template: `temp_nav`, `temp_menu`, `temp_header`, `temp_footer`, `company_manager` por slug e `template-render`.
- [`README_modulo_chatrooms.md`](geral/README_modulo_chatrooms.md) — módulo ChatRooms: 7 tabelas, 7 views (uma por tabela) e regras de moderação.
- [`README_modulo_map.md`](geral/README_modulo_map.md) — módulo Map: 10 tabelas, 10 views, 275 rotas, vínculo universal `map_links` para qualquer um dos 21 módulos registrados, proxy `map-geo` (Nominatim/CEP/ORS), backend PHP completo e frontend pronto.
- [`README_modulo_location.md`](geral/README_modulo_location.md) — módulo Location: 2 tabelas, 1 view, 45 rotas, árvore recursiva por `parent_id` montável de baixo para cima.
- [`README_modulo_eleicoes2026.md`](geral/README_modulo_eleicoes2026.md) — domínio Eleicoes2026: 3 tabelas e 1 view (eleitorado e votos RJ 2026), só leitura, admin, votos de todos os candidatos no módulo `Votos1t2tRj`. Inclui as 12 views `view_dash_*` (dashboard da Home).
- [`README_modulo_eleicoes2024.md`](geral/README_modulo_eleicoes2024.md) — domínio Eleicoes2024: tabela `eleicoes_2024_votos_1t_2t_RJ` (votos RJ 2024, SALVINO OLIVEIRA), só leitura, módulo `Votos1t2tRj`.
- [`README_modulo_eleicoes2024_mapa.md`](geral/README_modulo_eleicoes2024_mapa.md) — Eleicoes2024 para o mapa (campanha 2024 x 2026 de SALVINO OLIVEIRA): 4 módulos de leitura (município, bairro, `dash_2024_votos_municipio`/`_bairro`), 4 views, eleitorado 2024 só VEREADOR.
- [`README_modulos_independentes.md`](geral/README_modulos_independentes.md) — regra geral: módulos independentes, ligação opcional (chave nula) só sob pedido, isolamento por empresa, dependência no código e não no banco.
- [`README_modulo_product.md`](geral/README_modulo_product.md) — módulo Product: 2 tabelas (produto e atributos), 2 views, 54 rotas, `location_id` opcional.
- [`README_modulo_movement.md`](geral/README_modulo_movement.md) — módulo Movement: `movement_manager`, view de saldo, 36 rotas, separação e encomenda geram saída/entrada.
- [`README_modulo_service.md`](geral/README_modulo_service.md) — módulo Service: 3 tabelas, 4 views, 90 rotas, fluxo requested -> done, prestador biscate/mei/company.
- [`README_modulo_health.md`](geral/README_modulo_health.md) — módulo Health (Saúde): 7 tabelas, 8 views, 198 rotas (API V1) e telas (listas, formulários e menu Saúde), registro em conselho (CRM) de usuário ou empresa, paciente, prontuário ligado a `service_order` e regras de negócio dos Processors.
- [`README_modulo_messages.md`](geral/README_modulo_messages.md) — módulo Message: 4 tabelas, 5 views, 65 rotas, regras de negócio, estado (pronto e pendente) e pendências.
- [`README_DeepSeek.md`](geral/README_DeepSeek.md) — análise de entendimento antes do novo módulo: desenvolvimento, BUILD e migrate REMAKE.
- [`README_git_kinghost.md`](geral/README_git_kinghost.md) — deploy via git na hospedagem KingHost: SSH, deploy key, build do frontend em `public/app/`.
- [`README_podman_pod.md`](geral/README_podman_pod.md) — pod Podman (Cube Play) no lugar do compose: portas, credenciais por volume, build e subida.
- [`README_migrate.md`](geral/README_migrate.md) — comandos diretos de migration do CodeIgniter (criar, aplicar, reverter, por módulo).
- [`README_modulo_calendar_event_invites.md`](geral/README_modulo_calendar_event_invites.md) — módulo Calendar/CalendarEventInvites: convite de evento por e-mail com token temporário.
- [`README_modulo_db_schema.md`](geral/README_modulo_db_schema.md) — módulo `db-schema`: introspecção read-only do banco pela API.
- [`README_modulo_form.md`](geral/README_modulo_form.md) — módulo Form: formulários dinâmicos persistidos no banco.
- [`README_modulo_nav_menu.md`](geral/README_modulo_nav_menu.md) — módulo Nav/Menu: config do app e árvore de navegação.
- [`README_modulo_sgd.md`](geral/README_modulo_sgd.md) — módulo SGD (Sistema Gerenciador de Documentos): telas e menu, OCR no navegador (PaddleOCR), dicionário de campos, tipos de valor, histórico e roteiro dos próximos passos.
- [`README_modulo_timeline.md`](geral/README_modulo_timeline.md) — módulo Messages/Timeline: 7 tabelas, 7 views (feed + apoio), regras de negócio e roadmap.
- [`README_modulo_upload.md`](geral/README_modulo_upload.md) — módulo Upload/UploadManager: anexos polimórficos da API V1.
- [`README_regra_composer_proibido.md`](geral/README_regra_composer_proibido.md) — PHP Composer/vendor proibidos sem autorização explícita.
- [`README_rotas_swagger.md`](geral/README_rotas_swagger.md) — mapa de todas as rotas REST da API V1, por módulo.
- [`ROADMAP_padrao_modulo.md`](geral/ROADMAP_padrao_modulo.md) — padrão obrigatório de módulo da API V1 (Routes/Controller/Request/Processor/Model/Migration).

---

### 📌 Metadados do Autor

| Campo               | Informação                                                                                                                   |
| ------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| **Nome**            | Gustavo Hammes                                                                                                               |
| **Local**           | Rio de Janeiro                                                                                                               |
| **LinkedIn**        | [linkedin.com/in/gustavo-hammes](https://www.linkedin.com/in/gustavo-hammes)                                                 |
| **Stack principal** | PHP (Laravel, Symfony, Cake, Codeigniter), Java Spring Boot, JS/TS (React, Angular, Node.js), Mobile (React Native, Flutter) |
