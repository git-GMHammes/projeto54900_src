<?php
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 10 neste arquivo editado:
Era : // Rotas REST de consulta da view view_eleicoes_2026_22001_22_municipio
Ficou : // Rotas REST de consulta da view view_eleicoes_2026_votos_1t_2t_rj_municipio
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// Rotas REST de consulta da view view_eleicoes_2026_votos_1t_2t_rj_municipio
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 19 neste arquivo editado:
Era : // Dominio Eleicoes2026 — votos do candidato 22001 somados por municipio e cargo. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Ficou : // Dominio Eleicoes2026 — votos de cada candidato somados por municipio e cargo. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-* /*).
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// Dominio Eleicoes2026 — votos de cada candidato somados por municipio e cargo. 'jwtauth' + 'adminonly' por wildcard em Config/Filters.php (api/v1/eleicoes2026-*/*).
// Sem get/(:num): a view nao tem id numerico.
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 29 neste arquivo editado:
Era : // POST {{www}}/index.php/api/v1/eleicoes2026-candidato-22001-municipio-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
Ficou : // POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/find?page=1&limit=20&sort=cd_municipio&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 38 neste arquivo editado:
Era : $routes->post('find', 'Api\V1\Eleicoes2026\Candidato22001Municipio\ResourceViewController::find');
Ficou : $routes->post('find', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::find');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->post('find', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::find');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 47 neste arquivo editado:
Era : // POST {{www}}/index.php/api/v1/eleicoes2026-candidato-22001-municipio-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
Ficou : // POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// POST {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-grouped?page=1&limit=20&sort=cd_municipio&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 56 neste arquivo editado:
Era : $routes->post('get-grouped', 'Api\V1\Eleicoes2026\Candidato22001Municipio\ResourceViewController::getGrouped');
Ficou : $routes->post('get-grouped', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getGrouped');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->post('get-grouped', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getGrouped');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 65 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001-municipio-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/search?q=termo&page=1&limit=20&sort=cd_municipio&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 74 neste arquivo editado:
Era : $routes->get('search', 'Api\V1\Eleicoes2026\Candidato22001Municipio\ResourceViewController::search');
Ficou : $routes->get('search', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::search');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('search', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::search');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 83 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001-municipio-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-all?page=1&limit=20&sort=cd_municipio&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 92 neste arquivo editado:
Era : $routes->get('get-all', 'Api\V1\Eleicoes2026\Candidato22001Municipio\ResourceViewController::getAll');
Ficou : $routes->get('get-all', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getAll');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('get-all', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getAll');
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 101 neste arquivo editado:
Era : // GET  {{www}}/index.php/api/v1/eleicoes2026-candidato-22001-municipio-view/get-no-pagination?sort=cd_municipio&order=ASC
Ficou : // GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-no-pagination?sort=cd_municipio&order=ASC
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
// GET  {{www}}/index.php/api/v1/eleicoes2026-votos-1t-2t-rj-municipio-view/get-no-pagination?sort=cd_municipio&order=ASC
/*
CODE/REVIEW - Gustavo Hammes - 28-11-2026 - 14:34:08
Arquivo: C:\laragon\www\php\habilidade\projeto54900\src\app\Config\Routes\Api\v1\Eleicoes2026\Votos1t2tRjMunicipio\EndPointView.php
LINHA ALTERADA - linha 110 neste arquivo editado:
Era : $routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Candidato22001Municipio\ResourceViewController::getNoPagination');
Ficou : $routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getNoPagination');
Motivo: Modulo renomeado de Candidato22001 para Votos1t2tRj: a tabela agora guarda votos de varios candidatos.
*/
$routes->get('get-no-pagination', 'Api\V1\Eleicoes2026\Votos1t2tRjMunicipio\ResourceViewController::getNoPagination');
