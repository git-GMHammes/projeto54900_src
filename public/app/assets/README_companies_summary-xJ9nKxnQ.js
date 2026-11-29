const e=`[◄ Índice da base de conhecimento](../README.md)

---

# Empresas cadastradas — resumo

Visão geral, sem detalhe técnico, das empresas do sistema: como entrar, o que cada uma usa e quem pode acessar.
Dados do banco **DEV**, consultados em 2026-11-28. Empresa ou usuário novo exige atualizar este arquivo.
Detalhes técnicos do endereço por empresa: [\`README_rota_empresa_slug.md\`](README_rota_empresa_slug.md).

## Como acessar

Cada empresa tem um endereço próprio, com o **slug** logo depois do endereço do sistema:

\`http://localhost:54910/<slug>/v1/login\`

Só entra quem tem vínculo ativo com a empresa. A empresa \`default\` também abre sem slug: \`http://localhost:54910/v1/login\`.
Para trocar de empresa, saia e entre pelo endereço da outra.

## Ferramentas (menu)

Todas as empresas usam o mesmo menu, que aparece conforme o papel do usuário: Home, Calendário, Chat, Mensagem,
Timeline, Mapa, Locais, Uploads, Produtos, Serviços, Movimento, Usuários, Empresa, Menus, Nav, Form, List e SVG.
A diferença entre empresas está na **Home** (página inicial), descrita abaixo.

## Papéis

| Papel     | O que significa                |
| --------- | ------------------------------ |
| Superuser | administração geral do sistema |
| Admin     | administra a própria empresa   |
| User      | uso normal das ferramentas     |
| Guest     | somente consulta               |

## Empresas

| Slug                  | Empresa                   | Link de acesso                                      | Home                             |
| --------------------- | ------------------------- | --------------------------------------------------- | -------------------------------- |
| \`default\`             | DEFAULT                   | http://localhost:54910/v1/login                     | cards informativos do projeto    |
| \`tryikads\`            | Tryik ADS                 | http://localhost:54910/tryikads/v1/login            | página própria da Tryik ADS      |
| \`drsergiopsicologo\`   | Dr Sérgio Psicologo       | http://localhost:54910/drsergiopsicologo/v1/login   | cards informativos (Home padrão) |
| \`menezes22001\`        | Menezes 22001             | http://localhost:54910/menezes22001/v1/login        | dashboard eleitoral 2026         |
| \`helcio-angelo-70222\` | Hélcio Ângelo             | http://localhost:54910/helcio-angelo-70222/v1/login | dashboard eleitoral 2026         |
| \`paes55\`              | Eduardo Paes              | http://localhost:54910/paes55/v1/login              | dashboard eleitoral 2026         |
| \`isquierdo22077\`      | Alexandre Isquierdo 22077 | http://localhost:54910/isquierdo22077/v1/login      | dashboard eleitoral 2026         |
| \`jcfroes\`             | João Claudio E Foes       | http://localhost:54910/jcfroes/v1/login             | dashboard eleitoral 2026         |
| \`salvino-oliveira\`    | SALVINO OLIVEIRA          | http://localhost:54910/salvino-oliveira/v1/login    | dashboard eleitoral 2024 e 2026  |

A Home padrão (cards informativos) traz, abaixo dos cards, um colapse (recolhido por padrão, aberto pela bola azul) com a tabela **Empresa / Endereço base** das empresas acima. A lista é
estática no código (\`HomePage.tsx\`): empresa nova exige atualizá-la.

O **dashboard eleitoral** mostra votos por município, bairro, zona, local de votação e partido, com ranking por cargo, para os
candidatos da empresa (ver [\`README_dashboard_eleicoes.md\`](README_dashboard_eleicoes.md)).

## Usuários por empresa

Somente login e papel. Senhas e e-mails não ficam neste documento.

### default

- **Superuser:** gustavo.hammes, sergio.vasgestian
- **Admin:** cel.menezes.admin, fatima.admin, gustavo.005, gustavo.admin, henrique.admin, lorena.admin, sergio.admin
- **User:** cel.menezes.user, fatima.user, gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, habilidade.gustavo, henrique.user, lorena.user, sergio.user, sistema.gustavo.001, teste.001, teste.002, teste.003, unknown
- **Guest:** cel.menezes.guest, fatima.guest, guest, gustavo.guest, henrique.guest, lorena.guest, sergio.guest, sistema.gustavo

### tryikads

- **Superuser:** gustavo.hammes

### drsergiopsicologo

- **Superuser:** gustavo.hammes, sergio.vasgestian
- **Admin:** gustavo.005, gustavo.admin, sergio.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, habilidade.gustavo, sergio.user, sistema.gustavo.001, suporte.gustavo.001
- **Guest:** gustavo.guest, sergio.guest, sistema.gustavo

### menezes22001

- **Superuser:** gustavo.hammes
- **Admin:** cel.menezes.admin, gustavo.005, gustavo.admin, lorena.admin
- **User:** cel.menezes.user, gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, lorena.user
- **Guest:** cel.menezes.guest, gustavo.guest, lorena.guest

### helcio-angelo-70222

- **Superuser:** gustavo.hammes
- **Admin:** gustavo.005, gustavo.admin, ha.admin, lorena.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, ha.user, lorena.user
- **Guest:** gustavo.guest, ha.guest, lorena.guest

### paes55

- **Superuser:** gustavo.hammes
- **Admin:** gustavo.005, gustavo.admin, lorena.admin, paes.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, lorena.user, paes.user
- **Guest:** gustavo.guest, lorena.guest, paes.guest

### isquierdo22077

- **Superuser:** gustavo.hammes
- **Admin:** gustavo.005, gustavo.admin, isquierdo.admin, lorena.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, isquierdo.user, lorena.user
- **Guest:** gustavo.guest, isquierdo.guest, lorena.guest

### jcfroes

- **Superuser:** gustavo.hammes
- **Admin:** gustavo.005, gustavo.admin, jcfroes.admin, lorena.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, jcfroes.user, lorena.user
- **Guest:** gustavo.guest, jcfroes.guest, lorena.guest

### salvino-oliveira

- **Superuser:** gustavo.hammes
- **Admin:** gustavo.005, gustavo.admin, lorena.admin, salvino.admin
- **User:** gustavo.001, gustavo.002, gustavo.003, gustavo.004, gustavo.user, lorena.user, salvino.user
- **Guest:** gustavo.guest, lorena.guest, salvino.guest
`;export{e as default};
