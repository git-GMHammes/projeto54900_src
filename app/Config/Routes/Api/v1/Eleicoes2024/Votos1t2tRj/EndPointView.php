<?php
// Rotas REST de consulta da view view_eleicoes_2024_votos_1t_2t_rj
// Dominio Eleicoes2024 — votos de cada candidato. 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2024-*/*).
// Sem get/(:num): a view nao tem id numerico nem chave unica.

// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-view/find?page=1&limit=20&sort=cd_municipio_zona_secao&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceViewController::find');

// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-view/get-grouped?page=1&limit=20&sort=cd_municipio_zona_secao&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceViewController::getGrouped');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-view/search?q=termo&page=1&limit=20&sort=cd_municipio_zona_secao&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceViewController::search');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-view/get-all?page=1&limit=20&sort=cd_municipio_zona_secao&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceViewController::getAll');

// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-view/get-no-pagination?sort=cd_municipio_zona_secao&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2024\Votos1t2tRj\ResourceViewController::getNoPagination');

/*
CODE/NEW - Gustavo Hammes - 28-11-2026 - 22:03:45
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128220345_view_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: rotas de leitura da view view_eleicoes_2024_votos_1t_2t_rj (find, get-grouped, search, get-all, get-no-pagination)
Proposito: expor em leitura a view view_eleicoes_2024_votos_1t_2t_rj (votos 2024 do RJ por secao + local de votacao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: tabelas eleicoes_2024_votos_1t_2t_RJ e eleitorado_local_votacao_2024_RJ; Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj-view); Config/Filters.php (wildcard eleicoes2024-*, eleicoesauth).
Passos: criar a view no DEV; criar rotas, controller e model; incluir viewModel no Processor; registrar o grupo; documentar.
*/
