<?php
// Rotas REST de consulta da view view_dash_ranking_municipio
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\DashRankingMunicipio\EndPointView.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : // Dominio Eleicoes2026 — Ranking de municipios por votos do candidato 22001 e por cargo. Filtro 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Ficou : // Dominio Eleicoes2026 — Ranking de municipios por votos de cada candidato e por cargo. Filtro 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// Dominio Eleicoes2026 — Ranking de municipios por votos de cada candidato e por cargo. Filtro 'eleicoesauth' por wildcard em Config/Filters.php (api/v1/eleicoes2026-*/*).
// Sem get/(:num): a view nao tem id numerico.
// POST {{www}}/index.php/api/v1/eleicoes2026-dash-ranking-municipio-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2026\DashRankingMunicipio\ResourceViewController::find');
// POST {{www}}/index.php/api/v1/eleicoes2026-dash-ranking-municipio-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2026\DashRankingMunicipio\ResourceViewController::getGrouped');
// GET  {{www}}/index.php/api/v1/eleicoes2026-dash-ranking-municipio-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2026\DashRankingMunicipio\ResourceViewController::search');
// GET  {{www}}/index.php/api/v1/eleicoes2026-dash-ranking-municipio-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2026\DashRankingMunicipio\ResourceViewController::getAll');
// GET  {{www}}/index.php/api/v1/eleicoes2026-dash-ranking-municipio-view/get-no-pagination?sort=cd_municipio&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\DashRankingMunicipio\ResourceViewController::getNoPagination');
