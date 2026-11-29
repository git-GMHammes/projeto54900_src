[◄ Índice](../README.md)

---

# Módulo Template — nav, menu, cabeçalho e rodapé por empresa

Substitui os JSONs `template001/002/003.json` por tabelas `temp_*` (prefixo `temp_` =
template). Os três templates são variantes de **código** (bordas 3D, sem bordas, menu
lateral em Offcanvas); o **conteúdo** vem do banco e vale para várias empresas.

## Tabelas

| Tabela        | Conteúdo                                                        | Equivale no JSON                 |
| ------------- | --------------------------------------------------------------- | -------------------------------- |
| `temp_nav`    | casca do app: título, imagem, ícone de mensagens, versão        | (sem equivalente nos JSONs)      |
| `temp_menu`   | árvore de itens (`parent_id`, `sort_order`, `placement`, `roles`) | `nav[]` (navbar) e `menu[]` (offcanvas) |
| `temp_manager` | catálogo de templates: `code` (`template001/002/003`), nome, empresas que usam cada um | (`template` do JSON) |
| `temp_header` | fundo, logo esquerda/centro/direita (texto, imagem, alt), nome  | `header`                         |
| `temp_footer` | 4 colunas (`col1..col4`: título, texto, imagem, alt)            | `footer`                         |

- `placement = 'navbar'` forma a barra de navegação; `'offcanvas'` forma o **menu lateral**
  (ver `README_modulo_nav_menu.md`).
- Nas colunas do rodapé e nas logos do cabeçalho, a **imagem preenchida vence** título e texto.
- `content_headings` (o meio do template) **não tem tabela**: o meio recebe qualquer módulo.
- `temp_footer` tem também `title`, `layout` (`columns` ou `highlight`) e `col1_icon..col4_icon`, todas NULL e
  aditivas: sem `layout` o rodapé é o de 4 colunas de sempre. Detalhe em `README_template001_modelo.md` (seção 15).
- `temp_header` e `temp_footer` podem ter várias linhas ativas por empresa: o frontend as
  empilha por `sort_order`. Não há coluna `template`.

## Empresas: `company_manager`

Todas as `temp_*` têm `company_manager` (JSON NOT NULL): lista de **slugs**, por exemplo
`["default","tryikads"]`. Regras, validação e slug imutável em
`README_modulo_companies.md` (seção "Empresas nas tabelas `temp_*`").

- **Leitura:** os models usam o escopo `json_slug` (`Models/V1/Concerns/CompanyScoped.php`):
  só aparecem as linhas cuja lista contém o slug da empresa da sessão. Sessão sem empresa
  válida não recebe nenhuma linha.
- **Escrita:** `adminonly` nas 7 rotas de escrita (`create`, `update`, `delete-soft`,
  `delete-restore`, `delete-hard`, `clear-deleted` e `clear-deleted/{id}`) de `temp-nav`,
  `temp-menu`, `temp-header` e `temp-footer`.
- **Empresa `paes55` (Eduardo Paes, id 6, 2026-11-08):** `temp_manager` 3 (template003), `temp_nav` 1 e 2 e `temp_menu` 95 (Home)
  receberam o slug; `temp_menu` 93 e 94 (SVG-2026) também (candidatos da empresa em `eleicoes2026.ts`). `temp_header` 7 e
  `temp_footer` 7 próprios (`["paes55"]`, sem imagens e sem textos de rodapé: a configurar). Backup/rollback em
  `src/writable/claude/20261108060000_empresa_paes55_backup.sql`.
