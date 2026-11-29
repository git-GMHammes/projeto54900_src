<?php

namespace App\Models\V1\Eleicoes2024\DashResumoGeral;

use App\Models\V1\BaseViewModel;

/**
 * Model da view view_dash_2024_resumo_geral — Resumo da campanha 2024: votos por cargo/candidato e eleitorado do municipio da candidatura.
 *
 * Sem coluna id e sem chave unica. Sem company_id: catalogo global, leitura pelo token especial das Eleicoes ou admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
    protected $table      = 'view_dash_2024_resumo_geral';
    protected $primaryKey = 'ds_cargo';

    protected array $likeFields = [
        'ds_cargo',
    ];

    protected array $sortableFields = [
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_secoes_com_voto',
        'qt_municipios_com_voto',
        'qt_eleitores',
        'qt_secoes',
        'qt_locais_votacao',
        'qt_municipios',
        'qt_zonas',
        'qt_bairros',
        'pct_votos_eleitorado',
    ];

    public array $searchFields = [
        'ds_cargo',
    ];

    public array $filterFields = [
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_secoes_com_voto',
        'qt_municipios_com_voto',
        'qt_eleitores',
        'qt_secoes',
        'qt_locais_votacao',
        'qt_municipios',
        'qt_zonas',
        'qt_bairros',
        'pct_votos_eleitorado',
    ];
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
