<?php

namespace App\Controllers\Api\V1\Eleicoes2024\Votos1t2tRj;

use App\Controllers\Api\V1\BaseResourceTableController;
use App\Services\V1\Eleicoes2024\Votos1t2tRj\Processor;
use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

/**
 * Controller de recurso para a tabela eleicoes_2024_votos_1t_2t_RJ — votos de cada candidato, 1o turno 2024 (RJ), por secao.
 *
 * Somente leitura: so as rotas de consulta sao registradas. As regras de escrita ficam vazias
 * porque create/update nao tem rota.
 */
class ResourceTableController extends BaseResourceTableController
{
    public function initController(
        RequestInterface $request,
        ResponseInterface $response,
        LoggerInterface $logger
    ): void {
        parent::initController($request, $response, $logger);
        $this->processor = new Processor();
    }

    protected function getCreateRules(): array
    {
        return [];
    }

    protected function getUpdateRules(): array
    {
        return [];
    }
}

/*
CODE/NEW - Gustavo Hammes - 28-11-2026 - 21:37:50
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128213750_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: controller de leitura do modulo Eleicoes2024/Votos1t2tRj
Proposito: expor em leitura a tabela eleicoes_2024_votos_1t_2t_RJ (votos 2024 do RJ, 1o turno, por secao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj), Config/Filters.php (eleicoesauth), tabela eleicoes_2024_votos_1t_2t_RJ (carga: Redmine/SCRIPTS/Sql/20261128213750_criar_carregar_eleicoes_2024_votos_1t_2t_rj.sql).
Passos: criar tabela e carregar SALVINO OLIVEIRA; criar rotas, controller, service e model; registrar rotas e filtro; documentar.
*/
