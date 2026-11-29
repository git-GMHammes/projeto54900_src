<?php

namespace App\Services\V1\Eleicoes2024\DashResumoGeral;

use App\Models\V1\Eleicoes2024\DashResumoGeral\SqlViewModel;
use App\Services\V1\BaseViewService;

/**
 * Service do modulo Eleicoes2024/DashResumoGeral — Resumo da campanha 2024: votos por cargo/candidato e eleitorado do municipio da candidatura.
 *
 * Somente leitura sobre a view view_dash_2024_resumo_geral; a leitura generica vem de BaseViewService.
 */
class Processor extends BaseViewService
{
    protected SqlViewModel $viewModel;

    public function __construct()
    {
        $this->viewModel = new SqlViewModel();
    }
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129130737_home_salvino_2024_2026_plano.json
Objetivo: modulo Eleicoes2024/DashResumoGeral, somente leitura, espelho do modulo Eleicoes2026/DashResumoGeral.
Proposito: Home unica da empresa salvino-oliveira com o dashboard eleitoral das campanhas 2024 (VEREADOR 55255) e 2026 (DEPUTADO FEDERAL 5525).
Motivo: o dashboard le resumo, zona e local de votacao; em 2024 so havia municipio e bairro.
Ligacoes: view view_dash_2024_resumo_geral (Redmine/SCRIPTS/Sql/20261129130737_views_dash_2024.sql), grupo eleicoes2024-dash-resumo-geral-view em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php, frontend services/v1/eleicoes2024.dash.ts.
Passos: copiar os 4 arquivos do modulo Eleicoes2024/DashVotosBairro (rota, controller, service, model), trocar o nome do modulo, a view, o grupo e as colunas.
*/
