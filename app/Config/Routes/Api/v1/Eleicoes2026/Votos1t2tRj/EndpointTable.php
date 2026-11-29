<?php
// Rotas REST SOMENTE LEITURA para a tabela eleicoes_2026_votos_1t_2t_RJ
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 11 neste arquivo editado:
Era : // Dominio Eleicoes2026 — votos do candidato 22001, 1o e 2o turno 2026 (RJ), por secao. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Ficou : // Dominio Eleicoes2026 — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// Dominio Eleicoes2026 — votos de cada candidato, 1o e 2o turno 2026 (RJ), por secao. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-*/*).
// Sem create/update/delete: dados importados.
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 21 neste arquivo editado:
Era : // POST {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/find?page=1&limit=20&sort=id&order=ASC
Ficou : // POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/find?page=1&limit=20&sort=id&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/find?page=1&limit=20&sort=id&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 30 neste arquivo editado:
Era : $routes->post('find', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::find');
Ficou : $routes->post('find', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::find');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->post('find', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::find');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 39 neste arquivo editado:
Era : // POST {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/get-grouped?page=1&limit=20&sort=id&order=ASC
Ficou : // POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-grouped?page=1&limit=20&sort=id&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-grouped?page=1&limit=20&sort=id&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 48 neste arquivo editado:
Era : $routes->post('get-grouped', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::getGrouped');
Ficou : $routes->post('get-grouped', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getGrouped');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->post('get-grouped', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getGrouped');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 57 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/search?q=termo&page=1&limit=20&sort=id&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/search?q=termo&page=1&limit=20&sort=id&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/search?q=termo&page=1&limit=20&sort=id&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 66 neste arquivo editado:
Era : $routes->get('search', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::search');
Ficou : $routes->get('search', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::search');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('search', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::search');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 75 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/get/{id}
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get/{id}
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get/{id}
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 84 neste arquivo editado:
Era : $routes->get('get/(:num)', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::get/$1');
Ficou : $routes->get('get/(:num)', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::get/$1');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('get/(:num)', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::get/$1');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 93 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/get-all?page=1&limit=20&sort=id&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-all?page=1&limit=20&sort=id&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-all?page=1&limit=20&sort=id&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 102 neste arquivo editado:
Era : $routes->get('get-all', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::getAll');
Ficou : $routes->get('get-all', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getAll');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('get-all', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getAll');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 111 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001/get-no-pagination?sort=id&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-no-pagination?sort=id&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj/get-no-pagination?sort=id&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRj\EndpointTable.php
LINHA ALTERADA - linha 120 neste arquivo editado:
Era : $routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Candidato22001\ResourceTableController::getNoPagination');
Ficou : $routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getNoPagination');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Votos1t2tRj\ResourceTableController::getNoPagination');