- **Empresa `isquierdo22077` (Alexandre Isquierdo 22077, id 7, 2026-11-08, DEV direto no banco):** `temp_manager` 3 (template003), `temp_nav` 1 e 2
  e `temp_menu` 95 receberam o slug; `temp_header` 8 e `temp_footer` 8 são **linhas novas**, cópia do conteúdo do `default` (id 1), com
  `["isquierdo22077"]` (nada compartilhado com outras empresas). Usuários `isquierdo.admin|user|guest` (senha = usuário, `company_ids=[7]`),
  mesmos 12 membros-base das outras empresas; `gustavo.*`/`lorena.*` ganharam o 7. Rollback em
  `src/writable/claude/20261108210000_empresa_isquierdo22077_backup.sql`. Sem Home própria (usa a `default`).
  **Cabeçalho (`temp_header` 8):** `background_image=img/isquierdo22077/header_background.jpg` (UPDATE direto no DEV); `logo_center_image=img/isquierdo22077/header_logo_center.png` (recorte sem fundo do `Avatar-819x1024.jpg` com rembg `u2net_human_seg`, original mantido); `logo_right_image=img/isquierdo22077/logo2.png` (logo da ALERJ em branco com alfa, por causa do fundo escuro; vem do `center_logo.webp` convertido e recolorido, renomeado pelo usuário; `header_logo_right.png` é a versão azul); `logo_left_image=img/isquierdo22077/logo1.png` (o `logo1.jpg` foi substituído pelo usuário por um emblema dourado em círculo sobre fundo escuro; `logo1.png` é o mesmo com máscara circular, centro 121,106 e raio 98 px, fora do círculo transparente; o JPG original foi mantido; `header_logo_left.png` é o recorte antigo da logo branca "Assembleia de Deus Vitória em Cristo", sem uso); `company_name` (expressão sob o logo) = "PROJETOS E RESULTADOS CONCRETOS", título de seção do site (o site não tem slogan próprio).
  **Rodapé (`temp_footer` 8, 2026-11-08)**, com o conteúdo do site público (`doc/html/isquierdo/index.html` e páginas do site): coluna 1 "Quem é
  Alexandre Isquierdo" (trajetória e redes sociais); coluna 2 só imagem, o logo do rodapé do site (`img/isquierdo22077/footer_logo.png`); coluna 3
  "Propostas para a ALERJ" (os 8 eixos); coluna 4 "Resultados que já aconteceram" (números do site) com PL, CNPJ de campanha 68.269.095/0001-87 e
  "Eleição 2026". Primeira versão (só partido, redes e privacidade) foi descartada por pouco útil; o texto de privacidade saiu. O renderizador não quebra
  linha nem faz link nas colunas: itens separados por ". " ou " · ". O site escreve "Moreira" no rodapé, mas o logo e o TSE dizem MALAFAIA: usado Malafaia.
