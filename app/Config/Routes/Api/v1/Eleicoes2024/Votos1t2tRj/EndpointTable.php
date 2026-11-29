<?php
// Rotas REST SOMENTE LEITURA para a tabela eleicoes_2024_votos_1t_2t_RJ
// Dominio Eleicoes2024 — votos de cada candidato, 1o turno 2024 (RJ), por secao. 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2024-*/*).
// Sem create/update/delete: dados importados.

// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/find?page=1&limit=20&sort=id&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::find');

// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/get-grouped?page=1&limit=20&sort=id&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::getGrouped');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/search?q=termo&page=1&limit=20&sort=id&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::search');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/get/{id}
$routes->get('get/(:num)', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::get/$1');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/get-all?page=1&limit=20&sort=id&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::getAll');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj/get-no-pagination?sort=id&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceTableController::getNoPagination');

/*
CODE/NEW - Gustavo Hammes - 28-11-2026 - 21:37:50
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128213750_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: rotas de leitura da tabela eleicoes_2024_votos_1t_2t_RJ (find, get-grouped, search, get/{id}, get-all, get-no-pagination)
Proposito: expor em leitura a tabela eleicoes_2024_votos_1t_2t_RJ (votos 2024 do RJ, 1o turno, por secao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj), Config/Filters.php (eleicoesauth), tabela eleicoes_2024_votos_1t_2t_RJ (carga: Redmine/SCRIPTS/Sql/20261128213750_criar_carregar_eleicoes_2024_votos_1t_2t_rj.sql).
Passos: criar tabela e carregar SALVINO OLIVEIRA; criar rotas, controller, service e model; registrar rotas e filtro; documentar.
*/
