<?php

namespace App\Controllers\Api\V1\Eleicoes2024\Votos1t2tRjMunicipio;

use App\Controllers\Api\V1\BaseResourceViewController;
use App\Services\V1\Eleicoes2024\Votos1t2tRjMunicipio\Processor;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

/**
 * Controller de recurso somente leitura sobre a view view_eleicoes_2024_votos_1t_2t_rj_municipio — votos de cada candidato somados por municipio e cargo.
 */
class ResourceViewController extends BaseResourceViewController
{
    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ): void {
        parent::initController($request, $response, $logger);
        $this->processor = new Processor();
    }
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 12:55:00
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129124500_salvino_oliveira_plano.json
Objetivo: modulo Eleicoes2024/Votos1t2tRjMunicipio, somente leitura, espelho do modulo Eleicoes2026/Votos1t2tRjMunicipio.
Proposito: dar ao mapa SVG-2026 a campanha 2024 do mesmo candidato (SALVINO OLIVEIRA, VEREADOR 55255), para comparar por ano com a campanha 2026.
Motivo: o backend de 2024 so tinha a view de secao (Votos1t2tRj); faltavam municipio, bairro e eleitorado.
Ligacoes: view view_eleicoes_2024_votos_1t_2t_rj_municipio (criada em Redmine/SCRIPTS/Sql/20261129124500_views_eleicoes2024.sql), grupo da API registrado em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php.
Passos: copiar os 4 arquivos do modulo 2026 (rota, controller, service, model), trocar 2026 por 2024 e apontar o model para a view de 2024.
*/
