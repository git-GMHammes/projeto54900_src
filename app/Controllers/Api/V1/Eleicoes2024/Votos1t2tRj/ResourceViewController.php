<?php

namespace App\Controllers\Api\V1\Eleicoes2024\Votos1t2tRj;

use App\Controllers\Api\V1\BaseResourceViewController;
use App\Services\V1\Eleicoes2024\Votos1t2tRj\Processor;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

/**
 * Controller de recurso somente leitura sobre a view view_eleicoes_2024_votos_1t_2t_rj — votos de cada candidato.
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
CODE/NEW - Gustavo Hammes - 28-11-2026 - 22:03:45
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128220345_view_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: controller de leitura da view do modulo Eleicoes2024/Votos1t2tRj
Proposito: expor em leitura a view view_eleicoes_2024_votos_1t_2t_rj (votos 2024 do RJ por secao + local de votacao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: tabelas eleicoes_2024_votos_1t_2t_RJ e eleitorado_local_votacao_2024_RJ; Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj-view); Config/Filters.php (wildcard eleicoes2024-*, eleicoesauth).
Passos: criar a view no DEV; criar rotas, controller e model; incluir viewModel no Processor; registrar o grupo; documentar.
*/