- **Empresa `jcfroes` (João Claudio E Foes, id 8, 2026-11-08, DEV direto no banco):** `temp_manager` 3 (template003), `temp_nav` 1 e 2 e
  `temp_menu` 93, 94 e 95 receberam o slug; `temp_header` 9 e `temp_footer` 9 são linhas novas, cópia do `default` (id 1), com `["jcfroes"]`.
  Usuários `jcfroes.admin|user|guest` (ids 164-166, senha = usuário, `company_ids=[8]`), mesmos 12 membros-base das outras empresas;
  `gustavo.*`/`lorena.*` ganharam o 8. Rollback em `src/writable/claude/20261108230000_empresa_jcfroes_backup.sql`. Sem Home própria.
  **Cabeçalho (`temp_header` 9):** `background_image=img/jcfroes/header_background.jpg` (UPDATE direto no DEV); `logo_center_image=img/jcfroes/header_logo_center.png` (recorte sem fundo do `douglas_22.jpg`, 200x200, com rembg `u2net_human_seg`; original mantido). `logo_right_image=img/jcfroes/logo2.png` (recorte sem fundo do `logo2.jpg`, que trazia um xadrez de transparência falso embutido; rembg `isnet-general-use`, cortado ao conteúdo, 810x617; original mantido). `logo_left_image=img/jcfroes/logo1.png` (brasão do Estado do RJ; o fundo preto do `logo1.jpg` virou transparente por preenchimento a partir das bordas, sem rembg, cortado ao conteúdo, 733x938; os contornos pretos das folhas, ligados ao fundo, também sumiram; original mantido). `company_name` (expressão sob o logo) = "SEGURANÇA . SAÚDE . EDUCAÇÃO".
  **Rodapé (`temp_footer` 9, 2026-11-08):** coluna 1 "Habilidade .Com" (descrição provisória escrita pela IA, sem texto oficial: ajustar), e, cada um em linha própria (`
`), `WhatsApp: [(21) 98055-8545](https://wa.me/5521980558545)` (só o número é link) e `Site: [Habilidade.Com](https://www.habilidade.com)` (o rodapé renderiza `[texto](https://...)` como link e respeita `
`, ver `TemplateFooterRegion.tsx`); coluna 2 só imagem, `img/jcfroes/habilidade_com.png` (logo Habilidade .Com, 1182x459, RGBA); coluna 3 "Educação" (cívico-militares, profissionalizante, valorização por desempenho); coluna 4 "Desenvolvimento Econômico e Turismo" (desburocratização, diversificação regional, turismo e economia do mar), texto resumido a 49 palavras, o mesmo tamanho da coluna 3. Textos do usuário, itens separados por espaço (o renderizador não quebra linha).
- **Empresa `salvino-oliveira` (SALVINO OLIVEIRA, id 10, 2026-11-29, DEV direto no banco):** `temp_manager` 3 (template003), `temp_nav` 1 e 2 e `temp_menu` 93, 94 e 95
  receberam o slug; `temp_header` 10 e `temp_footer` 10 são linhas novas, cópia do `default` (id 1), com `["salvino-oliveira"]` (configurados em 2026-11-29: logo central `img/salvino-oliveira/salvino_oliveira.png` sem imagem de fundo, nome SALVINO OLIVEIRA; rodapé com parágrafo sobre ele, 4 notícias e imagem `img/salvino/footer_col1.jpg` (2026-11-29, painel Rio de Janeiro com a foto dele); script `Redmine/SCRIPTS/Sql/20261129170510_header_footer_salvino.sql`, backup em `Sql/DUMP/20261129170510_header_footer_salvino_backup.sql`).
  Usuários `salvino.admin|user|guest` (ids 170-172, senha = usuário, `company_ids=[10]`), mesmos 12 membros-base; `gustavo.*`/`lorena.*` ganharam o 10.
  **Cabeçalho, brasões laterais (2026-11-29):** `temp_header` 10 com `logo_left_image=img/salvino/logo001.png` (brasão Salvino) e `logo_right_image=img/salvino/logo002.png` (brasão Defesa da Criança). São PNG com alfa gerados de `lopgo001.jpg`/`lopgo002.jpg` (xadrez falso embutido; originais mantidos) pelo script `Redmine/SCRIPTS/Py/20261129174345_header_salvino_logos.py` (preenchimento a partir das bordas por baixa saturação; modo `furos` no 001). UPDATE em `Redmine/SCRIPTS/Sql/20261129174345_header_salvino_logos.sql`, backup em `Sql/DUMP/20261129174345_header_salvino_logos_backup.sql`.
  **Cabeçalho, fundo (2026-11-29):** `temp_header` 10 com `background_image=img/salvino/header_background.jpg` (1584x672). UPDATE em `Redmine/SCRIPTS/Sql/20261129175002_header_salvino_fundo.sql`, backup em `Sql/DUMP/20261129175002_header_salvino_fundo_backup.sql`.
  Sem Home própria (usa a `default`). Script `Redmine/SCRIPTS/Sql/20261129124500_empresa_salvino_oliveira.sql`; backup
  `Redmine/SCRIPTS/Sql/DUMP/20261129124500_salvino_oliveira_backup.sql`. O id 9 do `company_manager` foi consumido por uma tentativa abortada (AUTO_INCREMENT).
- **Cabeçalho/rodapé próprios (2026-11-08):** `helcio-angelo-70222` deixou de compartilhar
  `temp_header`/`temp_footer` id 1 com `default` e tem o id 6 em cada (`["helcio-angelo-70222"]`;
  header com `img/ha_70222/header_background.png`, footer com `img/ha_70222/rodape.jpg`).
  O id 1 ficou só `["default"]`. Mesmo padrão de `menezes22001` (id 5).

## Catálogo de templates (`temp_manager`)

Uma linha por template (`template001`, `template002`, `template003`, com `code` único e imutável) e a lista
`company_manager` (pode ser vazia) das empresas que o usam. **Uma empresa pode estar em vários templates:** o padrão
dela é o template ativo de **menor `id`**, e cada usuário pode escolher o seu (ver "Template do usuário").

- Acesso **exclusivo do superuser** (`superuseronly` em `Config/Filters.php`); sem escopo por empresa (catálogo global).
- `template-render/get` devolve `template: { id, code, name }` (o efetivo), `templates` (os ativos da empresa da sessão)
  e `preferred_id` (a escolha do usuário). As rotas `/template001`, `/template002` e `/template003` seguem como prévia.
- Valores iniciais (DEV): `template001` = `["default"]`, `template002` = `["tryikads"]`, `template003` = `[]`.

