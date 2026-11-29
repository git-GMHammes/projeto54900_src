<?php
// Rotas REST de consulta da view view_dash_2024_votos_local_votacao
// Dominio Eleicoes2024 — Votos de cada candidato e eleitorado por local de votacao e cargo (campanha 2024). Filtro 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2024-*/*).
// Sem get/(:num): a view nao tem id numerico.
// POST {{www}}/index.php/api/v1/eleicoes2024-dash-votos-local-votacao-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2024\DashVotosLocalVotacao\ResourceViewController::find');
// POST {{www}}/index.php/api/v1/eleicoes2024-dash-votos-local-votacao-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2024\DashVotosLocalVotacao\ResourceViewController::getGrouped');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-votos-local-votacao-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2024\DashVotosLocalVotacao\ResourceViewController::search');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-votos-local-votacao-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2024\DashVotosLocalVotacao\ResourceViewController::getAll');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-votos-local-votacao-view/get-no-pagination?sort=cd_municipio&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2024\DashVotosLocalVotacao\ResourceViewController::getNoPagination');

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129130737_home_salvino_2024_2026_plano.json
Objetivo: modulo Eleicoes2024/DashVotosLocalVotacao, somente leitura, espelho do modulo Eleicoes2026/DashVotosLocalVotacao.
Proposito: Home unica da empresa salvino-oliveira com o dashboard eleitoral das campanhas 2024 (VEREADOR 55255) e 2026 (DEPUTADO FEDERAL 5525).
Motivo: o dashboard le resumo, zona e local de votacao; em 2024 so havia municipio e bairro.
Ligacoes: view view_dash_2024_votos_local_votacao (Redmine/SCRIPTS/Sql/20261129130737_views_dash_2024.sql), grupo eleicoes2024-dash-votos-local-votacao-view em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php, frontend services/v1/eleicoes2024.dash.ts.
Passos: copiar os 4 arquivos do modulo Eleicoes2024/DashVotosBairro (rota, controller, service, model), trocar o nome do modulo, a view, o grupo e as colunas.
*/
