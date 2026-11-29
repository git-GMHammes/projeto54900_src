<?php

namespace App\Services\V1\Eleicoes2024\Votos1t2tRjBairro;

use App\Models\V1\Eleicoes2024\Votos1t2tRjBairro\SqlViewModel;
use App\Services\V1\BaseViewService;

/**
 * Service do modulo Eleicoes2024/Votos1t2tRjBairro — votos de cada candidato somados por municipio, bairro e cargo.
 *
 * Somente leitura sobre a view view_eleicoes_2024_votos_1t_2t_rj_bairro; a leitura generica vem de BaseViewService.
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
CODE/NEW - Gustavo Hammes - 29-11-2026 - 12:55:00
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129124500_salvino_oliveira_plano.json
Objetivo: modulo Eleicoes2024/Votos1t2tRjBairro, somente leitura, espelho do modulo Eleicoes2026/Votos1t2tRjBairro.
Proposito: dar ao mapa SVG-2026 a campanha 2024 do mesmo candidato (SALVINO OLIVEIRA, VEREADOR 55255), para comparar por ano com a campanha 2026.
Motivo: o backend de 2024 so tinha a view de secao (Votos1t2tRj); faltavam municipio, bairro e eleitorado.
Ligacoes: view view_eleicoes_2024_votos_1t_2t_rj_bairro (criada em Redmine/SCRIPTS/Sql/20261129124500_views_eleicoes2024.sql), grupo da API registrado em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php.
Passos: copiar os 4 arquivos do modulo 2026 (rota, controller, service, model), trocar 2026 por 2024 e apontar o model para a view de 2024.
*/
