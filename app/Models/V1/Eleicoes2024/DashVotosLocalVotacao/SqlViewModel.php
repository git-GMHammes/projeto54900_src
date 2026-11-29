<?php

namespace App\Models\V1\Eleicoes2024\DashVotosLocalVotacao;

use App\Models\V1\BaseViewModel;

/**
 * Model da view view_dash_2024_votos_local_votacao — Votos de cada candidato e eleitorado por local de votacao e cargo (campanha 2024).
 *
 * Sem coluna id e sem chave unica. Sem company_id: catalogo global, leitura pelo token especial das Eleicoes ou admin.
 */
class SqlViewModel extends BaseViewModel
{
    protected $DBGroup    = DB_GROUP_001;
    protected $table      = 'view_dash_2024_votos_local_votacao';
    protected $primaryKey = 'cd_municipio';

    protected array $likeFields = [
        'cd_municipio',
        'nm_municipio',
        'nr_zona',
        'nr_local_votacao',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
        'ds_cargo',
    ];

    protected array $sortableFields = [
        'cd_municipio',
        'nm_municipio',
        'nr_zona',
        'nr_local_votacao',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
        'nr_latitude',
        'nr_longitude',
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_eleitores',
        'qt_secoes',
        'pct_votos_eleitorado',
    ];

    public array $searchFields = [
        'cd_municipio',
        'nm_municipio',
        'nm_local_votacao',
        'nm_bairro',
    ];

    public array $filterFields = [
        'cd_municipio',
        'nm_municipio',
        'nr_zona',
        'nr_local_votacao',
        'nm_local_votacao',
        'ds_endereco',
        'nm_bairro',
        'nr_latitude',
        'nr_longitude',
        'ds_cargo',
        'nr_votavel',
        'qt_votos',
        'qt_eleitores',
        'qt_secoes',
        'pct_votos_eleitorado',
    ];
}

/*
CODE/NEW - Gustavo Hammes - 29-11-2026 - 13:07:37
Plano: C:\laragon\www\php\habilidade\projeto54900\Redmine\20261129130737_home_salvino_2024_2026_plano.json
Objetivo: modulo Eleicoes2024/DashVotosLocalVotacao, somente leitura, espelho do modulo Eleicoes2026/DashVotosLocalVotacao.
Proposito: Home unica da empresa salvino-oliveira com o dashboard eleitoral das campanhas 2024 (VEREADOR 55255) e 2026 (DEPUTADO FEDERAL 5525).
Motivo: o dashboard le resumo, zona e local de votacao; em 2024 so havia municipio e bairro.
Ligacoes: view view_dash_2024_votos_local_votacao (Redmine/SCRIPTS/Sql/20261129130737_views_dash_2024.sql), grupo eleicoes2024-dash-votos-local-votacao-view em Config/Routes.php, filtro eleicoesauth pelo wildcard api/v1/eleicoes2024-* em Config/Filters.php, frontend services/v1/eleicoes2024.dash.ts.
Passos: copiar os 4 arquivos do modulo Eleicoes2024/DashVotosBairro (rota, controller, service, model), trocar o nome do modulo, a view, o grupo e as colunas.
*/
