<?php

namespace App\Services\V1\Eleicoes2024\Votos1t2tRj;

use App\Models\V1\Eleicoes2024\Votos1t2tRj\SqlTableModel;
use App\Models\V1\Eleicoes2024\Votos1t2tRj\SqlViewModel;
use App\Services\V1\BaseTableService;

/**
 * Service do modulo Eleicoes2024/Votos1t2tRj — votos de cada candidato (RJ, 1o turno 2024).
 *
 * Somente leitura: tabela eleicoes_2024_votos_1t_2t_RJ e view view_eleicoes_2024_votos_1t_2t_rj. As rotas de escrita
 * nao sao registradas (ver EndpointTable.php). A leitura generica vem de BaseTableService.
 */
class Processor extends BaseTableService
{
    protected SqlTableModel $tableModel;
    protected SqlViewModel $viewModel;

    public function __construct()
    {
        $this->tableModel = new SqlTableModel();
        $this->viewModel  = new SqlViewModel();
    }
}

/*
CODE/NEW - Gustavo Hammes - 28-11-2026 - 22:03:45
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261128220345_view_eleicoes_2024_votos_1t_2t_rj_plano.json
Objetivo: service de leitura (tabela e view) do modulo Eleicoes2024/Votos1t2tRj
Proposito: expor em leitura a view view_eleicoes_2024_votos_1t_2t_rj (votos 2024 do RJ por secao + local de votacao), espelhando o modulo Eleicoes2026/Votos1t2tRj.
Ligacoes: tabelas eleicoes_2024_votos_1t_2t_RJ e eleitorado_local_votacao_2024_RJ; Config/Routes.php (grupo eleicoes2024-votos-1t-2t-rj-view); Config/Filters.php (wildcard eleicoes2024-*, eleicoesauth).
Passos: criar a view no DEV; criar rotas, controller e model; incluir viewModel no Processor; registrar o grupo; documentar.
*/
