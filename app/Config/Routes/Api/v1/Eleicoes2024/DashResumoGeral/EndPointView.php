<?php
// Rotas REST de consulta da view view_dash_2024_resumo_geral
// Dominio Eleicoes2024 — Resumo da campanha 2024: votos por cargo/candidato e eleitorado do municipio da candidatura. Filtro 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2024-*/*).
// Sem get/(:num): a view nao tem id numerico.
// POST {{www}}/index.php/api/v1/eleicoes2024-dash-resumo-geral-view/find?page=1&limit=20&sort=ds_cargo&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2024\DashResumoGeral\ResourceViewController::find');
// POST {{www}}/index.php/api/v1/eleicoes2024-dash-resumo-geral-view/get-grouped?page=1&limit=20&sort=ds_cargo&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2024\DashResumoGeral\ResourceViewController::getGrouped');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-resumo-geral-view/search?q=termo&page=1&limit=20&sort=ds_cargo&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2024\DashResumoGeral\ResourceViewController::search');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-resumo-geral-view/get-all?page=1&limit=20&sort=ds_cargo&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2024\DashResumoGeral\ResourceViewController::getAll');
// GET  {{www}}/index.php/api/v1/eleicoes2024-dash-resumo-geral-view/get-no-pagination?sort=ds_cargo&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2024\DashResumoGeral\ResourceViewController::getNoPagination');

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129130737_home_salvino_2024_2026_plano.json
Objetivo: modulo Eleicoes2024/DashResumoGeral, somente leitura, espelho do modulo Eleicoes2026/DashResumoGeral.
Proposito: Home unica da empresa salvino-oliveira com o dashboard eleitoral das campanhas 2024 (VEREADOR 55255) e 2026 (DEPUTADO FEDERAL 5525).
Motivo: o dashboard le resumo, zona e local de votacao; em 2024 so havia municipio e bairro.
Ligacoes: view view_dash_2024_resumo_geral (Redmine/SCRIPTS/Sql/20261129130737_views_dash_2024.sql), grupo eleicoes2024-dash-resumo-geral-view em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php, frontend services/v1/eleicoes2024.dash.ts.
Passos: copiar os 4 arquivos do modulo Eleicoes2024/DashVotosBairro (rota, controller, service, model), trocar o nome do modulo, a view, o grupo e as colunas.
*/
