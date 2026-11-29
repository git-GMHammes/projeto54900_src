<?php
// Rotas REST de consulta da view view_eleicoes_2024_votos_1t_2t_rj_municipio
// Dominio Eleicoes2024 — votos de cada candidato somados por municipio e cargo. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2024-*/*).
// Sem get/(:num): a view nao tem id numerico.
// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-municipio-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('find', 'Api\V1\Eleicoes2024\Votos1t2tRjMunicipio\ResourceViewController::find');
// POST {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-municipio-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->post('get-grouped', 'Api\V1\Eleicoes2024\Votos1t2tRjMunicipio\ResourceViewController::getGrouped');
// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-municipio-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('search', 'Api\V1\Eleicoes2024\Votos1t2tRjMunicipio\ResourceViewController::search');
// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-municipio-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
$routes->get('get-all', 'Api\V1\Eleicoes2024\Votos1t2tRjMunicipio\ResourceViewController::getAll');
// GET  {{www}}/index.php/api/v1/eleicoes2024-votos-1t-2t-rj-municipio-view/get-no-pagination?sort=cd_municipio&order=ASC
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2024\Votos1t2tRjMunicipio\ResourceViewController::getNoPagination');

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 12:55:00
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129124500_salvino_oliveira_plano.json
Objetivo: modulo Eleicoes2024/Votos1t2tRjMunicipio, somente leitura, espelho do modulo Eleicoes2026/Votos1t2tRjMunicipio.
Proposito: dar ao mapa SVG-2026 a campanha 2024 do mesmo candidato (SALVINO OLIVEIRA, VEREADOR 55255), para comparar por ano com a campanha 2026.
Motivo: o backend de 2024 so tinha a view de secao (Votos1t2tRj); faltavam municipio, bairro e eleitorado.
Ligacoes: view view_eleicoes_2024_votos_1t_2t_rj_municipio (criada em Redmine/SCRIPTS/Sql/20261129124500_views_eleicoes2024.sql), grupo da API registrado em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php.
Passos: copiar os 4 arquivos do modulo 2026 (rota, controller, service, model), trocar 2026 por 2024 e apontar o model para a view de 2024.
*/