## Template do usuário (`user_manager.temp_manager_id`)

Coluna BIGINT nula em `user_manager`, FK para `temp_manager(id)` com `ON DELETE SET NULL`. Nula = automático.

- **Template efetivo** (`Builder`): a escolha do usuário, se for um template **ativo** cuja lista `company_manager` traga o
  slug da empresa da sessão; senão o de menor `id` ativo da empresa; senão `null`. Uma escolha que deixou de valer
  (template inativo, apagado ou sem a empresa) cai no padrão, sem erro.
- **Gravação:** só `PUT /api/v1/template-render/preference`, body `{"temp_manager_id": <id>|null}`, para o PRÓPRIO usuário
  (`Services/V1/Template/TemplateRender/Preference.php`; 422 se o template não estiver disponível para a empresa). A coluna não
  está em `allowedFields` de `user_manager`: o CRUD de usuários nunca a altera.
- **Login e `me`:** `user.temp_manager_id` vem na resposta. Não vai nos claims do token: é preferência visual, não autorização.
- **Frontend:** seletor "Template" em "Editar perfil" (`components/global/TemplatePreference.tsx`): "Automático (menor ID da
  empresa)" mais os templates da empresa. A escolha vale em todo login.

## Template do visitante (rota pública)

`GET /api/v1/template-public/get/{slug}` — **sem login** (fora do `jwtauth`): devolve `{ color_theme, template, headers, footers }` da
empresa do slug da URL: o template padrão (menor `id` ativo, `{ id, code, name }` ou `null`) e os cabeçalhos e rodapés ativos
cuja lista `company_manager` traz o slug, no mesmo formato de `template-render/get` (empilhados por `sort_order`). **Não** saem
por essa rota: nav, menu e a casca do app (`temp_nav`). O frontend a usa nas telas de visitante (`/<slug>/v1/login`) para a
variante visual, o cabeçalho e o rodapé da empresa; sem slug na URL ou sem template, vale `VITE_GUEST_TEMPLATE` e o rodapé simples.
Como não há sessão, o filtro por empresa é feito no `Builder::publicContentOfSlug`, explicitamente pelo slug.

## Rotas

| Grupo             | Rotas                                    | Fonte                                                              |
| ----------------- | ---------------------------------------- | ------------------------------------------------------------------ |
| `temp-nav`        | 18 (padrão `EndpointTable`)              | `Config/Routes/Api/v1/Template/TempNav/EndpointTable.php`          |
| `temp-menu`       | 18                                       | `.../Template/TempMenu/EndpointTable.php`                          |
| `temp-header`     | 18                                       | `.../Template/TempHeader/EndpointTable.php`                        |
| `temp-footer`     | 18                                       | `.../Template/TempFooter/EndpointTable.php`                        |
| `temp-manager`    | 18 (todas `superuseronly`)               | `.../Template/TempManager/EndpointTable.php`                       |
| `template-render` | 2: `GET .../get` e `PUT .../preference`  | `.../Template/TemplateRender/EndpointRender.php`                   |
| `template-public` | 1: `GET .../get/{slug}` (**pública**)    | `.../Template/TemplateRender/EndpointPublic.php`                   |

Todas com `jwtauth` por wildcard em `Config/Filters.php`, exceto `template-public` (sem login) e com `temp-manager` restrito ao
superuser (`superuseronly`). No `create`, `status` nunca vem do
cliente (nasce `draft`; ativar é um `update`) e `company_manager` ausente assume a empresa da sessão.

## `GET /api/v1/template-render/get[?temp_nav_id=]`

Entrega o template da empresa da sessão no formato dos JSONs (`Services/V1/Template/TemplateRender/Builder.php`):

```
{ color_theme: <nome da paleta> | null,   // company_manager.color_theme da empresa da sessao (null = padrao)
  template: {id,code,name} | null,   // template efetivo: a escolha do usuario ou o de menor id ativo da empresa
  templates: [ {id,code,name} ],       // templates ativos da empresa da sessao (o primeiro e o padrao)
  preferred_id: <id> | null,           // escolha gravada do usuario (null = automatico)
  temp_nav: {id,title,image,message_icon,system_version} | null,
  nav:     [ {id,order,label,url,icon,is_bookmark,type,placement,children[]} ],   // itens de topo 'navbar'
  menu:    [ ... ],                                                               // itens de topo 'offcanvas' = menu lateral
  headers: [ {id,name,sort_order,background_image[],logo[],company_name[]} ],     // empilhados por sort_order
  footers: [ {id,name,sort_order,title,layout,footer_headings[],footer_images[]} ] }
  // layout: 'columns' (padrao) ou 'highlight'; title: titulo do modelo highlight, com [d]palavra[/d];
  // footer_headings[].icon: classe Bootstrap Icons (bi-xxx) do item no modelo highlight.
```

- Só registros `active` e não excluídos. O `temp_nav` usado é o de `temp_nav_id` ou, sem o
  parâmetro, o primeiro ativo visível à empresa (menor `id`). No menu entram só as raízes com `sort_order < 100`
  (faixa da navegação real; ver `README_modulo_nav_menu.md`).
- O menu já sai filtrado por `roles`: item sem `roles` é livre; com `roles`, só para o perfil
  listado; `superuser` vê tudo. Item cujo pai está oculto some junto.

## Arquivos

- Models/Controllers/Services/Requests: `.../V1/Template/{TempNav,TempMenu,TempHeader,TempFooter,TempManager}/`
- Validação da lista de empresas: `Services/V1/Template/CompanyManagerColumn.php`
- Montagem do template: `Services/V1/Template/TemplateRender/Builder.php` (nav, menu, cabeçalhos, rodapés, template efetivo e conteúdo
  público por slug), `.../TemplateRender/Preference.php` e `Controllers/Api/V1/Template/TemplateRender/RenderController.php`
- Escopo por empresa: modo `json_slug` em `Models/V1/Concerns/CompanyScoped.php`
- Registro das rotas no catálogo: tabela `route_manager` (grupos `temp-header`, `temp-footer`, `temp-manager`, `template-render`, `template-public`)

## Telas de administração (frontend)

Rotas em `src/frontend/projeto54900/src/routes/v1/template.routes.tsx`, só admin:

- `temp-header` e `temp-footer`: lista, busca, cadastro, edição e exclusão gerados pelos builds do banco
  (`list_manager` slugs `header` e `footer`; `form_manager` slugs `criar-cabecalho`, `editar-cabecalho`,
  `criar-rodape`, `editar-rodape`). Páginas finas em `pages/v1/template/temp-header|temp-footer`.
- `temp-nav` e `temp-menu`: páginas próprias (menu em árvore); ganharam o campo `company_manager`.
  As colunas "Empresas" e "Ícone" vêm de `list_columns`.
- `temp-manager` (catálogo de templates e as empresas de cada um): `ListBuild` slug `template`, formulários `criar-template` e
  `editar-template`; **só superuser**.
- Menu lateral: grupo "Template" (`temp_menu`) com Cabeçalhos, Rodapés e Templates.
- Catálogo: linhas `frontend` em `route_manager` (grupos `temp-header`, `temp-footer` e `temp-manager`).

## Migração para o sistema real (layout global)

`TemplateLayout` (frontend) substituiu o `RootLayout`: um código só (`TemplateShell`) com cabeçalho, nav, menu lateral
(coluna ou Offcanvas), conteúdo e rodapé, nas três variantes. Antes do login: nav só com Home e Entrar e, pelo slug da URL
(`template-public/get/{slug}`), a variante, o cabeçalho e o rodapé da empresa; sem slug, a variante do `env` (`VITE_GUEST_TEMPLATE`).
Depois do login: o template do usuário ou da empresa, por `template-render/get`. Cores sempre da paleta do `env`. Detalhe em `README_rotas_frontend.md` (seção "Layout global do sistema").

## Pendências

- Os templates estáticos (`/template001`, `/002`, `/003`) seguem lendo os JSONs, de propósito (modelos de prévia); o sistema real usa `TemplateLayout` + `template-render/get`.
- Itens USUARIO e SAIR do nav vêm da sessão (sem coluna `type` no banco).
- Se a lista `company_manager` passar de ~100 slugs por registro, trocar a coluna JSON por
  tabela de ligação com FK (ver `README_modulo_companies.md`).
- Cache por empresa (Redis) só quando houver volume que justifique.
- Testar de ponta a ponta no navegador com login (nav, menu lateral e as três variantes) e `template-render`/`preference` por HTTP com token.

---

[◄ Índice](../README.md)
